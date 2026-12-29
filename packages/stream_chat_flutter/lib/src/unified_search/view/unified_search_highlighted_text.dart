import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../../stream_chat_flutter.dart';
import '../../misc/text_highlight.dart';

/// A text that highlights its matches of a search.
///
/// Highlights the start of each word that matches [query], ignoring case,
/// accents and punctuation, so "@edit" highlights "édit" in "éditer". With
/// [matchedTerms], highlights only those words.
@internal
class UnifiedSearchHighlightedText extends StatelessWidget {
  /// Creates a [text] with its matches of [query] highlighted.
  UnifiedSearchHighlightedText(
    String text, {
    super.key,
    required this.query,
    this.matchedTerms = const [],
    this.enabled = true,
    this.matchStyle,
    this.maxLines = 1,
    this.overflow = TextOverflow.ellipsis,
  }) : textSpan = TextSpan(text: text);

  /// Creates a styled text with its matches of [query] highlighted.
  ///
  /// If any word matches, every [TextSpan.semanticsLabel] and
  /// [TextSpan.semanticsIdentifier] is dropped.
  const UnifiedSearchHighlightedText.rich(
    this.textSpan, {
    super.key,
    required this.query,
    this.matchedTerms = const [],
    this.enabled = true,
    this.matchStyle,
    this.maxLines = 1,
    this.overflow = TextOverflow.ellipsis,
  });

  /// The text to show.
  final TextSpan textSpan;

  /// The searched text.
  final String query;

  /// The words of the text that matched, in lowercase.
  ///
  /// If a word starts with a searched one, only that start is highlighted. If
  /// empty, the words of [query] are highlighted instead.
  final List<String> matchedTerms;

  /// Whether a match stands out in the primary text color.
  ///
  /// When false, it keeps the color of the text around it, such as the disabled
  /// color of a row.
  final bool enabled;

  /// The style of a match, on top of the style of the text around it.
  final TextStyle? matchStyle;

  /// The most lines to show, or null for no limit.
  ///
  /// Defaults to one.
  final int? maxLines;

  /// How a text that does not fit is cut off.
  ///
  /// Defaults to [TextOverflow.ellipsis].
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.streamColorScheme;
    final matchColor = enabled ? colorScheme.textPrimary : null;

    return TextHighlight(
      textSpan,
      ranges: _matchesIn(
        textSpan.toPlainText(includeSemanticsLabels: false),
        query: query,
        matchedTerms: matchedTerms,
      ),
      highlightColor: colorScheme.backgroundHighlight,
      highlightStyle: TextStyle(color: matchColor).merge(matchStyle),
      highlightBorderRadius: .all(context.streamRadius.xs),
      highlightPadding: const .symmetric(horizontal: 1, vertical: -1),
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

/// A text on one line that shows its first match of a search.
///
/// A [text] whose first match does not fit in the available width is cut at the
/// start, with an ellipsis in place of the words left out. Screen readers read
/// the full [text].
@internal
class UnifiedSearchExcerpt extends StatelessWidget {
  /// Creates a one-line [text] that shows its first match.
  const UnifiedSearchExcerpt(
    this.text, {
    super.key,
    required this.query,
    this.matchedTerms = const [],
    this.enabled = true,
    this.matchStyle,
  });

  /// The full text, without line breaks.
  final String text;

  /// The searched text.
  final String query;

  /// The words of the text that matched, in lowercase.
  ///
  /// If a word starts with a searched one, only that start is highlighted. If
  /// empty, the words of [query] are highlighted instead.
  final List<String> matchedTerms;

  /// Whether a match stands out in the primary text color.
  final bool enabled;

  /// The style of a match, on top of the style of the text around it.
  final TextStyle? matchStyle;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: text,
      excludeSemantics: true,
      child: LayoutBuilder(
        builder: (context, constraints) => UnifiedSearchHighlightedText(
          _excerptFor(context, constraints.maxWidth),
          query: query,
          matchedTerms: matchedTerms,
          enabled: enabled,
          matchStyle: matchStyle,
        ),
      ),
    );
  }

  String _excerptFor(BuildContext context, double maxWidth) {
    final matches = _matchesIn(text, query: query, matchedTerms: matchedTerms);
    final match = matches.firstOrNull;
    if (match == null || match.start == 0) return text;

    final before = text.substring(0, match.start);
    final matched = text.substring(match.start, match.end);
    final after = text.substring(match.end);

    final style = _matchStyleOf(context);
    final ellipsis = after.isEmpty ? '' : '…';

    // Whether the match shows with [prefix] in front of it.
    bool fitsAfter(String prefix) {
      final width = TextPainter.computeMaxIntrinsicWidth(
        text: TextSpan(text: '$prefix$matched$ellipsis', style: style),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
        locale: Localizations.maybeLocaleOf(context),
      );
      return width <= maxWidth;
    }

    if (fitsAfter(before)) return text;

    final shortBefore = '… ${_lastWordsOf(before)}';
    if (fitsAfter(shortBefore)) return '$shortBefore$matched$after';

    return '… $matched$after';
  }

  // The style a [Text] draws a match in, with the accessibility settings.
  TextStyle _matchStyleOf(BuildContext context) {
    final style = DefaultTextStyle.of(context).style.merge(matchStyle);
    return style.copyWith(
      fontWeight: MediaQuery.boldTextOf(context) ? .bold : null,
      letterSpacing: MediaQuery.maybeLetterSpacingOverrideOf(context),
      wordSpacing: MediaQuery.maybeWordSpacingOverrideOf(context),
    );
  }
}

// The last two whole words of [text], and the start of the next one, such as
// the "@" of a mention.
String _lastWordsOf(String text) {
  return text.split(' ').reversed.take(3).toList().reversed.join(' ');
}

final _whitespace = RegExp(r'\s+');

// Can't start with a combining mark, as an emoji such as "❤️" ends with one.
final _word = RegExp(r'[\p{L}\p{N}][\p{L}\p{M}\p{N}]*', unicode: true);

// A letter of Chinese, Japanese or Thai, written without spaces between words.
const _unspacedLetter = r'[\p{scx=Han}\p{scx=Hiragana}\p{scx=Katakana}\p{scx=Thai}]';
final _unspacedScript = RegExp(_unspacedLetter, unicode: true);

// [text] in lowercase without accents, so "Éditer" and "editer" compare equal.
String _fold(String text) {
  return text.toLowerCase().diacriticsInsensitive.replaceAll('’', "'");
}

// The words of [query] to look for, as typed and without punctuation.
List<String> _wordsOf(String query) {
  return [
    for (final part in _fold(query).split(_whitespace))
      if (part.isNotEmpty) ...[
        part,
        for (final match in _word.allMatches(part))
          // Leaves out a single letter, such as the "t" of "don't".
          if (match.group(0) case final word? when word.length > 1) word,
      ],
  ];
}

// Where [text] has one of [matchedTerms], or a word of [query] if there are
// none.
List<TextRange> _matchesIn(
  String text, {
  required String query,
  required List<String> matchedTerms,
}) {
  final queryWords = _wordsOf(query);
  if (matchedTerms.isEmpty) return _queryWordsIn(text, queryWords);

  final longestFirst = matchedTerms.sortedBy<num>((it) => -it.length);
  final anyTerm = RegExp(
    longestFirst.map(_patternOf).join('|'),
    caseSensitive: false,
    unicode: true,
  );

  return [
    for (final match in anyTerm.allMatches(text))
      if (match.group(0) case final term?)
        TextRange(
          start: match.start,
          end: match.start + (_matchLength(term, queryWords) ?? term.length),
        ),
  ];
}

// Matches [term] as a whole word, or anywhere if it is an emoji or a word
// written without spaces around it.
String _patternOf(String term) {
  final escaped = RegExp.escape(term);
  if (!_word.hasMatch(term) || _unspacedScript.hasMatch(term)) {
    // Not a part of a character, such as an emoji with a skin tone.
    return '(?<!\\u200D)$escaped(?![\\p{M}\\p{Emoji_Modifier}\\u200D])';
  }

  const letter = '(?!$_unspacedLetter)[\\p{L}\\p{N}]';
  return "(?<!$letter)$escaped(?!\\p{M}|['’]?$letter)";
}

// Where [text] has a word that starts with one of [queryWords], covering only
// that start.
List<TextRange> _queryWordsIn(String text, List<String> queryWords) {
  return [
    for (final match in _word.allMatches(text))
      if (_matchLength(match.group(0)!, queryWords) case final length?)
        TextRange(start: match.start, end: match.start + length),
  ];
}

// How much of the start of [word] the longest matching word of [queryWords]
// covers, or null when none matches.
int? _matchLength(String word, List<String> queryWords) {
  final foldedWord = _fold(word);
  final foldedLength = queryWords.where(foldedWord.startsWith).map((it) => it.length).maxOrNull;
  if (foldedLength == null) return null;

  // Folding can change the length of a letter, such as "æ" to "ae".
  var matched = '';
  for (final character in word.characters) {
    if (_fold(matched).length >= foldedLength) break;
    matched += character;
  }
  return matched.length;
}

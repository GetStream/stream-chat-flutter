import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../../stream_chat_flutter.dart';
import '../../misc/text_highlight.dart';

/// A text that highlights its matches of a search.
///
/// Only the start of a word matches, ignoring case, accents and punctuation, so
/// a [query] of "@edit" highlights "édit" in "éditer".
///
/// With [matchedTerms], only those words match.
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
  /// Creates a one-line [text] that shows its first match of [query].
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

    // Measures all of the text in the style of a match, the widest it can be.
    var style = DefaultTextStyle.of(context).style.merge(matchStyle);
    if (MediaQuery.boldTextOf(context)) {
      style = style.merge(const TextStyle(fontWeight: .bold));
    }
    style = style.copyWith(
      letterSpacing: MediaQuery.maybeLetterSpacingOverrideOf(context),
      wordSpacing: MediaQuery.maybeWordSpacingOverrideOf(context),
    );

    double widthOf(String part) {
      return TextPainter.computeMaxIntrinsicWidth(
        text: TextSpan(text: part, style: style),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
        locale: Localizations.maybeLocaleOf(context),
      );
    }

    bool fits(String part) => widthOf(part) <= maxWidth;

    if (fits('${text.substring(0, match.end)}…')) return text;
    if (fits(text)) return text;

    // Whether the text can start at [start], with an ellipsis before it.
    bool fitsFrom(int start) {
      final before = '… ${text.substring(start, match.start)}';
      final matched = text.substring(match.start, match.end);

      // Leaves half of the width for the match and the text after it.
      final fitsHalf = widthOf(before) <= maxWidth / 2;
      if (fitsHalf && fits('$before$matched…')) return true;
      return fits('… ${text.substring(start)}');
    }

    final wordsBefore = _nonSpaces.allMatches(text.substring(0, match.start));
    final starts = wordsBefore.map((it) => it.start).toList().reversed;
    final start = starts.takeWhile(fitsFrom).lastOrNull ?? match.start;
    return '… ${text.substring(start)}';
  }
}

final _nonSpaces = RegExp(r'\S+');
final _whitespace = RegExp(r'\s+');

// Starts with a letter or digit, as an emoji such as "❤️" ends with an accent.
final _word = RegExp(r'[\p{L}\p{N}][\p{L}\p{M}\p{N}]*', unicode: true);

// A letter of Chinese, Japanese or Thai, written without spaces between words.
const _unspacedLetter = r'[\p{scx=Han}\p{scx=Hiragana}\p{scx=Katakana}\p{scx=Thai}]';
final _unspacedScript = RegExp(_unspacedLetter, unicode: true);

// A word of any other script, with the apostrophes inside it, such as "can't".
const _spacedWordPattern =
    '(?!$_unspacedLetter)'
    r'[\p{L}\p{N}]'
    "(?:['’]?(?!$_unspacedLetter)"
    r'[\p{L}\p{M}\p{N}])*';
final _spacedWord = RegExp(_spacedWordPattern, unicode: true);

// [text] in lowercase without accents, so "Éditer" and "editer" compare equal.
String _fold(String text) {
  return text.toLowerCase().diacriticsInsensitive.replaceAll('’', "'");
}

// The words of [query] to look for.
List<String> _wordsOf(String query) {
  return [
    for (final part in _fold(query).split(_whitespace))
      for (final match in _word.allMatches(part))
        // A single letter counts only on its own, not as the "t" of "don't".
        if (match.group(0) case final word? when word.length > 1 || word == part) word,
  ];
}

// Where [text] has one of [matchedTerms], or a word of [query] if there are
// none.
List<TextRange> _matchesIn(
  String text, {
  required String query,
  required List<String> matchedTerms,
}) {
  if (matchedTerms.isEmpty) return _queryWordsIn(text, _wordsOf(query));
  return _termsIn(text, matchedTerms, query: query);
}

// Where [text] has one of [terms], or only its start if that was searched.
List<TextRange> _termsIn(
  String text,
  List<String> terms, {
  required String query,
}) {
  final foldedTerms = terms.map(_fold).toSet();
  final searchedWords = [
    for (final match in _spacedWord.allMatches(_fold(query))) match.group(0)!,
  ];

  return [
    for (final match in _candidatesFor(terms).allMatches(text))
      if (match.group(0) case final term? when foldedTerms.contains(_fold(term)))
        TextRange(
          start: match.start,
          end: match.start + (_matchLength(term, searchedWords) ?? term.length),
        ),
  ];
}

// Matches every word written with spaces, and the emoji and other words of
// [terms] wherever they are.
RegExp _candidatesFor(List<String> terms) {
  final unspacedTerms = terms.where((it) => !_word.hasMatch(it) || _unspacedScript.hasMatch(it));
  final longestFirst = unspacedTerms.sortedBy<num>((it) => -it.length);

  return RegExp(
    [...longestFirst.map(_wholeCharacters), _spacedWordPattern].join('|'),
    caseSensitive: false,
    unicode: true,
  );
}

// Matches [term] unless it is a part of a character, such as an emoji with a
// skin tone.
String _wholeCharacters(String term) {
  const joiner = r'\u200D';
  return '(?<!$joiner)${RegExp.escape(term)}(?![\\p{M}\\p{Emoji_Modifier}$joiner])';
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

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../../stream_chat_flutter.dart';
import '../../misc/text_highlight.dart';

/// A text that highlights its matches of a search.
///
/// A [query] matches only the start of a word, ignoring case, accents and
/// punctuation, so "@edit" highlights "édit" in "éditer".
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
  /// If the text has none of them, the words of [query] are highlighted
  /// instead.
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
      ranges: searchMatchesIn(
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

/// The parts of [text] to highlight for a search of [query].
///
/// These are the [matchedTerms], or the words of [query] if [text] has none of
/// them.
@internal
List<TextRange> searchMatchesIn(
  String text, {
  required String query,
  required List<String> matchedTerms,
}) {
  final matches = _termsIn(text, matchedTerms);
  if (matches.isNotEmpty) return matches;

  return _matchesIn(text, _wordsOf(query));
}

// Where [text] has one of [terms].
List<TextRange> _termsIn(String text, List<String> terms) {
  if (terms.isEmpty) return const [];

  final longestFirst = terms.sortedBy<num>((it) => -it.length);
  final anyTerm = RegExp(
    longestFirst.map(_patternOf).join('|'),
    caseSensitive: false,
    unicode: true,
  );

  return [
    for (final match in anyTerm.allMatches(text)) TextRange(start: match.start, end: match.end),
  ];
}

// A letter of Chinese, Japanese or Thai, written without spaces between words.
const _unspacedLetter = r'[\p{scx=Han}\p{scx=Hiragana}\p{scx=Katakana}\p{scx=Thai}]';
final _unspacedScript = RegExp(_unspacedLetter, unicode: true);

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

final _whitespace = RegExp(r'\s+');

// Can't start with a combining mark, as an emoji such as "❤️" ends with one.
final _word = RegExp(r'[\p{L}\p{N}][\p{L}\p{M}\p{N}]*', unicode: true);

// [text] in lowercase without accents, so "Éditer" and "editer" compare equal.
String _fold(String text) => text.toLowerCase().diacriticsInsensitive;

// The words of [query] to look for.
List<String> _wordsOf(String query) {
  return [
    for (final part in _fold(query).split(_whitespace))
      for (final match in _word.allMatches(part))
        // A single letter counts only on its own, not as the "t" of "don't".
        if (match.group(0) case final word? when word.length > 1 || word == part) word,
  ];
}

// Where [text] has a word that starts with one of [queryWords], covering only
// that start.
List<TextRange> _matchesIn(String text, List<String> queryWords) {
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

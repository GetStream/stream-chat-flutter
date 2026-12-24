import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../../stream_chat_flutter.dart';
import '../../misc/text_highlight.dart';

/// A text that highlights its matches of a search.
///
/// Only the start of a word matches, ignoring case, accents and punctuation, so
/// a [query] of "@edit" highlights "édit" in "éditer".
@internal
class UnifiedSearchHighlightedText extends StatelessWidget {
  /// Creates a [text] with its matches of [query] highlighted.
  UnifiedSearchHighlightedText(
    String text, {
    super.key,
    required this.query,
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
    this.enabled = true,
    this.matchStyle,
    this.maxLines = 1,
    this.overflow = TextOverflow.ellipsis,
  });

  /// The text to show.
  final TextSpan textSpan;

  /// The searched text.
  final String query;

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
      ranges: _matchesIn(textSpan.toPlainText(includeSemanticsLabels: false), _wordsOf(query)),
      highlightColor: colorScheme.backgroundHighlight,
      highlightStyle: TextStyle(color: matchColor).merge(matchStyle),
      highlightBorderRadius: .all(context.streamRadius.xs),
      highlightPadding: const .symmetric(horizontal: 1, vertical: -1),
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

final _whitespace = RegExp(r'\s+');
final _word = RegExp(r'[\p{L}\p{M}\p{N}]+', unicode: true);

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

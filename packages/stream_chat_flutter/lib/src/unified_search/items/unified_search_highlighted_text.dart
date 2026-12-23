import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../../stream_chat_flutter.dart';
import '../../misc/text_highlight.dart';

/// A single line of text that highlights the words matching a search.
///
/// A word matches when it starts with a word of [query], ignoring case,
/// accents and punctuation, so "@editer" matches "éditer".
@internal
class UnifiedSearchHighlightedText extends StatelessWidget {
  /// Creates a line of [text] with its matches of [query] highlighted.
  UnifiedSearchHighlightedText(
    String text, {
    super.key,
    required this.query,
    this.matchStyle,
  }) : textSpan = TextSpan(text: text);

  /// Creates a line of styled text with its matches of [query] highlighted.
  ///
  /// The children of [textSpan] must be [TextSpan]s too, and no word may be
  /// split between two of them. Only the text and style of each span are kept.
  const UnifiedSearchHighlightedText.rich(
    this.textSpan, {
    super.key,
    required this.query,
    this.matchStyle,
  });

  /// The text to show.
  final TextSpan textSpan;

  /// The searched text.
  final String query;

  /// The style of a matched word, on top of the style of the text around it.
  final TextStyle? matchStyle;

  @override
  Widget build(BuildContext context) {
    final queryWords = _wordsOf(query);

    return TextHighlight(
      ranges: _matchesIn(textSpan.toPlainText(includeSemanticsLabels: false), queryWords),
      color: context.streamColorScheme.backgroundHighlight,
      borderRadius: .circular(4),
      padding: const .symmetric(horizontal: 1, vertical: -1),
      child: Text.rich(
        _styleMatches(textSpan, queryWords, matchStyle),
        maxLines: 1,
        overflow: .ellipsis,
      ),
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

// Where [text] has a word that starts with one of [queryWords].
List<TextRange> _matchesIn(String text, List<String> queryWords) {
  return [
    for (final match in _word.allMatches(text))
      if (queryWords.any(_fold(match.group(0)!).startsWith)) TextRange(start: match.start, end: match.end),
  ];
}

// [span] with its matches of [queryWords] in [matchStyle].
TextSpan _styleMatches(TextSpan span, List<String> queryWords, TextStyle? matchStyle) {
  if (queryWords.isEmpty || matchStyle == null) return span;

  final text = span.text ?? '';
  final children = <TextSpan>[];
  var start = 0;
  for (final match in _matchesIn(text, queryWords)) {
    if (match.start > start) children.add(TextSpan(text: text.substring(start, match.start)));
    children.add(TextSpan(text: match.textInside(text), style: matchStyle));
    start = match.end;
  }
  if (start < text.length) children.add(TextSpan(text: text.substring(start)));

  for (final child in span.children ?? const <InlineSpan>[]) {
    children.add(_styleMatches(child as TextSpan, queryWords, matchStyle));
  }

  return TextSpan(style: span.style, children: children);
}

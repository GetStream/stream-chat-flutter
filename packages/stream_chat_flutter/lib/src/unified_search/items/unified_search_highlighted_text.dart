import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:meta/meta.dart';

import '../../../stream_chat_flutter.dart';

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
  /// The children of [textSpan] must be [TextSpan]s too. Only the text and
  /// style of each span are kept.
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
    return _MatchHighlight(
      color: context.streamColorScheme.backgroundHighlight,
      child: Text.rich(
        _markMatches(textSpan, _wordsOf(query), matchStyle),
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

// [span] with each word that starts with one of [queryWords] in a [_MatchSpan].
TextSpan _markMatches(TextSpan span, List<String> queryWords, TextStyle? matchStyle) {
  if (queryWords.isEmpty) return span;

  final text = span.text ?? '';
  final children = <TextSpan>[];
  var start = 0;
  for (final match in _word.allMatches(text)) {
    final word = _fold(match.group(0)!);
    if (!queryWords.any(word.startsWith)) continue;

    if (match.start > start) children.add(TextSpan(text: text.substring(start, match.start)));
    children.add(_MatchSpan(text: match.group(0), style: matchStyle));
    start = match.end;
  }
  if (start < text.length) children.add(TextSpan(text: text.substring(start)));

  for (final child in span.children ?? const <InlineSpan>[]) {
    children.add(_markMatches(child as TextSpan, queryWords, matchStyle));
  }

  return TextSpan(style: span.style, children: children);
}

// A matched word, which [_RenderMatchHighlight] draws a highlight behind.
class _MatchSpan extends TextSpan {
  const _MatchSpan({super.text, super.style});
}

// Draws a highlight behind every [_MatchSpan] of the text in [child].
class _MatchHighlight extends SingleChildRenderObjectWidget {
  const _MatchHighlight({
    required this.color,
    required Text super.child,
  });

  final Color color;

  @override
  _RenderMatchHighlight createRenderObject(BuildContext context) => _RenderMatchHighlight(color);

  @override
  void updateRenderObject(BuildContext context, _RenderMatchHighlight renderObject) {
    renderObject.color = color;
  }
}

class _RenderMatchHighlight extends RenderProxyBox {
  _RenderMatchHighlight(this._color);

  static const _radius = Radius.circular(4);

  Color get color => _color;
  Color _color;
  set color(Color value) {
    if (_color == value) return;
    _color = value;
    markNeedsPaint();
  }

  // The laid out text, which can sit below other render objects of [Text].
  RenderParagraph? get _paragraph {
    RenderObject? node = child;
    while (node != null && node is! RenderParagraph) {
      RenderObject? next;
      node.visitChildren((it) => next = it);
      node = next;
    }
    return node as RenderParagraph?;
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (_paragraph case final paragraph?) {
      final paint = Paint()..color = color;
      for (final rect in _matchRects(paragraph)) {
        context.canvas.drawRRect(.fromRectAndRadius(rect.shift(offset), _radius), paint);
      }
    }
    super.paint(context, offset);
  }

  List<Rect> _matchRects(RenderParagraph paragraph) {
    final rects = <Rect>[];
    var start = 0;
    paragraph.text.visitChildren((span) {
      final end = start + ((span as TextSpan).text?.length ?? 0);
      if (span is _MatchSpan) {
        final boxes = paragraph.getBoxesForSelection(
          TextSelection(baseOffset: start, extentOffset: end),
          boxHeightStyle: .max,
        );
        // Empty when the word is past the ellipsis.
        if (boxes.isNotEmpty) {
          final word = boxes.map((it) => it.toRect()).reduce((a, b) => a.expandToInclude(b));
          // A little wider than the word and shorter than its line.
          rects.add(.fromLTRB(word.left - 1, word.top + 1, word.right + 1, word.bottom - 1));
        }
      }
      start = end;
      return true;
    });
    return rects;
  }
}

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// A text with some of its parts highlighted.
///
/// Each part gets a colored box behind it and, with a [highlightStyle], its own
/// text style. A part that wraps gets a box on each of its lines, and one
/// hidden by [TextOverflow.ellipsis] gets none. A box does not fade with
/// [TextOverflow.fade].
///
/// ```dart
/// TextHighlight(
///   const TextSpan(text: 'Hello world'),
///   ranges: const [TextRange(start: 6, end: 11)],
///   highlightColor: Colors.yellow,
///   highlightStyle: const TextStyle(fontWeight: FontWeight.bold),
///   highlightBorderRadius: BorderRadius.circular(4),
/// )
/// ```
///
/// See also:
///
///  * [TextStyle.backgroundColor], which draws square boxes behind a span.
@internal
class TextHighlight extends StatelessWidget {
  /// Creates a [text] with its [ranges] highlighted.
  const TextHighlight(
    this.text, {
    super.key,
    required this.ranges,
    required this.highlightColor,
    this.highlightStyle,
    this.highlightBorderRadius = BorderRadius.zero,
    this.highlightPadding = EdgeInsets.zero,
    this.maxLines,
    this.overflow,
  });

  /// The text to show.
  ///
  /// With a [highlightStyle] and at least one valid range in [ranges], every
  /// [TextSpan.semanticsLabel] and [TextSpan.semanticsIdentifier] is dropped.
  final TextSpan text;

  /// The parts of the text to highlight.
  ///
  /// Offsets count UTF-16 code units of the text shown, not of any
  /// [TextSpan.semanticsLabel], and must not fall inside a character such as an
  /// emoji. A [WidgetSpan] counts as one.
  ///
  /// The part of a range past the end of the text is ignored, and so is a range
  /// that is invalid or ends before it starts. Ranges that overlap get a box
  /// each, so a translucent color is darker where they do.
  final List<TextRange> ranges;

  /// The color of the boxes.
  final Color highlightColor;

  /// The style of the highlighted parts, merged over their own.
  ///
  /// If null, they look like the rest of the text.
  final TextStyle? highlightStyle;

  /// The rounding of the corners of each box.
  ///
  /// Defaults to square corners.
  final BorderRadiusGeometry highlightBorderRadius;

  /// The space between the text and the edges of its box.
  ///
  /// Without it, a box is as wide as its text and as tall as the line. A
  /// negative side draws the box inside that edge instead. Does not move the
  /// text. Defaults to zero.
  final EdgeInsetsGeometry highlightPadding;

  /// The most lines to show, as in [Text.maxLines].
  final int? maxLines;

  /// How to show a text that does not fit, as in [Text.overflow].
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final ranges = [
      for (final range in this.ranges)
        if (range.isValid && range.isNormalized) range,
    ];

    final styledText = switch (highlightStyle) {
      final style? when ranges.isNotEmpty => _styleRanges(text, ranges, style),
      _ => text,
    };

    return _HighlightBoxes(
      ranges: ranges,
      color: highlightColor,
      borderRadius: highlightBorderRadius,
      padding: highlightPadding,
      child: Text.rich(styledText, maxLines: maxLines, overflow: overflow),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(StringProperty('text', text.toPlainText(includeSemanticsLabels: false)))
      ..add(IterableProperty<TextRange>('ranges', ranges))
      ..add(ColorProperty('highlightColor', highlightColor))
      ..add(DiagnosticsProperty<TextStyle>('highlightStyle', highlightStyle, defaultValue: null))
      ..add(
        DiagnosticsProperty<BorderRadiusGeometry>(
          'highlightBorderRadius',
          highlightBorderRadius,
          defaultValue: BorderRadius.zero,
        ),
      )
      ..add(
        DiagnosticsProperty<EdgeInsetsGeometry>('highlightPadding', highlightPadding, defaultValue: EdgeInsets.zero),
      )
      ..add(IntProperty('maxLines', maxLines, defaultValue: null))
      ..add(EnumProperty<TextOverflow>('overflow', overflow, defaultValue: null));
  }
}

// The [span] with its [ranges] in [style].
//
// The text of [span] begins at [start].
TextSpan _styleRanges(
  TextSpan span,
  List<TextRange> ranges,
  TextStyle style, {
  int start = 0,
}) {
  final text = span.text ?? '';
  final end = start + text.length;

  final styleBoundaries = {
    for (final range in ranges) ...[range.start, range.end],
    end,
  }.where((it) => it > start && it <= end).sorted((a, b) => a.compareTo(b));

  final children = <InlineSpan>[];
  var offset = start;
  for (final boundary in styleBoundaries) {
    final isHighlighted = ranges.any((it) => it.start <= offset && boundary <= it.end);
    children.add(
      TextSpan(
        text: text.substring(offset - start, boundary - start),
        style: isHighlighted ? style : null,
        recognizer: span.recognizer,
        mouseCursor: span.mouseCursor,
        onEnter: span.onEnter,
        onExit: span.onExit,
      ),
    );
    offset = boundary;
  }

  for (final child in span.children ?? const <InlineSpan>[]) {
    children.add(child is TextSpan ? _styleRanges(child, ranges, style, start: offset) : child);
    offset += child.toPlainText(includeSemanticsLabels: false).length;
  }

  return TextSpan(
    style: span.style,
    locale: span.locale,
    spellOut: span.spellOut,
    children: children,
  );
}

// A text with boxes drawn behind its [ranges].
class _HighlightBoxes extends SingleChildRenderObjectWidget {
  const _HighlightBoxes({
    required this.ranges,
    required this.color,
    required this.borderRadius,
    required this.padding,
    required Text super.child,
  });

  final List<TextRange> ranges;
  final Color color;
  final BorderRadiusGeometry borderRadius;
  final EdgeInsetsGeometry padding;

  @override
  _RenderHighlightBoxes createRenderObject(BuildContext context) {
    return _RenderHighlightBoxes(
      ranges: ranges,
      color: color,
      borderRadius: borderRadius,
      padding: padding,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderHighlightBoxes renderObject,
  ) {
    renderObject
      ..ranges = ranges
      ..color = color
      ..borderRadius = borderRadius
      ..padding = padding;
  }
}

class _RenderHighlightBoxes extends RenderProxyBox {
  _RenderHighlightBoxes({
    required this._ranges,
    required this._color,
    required this._borderRadius,
    required this._padding,
  });

  List<TextRange> get ranges => _ranges;
  List<TextRange> _ranges;
  set ranges(List<TextRange> value) {
    if (listEquals(_ranges, value)) return;
    _ranges = value;
    markNeedsPaint();
  }

  Color get color => _color;
  Color _color;
  set color(Color value) {
    if (_color == value) return;
    _color = value;
    markNeedsPaint();
  }

  BorderRadiusGeometry get borderRadius => _borderRadius;
  BorderRadiusGeometry _borderRadius;
  set borderRadius(BorderRadiusGeometry value) {
    if (_borderRadius == value) return;
    _borderRadius = value;
    markNeedsPaint();
  }

  EdgeInsetsGeometry get padding => _padding;
  EdgeInsetsGeometry _padding;
  set padding(EdgeInsetsGeometry value) {
    if (_padding == value) return;
    _padding = value;
    markNeedsPaint();
  }

  @override
  void paint(
    PaintingContext context,
    Offset offset,
  ) {
    if (_findParagraph(child) case final paragraph?) {
      final paint = Paint()..color = color;
      final transform = paragraph.getTransformTo(this);
      final borderRadius = this.borderRadius.resolve(paragraph.textDirection);
      final padding = this.padding.resolve(paragraph.textDirection);
      for (final range in ranges) {
        for (final box in _boxesOf(range, paragraph)) {
          final rect = padding.inflateRect(MatrixUtils.transformRect(transform, box));
          context.canvas.drawRRect(borderRadius.toRRect(rect.shift(offset)), paint);
        }
      }
    }
    super.paint(context, offset);
  }

  // The first text at or below [node].
  static RenderParagraph? _findParagraph(RenderObject? node) {
    if (node is RenderParagraph?) return node;

    RenderParagraph? paragraph;
    node.visitChildren((child) => paragraph ??= _findParagraph(child));
    return paragraph;
  }

  // The visible boxes of [range], one for each line it is on.
  static List<Rect> _boxesOf(
    TextRange range,
    RenderParagraph paragraph,
  ) {
    final selection = TextSelection(baseOffset: range.start, extentOffset: range.end);
    final visible = switch (paragraph.overflow) {
      .visible => Rect.largest,
      _ => Offset.zero & paragraph.size,
    };

    final boxes = <Rect>[];
    for (final textBox in paragraph.getBoxesForSelection(selection, boxHeightStyle: .max)) {
      final box = textBox.toRect().intersect(visible);
      if (box.isEmpty) continue;

      // A change of style or an ellipsis splits the text of a line.
      if (boxes.lastOrNull case final last? when _areJoined(last, box)) {
        boxes.last = last.expandToInclude(box);
      } else {
        boxes.add(box);
      }
    }
    return boxes;
  }

  // Whether [a] and [b] touch on the same line, give or take a rounding error.
  static bool _areJoined(
    Rect a,
    Rect b,
  ) {
    const tolerance = 0.5;
    final onSameLine = (a.top - b.top).abs() < tolerance;
    return onSameLine && a.left < b.right + tolerance && b.left < a.right + tolerance;
  }
}

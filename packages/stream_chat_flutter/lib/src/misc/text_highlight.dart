import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// A colored highlight behind parts of a text.
///
/// Leaves the layout, style and semantics of the text as they are. A part that
/// wraps gets a box on each of its lines, and one hidden by
/// [TextOverflow.ellipsis] gets none. A box does not fade with
/// [TextOverflow.fade].
///
/// ```dart
/// TextHighlight(
///   ranges: const [TextRange(start: 6, end: 11)],
///   color: Colors.yellow,
///   borderRadius: BorderRadius.circular(4),
///   child: const Text('Hello world'),
/// )
/// ```
///
/// See also:
///
///  * [TextStyle.backgroundColor], which draws square boxes behind a span.
@internal
class TextHighlight extends SingleChildRenderObjectWidget {
  /// Creates highlights behind the [ranges] of the text in [child].
  ///
  /// The [child] is usually a [Text]. If it has several, only the first is
  /// highlighted. The text must not scroll or repaint separately inside
  /// [child], or the highlights stop following it.
  const TextHighlight({
    super.key,
    required this.ranges,
    required this.color,
    this.borderRadius = BorderRadius.zero,
    this.padding = EdgeInsets.zero,
    required Widget super.child,
  });

  /// The parts of the text to highlight.
  ///
  /// Offsets count UTF-16 code units of the text shown, not of any
  /// [TextSpan.semanticsLabel]. A [WidgetSpan] counts as one. The part of a
  /// range past the end of the text is ignored, and so is an invalid range.
  final List<TextRange> ranges;

  /// The color of the boxes.
  final Color color;

  /// The rounding of the corners of each box.
  ///
  /// Defaults to square corners.
  final BorderRadiusGeometry borderRadius;

  /// The space between the text and the edges of its box.
  ///
  /// Without it, a box is as wide as its text and as tall as the line. A
  /// negative side draws the box inside that edge instead. Does not move the
  /// text. Defaults to zero.
  final EdgeInsetsGeometry padding;

  @override
  RenderTextHighlight createRenderObject(BuildContext context) {
    return RenderTextHighlight(
      ranges: ranges,
      color: color,
      borderRadius: borderRadius,
      padding: padding,
    );
  }

  @override
  void updateRenderObject(BuildContext context, RenderTextHighlight renderObject) {
    renderObject
      ..ranges = ranges
      ..color = color
      ..borderRadius = borderRadius
      ..padding = padding;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(IterableProperty<TextRange>('ranges', ranges))
      ..add(ColorProperty('color', color))
      ..add(DiagnosticsProperty<BorderRadiusGeometry>('borderRadius', borderRadius, defaultValue: BorderRadius.zero))
      ..add(DiagnosticsProperty<EdgeInsetsGeometry>('padding', padding, defaultValue: EdgeInsets.zero));
  }
}

/// Draws the highlights of a [TextHighlight].
@internal
class RenderTextHighlight extends RenderProxyBox {
  /// Creates highlights behind the [ranges] of the text in the child.
  RenderTextHighlight({
    required this._ranges,
    required this._color,
    required this._borderRadius,
    required this._padding,
  });

  /// The parts of the text to highlight.
  List<TextRange> get ranges => _ranges;
  List<TextRange> _ranges;
  set ranges(List<TextRange> value) {
    if (listEquals(_ranges, value)) return;
    _ranges = value;
    markNeedsPaint();
  }

  /// The color of the boxes.
  Color get color => _color;
  Color _color;
  set color(Color value) {
    if (_color == value) return;
    _color = value;
    markNeedsPaint();
  }

  /// The rounding of the corners of each box.
  BorderRadiusGeometry get borderRadius => _borderRadius;
  BorderRadiusGeometry _borderRadius;
  set borderRadius(BorderRadiusGeometry value) {
    if (_borderRadius == value) return;
    _borderRadius = value;
    markNeedsPaint();
  }

  /// The space between the text and the edges of its box.
  EdgeInsetsGeometry get padding => _padding;
  EdgeInsetsGeometry _padding;
  set padding(EdgeInsetsGeometry value) {
    if (_padding == value) return;
    _padding = value;
    markNeedsPaint();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (_findParagraph(child) case final paragraph?) {
      final paint = Paint()..color = color;
      final transform = paragraph.getTransformTo(this);
      final borderRadius = this.borderRadius.resolve(paragraph.textDirection);
      final padding = this.padding.resolve(paragraph.textDirection);
      for (final range in ranges) {
        if (!range.isValid) continue;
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
  static List<Rect> _boxesOf(TextRange range, RenderParagraph paragraph) {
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
  static bool _areJoined(Rect a, Rect b) {
    const tolerance = 0.5;
    final onSameLine = (a.top - b.top).abs() < tolerance;
    return onSameLine && a.left < b.right + tolerance && b.left < a.right + tolerance;
  }
}

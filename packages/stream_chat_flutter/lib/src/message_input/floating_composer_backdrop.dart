import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

import '../../stream_chat_flutter.dart';

/// A painter for the whole background of the floating composer.
///
/// It paints, in a single pass, a fade from transparent to the solid backdrop
/// color across the top [fadeExtent] logical pixels (the height of the
/// composer), then the solid color for the remaining height (the attachment
/// picker and the safe-area zone).
///
/// Painting in one pass avoids a seam between the fade and the solid color.
@internal
class FloatingComposerBackdropPainter extends CustomPainter {
  /// Creates a painter for the floating composer's backdrop.
  FloatingComposerBackdropPainter({
    required this.animation,
    required this.restColor,
    required this.raisedColor,
    required this.fadeExtent,
  }) : super(repaint: Listenable.merge([animation, fadeExtent]));

  /// The animation from [restColor] to [raisedColor] as the picker opens.
  final Animation<double> animation;

  /// The backdrop color at rest, with the picker closed.
  final Color restColor;

  /// The backdrop color with the picker fully open.
  final Color raisedColor;

  /// The height of the fade at the top, in logical pixels.
  final ValueListenable<double> fadeExtent;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    final color = Color.lerp(restColor, raisedColor, animation.value)!;

    // The gradient runs bottom-to-top, so the fade is the top `extent` pixels.
    final extent = math.min(fadeExtent.value, size.height);
    final solidFraction = (1 - extent / size.height).clamp(0.0, 1.0);

    final rect = Offset.zero & size;
    final gradient = streamFloatingFadeLinearGradient(
      color: color,
      solidFraction: solidFraction,
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
    );

    canvas.drawRect(rect, Paint()..shader = gradient.createShader(rect));
  }

  @override
  bool shouldRepaint(FloatingComposerBackdropPainter oldDelegate) {
    if (oldDelegate.restColor != restColor) return true;
    if (oldDelegate.raisedColor != raisedColor) return true;
    if (oldDelegate.animation != animation) return true;
    return oldDelegate.fadeExtent != fadeExtent;
  }
}

/// A widget that reports the height of [child] after a layout that changes it.
///
/// Used to feed the composer's height to [FloatingComposerBackdropPainter]. The
/// height is reported before the frame is painted, so a painter that reads it
/// is never a frame behind.
@internal
class HeightReporter extends SingleChildRenderObjectWidget {
  /// Creates a widget that reports the height of [child].
  const HeightReporter({
    super.key,
    required this.onHeightChanged,
    required super.child,
  });

  /// Called with the child's height after a layout that changes it.
  final ValueChanged<double> onHeightChanged;

  @override
  _RenderHeightReporter createRenderObject(BuildContext context) {
    return _RenderHeightReporter(onHeightChanged: onHeightChanged);
  }

  @override
  void updateRenderObject(BuildContext context, _RenderHeightReporter renderObject) {
    renderObject.onHeightChanged = onHeightChanged;
  }
}

class _RenderHeightReporter extends RenderProxyBox {
  _RenderHeightReporter({required this.onHeightChanged});

  ValueChanged<double> onHeightChanged;

  double? _lastHeight;

  @override
  void performLayout() {
    super.performLayout();
    final height = size.height;
    if (height == _lastHeight) return;
    _lastHeight = height;
    onHeightChanged(height);
  }
}

import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../../stream_chat_flutter.dart';
import 'message_composer_input_scope.dart';

/// Distance toward the start edge that cancels a held voice recording.
@internal
const double kSlideToCancelDistance = 75;

/// Widget to display the recording ongoing state.
/// This widget can be used inside of the [StreamBaseMessageComposer] instead of the default `inputCenter`.
/// It shows a hint to slide to cancel the recording.
class StreamMessageComposerRecordingOngoing extends StatelessWidget {
  /// Creates a new instance of [StreamMessageComposerRecordingOngoing].
  /// [audioRecorderController] is the controller for the audio recorder.
  const StreamMessageComposerRecordingOngoing({super.key, required this.audioRecorderController});

  /// The controller for the audio recorder.
  final StreamAudioRecorderController audioRecorderController;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.streamTextTheme;
    final colorScheme = context.streamColorScheme;
    final icons = context.streamIcons;

    final content = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Row(
        children: [
          SizedBox.square(
            dimension: 48,
            child: Icon(icons.voice, color: colorScheme.accentError, size: 20),
          ),
          ValueListenableBuilder(
            valueListenable: audioRecorderController,
            builder: (context, state, _) {
              final duration = state is RecordStateRecording ? state.duration : Duration.zero;
              return Text(
                duration.toMinutesAndSeconds(),
                style: textTheme.captionEmphasis.copyWith(
                  color: colorScheme.textPrimary,
                  fontFeatures: [const FontFeature.tabularFigures()],
                ),
              );
            },
          ),
          SizedBox(width: context.streamSpacing.xs),
          Expanded(
            // Clipped short of the timer, so the hint slides out before
            // reaching it.
            child: ClipRect(
              child: _SlideToCancelHint(
                audioRecorderController: audioRecorderController,
              ),
            ),
          ),
        ],
      ),
    );

    return ExcludeSemantics(child: content);
  }
}

// The "Slide to cancel" hint, which slides toward the start edge and fades out
// as a held recording is dragged.
//
// Centered on the whole input when inside one, and on its own space otherwise.
class _SlideToCancelHint extends StatelessWidget {
  const _SlideToCancelHint({required this.audioRecorderController});

  final StreamAudioRecorderController audioRecorderController;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.streamTextTheme;
    final colorScheme = context.streamColorScheme;
    final inputScope = MessageComposerInputScope.maybeOf(context);

    final hint = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _GradientText(
          context.translations.slideToCancelLabel,
          style: textTheme.bodyDefault,
          gradient: LinearGradient(
            begin: AlignmentDirectional.centerStart,
            end: AlignmentDirectional.centerEnd,
            colors: [colorScheme.textPrimary, colorScheme.textTertiary],
          ),
        ),
        SizedBox(width: context.streamSpacing.xxs),
        Icon(context.streamIcons.chevronLeft, color: colorScheme.textTertiary, size: 20),
      ],
    );

    return ValueListenableBuilder(
      valueListenable: audioRecorderController,
      builder: (context, state, child) {
        final textDirection = Directionality.of(context);
        final dragOffset = switch (state) {
          RecordStateRecordingHold() => state.dragOffset.directional(textDirection),
          _ => Offset.zero,
        };

        final slid = (-dragOffset.dx).clamp(0.0, kSlideToCancelDistance);
        final offset = Offset(-slid, 0).directional(textDirection);
        final fading = Opacity(opacity: 1 - slid / kSlideToCancelDistance, child: child);

        if (inputScope != null) {
          return Center(
            child: CompositedTransformFollower(
              link: inputScope.link,
              targetAnchor: Alignment.center,
              followerAnchor: Alignment.center,
              offset: offset,
              child: fading,
            ),
          );
        }

        return Center(
          child: Transform.translate(offset: offset, child: fading),
        );
      },
      child: hint,
    );
  }
}

class _GradientText extends StatelessWidget {
  const _GradientText(
    this.text, {
    required this.gradient,
    this.style,
  });

  final String text;
  final TextStyle? style;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    final textDirection = Directionality.of(context);
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
        textDirection: textDirection,
      ),
      child: Text(text, style: style),
    );
  }
}

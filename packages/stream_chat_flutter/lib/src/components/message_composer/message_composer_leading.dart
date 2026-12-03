import 'package:flutter/material.dart';
import '../../../stream_chat_flutter.dart';
import '../../message_input/stream_message_composer.dart' show ComposerWriteAccessX;

/// A widget that shows the leading of the message composer.
/// Uses the factory to show custom components or the default implementation.
/// By default this contains a button to add attachments.
class StreamMessageComposerLeading extends StatelessWidget {
  /// Creates a new instance of [StreamMessageComposerLeading].
  /// [props] contains the properties for the message composer component.
  const StreamMessageComposerLeading({super.key, required this.props});

  /// The properties for the message composer component.
  final MessageComposerComponentProps props;

  @override
  Widget build(BuildContext context) {
    final leadingProps = MessageComposerLeadingProps.from(props);

    return context.chatComponentBuilder<MessageComposerLeadingProps>()?.call(context, leadingProps) ??
        DefaultStreamMessageComposerLeading(props: leadingProps);
  }
}

/// Default implementation of the leading of the message composer.
/// Shows the attachment button when the message composer is not in audio recording flow and no command is selected.
class DefaultStreamMessageComposerLeading extends StatelessWidget {
  /// Creates a new instance of [DefaultStreamMessageComposerLeading].
  /// [props] contains the properties for the message composer component.
  const DefaultStreamMessageComposerLeading({super.key, required this.props});

  /// The properties for the message composer component.
  final MessageComposerComponentProps props;

  @override
  Widget build(BuildContext context) {
    // 45 degrees = 0.125 turns
    const closedRotation = 0.125;
    final showButton =
        props.onAttachmentButtonPressed != null &&
        !props.isAudioRecordingFlowActive &&
        props.controller.value.command == null;

    final a11y = context.translations.accessibility;

    return AnimatedOpacity(
      opacity: showButton ? 1.0 : 0.0,
      duration: showButton ? const Duration(milliseconds: 200) : Duration.zero,
      curve: Curves.easeInQuint,
      child: AnimatedSize(
        duration: const Duration(milliseconds: 200),
        alignment: Alignment.bottomCenter,
        child: Row(
          children: [
            if (showButton) ...[
              MergeSemantics(
                // Hint overrides is only supported on Android, so we use the
                // hint for iOS and macOS and the onTapHint for Android.
                child: Semantics(
                  hint: switch ((Theme.of(context).platform, props.isPickerOpen)) {
                    (.iOS || .macOS, true) => a11y.attachmentPickerCloseHint,
                    (.iOS || .macOS, false) => a11y.attachmentPickerOpenHint,
                    _ => null,
                  },
                  onTapHint: switch (props.isPickerOpen) {
                    true => a11y.attachmentPickerCloseTapHint,
                    false => a11y.attachmentPickerOpenTapHint,
                  },
                  child: StreamButton.icon(
                    icon: AnimatedRotation(
                      turns: props.isPickerOpen ? closedRotation : 0,
                      duration: const Duration(milliseconds: 150),
                      curve: Curves.easeOut,
                      child: Icon(context.streamIcons.plus),
                    ),
                    style: StreamButtonStyle.secondary,
                    type: StreamButtonType.outline,
                    size: StreamButtonSize.large,
                    isFloating: props.isFloating,
                    tooltip: a11y.attachmentPickerTooltip,
                    onPressed: props.controller.isHeldBySlowMode ? null : props.onAttachmentButtonPressed,
                  ),
                ),
              ),
              SizedBox(width: context.streamSpacing.xs),
            ],
          ],
        ),
      ),
    );
  }
}

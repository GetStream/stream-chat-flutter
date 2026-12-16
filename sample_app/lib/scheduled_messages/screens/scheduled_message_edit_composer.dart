import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../scheduled_messages_strings.dart';
import '../scheduled_messages_utils.dart';

/// A composer that edits [scheduledMessage], in the channel of the enclosing
/// [StreamChannel].
///
/// ✓ saves it at its time. With [scheduleAgain], for one whose send failed, it
/// writes a new message with its content instead: ✓ schedules that at a time
/// picked in a sheet, and then deletes [scheduledMessage]. [onClose] is
/// called once the edit is done or canceled.
class ScheduledMessageEditComposer extends StatefulWidget {
  const ScheduledMessageEditComposer({
    super.key,
    required this.scheduledMessage,
    required this.onClose,
    this.scheduleAgain = false,
  });

  /// The scheduled message being edited.
  final ScheduledMessage scheduledMessage;

  /// Whether [scheduledMessage]'s send failed, so its content is scheduled
  /// again as a new message.
  final bool scheduleAgain;

  /// Called once the edit is done or canceled.
  final VoidCallback onClose;

  @override
  State<ScheduledMessageEditComposer> createState() => _ScheduledMessageEditComposerState();
}

class _ScheduledMessageEditComposerState extends State<ScheduledMessageEditComposer> {
  StreamMessageComposerController? _composer;

  StreamMessageComposerController get _controller => _composer!;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _composer ??= widget.scheduleAgain ? _createScheduleAgainComposer() : _createEditComposer();
  }

  // This composer only edits, so it neither restores nor saves the channel's
  // draft.
  StreamMessageComposerController _createController({MessageComposerValue? value}) {
    final config = StreamChatConfiguration.of(context).messageComposer;
    return StreamMessageComposerController(
      channel: StreamChannel.of(context).channel,
      config: config.copyWith(draftsEnabled: false),
      value: value ?? const MessageComposerValue(),
    );
  }

  // A composer holding the failed message's content as a new message, without
  // its id.
  StreamMessageComposerController _createScheduleAgainComposer() {
    final failed = MessageComposerValue.fromMessage(widget.scheduledMessage.message);
    return _createController(value: failed.copyWith(id: null));
  }

  // A composer editing the scheduled message, which ✕ or a save ends.
  StreamMessageComposerController _createEditComposer() {
    final controller = _createController()..editScheduled(widget.scheduledMessage);
    controller.addListener(() {
      if (!controller.isEditingScheduled) widget.onClose();
    });
    return controller;
  }

  // Schedules the new message at a time picked in a sheet, closing the
  // composer first; once it is scheduled, the failed one is deleted.
  Future<void> _scheduleAgain() async {
    final controller = _controller;
    final client = controller.channel.client;
    final messenger = StreamSnackbarMessenger.of(context);
    final texts = scheduleErrorTexts(context, scheduling: true);

    final scheduledAt = await showStreamScheduleMessageSheet(
      context: context,
      channel: controller.channel,
      message: controller.value.toMessage(parentId: controller.parentId),
    );
    if (scheduledAt == null || !mounted) return;

    // A refused one is shown with the composer still open, so it can be fixed.
    if (controller.canSchedule(scheduledAt: scheduledAt)) widget.onClose();
    final result = await controller.scheduleMessage(scheduledAt: scheduledAt);
    switch (result) {
      case SendScheduled() || SendSucceeded():
        break;
      case SendFailed(:final error):
        return showScheduleError(messenger, error, texts);
      case SendBlocked(:final reason):
        final refusal = switch (reason) {
          .commandNotSchedulable => texts.commandRefused,
          .quotedMessageDeleted => texts.quotedMessageDeleted,
          _ => texts.refused,
        };
        messenger.show(StreamSnackbar(message: Text(refusal), variant: .error));
        return;
    }

    try {
      await client.deleteScheduledMessage(widget.scheduledMessage.id);
    } catch (_) {
      const notRemoved = Text(ScheduledMessagesStrings.failedOneNotRemoved);
      messenger.show(StreamSnackbar(message: notRemoved, variant: .error));
    }
  }

  @override
  void dispose() {
    _composer?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final composer = StreamMessageComposer(
      controller: _controller,
      autofocus: true,
      enableScheduling: false,
      // ✓ schedules the new message rather than sending it now.
      onSendPressed: widget.scheduleAgain ? _scheduleAgain : null,
      // Attachments upload on send, which saving doesn't do.
      enableAttachments: false,
    );
    if (!widget.scheduleAgain) return composer;

    // A new message has no edit header to cancel it with, so ✕ is shown above
    // it.
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        StreamButton.icon(
          type: StreamButtonType.ghost,
          tooltip: context.translations.cancelLabel,
          icon: Icon(context.streamIcons.xmark),
          onPressed: widget.onClose,
        ),
        composer,
      ],
    );
  }
}

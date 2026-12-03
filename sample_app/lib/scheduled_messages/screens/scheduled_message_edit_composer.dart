import 'package:flutter/material.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

/// A composer that edits [scheduledMessage], in the channel of the enclosing
/// [StreamChannel].
///
/// ✓ saves it at its time, or schedules a failed one again at a time picked in
/// a sheet. [onClose] is called once the edit is done or canceled.
class ScheduledMessageEditComposer extends StatefulWidget {
  const ScheduledMessageEditComposer({
    super.key,
    required this.scheduledMessage,
    required this.onClose,
  });

  /// The scheduled message being edited.
  final ScheduledMessage scheduledMessage;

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
    if (_composer != null) return;
    // This composer only edits, so it neither restores nor saves the
    // channel's draft.
    final config = StreamChatConfiguration.of(context).composerConfig;
    _composer = StreamMessageComposerController(
      channel: StreamChannel.of(context).channel,
      config: config.copyWith(draftsEnabled: false),
    )..editScheduled(widget.scheduledMessage);
    // ✕ or a save ends the edit.
    _controller.addListener(() {
      if (!_controller.isEditingScheduled) widget.onClose();
    });
  }

  @override
  void dispose() {
    _composer?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamMessageComposer(
      controller: _controller,
      autofocus: true,
      enableScheduling: false,
      // Attachments upload on send, which saving doesn't do.
      enableAttachments: false,
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'demo_support.dart';

/// A fully custom composer built only on [StreamMessageComposerController].
///
/// Drafts, typing events, slow mode, permissions, link previews and sending
/// all come from the controller; this widget only draws them. It has its own
/// autocomplete lists for `@` mentions, `/` commands and `:` emoji.
class CustomComposer extends StatefulWidget {
  /// Creates a composer that writes through [controller].
  const CustomComposer({super.key, required this.controller, this.onSent});

  /// The controller the composer writes through.
  final StreamMessageComposerController controller;

  /// Called once a message from this composer is sent.
  final ValueChanged<Message>? onSent;

  @override
  State<CustomComposer> createState() => _CustomComposerState();
}

class _CustomComposerState extends State<CustomComposer> {
  final _focusNode = FocusNode();

  StreamMessageComposerController get _controller => widget.controller;

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final result = _controller.isEditing ? await _controller.updateMessage() : await _controller.sendMessage();
    if (!mounted) return;
    if (result case SendSucceeded(:final message)) {
      widget.onSent?.call(message);
    } else if (result case SendScheduled()) {
      _snack('Scheduled');
    } else if (result case SendBlocked(:final reason)) {
      _snack('Not sent: $reason');
    } else if (result case SendFailed(:final error)) {
      _snack('Failed to send: $error');
    }
  }

  void _snack(String text) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  // A recording is added as an attachment, then sent.
  Future<void> _sendVoiceRecording() async {
    final result = await _controller.addAttachment(silentVoiceRecording());
    if (!mounted) return;
    if (result.accepted.isEmpty) return _snack('Voice messages are not allowed here');
    await _send();
  }

  Future<void> _addAttachments(int count) async {
    final result = await _controller.addAttachments([for (var i = 0; i < count; i++) sampleImage()]);
    if (!mounted || result.rejected.isEmpty) return;
    final error = result.rejected.first.reason;
    _snack(switch (error) {
      AttachmentLimitExceededError(:final maxCount) => 'Up to $maxCount attachments',
      AttachmentTooLargeError(:final maxSize) => 'Too large, max $maxSize bytes',
      AttachmentBlockedError(:final fileExtension) => '.$fileExtension files are not allowed',
      _ => error.message,
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      // Typing does not rebuild it.
      listenable: Listenable.merge([_controller.content, _controller.capabilities, _controller.cooldown]),
      builder: (context, _) {
        final capabilities = _controller.capabilities.value;
        // Shown in place of the composer; slow mode shows on the send button.
        if (!capabilities.canWrite) return _CannotSendBanner(capabilities: capabilities);
        // An edit does not wait for slow mode.
        final slowMode =
            _controller.isSlowModeActive && (_controller.value.messageBeingEdited?.isBouncedWithError ?? true);

        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _AutocompleteList(
                  controller: _controller,
                  onCommandBlocked: _snack,
                ),
                _ModeBanner(controller: _controller),
                if (_controller.value.linkPreview case final preview?)
                  _LinkPreviewCard(preview: preview, onClose: _controller.dismissLinkPreview),
                if (_controller.value.attachments.isNotEmpty) _AttachmentStrip(controller: _controller),
                if (_controller.parentId != null)
                  CheckboxListTile(
                    key: const Key('also-send-to-channel'),
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Also send to channel'),
                    value: _controller.alsoSendToChannel,
                    onChanged: (checked) => _controller.alsoSendToChannel = checked ?? false,
                  ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    PopupMenuButton<int>(
                      key: const Key('attach-menu'),
                      enabled: capabilities.canUploadFile,
                      icon: const Icon(Icons.add_circle_outline),
                      onSelected: _addAttachments,
                      itemBuilder: (context) => const [
                        PopupMenuItem(value: 1, child: Text('Attach 1 image')),
                        PopupMenuItem(value: 4, child: Text('Attach 4 images')),
                      ],
                    ),
                    Expanded(
                      child: TextField(
                        key: const Key('composer-field'),
                        controller: _controller.textEditingController,
                        focusNode: _focusNode,
                        minLines: 1,
                        maxLines: 5,
                        decoration: InputDecoration(
                          hintText: slowMode ? 'Slow mode' : 'Message',
                          border: const OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),
                    if (capabilities.canUploadFile)
                      GestureDetector(
                        key: const Key('mic'),
                        onLongPressEnd: (_) => _sendVoiceRecording(),
                        child: const Padding(padding: EdgeInsets.all(8), child: Icon(Icons.mic)),
                      ),
                    ListenableBuilder(
                      listenable: _controller,
                      builder: (context, _) => IconButton(
                        key: const Key('send'),
                        onPressed: _controller.canSend ? _send : null,
                        icon: slowMode
                            ? ValueListenableBuilder(
                                valueListenable: _controller.cooldown,
                                builder: (context, cooldown, _) => Text(
                                  'Slow mode: wait ${cooldown.inSeconds}s',
                                  style: const TextStyle(fontSize: 10),
                                ),
                              )
                            : Icon(_controller.isEditing ? Icons.check : Icons.send),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ModeBanner extends StatelessWidget {
  const _ModeBanner({required this.controller});

  final StreamMessageComposerController controller;

  @override
  Widget build(BuildContext context) {
    final value = controller.value;
    final String title;
    final String body;
    final VoidCallback onClose;
    if (value.messageBeingEdited case final edited?) {
      (title, body, onClose) = ('Editing', edited.text ?? '', controller.cancelEdit);
    } else if (value.command case final command?) {
      (title, body, onClose) = ('/${command.name}', command.description, controller.clearCommand);
    } else if (value.quotedMessage case final quoted?) {
      (title, body, onClose) = ('Replying to ${quoted.user?.name ?? ''}', quoted.text ?? '', controller.clearQuote);
    } else {
      return const SizedBox.shrink();
    }

    return Card(
      child: ListTile(
        dense: true,
        title: Text(title, key: const Key('mode-title')),
        subtitle: Text(body, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: IconButton(
          key: const Key('cancel-mode'),
          icon: const Icon(Icons.close),
          onPressed: onClose,
        ),
      ),
    );
  }
}

class _LinkPreviewCard extends StatelessWidget {
  const _LinkPreviewCard({required this.preview, required this.onClose});

  final Attachment preview;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Card(
      key: const Key('link-preview'),
      child: ListTile(
        dense: true,
        leading: const Icon(Icons.link),
        title: Text(preview.title ?? preview.titleLink ?? '', maxLines: 1),
        subtitle: Text(preview.text ?? '', maxLines: 2),
        trailing: IconButton(key: const Key('dismiss-preview'), icon: const Icon(Icons.close), onPressed: onClose),
      ),
    );
  }
}

class _AttachmentStrip extends StatelessWidget {
  const _AttachmentStrip({required this.controller});

  final StreamMessageComposerController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          for (final attachment in controller.value.attachments)
            Padding(
              padding: const EdgeInsets.only(right: 4),
              child: InputChip(
                label: Text(attachment.type == AttachmentType.voiceRecording ? 'voice' : 'image'),
                onDeleted: () => controller.removeAttachment(attachment.id),
              ),
            ),
        ],
      ),
    );
  }
}

class _CannotSendBanner extends StatelessWidget {
  const _CannotSendBanner({required this.capabilities});

  final MessageComposerCapabilities capabilities;

  @override
  Widget build(BuildContext context) {
    final String text;
    if (capabilities.isFrozen) {
      text = 'This channel is frozen';
    } else if (capabilities.isBanned) {
      text = 'You are banned from this channel';
    } else {
      text = "You can't send messages here";
    }
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(text, textAlign: TextAlign.center),
      ),
    );
  }
}

class _AutocompleteList extends StatelessWidget {
  const _AutocompleteList({required this.controller, required this.onCommandBlocked});

  final StreamMessageComposerController controller;
  final ValueChanged<String> onCommandBlocked;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: controller.suggestions,
      builder: (context, value, _) => _OptionList(
        children: [
          if (value?.isLoading ?? false) const LinearProgressIndicator(),
          if (value?.error != null)
            ListTile(
              title: const Text('Could not load suggestions'),
              trailing: TextButton(
                onPressed: controller.refreshSuggestions,
                child: const Text('Retry'),
              ),
            ),
          for (final option in value?.options ?? const <Object>[])
            ?_tile(option, () => controller.selectSuggestion(option)),
        ],
      ),
    );
  }

  Widget? _tile(Object option, VoidCallback select) {
    return switch (option) {
      final StreamMention mention => ListTile(
        dense: true,
        leading: Icon(mention is StreamUserMention ? Icons.person : Icons.campaign),
        title: Text('@${mention.display}'),
        onTap: select,
      ),
      StreamCommandOption(:final command, :final blockedReason) => ListTile(
        dense: true,
        leading: const Icon(Icons.bolt),
        title: Text('/${command.name}'),
        subtitle: Text(command.description),
        onTap: switch (blockedReason) {
          final reason? => () => onCommandBlocked('Command not available: $reason'),
          null => select,
        },
      ),
      EmojiOption(:final name, :final emoji) => ListTile(
        dense: true,
        title: Text('$emoji  :$name:'),
        onTap: select,
      ),
      _ => null,
    };
  }
}

class _OptionList extends StatelessWidget {
  const _OptionList({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return const SizedBox.shrink();
    return Card(
      key: const Key('autocomplete-options'),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 200),
        child: ListView(shrinkWrap: true, padding: EdgeInsets.zero, children: children),
      ),
    );
  }
}

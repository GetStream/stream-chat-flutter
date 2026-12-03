import 'package:flutter/material.dart';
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

  /// Called after a message from this composer reaches the channel.
  ///
  /// It is sent, or left there marked failed for the user to retry.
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
    final result = await _controller.sendMessage();
    if (!mounted) return;
    switch (result) {
      case SendSucceeded(:final message):
        widget.onSent?.call(message);
      case SendScheduled():
        _snack('Scheduled');
      case SendBlocked(:final reason):
        _snack('Not sent: $reason');
      case SendCanceled():
        _snack('Canceled');
      case SendFailed(:final error):
        _snack('Not sent: $error');
      // The message is in the channel, marked failed, so the user goes on to
      // the channel as if it had been sent, and retries it from there.
      case SendFailedButQueued(:final message, :final willRetry):
        _snack(willRetry ? 'Sending when back online' : 'Failed to send; retry from the message');
        widget.onSent?.call(message);
    }
  }

  void _snack(String text) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  // The composer knows nothing about recording: whatever recorder the app
  // uses hands over its recording as an attachment, which is then sent.
  Future<void> _sendVoiceRecording() async {
    final result = await _controller.addAttachment(silentVoiceRecording());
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
      // Typing does not rebuild it; the text field follows the text itself.
      listenable: Listenable.merge([_controller.content, _controller.capabilities, _controller.cooldown]),
      builder: (context, _) {
        composerBuilds.value += 1;
        final capabilities = _controller.capabilities.value;
        // Shown in place of the composer, as nothing written could be sent.
        // Slow mode passes on its own, so it is shown on the send button.
        if (!capabilities.canWrite) return _CannotSendBanner(capabilities: capabilities);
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
                  triggers: _triggers,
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
                        // An edit does not wait for slow mode, so it keeps its
                        // button. Only the countdown rebuilds every second.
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

// Where a suggestion starts: the text it is typed after, at the start of the
// message or after a space, and the source of its options.
class _Trigger {
  const _Trigger(this.prefix, this.source, {this.onlyAtStart = false, this.minQueryLength = 0});

  final String prefix;
  final StreamMessageComposerAutocompleteSource source;
  final bool onlyAtStart;
  final int minQueryLength;
}

// What the example suggests while typing: mentions, commands and emoji.
const _triggers = [
  _Trigger('@', StreamMentionAutocompleteSource()),
  _Trigger('/', StreamCommandAutocompleteSource(), onlyAtStart: true),
  _Trigger(':', EmojiAutocompleteSource(), minQueryLength: 2),
];

// The source whose trigger was typed at the cursor, what was typed after it,
// and where.
typedef _Active = (StreamMessageComposerAutocompleteSource source, String query, TextRange range);

// What was typed after [trigger] up to the cursor, following the trigger's
// rules: no spaces in the query, and the trigger at the start of the message
// or after a space.
(String, TextRange)? _typedAfter(_Trigger trigger, TextEditingValue value) {
  final cursor = value.selection.baseOffset;
  if (cursor < 0 || cursor > value.text.length) return null;
  final before = value.text.substring(0, cursor);
  final at = before.lastIndexOf(trigger.prefix);
  if (at == -1 || (trigger.onlyAtStart && at != 0)) return null;
  if (at > 0 && before[at - 1].trim().isNotEmpty) return null;
  final start = at + trigger.prefix.length;
  final query = before.substring(start);
  if (query.contains(RegExp(r'\s')) || query.length < trigger.minQueryLength) return null;
  return (query, TextRange(start: start, end: cursor));
}

class _AutocompleteList extends StatefulWidget {
  const _AutocompleteList({required this.controller, required this.triggers, required this.onCommandBlocked});

  final StreamMessageComposerController controller;
  final List<_Trigger> triggers;
  final ValueChanged<String> onCommandBlocked;

  @override
  State<_AutocompleteList> createState() => _AutocompleteListState();
}

class _AutocompleteListState extends State<_AutocompleteList> {
  _Active? _active;
  Future<List<StreamMessageComposerAutocompleteOption>>? _results;

  StreamMessageComposerController get _controller => widget.controller;

  _Active? _activeFor(TextEditingValue value) {
    for (final trigger in widget.triggers) {
      if (_typedAfter(trigger, value) case (final query, final range)) return (trigger.source, query, range);
    }
    return null;
  }

  // The composer does not rebuild while typing, so the options follow the
  // text and the cursor themselves.
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _controller.textEditingController,
      builder: (context, value, _) => _buildFor(value),
    );
  }

  Widget _buildFor(TextEditingValue value) {
    final active = _activeFor(value);
    if (active == null) return const SizedBox.shrink();
    final (source, query, range) = active;
    if (active != _active) {
      _active = active;
      _results = source.search(
        StreamMessageComposerAutocompleteQuery(text: query, channel: _controller.channel, value: _controller.value),
      );
    }

    return FutureBuilder(
      future: _results,
      builder: (context, snapshot) => _OptionList(
        children: [
          for (final option in snapshot.data ?? const <StreamMessageComposerAutocompleteOption>[])
            ?_tile(option, () => _pick(option, range)),
        ],
      ),
    );
  }

  // Writes the option picked in place of what was typed, and records it on
  // the composer.
  void _pick(StreamMessageComposerAutocompleteOption option, TextRange range) {
    switch (option) {
      case MentionOption(:final mention):
        _replace(range, mention.display);
        _controller.addMention(mention);
      case CommandOption(:final command):
        _controller.setCommand(command);
      case EmojiOption(:final emoji):
        // Drops the `:` the name was typed after.
        _replace(TextRange(start: range.start - 1, end: range.end), emoji);
    }
  }

  // Writes [replacement] and a space in place of [range], with the cursor
  // after them.
  void _replace(TextRange range, String replacement) {
    final field = _controller.textEditingController;
    final inserted = '$replacement ';
    field.value = TextEditingValue(
      text: field.text.replaceRange(range.start, range.end, inserted),
      selection: TextSelection.collapsed(offset: range.start + inserted.length),
    );
  }

  Widget? _tile(StreamMessageComposerAutocompleteOption option, VoidCallback select) {
    return switch (option) {
      MentionOption(:final mention) => ListTile(
        dense: true,
        leading: Icon(mention is StreamUserMention ? Icons.person : Icons.campaign),
        title: Text('@${mention.display}'),
        onTap: select,
      ),
      CommandOption(:final command, :final blockedReason) => ListTile(
        dense: true,
        leading: const Icon(Icons.bolt),
        title: Text('/${command.name}'),
        subtitle: Text(command.description),
        onTap: switch (blockedReason) {
          final reason? => () => widget.onCommandBlocked('Command not available: $reason'),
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

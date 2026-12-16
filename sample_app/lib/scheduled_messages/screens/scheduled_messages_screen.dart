import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../scheduled_messages_strings.dart';
import '../scheduled_messages_utils.dart';
import 'scheduled_message_edit_composer.dart';

/// A pushed screen listing the current user's scheduled messages.
///
/// It lists the messages in the channel [cid], the replies in the thread of
/// [parentId], or those in every channel when both are null.
class ScheduledMessagesScreen extends StatelessWidget {
  const ScheduledMessagesScreen({super.key, this.cid, this.parentId});

  /// The channel whose scheduled messages are listed.
  final String? cid;

  /// The ID of the message whose thread's scheduled replies are listed.
  ///
  /// When set, [cid] is ignored.
  final String? parentId;

  @override
  Widget build(BuildContext context) {
    return StreamScaffold(
      backgroundColor: context.streamColorScheme.backgroundApp,
      appBar: StreamAppBar(title: const Text(ScheduledMessagesStrings.title)),
      body: ScheduledMessagesPage(cid: cid, parentId: parentId),
    );
  }
}

/// The current user's scheduled messages, with the actions on each.
///
/// It lists the messages in the channel [cid], the replies in the thread of
/// [parentId], or those in every channel when both are null.
class ScheduledMessagesPage extends StatefulWidget {
  const ScheduledMessagesPage({super.key, this.cid, this.parentId});

  /// The channel whose scheduled messages are listed.
  final String? cid;

  /// The ID of the message whose thread's scheduled replies are listed.
  ///
  /// When set, [cid] is ignored.
  final String? parentId;

  @override
  State<ScheduledMessagesPage> createState() => _ScheduledMessagesPageState();
}

class _ScheduledMessagesPageState extends State<ScheduledMessagesPage> {
  // The scheduled message being edited in the composer under the list.
  _Edit? _editing;

  void _startEdit(_Edit edit) => setState(() => _editing = edit);

  void _closeEdit() => setState(() => _editing = null);

  @override
  Widget build(BuildContext context) {
    final editing = _editing;

    // Back ends an edit before it leaves the page.
    return PopScope(
      canPop: editing == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _closeEdit();
      },
      child: Column(
        children: [
          Expanded(
            child: RefreshIndicator.adaptive(
              onRefresh: () => _refresh(context),
              child: StreamScheduledMessageListView(
                cid: widget.cid,
                parentId: widget.parentId,
                physics: const AlwaysScrollableScrollPhysics(),
                onScheduledMessageTap: (it) => _openScheduledMessageActions(context, it, _startEdit),
              ),
            ),
          ),
          // Shows the composer's notices above it, also once it has closed.
          StreamSnackbarPopup(
            child: switch (editing) {
              (:final scheduledMessage, :final channel, :final scheduleAgain) => StreamChannel(
                key: ValueKey(scheduledMessage.id),
                channel: channel,
                child: ScheduledMessageEditComposer(
                  scheduledMessage: scheduledMessage,
                  scheduleAgain: scheduleAgain,
                  onClose: _closeEdit,
                ),
              ),
              null => const SizedBox.shrink(),
            },
          ),
        ],
      ),
    );
  }
}

// A scheduled message being edited, in the channel it is sent to, or one
// whose send failed, scheduled again as a new message.
typedef _Edit = ({ScheduledMessage scheduledMessage, Channel channel, bool scheduleAgain});

// Reloads the scheduled messages, showing why when it fails.
Future<void> _refresh(BuildContext context) async {
  final client = StreamChat.of(context).client;
  final messenger = StreamSnackbarMessenger.of(context);
  final texts = scheduleErrorTexts(context);

  try {
    await client.loadScheduledMessages();
  } catch (error) {
    showScheduleError(messenger, error, texts);
  }
}

Future<void> _openScheduledMessageActions(
  BuildContext context,
  ScheduledMessage scheduledMessage,
  ValueSetter<_Edit> startEdit,
) async {
  // A message being sent, or whose change is being saved, has no actions, so
  // its sheet wouldn't open.
  final actions = StreamScheduledMessageActionsBuilder.buildActions(
    context: context,
    scheduledMessage: scheduledMessage,
  );
  if (actions.isEmpty) {
    final isSaving = scheduledMessage.status == .preparingToSchedule;
    final busy = isSaving ? ScheduledMessagesStrings.stillSaving : ScheduledMessagesStrings.stillSending;
    final messenger = StreamSnackbarMessenger.of(context);
    messenger.show(StreamSnackbar(message: Text(busy)));
    return;
  }

  final action = await showStreamScheduledMessageActionsSheet(
    context: context,
    scheduledMessage: scheduledMessage,
  );

  if (action == null || !context.mounted) return;
  return _onScheduledMessageAction(context, action, startEdit);
}

Future<void> _onScheduledMessageAction(
  BuildContext context,
  ScheduledMessageAction action,
  ValueSetter<_Edit> startEdit,
) async {
  return switch (action) {
    EditScheduledMessage() => _edit(context, action.scheduledMessage, startEdit),
    EditAndRescheduleMessage() => _edit(context, action.scheduledMessage, startEdit, scheduleAgain: true),
    RescheduleMessage() => _reschedule(context, action.scheduledMessage),
    SendScheduledMessageNow() => _sendNow(context, action.scheduledMessage),
    CopyScheduledMessageText() => _copyText(context, action.scheduledMessage),
    DeleteScheduledMessage() => _maybeDelete(context, action.scheduledMessage),
    _ => null,
  };
}

// Runs [call], showing the text it resolves to, or why it failed.
Future<void> _run(BuildContext context, Future<String> Function() call) async {
  final messenger = StreamSnackbarMessenger.of(context);
  final texts = scheduleErrorTexts(context);

  try {
    final done = await call();
    messenger.show(StreamSnackbar(message: Text(done), variant: .success));
  } catch (error) {
    showScheduleError(messenger, error, texts);
  }
}

// Starts editing [scheduledMessage] once its channel is loaded, or, when
// [scheduleAgain], writing a new message with its content.
Future<void> _edit(
  BuildContext context,
  ScheduledMessage scheduledMessage,
  ValueSetter<_Edit> startEdit, {
  bool scheduleAgain = false,
}) async {
  final client = StreamChat.of(context).client;
  final messenger = StreamSnackbarMessenger.of(context);
  final texts = scheduleErrorTexts(context);

  final channel = await _loadChannel(context, scheduledMessage);
  if (channel == null || !context.mounted) return;

  try {
    final withMentionedUsers = await _withMentionedUsers(client, scheduledMessage);
    if (!context.mounted) return;

    startEdit((scheduledMessage: withMentionedUsers, channel: channel, scheduleAgain: scheduleAgain));
  } catch (error) {
    showScheduleError(messenger, error, texts);
  }
}

// [scheduledMessage] with the names of its mentioned users, which come with
// only their IDs. A mention whose name isn't known is dropped when it is
// saved, even if it is still in the text.
//
// TODO: Remove once scheduled messages come with their mentioned users
// resolved.
Future<ScheduledMessage> _withMentionedUsers(StreamChatClient client, ScheduledMessage scheduledMessage) async {
  final content = scheduledMessage.message;
  final ids = [for (final user in content.mentionedUsers) user.id];
  final missing = [...ids.where((id) => client.state.users[id] == null)];
  if (missing.isNotEmpty) await client.queryUsers(filter: UserFilter.in_(UserFilterField.id, missing));

  final mentionedUsers = [for (final id in ids) client.state.users[id] ?? User(id: id)];
  return scheduledMessage.copyWith(message: content.copyWith(mentionedUsers: mentionedUsers));
}

// The channel [scheduledMessage] is sent to, loaded without watching it when
// it isn't loaded yet. Shows why it couldn't be loaded, and resolves to null.
Future<Channel?> _loadChannel(BuildContext context, ScheduledMessage scheduledMessage) async {
  final client = StreamChat.of(context).client;
  final cid = scheduledMessage.cid;
  if (client.state.channels[cid] case final channel?) return channel;

  final messenger = StreamSnackbarMessenger.of(context);
  final texts = scheduleErrorTexts(context);
  final [type, id] = cid.split(':');
  final channel = client.channel(type, id: id);

  try {
    await channel.query();
  } catch (error) {
    showScheduleError(messenger, error, texts);
    return null;
  }

  // Offline, a query can answer from the cache without loading the channel.
  if (channel.state == null) {
    messenger.show(StreamSnackbar(message: Text(texts.generic), variant: .error));
    return null;
  }

  return channel;
}

Future<void> _reschedule(BuildContext context, ScheduledMessage scheduledMessage) async {
  final client = StreamChat.of(context).client;

  final channel = await _loadChannel(context, scheduledMessage);
  if (channel == null || !context.mounted) return;

  final scheduledAt = await showStreamScheduleTimeSheet(
    context: context,
    channel: channel,
    message: scheduledMessage.message,
    initialScheduledAt: scheduledMessage.scheduledAt,
  );
  if (scheduledAt == null || !context.mounted) return;

  return _run(context, () async {
    await client.rescheduleMessage(scheduledMessage.id, scheduledAt: scheduledAt);
    return ScheduledMessagesStrings.rescheduled;
  });
}

Future<void> _sendNow(BuildContext context, ScheduledMessage scheduledMessage) {
  final client = StreamChat.of(context).client;

  return _run(context, () async {
    await client.sendScheduledMessageNow(scheduledMessage.id);
    return ScheduledMessagesStrings.sendingNow;
  });
}

Future<void> _copyText(BuildContext context, ScheduledMessage scheduledMessage) async {
  final messenger = StreamSnackbarMessenger.of(context);

  await Clipboard.setData(ClipboardData(text: scheduledMessage.message.text ?? ''));
  messenger.show(StreamSnackbar(message: const Text(ScheduledMessagesStrings.copied), variant: .success));
}

Future<void> _maybeDelete(BuildContext context, ScheduledMessage scheduledMessage) async {
  final client = StreamChat.of(context).client;
  final translations = context.translations;
  final texts = scheduleErrorTexts(context);
  final messenger = StreamSnackbarMessenger.of(context);

  final channelName = scheduledMessageChannelName(context, scheduledMessage);
  final confirmed = await showStreamDialog<bool>(
    context: context,
    builder: (context) => StreamMessageActionConfirmationModal(
      isDestructiveAction: true,
      title: const Text(ScheduledMessagesStrings.deleteQuestion),
      content: Text(
        ScheduledMessagesStrings.deleteDescription(channelName),
      ),
      cancelActionTitle: Text(translations.cancelLabel),
      confirmActionTitle: Text(translations.deleteLabel),
    ),
  );
  if (confirmed != true) return;

  try {
    await client.deleteScheduledMessage(scheduledMessage.id);
    messenger.show(StreamSnackbar(message: const Text(ScheduledMessagesStrings.deleted), variant: .success));
  } catch (error) {
    // Not found also covers one deleted on another device.
    final notice = switch (error) {
      StreamApiException(scheduledMessageErrorReason: .scheduledMessageAlreadySent) =>
        ScheduledMessagesStrings.alreadySent,
      StreamApiException(isScheduledMessageNotFound: true) => ScheduledMessagesStrings.sentOrDeleted,
      _ => null,
    };

    if (notice != null) {
      messenger.show(StreamSnackbar(message: Text(notice)));
    } else {
      showScheduleError(messenger, error, texts);
    }
  }
}

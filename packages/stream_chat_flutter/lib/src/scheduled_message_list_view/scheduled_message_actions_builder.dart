import 'package:flutter/material.dart';

import '../../stream_chat_flutter.dart';

/// The actions offered on a [ScheduledMessage].
///
/// See also:
///
///  * [showStreamScheduledMessageActionsSheet], which shows these actions in a
///    sheet.
class StreamScheduledMessageActionsBuilder {
  StreamScheduledMessageActionsBuilder._();

  /// Returns the actions [scheduledMessage] allows.
  ///
  /// A scheduled message can be edited, rescheduled, sent now or deleted.
  ///
  /// A failed one can be edited and scheduled again, or deleted. One whose
  /// edit failed can instead be edited or rescheduled again. When its channel
  /// was deleted, its text can only be copied before it is deleted. Editing
  /// and rescheduling are left out when the loaded channel doesn't allow
  /// scheduling.
  ///
  /// A new one still being scheduled can only be deleted. Any other message,
  /// such as one whose change is being saved, has no actions.
  static List<StreamScheduledMessageActionTile> buildActions({
    required BuildContext context,
    required ScheduledMessage scheduledMessage,
  }) {
    final isScheduled = scheduledMessage.status == .scheduled;
    final isFailed = scheduledMessage.status == .failed;
    final isBeingScheduled =
        scheduledMessage.status == .preparingToSchedule && scheduledMessage.remoteCreatedAt == null;

    if (!isScheduled && !isFailed && !isBeingScheduled) return [];

    final icons = context.streamIcons;
    final translations = context.translations;

    // A message whose channel was deleted can't be scheduled again.
    final isChannelDeleted = switch (scheduledMessage.failure) {
      ScheduledMessageSendingFailed(reason: .channelDeleted) => true,
      _ => false,
    };
    // A failed edit is still scheduled as it was, so it can be changed again.
    final isEditFailed = scheduledMessage.failure is ScheduledMessageUpdatingFailed;
    final hasText = scheduledMessage.message.text?.isNotEmpty ?? false;

    // A channel that isn't loaded can't tell, so every action is offered and
    // the request decides.
    final channel = StreamChat.of(context).client.state.channels[scheduledMessage.cid];
    final canSchedule = switch (channel) {
      final channel? when channel.state != null => channel.canScheduleMessage,
      _ => true,
    };

    return [
      if (isScheduled) ...[
        if (canSchedule) ...[
          StreamScheduledMessageActionTile(
            value: EditScheduledMessage(scheduledMessage: scheduledMessage),
            label: Text(translations.editMessageLabel),
            leading: Icon(icons.edit),
          ),
          StreamScheduledMessageActionTile(
            value: RescheduleMessage(scheduledMessage: scheduledMessage),
            label: Text(translations.rescheduleLabel),
            leading: Icon(icons.clock),
          ),
        ],
        StreamScheduledMessageActionTile(
          value: SendScheduledMessageNow(scheduledMessage: scheduledMessage),
          label: Text(translations.sendNowLabel),
          leading: Icon(icons.send),
        ),
      ],
      if (isEditFailed && canSchedule) ...[
        StreamScheduledMessageActionTile(
          value: EditScheduledMessage(scheduledMessage: scheduledMessage),
          label: Text(translations.editMessageLabel),
          leading: Icon(icons.edit),
        ),
        StreamScheduledMessageActionTile(
          value: RescheduleMessage(scheduledMessage: scheduledMessage),
          label: Text(translations.rescheduleLabel),
          leading: Icon(icons.clock),
        ),
      ],
      if (isFailed && !isEditFailed && !isChannelDeleted && canSchedule)
        StreamScheduledMessageActionTile(
          value: EditAndRescheduleMessage(scheduledMessage: scheduledMessage),
          label: Text(translations.editAndRescheduleLabel),
          leading: Icon(icons.edit),
        ),
      if (isFailed && isChannelDeleted && hasText)
        StreamScheduledMessageActionTile(
          value: CopyScheduledMessageText(scheduledMessage: scheduledMessage),
          label: Text(translations.copyMessageLabel),
          leading: Icon(icons.copy),
        ),
      StreamScheduledMessageActionTile.destructive(
        value: DeleteScheduledMessage(scheduledMessage: scheduledMessage),
        label: Text(translations.deleteLabel),
        leading: Icon(icons.delete),
      ),
    ];
  }
}

/// A row of the scheduled message actions sheet.
///
/// When tapped, it closes the sheet with its [value], then calls [onTap]. An
/// app adds its own action with an [onTap] and no [value]:
///
/// ```dart
/// StreamScheduledMessageActionTile(
///   label: const Text('Share'),
///   leading: const Icon(Icons.share),
///   onTap: () => share(scheduledMessage),
/// )
/// ```
///
/// See also:
///
///  * [StreamScheduledMessageActionsBuilder], which builds these rows.
class StreamScheduledMessageActionTile extends StatelessWidget {
  /// Creates a scheduled message action row.
  const StreamScheduledMessageActionTile({
    super.key,
    this.value,
    required this.label,
    this.leading,
    this.onTap,
  }) : isDestructive = false;

  /// Creates a scheduled message action row painted with the error color.
  const StreamScheduledMessageActionTile.destructive({
    super.key,
    this.value,
    required this.label,
    this.leading,
    this.onTap,
  }) : isDestructive = true;

  /// The action the sheet resolves to when this row is tapped, or null to
  /// resolve to null.
  final ScheduledMessageAction? value;

  /// The label of the action.
  final Widget label;

  /// The icon before the [label].
  final Widget? leading;

  /// Called when this row is tapped, after the sheet closes.
  final VoidCallback? onTap;

  /// Whether the action destroys something, such as deleting the message.
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.streamColorScheme;

    return StreamListTileTheme(
      data: StreamListTileThemeData(
        iconColor: isDestructive ? .all(colorScheme.accentError) : null,
        titleColor: isDestructive ? .all(colorScheme.accentError) : null,
      ),
      child: StreamListTile(
        leading: leading,
        title: label,
        onTap: () {
          // Closed first, so onTap can push a route of its own.
          Navigator.of(context).pop(value);
          onTap?.call();
        },
      ),
    );
  }
}

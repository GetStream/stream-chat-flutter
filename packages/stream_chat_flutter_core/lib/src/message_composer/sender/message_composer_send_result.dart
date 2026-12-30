/// @docImport '../stream_message_composer_config.dart';
/// @docImport '../stream_message_composer_controller.dart';
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_chat/stream_chat.dart';

part 'message_composer_send_result.freezed.dart';

/// The reason a message can't be sent.
///
/// A [MessageComposerValidator] can return a reason of its own. The message
/// composer shows that reason to the user as written, so consider wording it
/// as a sentence in their language:
///
/// ```dart
/// const SendBlockedReason('Use 500 characters or fewer');
/// ```
///
/// See also:
///
///  * [SendBlocked], which reports it after a send.
///  * [StreamMessageComposerController.sendBlockedReason] and
///    [StreamMessageComposerController.scheduleBlockedReason], which report
///    it before a send.
extension type const SendBlockedReason(String _) implements String {
  /// The message has no text, attachments or location.
  static const empty = SendBlockedReason('empty');

  /// The message breaks a rule.
  ///
  /// A live location that ends within a minute of when it is sent breaks a
  /// rule, and a validator can return it for a rule of its own.
  static const invalid = SendBlockedReason('invalid');

  /// The message contains a link, and the channel doesn't allow links.
  static const linksNotAllowed = SendBlockedReason('linksNotAllowed');

  /// The message has files to upload, and the channel doesn't allow uploads.
  static const filesNotAllowed = SendBlockedReason('filesNotAllowed');

  /// The message has a command that can't be used right now.
  ///
  /// A moderation command can't be used while quoting.
  static const commandNotAllowed = SendBlockedReason('commandNotAllowed');

  /// The message is a command, which can't be scheduled.
  static const commandNotSchedulable = SendBlockedReason('commandNotSchedulable');

  /// The channel is frozen, so nobody can send messages to it.
  static const frozen = SendBlockedReason('frozen');

  /// The current user is banned from the channel.
  static const banned = SendBlockedReason('banned');

  /// The current user isn't allowed to send this message.
  ///
  /// A thread reply needs the right to reply, a poll needs the right to send
  /// polls, and scheduling needs the right to schedule.
  static const noPermission = SendBlockedReason('noPermission');

  /// The message isn't supported here.
  ///
  /// The channel or thread doesn't support its content, or the send doesn't
  /// match what the composer is doing (such as sending a new message while a
  /// message is being edited).
  static const unavailable = SendBlockedReason('unavailable');

  /// The message to schedule quotes a message that was deleted.
  static const quotedMessageDeleted = SendBlockedReason('quotedMessageDeleted');

  /// Slow mode is on and the current user sent a message too recently.
  ///
  /// [StreamMessageComposerController.cooldown] holds the time left.
  static const slowModeActive = SendBlockedReason('slowModeActive');
}

/// A send that was blocked before it was sent.
///
/// Its [reason] says why.
final class SendBlockedError implements Exception {
  /// Creates an error for a send blocked because of [reason].
  const SendBlockedError(this.reason);

  /// Why the send was blocked.
  final SendBlockedReason reason;

  @override
  String toString() => 'SendBlockedError: $reason';
}

/// The outcome of a send.
///
/// See also:
///
///  * [StreamMessageComposerController.sendMessage], which returns it, as
///    do the controller's other sends.
///  * [SendBlockedReason], which says why a send was blocked.
abstract final class MessageComposerSendResult {
  /// Creates an outcome of a send.
  const MessageComposerSendResult();
}

/// The message was sent as [message].
@freezed
final class SendSucceeded extends MessageComposerSendResult with _$SendSucceeded {
  /// Creates the outcome of a send of [message].
  const SendSucceeded(this.message);

  /// The message as sent.
  final Message message;
}

/// The message was scheduled as [scheduledMessage], or its edit was saved.
///
/// It isn't in the channel until it is sent at its scheduled time.
@freezed
final class SendScheduled extends MessageComposerSendResult with _$SendScheduled {
  /// Creates the outcome of scheduling [scheduledMessage].
  const SendScheduled(this.scheduledMessage);

  /// The scheduled message as saved.
  final ScheduledMessage scheduledMessage;
}

/// The message wasn't sent, because of [reason].
///
/// The composer keeps its content.
@freezed
final class SendBlocked extends MessageComposerSendResult with _$SendBlocked {
  /// Creates the outcome of a send blocked because of [reason].
  const SendBlocked(this.reason);

  /// The reason the send was blocked.
  final SendBlockedReason reason;
}

/// The send failed with [error].
///
/// A message that reached the channel stays there, marked as failed, and the
/// client can send it again, as with any failed send.
@freezed
final class SendFailed extends MessageComposerSendResult with _$SendFailed {
  /// Creates the outcome of a send that failed with [error].
  const SendFailed(this.error, [this.stackTrace]);

  /// Why the send failed.
  final StreamException error;

  /// Where [error] was thrown.
  final StackTrace? stackTrace;
}

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_chat/stream_chat.dart';

import 'stream_message_composer_controller.dart';
import 'stream_message_composer_interceptor.dart';

part 'message_composer_send_result.freezed.dart';

/// Why a message cannot be sent.
///
/// More reasons may be added, so a `switch` over one needs a default case.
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
  /// The [StreamMessageComposerConfig.validator] threw, its poll broke
  /// [StreamMessageComposerConfig.pollConfig], or its live location ends within
  /// a minute of when it is sent.
  ///
  /// A validator may also return it for a rule with no reason of its own.
  static const invalid = SendBlockedReason('invalid');

  /// The message contains a link, and the channel does not allow links.
  static const linksNotAllowed = SendBlockedReason('linksNotAllowed');

  /// The message has files to upload, and the channel does not allow uploads.
  static const filesNotAllowed = SendBlockedReason('filesNotAllowed');

  /// The message runs a command, and a command cannot be scheduled.
  static const commandNotAllowed = SendBlockedReason('commandNotAllowed');

  /// The channel is frozen, so nobody can write in it.
  static const frozen = SendBlockedReason('frozen');

  /// The current user is banned from the channel.
  static const banned = SendBlockedReason('banned');

  /// The current user may not send or schedule this message.
  ///
  /// Sending to a thread needs the right to reply, an edit the right to
  /// update the message, a poll the right to send polls, and scheduling the
  /// right to schedule messages.
  static const noPermission = SendBlockedReason('noPermission');

  /// The message is not supported here.
  ///
  /// Polls and locations need the channel's config to turn them on. A poll
  /// cannot be sent to a thread or as an edit, and an edit of a sent message
  /// cannot be scheduled.
  static const unavailable = SendBlockedReason('unavailable');

  /// The message being edited was deleted, so there is nothing to save.
  ///
  /// Only [SendBlocked] reports it. The composer puts back what was being
  /// written before the edit.
  static const editedMessageDeleted = SendBlockedReason('editedMessageDeleted');

  /// The scheduled message being edited has to be scheduled again.
  ///
  /// Its send failed, so only
  /// [StreamMessageComposerController.scheduleMessage] saves it, at the time
  /// it is given. Only [SendBlocked] reports it.
  static const rescheduleRequired = SendBlockedReason('rescheduleRequired');

  /// The message to schedule quotes a message that was deleted.
  ///
  /// A failed scheduled message that is scheduled again drops the quote
  /// instead.
  static const quotedMessageDeleted = SendBlockedReason('quotedMessageDeleted');

  /// Slow mode is on and the current user sent a message too recently.
  ///
  /// [StreamMessageComposerController.cooldown] says how long is left.
  static const slowModeActive = SendBlockedReason('slowModeActive');
}

/// The outcome of a send.
///
/// More outcomes may be added, so a `switch` over one needs a default case.
///
/// See also:
///
///  * [StreamMessageComposerController.sendMessage] and
///    [StreamMessageComposerController.scheduleMessage], which return it.
///  * [SendBlockedReason], which says why a send was blocked.
@freezed
sealed class MessageComposerSendResult with _$MessageComposerSendResult {
  /// The [message] was sent, under the id it carries.
  const factory MessageComposerSendResult.succeeded(Message message) = SendSucceeded;

  /// The message was scheduled as [scheduledMessage], or its edit saved.
  ///
  /// It is not in the channel until it is sent at its time.
  const factory MessageComposerSendResult.scheduled(
    ScheduledMessage scheduledMessage,
  ) = SendScheduled;

  /// The message was not sent, because of [reason].
  ///
  /// The composer keeps its content, except for
  /// [SendBlockedReason.editedMessageDeleted], which puts back what was
  /// written before the edit.
  const factory MessageComposerSendResult.blocked(SendBlockedReason reason) = SendBlocked;

  /// An interceptor canceled the send.
  ///
  /// Its [StreamMessageComposerInterceptor.onSend] returned `null`, and
  /// the composer keeps its content.
  const factory MessageComposerSendResult.canceled() = SendCanceled;

  /// Nothing reached the channel.
  ///
  /// The composer kept its content. The [error] is what was thrown, such as
  /// when the channel could not be created, an interceptor's
  /// [StreamMessageComposerInterceptor.onSend] threw or a poll could not
  /// be created, and [stackTrace] is where.
  const factory MessageComposerSendResult.failed(
    Object error,
    StackTrace stackTrace,
  ) = SendFailed;

  /// The [message] failed, and is kept to be sent again.
  ///
  /// The interceptors let it through, so the composer was cleared, or put
  /// back what was written before an edit. The client sends it again by
  /// itself when the [error] may pass, such as no connection or a rate limit,
  /// as [willRetry] says; otherwise the user retries it from the message list.
  ///
  /// A new message being scheduled is never sent again by itself: it is listed
  /// as failed among the scheduled messages.
  const factory MessageComposerSendResult.failedButQueued(
    Message message,
    Object error,
    StackTrace stackTrace, {
    required bool willRetry,
  }) = SendFailedButQueued;
}

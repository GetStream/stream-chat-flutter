import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_chat/stream_chat.dart';

import 'message_composer_send_result.dart';
import 'stream_message_composer_config.dart';

part 'stream_message_composer_interceptor.freezed.dart';

/// Changes what a composer sends, saves and fills itself with.
///
/// None of the methods sends or saves anything itself: the composer makes
/// each request with what they return. Each returns its message unchanged
/// unless overridden, so an interceptor overrides only what it needs.
///
/// A composer runs its [StreamMessageComposerConfig.interceptors] in list
/// order for a message leaving it, and in reverse order for one entering it,
/// so a round trip unwinds: with `[compress, encrypt]`, a draft is compressed
/// then encrypted when saved, and decrypted then decompressed when restored.
///
/// An app that encrypts messages also turns off or filters link previews,
/// since a link is sent to the server to load its preview, and encrypts
/// attachment files in [onSend] or with the client's file uploader.
///
/// ```dart
/// final class EncryptingInterceptor extends StreamMessageComposerInterceptor {
///   const EncryptingInterceptor(this.keys);
///
///   final KeyStore keys;
///
///   @override
///   Future<Message> onSend(MessageComposerSendDetails details) {
///     return keys.encrypt(details.channel, details.message);
///   }
///
///   @override
///   Future<Message> onSaveDraft(MessageComposerDraftDetails details) {
///     return keys.encrypt(details.channel, details.message);
///   }
///
///   @override
///   Future<Message> onRestoreDraft(MessageComposerDraftDetails details) {
///     return keys.decrypt(details.channel, details.message);
///   }
///
///   @override
///   Future<Message> onStartEdit(MessageComposerEditDetails details) {
///     return keys.decrypt(details.channel, details.message);
///   }
/// }
/// ```
///
/// See also:
///
///  * [StreamMessageComposerConfig.interceptors], which takes them.
///  * [MessageComposerSendKind], which says what a send is of.
abstract base class StreamMessageComposerInterceptor {
  /// Creates an interceptor.
  const StreamMessageComposerInterceptor();

  /// Called before the composer sends a message, with the message to send.
  ///
  /// Returns the message the composer then sends, or `null` to cancel the
  /// send. Either a `null` or a throw skips the interceptors after this one
  /// and keeps the composer's content; a throw fails the send. The send waits
  /// for this to complete, so it must not hang.
  ///
  /// Called for new messages, edits, polls, scheduled messages and edits of
  /// scheduled messages; see [MessageComposerSendDetails.kind].
  FutureOr<Message?> onSend(MessageComposerSendDetails details) {
    return details.message;
  }

  /// Called once a send ends, with how it ended.
  ///
  /// The [MessageComposerSendResultDetails.result] says whether the message
  /// was sent, scheduled, queued to retry, blocked, canceled or failed. Every
  /// interceptor is told, in list order, even when the send was blocked
  /// before [onSend] ran. The send does not wait for it; what it throws is
  /// reported and ignored.
  FutureOr<void> onSendResult(MessageComposerSendResultDetails details) {}

  /// Called before the composer saves the draft, with the draft to save.
  ///
  /// Returns the draft the composer then saves, or `null` to skip saving it.
  /// Either a `null` or a throw skips the interceptors after this one; a throw
  /// fails the save.
  FutureOr<Message?> onSaveDraft(MessageComposerDraftDetails details) {
    return details.message;
  }

  /// Called when a saved draft is restored, with the draft as saved.
  ///
  /// Returns the draft the composer fills itself with, such as one with its
  /// text decrypted. If it throws, the composer stays empty.
  FutureOr<Message> onRestoreDraft(MessageComposerDraftDetails details) {
    return details.message;
  }

  /// Called when a stored or scheduled message is opened for editing.
  ///
  /// Returns the message the composer fills itself with, such as one with its
  /// text decrypted. Called again when the message being edited is updated,
  /// before the update replaces it. A throw cancels the edit, or, for an
  /// update, keeps the message as it was.
  FutureOr<Message> onStartEdit(MessageComposerEditDetails details) {
    return details.message;
  }
}

/// A message on its way from a composer to [channel].
@freezed
final class MessageComposerSendDetails with _$MessageComposerSendDetails {
  /// Creates the details of a message on its way to [channel].
  const MessageComposerSendDetails({
    required this.channel,
    required this.message,
    required this.kind,
    this.scheduledAt,
  });

  /// The channel the message goes to.
  @override
  final Channel channel;

  /// The message as the composer, or the interceptor before, built it.
  ///
  /// For an edit this is the whole edited message, including the custom
  /// fields it was originally sent with. A thread reply carries the thread's
  /// [Message.parentId].
  @override
  final Message message;

  /// The kind of send, such as a new message, an edit or a poll.
  @override
  final MessageComposerSendKind kind;

  /// When the message is scheduled to be sent.
  ///
  /// It is `null` for a message sent now.
  @override
  final DateTime? scheduledAt;
}

/// How a send from a composer to [channel] ended.
///
/// See also:
///
///  * [MessageComposerSendKind], which says what the send was of.
@freezed
final class MessageComposerSendResultDetails with _$MessageComposerSendResultDetails {
  /// Creates the details of a send to [channel] that ended with [result].
  const MessageComposerSendResultDetails({
    required this.channel,
    required this.kind,
    required this.result,
  });

  /// The channel the message went to.
  @override
  final Channel channel;

  /// The kind of send, such as a new message, an edit or a poll.
  @override
  final MessageComposerSendKind kind;

  /// How the send ended.
  ///
  /// Carries the message as sent when it reached the channel.
  @override
  final MessageComposerSendResult result;
}

/// A draft of [channel], or of a thread in it.
@freezed
final class MessageComposerDraftDetails with _$MessageComposerDraftDetails {
  /// Creates the details of a draft of [channel].
  const MessageComposerDraftDetails({
    required this.channel,
    required this.message,
  });

  /// The channel the draft belongs to.
  @override
  final Channel channel;

  /// The draft's message.
  ///
  /// A thread's draft carries the thread's [Message.parentId].
  @override
  final Message message;
}

/// A stored or scheduled message of [channel] opened for editing.
@freezed
final class MessageComposerEditDetails with _$MessageComposerEditDetails {
  /// Creates the details of a message of [channel] opened for editing.
  const MessageComposerEditDetails({
    required this.channel,
    required this.message,
  });

  /// The channel the message is in.
  @override
  final Channel channel;

  /// The message as it was stored or scheduled.
  @override
  final Message message;
}

/// Runs a composer's interceptors in the order each direction needs.
@internal
extension ComposerInterceptors on List<StreamMessageComposerInterceptor> {
  /// Runs [step] on each interceptor in order.
  ///
  /// Each is fed what the one before returned; `null` stops the chain.
  Future<Message?> leaving(
    Message message,
    FutureOr<Message?> Function(
      StreamMessageComposerInterceptor interceptor,
      Message message,
    )
    step,
  ) async {
    var current = message;
    for (final interceptor in this) {
      final next = await step(interceptor, current);
      if (next == null) return null;
      current = next;
    }
    return current;
  }

  /// Runs [step] on each interceptor in reverse order.
  ///
  /// Each is fed what the one before returned.
  Future<Message> entering(
    Message message,
    FutureOr<Message> Function(
      StreamMessageComposerInterceptor interceptor,
      Message message,
    )
    step,
  ) async {
    var current = message;
    for (final interceptor in reversed) {
      current = await step(interceptor, current);
    }
    return current;
  }
}

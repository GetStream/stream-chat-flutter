import 'dart:async';

import 'package:meta/meta.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show runSafely, runSafelySync;

import 'message_composer_capabilities.dart';
import 'message_composer_cooldown.dart';
import 'message_composer_send_result.dart';
import 'message_composer_send_rules.dart';
import 'message_composer_value.dart';
import 'stream_message_composer_config.dart';
import 'stream_message_composer_interceptor.dart';

/// Checks and sends, schedules and saves a composer's messages to
/// [channel].
///
/// Each send creates the channel if it does not exist yet, runs the
/// interceptors of [config], checks the message again, and only then makes
/// the request. It returns how the send ended, and changes nothing in the
/// composer.
@internal
class ComposerSender {
  /// Creates a sender of messages to [channel], as [config] says.
  ///
  /// It sends to the thread of [parentId] when given, and reports what fails
  /// to [onError].
  ComposerSender(
    this.channel,
    this.capabilities,
    this.cooldown,
    this.config, {
    this.parentId,
    this.onError,
  });

  /// The channel messages are sent to.
  final Channel channel;

  /// What the current user may do in [channel], refreshed once it exists.
  final ComposerCapabilities capabilities;

  /// The wait slow mode puts before the next message.
  final ComposerCooldown cooldown;

  /// The interceptors, validator and poll rules a message goes through.
  final StreamMessageComposerConfig config;

  /// The id of the message whose thread messages are sent to, if any.
  final String? parentId;

  /// Called with what failed and the error.
  final void Function(String, Object, StackTrace?)? onError;

  /// The checks of whether a message can be sent, scheduled or sent as a
  /// poll, which each send runs again just before it goes out.
  late final rules = ComposerSendRules(
    channel,
    capabilities,
    cooldown,
    config,
    parentId: parentId,
    onError: onError,
  );

  /// Sends what [sending] holds, or updates the original for an edit.
  ///
  /// An edit is a [kind] of [MessageComposerSendKind.edit]. It is checked
  /// again with [ComposerSendRules.sendBlockedReason] just before it goes
  /// out.
  Future<MessageComposerSendResult> sendMessage(
    MessageComposerValue sending, {
    required MessageComposerSendKind kind,
  }) {
    final message = sending.toMessage(parentId: parentId);
    final skipEnrichUrl = _skipsEnrichUrl(sending);
    final isEdit = kind == MessageComposerSendKind.edit;
    return _deliver(
      message,
      kind: kind,
      recheck: () => rules.sendBlockedReason(sending),
      deliver: (message) async {
        final ready = _withNamedLocation(message);
        final sent = await runSafely(() async {
          if (isEdit) {
            final response = await channel.updateMessage(ready, skipEnrichUrl: skipEnrichUrl);
            return response.message;
          }
          final response = await channel.sendMessage(ready, skipEnrichUrl: skipEnrichUrl);
          return response.message;
        });
        return _sendResultOf(ready, sent);
      },
    );
  }

  /// Creates [poll] and sends it in a message of its own.
  ///
  /// It is checked again with [ComposerSendRules.pollBlockedReason] just
  /// before it goes out, with [isEditing] as it is then.
  Future<MessageComposerSendResult> sendPoll(
    Poll poll, {
    required bool Function() isEditing,
  }) {
    // No parentId: the rules refuse a poll in a thread.
    return _deliver(
      Message(poll: poll),
      kind: MessageComposerSendKind.poll,
      recheck: () => rules.pollBlockedReason(poll, isEditing: isEditing()),
      deliver: (message) async {
        final withPoll = await _maybeCreatePoll(message);
        if (withPoll case Failure(:final error, :final stackTrace)) {
          return _failed(error, stackTrace);
        }
        final ready = withPoll.getOrThrow();
        // TODO: Drop runSafely once Channel.sendMessage returns a Result.
        final sent = await runSafely(() async {
          final response = await channel.sendMessage(ready);
          return response.message;
        });
        return _sendResultOf(ready, sent);
      },
    );
  }

  /// Schedules what [sending] holds to be sent at [scheduledAt].
  ///
  /// It is checked again with [ComposerSendRules.scheduleBlockedReason] just
  /// before it goes out.
  Future<MessageComposerSendResult> scheduleMessage(
    MessageComposerValue sending, {
    required DateTime scheduledAt,
  }) {
    final message = sending.toMessage(parentId: parentId);
    final skipEnrichUrl = _skipsEnrichUrl(sending);
    return _deliver(
      message,
      kind: MessageComposerSendKind.scheduledMessage,
      scheduledAt: scheduledAt,
      recheck: () => rules.scheduleBlockedReason(sending, sentAt: scheduledAt),
      deliver: (message) => _scheduleNew(
        message,
        scheduledAt: scheduledAt,
        skipEnrichUrl: skipEnrichUrl,
      ),
    );
  }

  /// Saves the edit of a scheduled message that [sending] holds, moved to
  /// [scheduledAt] if given.
  ///
  /// One listed now as failed to move is saved at the time it was being moved
  /// to.
  Future<MessageComposerSendResult> updateScheduledMessage(
    MessageComposerValue sending, {
    DateTime? scheduledAt,
  }) {
    final scheduled = (sending.mode as ScheduledEditingMode).scheduledMessage;
    // A failed move left its new time on the listed message, so saving it
    // retries that time. Any other keeps the time listed for it now.
    final scheduledMessages = channel.client.state.scheduledMessages;
    final listed = scheduledMessages.where((it) => it.id == scheduled.id).firstOrNull;
    final updateAt =
        scheduledAt ??
        switch (listed) {
          final it? when it.failure is ScheduledMessageUpdatingFailed => it.scheduledAt,
          _ => null,
        };
    final sentAt = updateAt ?? scheduled.scheduledAt;
    return _deliver(
      sending.toMessage(parentId: parentId),
      kind: MessageComposerSendKind.scheduledEdit,
      scheduledAt: sentAt,
      recheck: () => rules.scheduleBlockedReason(sending, sentAt: sentAt),
      deliver: (message) => _updateScheduled(scheduled, message, updateAt),
    );
  }

  /// Schedules the edit of a scheduled message that [sending] holds again,
  /// as a new one at [scheduledAt], in place of the one whose send failed.
  ///
  /// The failed one is deleted once the new one is scheduled or sent, and
  /// kept if it fails.
  Future<MessageComposerSendResult> scheduleMessageAgain(
    MessageComposerValue sending, {
    required DateTime scheduledAt,
  }) {
    final failed = (sending.mode as ScheduledEditingMode).scheduledMessage;
    final skipEnrichUrl = _skipsEnrichUrl(sending);
    return _deliver(
      sending.toMessage(parentId: parentId),
      kind: MessageComposerSendKind.scheduledEdit,
      scheduledAt: scheduledAt,
      recheck: () => rules.scheduleBlockedReason(sending, sentAt: scheduledAt),
      deliver: (message) => _scheduleAgain(
        failed,
        message,
        scheduledAt: scheduledAt,
        skipEnrichUrl: skipEnrichUrl,
      ),
    );
  }

  /// Tells each interceptor how a send of [kind] ended, with [result].
  ///
  /// It does not wait for them; what one throws, at once or later, is
  /// reported to [onError].
  void notifySendResult(
    MessageComposerSendKind kind,
    MessageComposerSendResult result,
  ) {
    final details = MessageComposerSendResultDetails(
      channel: channel,
      kind: kind,
      result: result,
    );
    void report(Object error, StackTrace? stackTrace) {
      onError?.call('An interceptor failed after a send', error, stackTrace);
    }

    for (final interceptor in config.interceptors) {
      final told = runSafelySync(() => interceptor.onSendResult(details));
      switch (told) {
        case Success(data: final Future<void> pending):
          pending.catchError(report).ignore();
        case Success():
          break;
        case Failure(:final error, :final stackTrace):
          report(error, stackTrace);
      }
    }
  }

  // A message with a preview, or whose preview was dismissed, asks the
  // server not to add one.
  static bool _skipsEnrichUrl(MessageComposerValue value) {
    return value.linkPreview != null || value.skipLinkPreview;
  }

  // Runs the interceptors on [message] and, unless they stop it or [recheck]
  // blocks it, sends it with [deliver].
  Future<MessageComposerSendResult> _deliver(
    Message message, {
    required MessageComposerSendKind kind,
    required SendBlockedReason? Function() recheck,
    required Future<MessageComposerSendResult> Function(Message message) deliver,
    DateTime? scheduledAt,
  }) async {
    final created = await _maybeInitChannel();
    if (created case Failure(:final error, :final stackTrace)) {
      return _failed(error, stackTrace);
    }
    capabilities.refresh();

    // The interceptors are the app's code, which may throw.
    final hooked = await runSafely(() {
      return config.interceptors.leaving(message, (interceptor, message) {
        final details = MessageComposerSendDetails(
          channel: channel,
          message: message,
          kind: kind,
          scheduledAt: scheduledAt,
        );
        return interceptor.onSend(details);
      });
    });
    if (hooked case Failure(:final error, :final stackTrace)) {
      return _failed(error, stackTrace);
    }
    final accepted = hooked.getOrNull();
    if (accepted == null) return const SendCanceled();
    if (recheck() case final reason?) return SendBlocked(reason);
    return deliver(accepted);
  }

  // Creates the channel, unless it exists already.
  Future<Result<void>> _maybeInitChannel() {
    return runSafely(() async {
      if (channel.state == null) await channel.watch();
    });
  }

  Future<Result<Message>> _maybeCreatePoll(Message message) async {
    final poll = message.poll;
    if (poll == null) return Result.success(message);
    final created = await channel.client.createPoll(poll);
    return created.map(
      (it) => message.copyWith(poll: it.poll, pollId: it.poll.id),
    );
  }

  // The message, channel and sharer are only all known once the channel
  // exists.
  Message _withNamedLocation(Message message) {
    final location = message.sharedLocation;
    if (location == null) return message;
    final named = location.copyWith(
      messageId: message.id,
      channelCid: channel.cid,
      userId: channel.client.state.currentUser?.id,
    );
    return message.copyWith(sharedLocation: named);
  }

  Future<MessageComposerSendResult> _scheduleNew(
    Message message, {
    required DateTime scheduledAt,
    required bool skipEnrichUrl,
  }) async {
    try {
      final response = await channel.scheduleMessage(
        _withNamedLocation(message),
        scheduledAt: scheduledAt,
        skipEnrichUrl: skipEnrichUrl,
      );
      final scheduled = response.scheduledMessage;
      // Its time had passed, so it was sent at once.
      if (scheduled == null) return SendSucceeded(response.message);
      return SendScheduled(scheduled);
    } catch (error, stackTrace) {
      return _scheduleFailed(message, error, stackTrace);
    }
  }

  Future<MessageComposerSendResult> _updateScheduled(
    ScheduledMessage scheduled,
    Message message,
    DateTime? scheduledAt,
  ) async {
    try {
      final response = await channel.client.updateScheduledMessage(
        scheduled.id,
        message,
        scheduledAt: scheduledAt,
      );
      return SendScheduled(response.scheduledMessage);
    } catch (error, stackTrace) {
      // The scheduled message is kept as it was, so the edit comes back to
      // be saved again.
      return _failed(error, stackTrace);
    }
  }

  // Schedules [message] again as a new one, as one whose send failed cannot
  // be changed, then deletes the failed one.
  Future<MessageComposerSendResult> _scheduleAgain(
    ScheduledMessage failed,
    Message message, {
    required DateTime scheduledAt,
    required bool skipEnrichUrl,
  }) async {
    final quoteDeleted = ScheduledMessageRules.quotesDeletedMessage(message, channel);
    final copy = message.copyWith(
      id: const Uuid().v4(),
      quotedMessage: quoteDeleted ? null : message.quotedMessage,
      quotedMessageId: quoteDeleted ? null : message.quotedMessageId,
    );
    final result = await _scheduleNew(
      copy,
      scheduledAt: scheduledAt,
      skipEnrichUrl: skipEnrichUrl,
    );
    // The failed one is kept until the copy is scheduled or sent.
    if (result is SendScheduled || result is SendSucceeded) {
      _deleteFailed(failed);
    }
    return result;
  }

  // Deletes [failed] without waiting; a failure is only reported.
  void _deleteFailed(ScheduledMessage failed) {
    final deleted = runSafely(() => channel.client.deleteScheduledMessage(failed.id));
    deleted.then((result) {
      if (result case Failure(:final error, :final stackTrace)) {
        onError?.call('Failed to delete a failed scheduled message', error, stackTrace);
      }
    }).ignore();
  }

  // How a schedule or a scheduled edit that threw with [error] ended. Only a
  // refusal brings its content back: one listed as failed is retried from the
  // scheduled messages, and one sent or deleted meanwhile is done with.
  MessageComposerSendResult _scheduleFailed(
    Message message,
    Object error,
    StackTrace stackTrace,
  ) {
    final scheduledMessages = channel.client.state.scheduledMessages;
    final isListed = scheduledMessages.any((it) => it.id == message.id);
    if (!isListed && _isRefusal(error)) return _failed(error, stackTrace);
    return _failedButQueued(message, error, stackTrace, willRetry: false);
  }

  // Whether scheduling was refused with [error], so it is not scheduled.
  static bool _isRefusal(Object error) {
    return switch (error) {
      ScheduledMessageRefusedError() || ArgumentError() || StateError() => true,
      StreamApiException(scheduledMessageErrorReason: .scheduledMessageAlreadySent) => false,
      StreamApiException() => !error.isRetriable,
      _ => false,
    };
  }

  // How a send of [message] that reached the channel, or failed to, ended.
  MessageComposerSendResult _sendResultOf(Message message, Result<Message> sent) {
    return switch (sent) {
      Success(:final data) => SendSucceeded(data),
      Failure(:final error, :final stackTrace) => _failedButQueued(message, error, stackTrace),
    };
  }

  SendFailedButQueued _failedButQueued(
    Message message,
    Object error,
    StackTrace? stackTrace, {
    bool? willRetry,
  }) {
    final trace = stackTrace ?? StackTrace.current;
    onError?.call('Failed to send a message', error, trace);
    // The client sends it again by itself when the failure may pass, such as
    // no connection or a rate limit.
    final retries = willRetry ?? (error is StreamChatException && error.isRetriable);
    return SendFailedButQueued(message, error, trace, willRetry: retries);
  }

  SendFailed _failed(Object error, StackTrace? stackTrace) {
    final trace = stackTrace ?? StackTrace.current;
    onError?.call('Failed to send a message', error, trace);
    return SendFailed(error, trace);
  }
}

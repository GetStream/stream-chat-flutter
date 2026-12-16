import 'package:meta/meta.dart';
import 'package:stream_chat/stream_chat.dart';

import '../message_composer_value.dart';
import 'message_composer_send_result.dart';

/// The part of a composer that sends, schedules and saves its messages.
///
/// A new message creates [channel] if it doesn't exist yet. Each send calls
/// the API and returns the outcome, without changing the composer.
@internal
class ComposerSender {
  /// Creates a sender of messages to [channel].
  ///
  /// It sends to the thread of [parentId] when given.
  ComposerSender(this.channel, {this.parentId});

  /// The channel that messages are sent to.
  final Channel channel;

  /// The id of the thread's parent message, or `null` for the channel.
  final String? parentId;

  /// Sends [sending] as a new message.
  Future<MessageComposerSendResult> sendMessage(
    MessageComposerValue sending, {
    bool skipPush = false,
  }) async {
    return _send(() async {
      final response = await channel.sendMessage(
        sending.toMessage(parentId: parentId),
        skipPush: skipPush,
        skipEnrichUrl: _skipsEnrichUrl(sending),
      );

      return SendSucceeded(response.message);
    });
  }

  /// Updates the stored message that [sending] edits with its content.
  Future<MessageComposerSendResult> updateMessage(
    MessageComposerValue sending, {
    bool skipPush = false,
  }) async {
    // A message that was never stored has no target, so its edit is sent as
    // a new message.
    if (sending.editTarget == null) {
      return sendMessage(sending, skipPush: skipPush);
    }

    return _send(() async {
      final response = await channel.updateMessage(
        sending.toMessage(parentId: parentId),
        skipPush: skipPush,
        skipEnrichUrl: _skipsEnrichUrl(sending),
      );

      return SendSucceeded(response.message);
    });
  }

  /// Creates [poll] and sends it in a message of its own.
  Future<MessageComposerSendResult> sendPoll(Poll poll) async {
    final failure = await _createChannelIfNeeded();
    if (failure != null) return failure;

    // No parentId, since the rules block a poll in a thread.
    final result = await channel.sendPoll(poll);
    return result.fold(
      onSuccess: (response) => SendSucceeded(response.message),
      onFailure: (error, stackTrace) {
        var exception = StreamException.tryFrom(error);
        exception ??= StreamClientException(message: 'Failed to send the poll', cause: error);

        return SendFailed(exception, stackTrace);
      },
    );
  }

  /// Schedules [sending] to be sent at [scheduledAt].
  Future<MessageComposerSendResult> scheduleMessage(
    MessageComposerValue sending, {
    required DateTime scheduledAt,
    bool skipPush = false,
  }) async {
    return _send(() async {
      final response = await _refusing(
        () => channel.scheduleMessage(
          sending.toMessage(parentId: parentId),
          scheduledAt: scheduledAt,
          skipPush: skipPush,
          skipEnrichUrl: _skipsEnrichUrl(sending),
        ),
      );

      // Its time had passed, so it was sent right away.
      return switch (response.scheduledMessage) {
        final scheduled? => SendScheduled(scheduled),
        null => SendSucceeded(response.message),
      };
    });
  }

  /// Saves the content of the scheduled message that [sending] edits.
  Future<MessageComposerSendResult> updateScheduledMessage(
    MessageComposerValue sending,
  ) async {
    final target = _scheduledTarget(sending);

    return _send(() async {
      final response = await _refusing(
        () => channel.client.updateScheduledMessage(
          target.id,
          sending.toMessage(parentId: parentId),
        ),
      );

      return SendScheduled(response.scheduledMessage);
    });
  }

  /// Moves the scheduled message that [sending] edits to [scheduledAt].
  Future<MessageComposerSendResult> rescheduleMessage(
    MessageComposerValue sending, {
    required DateTime scheduledAt,
  }) async {
    final target = _scheduledTarget(sending);

    return _send(() async {
      final response = await _refusing(
        () => channel.client.rescheduleMessage(
          target.id,
          scheduledAt: scheduledAt,
        ),
      );

      return SendScheduled(response.scheduledMessage);
    });
  }

  // The scheduled message that [sending] edits; the rules block any other
  // send before it gets here.
  static ScheduledMessage _scheduledTarget(MessageComposerValue sending) {
    return switch (sending.mode) {
      ScheduledEditingMode(:final scheduledMessage) => scheduledMessage,
      final mode => throw ArgumentError.value(
        mode,
        'sending',
        'Not the edit of a scheduled message.',
      ),
    };
  }

  // Whether [sending] skips the automatic link preview, because it already
  // has one or its preview was dismissed.
  static bool _skipsEnrichUrl(MessageComposerValue sending) {
    return sending.linkPreview != null || sending.skipLinkPreview;
  }

  // Runs [request], throwing a refusal the server gives a scheduling reason
  // for as a [ScheduledMessageRefusedError].
  static Future<T> _refusing<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on StreamApiException catch (error, stackTrace) {
      final reason = error.scheduledMessageErrorReason;
      if (reason == null || error.isRetriable) rethrow;
      Error.throwWithStackTrace(ScheduledMessageRefusedError(reason, error.message), stackTrace);
    }
  }

  // Creates the channel if needed, then runs [send]; if either throws, the
  // result is a [SendFailed].
  Future<MessageComposerSendResult> _send(
    Future<MessageComposerSendResult> Function() send,
  ) async {
    final failure = await _createChannelIfNeeded();
    if (failure != null) return failure;

    try {
      return await send();
    } catch (error, stackTrace) {
      var exception = StreamException.tryFrom(error);
      exception ??= StreamClientException(message: 'Failed to send the message', cause: error);

      return SendFailed(exception, stackTrace);
    }
  }

  // Creates the channel if it doesn't exist yet, or returns why it couldn't.
  Future<SendFailed?> _createChannelIfNeeded() async {
    if (channel.state != null) return null;

    try {
      await channel.watch();
      return null;
    } catch (error, stackTrace) {
      var exception = StreamException.tryFrom(error);
      exception ??= StreamClientException(message: 'Failed to create the channel', cause: error);

      return SendFailed(exception, stackTrace);
    }
  }
}

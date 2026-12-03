import 'package:flutter/widgets.dart';

import '../../../stream_chat_flutter.dart';
import '../../localization/translations.dart';

/// Schedules a message at [scheduledAt] with [onSchedule].
///
/// A throw ends as a [SendFailed].
Future<MessageComposerSendResult> runScheduleMessage(
  StreamScheduleMessageCallback onSchedule,
  DateTime scheduledAt,
) async {
  try {
    return await onSchedule(scheduledAt);
  } catch (error, stackTrace) {
    return MessageComposerSendResult.failed(error, stackTrace);
  }
}

/// Why [result] left the message in [channel] unscheduled.
///
/// Returns null when a schedule sheet has nothing to show for it.
String? scheduleResultErrorText(
  BuildContext context,
  Channel channel,
  MessageComposerSendResult result,
) {
  final translations = context.translations;
  return switch (result) {
    SendBlocked(reason: SendBlockedReason.quotedMessageDeleted) => translations.scheduleQuotedMessageDeletedError,
    SendFailed(:final error) => scheduleErrorText(translations, channel, error),
    _ => null,
  };
}

/// Why scheduling failed with [error], in the words of [translations].
String scheduleErrorText(Translations translations, Channel channel, Object error) {
  final (reason, isRefused) = switch (error) {
    ScheduledMessageRefusedError() => (error.reason, true),
    StreamApiException() => (error.scheduledMessageErrorReason, !error.isRetriable),
    _ => (null, false),
  };

  final config = channel.config;
  return switch (reason) {
    .scheduledMessageIsCommand => translations.scheduleCommandRefusedError,
    .scheduledMessageQuoteDeleted => translations.scheduleQuotedMessageDeletedError,
    .scheduledAtTooFar => translations.scheduleTooFarError,
    .scheduledLimitChannel => switch (config?.scheduledMessagesMaxPerChannel) {
      final limit? => translations.scheduleLimitReachedLabel(limit: limit),
      null => translations.scheduleMessageError,
    },
    .scheduledLimitUser => switch (config?.scheduledMessagesMaxPerUser) {
      final limit? => translations.scheduleUserLimitReachedError(limit: limit),
      null => translations.scheduleMessageError,
    },
    .scheduledAtTooSoon => translations.scheduleMessageRefusedError,
    // Any other refusal, on this device or by the server, fails again when
    // retried.
    _ when isRefused => translations.scheduleMessageRefusedError,
    _ => translations.scheduleMessageError,
  };
}

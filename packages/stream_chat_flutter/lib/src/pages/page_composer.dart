import 'package:material_ui/material_ui.dart';
import 'package:meta/meta.dart';

import '../../stream_chat_flutter.dart';
import '../localization/translations.dart';

/// The composer of a [StreamChannelPage] or [StreamThreadPage].
///
/// Where the user can schedule messages, a long press of send schedules the
/// message, unless [StreamChatConfigurationData.scheduledMessagesEnabled] is
/// false.
@internal
class PageComposer extends StatelessWidget {
  /// Creates a page composer around the composer [builder] builds.
  const PageComposer({
    super.key,
    required this.builder,
  });

  /// Builds the composer.
  ///
  /// It is given what a long press of send does, or null when it does
  /// nothing.
  final Widget Function(BuildContext context, StreamMessageComposerCallback? onSendLongPress) builder;

  @override
  Widget build(BuildContext context) {
    final isEnabled = StreamChatConfiguration.of(context).scheduledMessagesEnabled;
    if (!isEnabled) return builder(context, null);

    final channel = StreamChannel.of(context).channel;
    // A channel not watched yet can't tell, so it doesn't schedule until it is.
    if (channel.state == null) return builder(context, null);

    bool canSchedule(List<ChannelCapability> it) => it.contains(ChannelCapability.scheduleMessage);

    return BetterStreamBuilder<bool>(
      stream: channel.ownCapabilitiesStream.map(canSchedule),
      initialData: canSchedule(channel.ownCapabilities),
      builder: (context, canSchedule) => builder(context, canSchedule ? _scheduleOnSendLongPress : null),
    );
  }
}

// Schedules the composer's message for a time picked from the schedule sheet,
// clearing the composer as soon as the time is picked. A refused one is put
// back, unless something was typed meanwhile.
Future<void> _scheduleOnSendLongPress(
  BuildContext context,
  StreamMessageComposerController controller,
) async {
  final message = controller.value;
  final channel = StreamChannel.of(context).channel;
  final messenger = StreamSnackbarMessenger.of(context);
  final translations = context.translations;

  final scheduledAt = await showStreamScheduleMessageSheet(context: context, channel: channel, message: message);
  if (scheduledAt == null || !context.mounted) return;

  // Cleared before it is scheduled, so it can't be sent as well meanwhile.
  controller.reset();
  final cleared = controller.value;

  final error = await _schedule(channel, message, scheduledAt);
  if (error == null) return;

  // One listed as failed is retried from the scheduled messages.
  final listed = channel.client.state.scheduledMessages.where((it) => it.id == message.id).firstOrNull;
  if (listed != null) {
    final attachments = listed.message.attachments;
    if (attachments.any((it) => it.uploadState.isFailed)) {
      final text = translations.scheduledMessageAttachmentUploadFailedText;
      messenger.show(StreamSnackbar(message: Text(text), variant: .error));
    }
    return;
  }

  // One deleted, replaced or sent meanwhile is done with.
  if (!_isRefused(error)) return;

  final text = _scheduleErrorText(translations, channel, error);
  messenger.show(StreamSnackbar(message: Text(text), variant: .error));

  if (context.mounted && controller.value == cleared) controller.message = message;
}

// Schedules [message] on [channel] at [scheduledAt], and returns why it
// failed, or null once it is scheduled. The misuse errors the channel throws,
// such as for a time that isn't in the future, are returned too.
Future<Object?> _schedule(Channel channel, Message message, DateTime scheduledAt) async {
  try {
    final result = await channel.scheduleMessage(message, scheduledAt: scheduledAt);
    return switch (result) {
      Success() => null,
      Failure(:final error) => error,
    };
  } catch (error) {
    return error;
  }
}

// Whether scheduling was refused with [error], so the message isn't scheduled.
bool _isRefused(Object error) {
  return switch (error) {
    ScheduledMessageRefusedError() || ArgumentError() || StateError() => true,
    StreamApiException(scheduledMessageErrorReason: .scheduledMessageAlreadySent) => false,
    StreamApiException() => !error.isRetriable,
    _ => false,
  };
}

// Why scheduling failed with [error], in the words of [translations].
String _scheduleErrorText(Translations translations, Channel channel, Object error) {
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

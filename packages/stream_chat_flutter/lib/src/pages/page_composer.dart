import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../stream_chat_flutter.dart';
import '../localization/translations.dart';

/// The composer of a [StreamChannelPage] or [StreamThreadPage].
///
/// Where the user can schedule messages, a long press of send schedules the
/// message, unless [StreamChatConfigurationData.scheduledMessagesEnabled] is
/// false.
@internal
class PageComposer extends StatefulWidget {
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
  State<PageComposer> createState() => _PageComposerState();
}

class _PageComposerState extends State<PageComposer> {
  Channel? _channel;
  Stream<bool>? _canSchedule;

  @override
  Widget build(BuildContext context) {
    final isEnabled = StreamChatConfiguration.of(context).scheduledMessagesEnabled;
    if (!isEnabled) return widget.builder(context, null);

    final channel = StreamChannel.of(context).channel;
    // A channel not watched yet can't tell, so it doesn't schedule until it is.
    if (channel.state == null) return widget.builder(context, null);

    if (channel != _channel) _canSchedule = null;
    _channel = channel;
    final canSchedule = _canSchedule ??= channel.ownCapabilitiesStream.map(
      (it) => it.contains(ChannelCapability.scheduleMessage),
    );

    return BetterStreamBuilder<bool>(
      stream: canSchedule,
      initialData: channel.canScheduleMessage,
      builder: (context, canSchedule) => widget.builder(context, canSchedule ? _scheduleOnSendLongPress : null),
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

  try {
    await channel.scheduleMessage(message, scheduledAt: scheduledAt);
  } catch (error) {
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
}

// Whether scheduling was refused with [error], so the message isn't scheduled.
bool _isRefused(Object error) {
  return switch (error) {
    ScheduledMessageRefusedError() || ArgumentError() || StateError() => true,
    StreamChatNetworkError(scheduledMessageErrorReason: .scheduledMessageAlreadySent) => false,
    StreamChatNetworkError() => !error.isRetriable,
    _ => false,
  };
}

// Why scheduling failed with [error], in the words of [translations].
String _scheduleErrorText(Translations translations, Channel channel, Object error) {
  final (reason, isRefused) = switch (error) {
    ScheduledMessageRefusedError() => (error.reason, true),
    StreamChatNetworkError() => (error.scheduledMessageErrorReason, !error.isRetriable),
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

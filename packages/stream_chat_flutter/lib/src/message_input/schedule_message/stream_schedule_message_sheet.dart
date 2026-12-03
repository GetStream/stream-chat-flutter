import 'package:flutter/material.dart';

import '../../../stream_chat_flutter.dart';
import 'schedule_message_bounds.dart';
import 'schedule_message_result.dart';
import 'scheduled_message_counts.dart';

/// Signature for scheduling a message at [scheduledAt].
///
/// Returns how the scheduling ended.
typedef StreamScheduleMessageCallback = Future<MessageComposerSendResult> Function(DateTime scheduledAt);

/// Shows a sheet of the times [message] can be scheduled for in [channel].
///
/// The [channel] must be initialized. The sheet offers tomorrow morning and
/// afternoon, the next Monday morning, and a custom time, which opens
/// [showStreamScheduleTimeSheet]. A preset the channel doesn't allow is
/// disabled, and none can be picked once the channel or the user holds its
/// limit.
///
/// When [onSchedule] is given, a picked time is scheduled with it before the
/// sheet closes; a refused or failed schedule keeps the sheet open, showing
/// why.
///
/// Returns the chosen time, or null when the sheet is dismissed.
Future<DateTime?> showStreamScheduleMessageSheet({
  required BuildContext context,
  required Channel channel,
  required Message message,
  StreamScheduleMessageCallback? onSchedule,
}) {
  return showStreamSheet<DateTime>(
    context: context,
    isDismissible: true,
    builder: (_, _) => _ScheduleMessageSheet(
      channel: channel,
      message: message,
      onSchedule: onSchedule,
    ),
  );
}

// A sheet of the times a message can be scheduled for. A preset closes it with
// that time; "Custom time" opens the time sheet on top, and closes this one
// with the time picked there.
class _ScheduleMessageSheet extends StatefulWidget {
  const _ScheduleMessageSheet({
    required this.channel,
    required this.message,
    this.onSchedule,
  });

  final Channel channel;
  final Message message;
  final StreamScheduleMessageCallback? onSchedule;

  @override
  State<_ScheduleMessageSheet> createState() => _ScheduleMessageSheetState();
}

class _ScheduleMessageSheetState extends State<_ScheduleMessageSheet> {
  var _isScheduling = false;
  String? _resultErrorText;

  @override
  Widget build(BuildContext context) {
    final channel = widget.channel;
    final icons = context.streamIcons;
    final spacing = context.streamSpacing;
    final translations = context.translations;

    final config = channel.config;
    final bounds = ScheduleMessageBounds.fromConfig(config);
    final presets = schedulePresets();

    // Messages that failed to schedule don't count toward the channel's or the
    // user's limit.
    final scheduledMessages = channel.client.state.scheduledMessages;
    final counts = ScheduledMessageCounts.of(scheduledMessages, cid: channel.cid!);
    final reachedLimit = switch ((config?.scheduledMessagesMaxPerChannel, config?.scheduledMessagesMaxPerUser)) {
      (final limit?, _) when counts.channelPending >= limit => limit,
      (_, final limit?) when counts.userPending >= limit => limit,
      _ => null,
    };
    final isLimitReached = reachedLimit != null;
    final title = switch (reachedLimit) {
      final limit? => translations.scheduleLimitReachedLabel(limit: limit),
      null => translations.scheduleMessageLabel,
    };

    return SafeArea(
      child: IconTheme.merge(
        data: const IconThemeData(size: 20),
        child: Column(
          mainAxisSize: .min,
          children: [
            StreamSheetHeader(title: Text(title)),
            if (_resultErrorText case final errorText?)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: spacing.md),
                child: StreamInlineNotification(type: .error, title: Text(errorText)),
              ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.xxs),
              child: Column(
                mainAxisSize: .min,
                children: [
                  for (final preset in presets)
                    _ScheduleOptionRow(
                      label: Text(_presetLabel(context, preset)),
                      // Shown, but can't be picked, when the channel doesn't
                      // allow it.
                      enabled: !_isScheduling && !isLimitReached && bounds.contains(preset),
                      onTap: () => _schedule(preset),
                    ),
                  _ScheduleOptionRow(
                    label: Text(translations.customTimeLabel),
                    trailing: Icon(icons.chevronRight),
                    enabled: !_isScheduling && !isLimitReached,
                    onTap: () => _pickCustomTime(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _presetLabel(BuildContext context, DateTime preset) {
    final translations = context.translations;
    final use24HourFormat = MediaQuery.alwaysUse24HourFormatOf(context);

    return preset.isTomorrow
        ? translations.scheduleTomorrowText(scheduledAt: preset, use24HourFormat: use24HourFormat)
        : translations.scheduleWeekdayText(scheduledAt: preset, use24HourFormat: use24HourFormat);
  }

  // Closes the sheet with [scheduledAt], once scheduled with onSchedule if
  // given; a refusal keeps it open, showing why.
  Future<void> _schedule(DateTime scheduledAt) async {
    final onSchedule = widget.onSchedule;
    if (onSchedule == null) return Navigator.of(context).pop(scheduledAt);

    setState(() => _isScheduling = true);
    final result = await runScheduleMessage(onSchedule, scheduledAt);
    if (!mounted) return;

    final errorText = scheduleResultErrorText(context, widget.channel, result);
    if (errorText == null) return Navigator.of(context).pop(scheduledAt);
    setState(() {
      _isScheduling = false;
      _resultErrorText = errorText;
    });
  }

  // The time sheet schedules the custom time itself, so this sheet only
  // closes with it.
  Future<void> _pickCustomTime(BuildContext context) async {
    final navigator = Navigator.of(context);

    final scheduledAt = await showStreamScheduleTimeSheet(
      context: context,
      channel: widget.channel,
      message: widget.message,
      onSchedule: widget.onSchedule,
    );

    if (scheduledAt == null) return;
    navigator.pop(scheduledAt);
  }
}

// A time option of the sheet, led by a clock.
class _ScheduleOptionRow extends StatelessWidget {
  const _ScheduleOptionRow({
    required this.label,
    required this.enabled,
    required this.onTap,
    this.trailing,
  });

  final Widget label;
  final Widget? trailing;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;

    return StreamListTileTheme(
      data: StreamListTileThemeData(
        minTileHeight: 48,
        contentPadding: .symmetric(horizontal: spacing.sm),
      ),
      child: StreamListTile(
        leading: Icon(context.streamIcons.clock),
        title: label,
        trailing: trailing,
        enabled: enabled,
        onTap: onTap,
      ),
    );
  }
}

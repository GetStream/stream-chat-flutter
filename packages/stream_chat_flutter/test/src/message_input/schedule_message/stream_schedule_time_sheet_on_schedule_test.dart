import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import 'schedule_message_harness.dart';

void main() {
  const translations = DefaultTranslations.instance;

  testWidgets("showStreamScheduleTimeSheet doesn't schedule again while onSchedule runs", (tester) async {
    final scheduling = Completer<MessageComposerSendResult>();
    addTearDown(() => scheduling.complete(const SendCanceled()));
    var calls = 0;

    await withClock(Clock.fixed(wednesday), () async {
      await showTimeSheet(
        tester,
        scheduleChannel(),
        onSchedule: (_) {
          calls += 1;
          return scheduling.future;
        },
      );

      await tester.tap(confirmButton());
      await tester.pump();
      await tester.tap(confirmButton(), warnIfMissed: false);
      await tester.pump();

      expect(calls, 1);
    });
  });

  testWidgets('showStreamScheduleTimeSheet stays open when onSchedule is refused', (tester) async {
    await withClock(Clock.fixed(wednesday), () async {
      final results = await showTimeSheet(
        tester,
        scheduleChannel(),
        onSchedule: (_) async => const SendBlocked(SendBlockedReason.quotedMessageDeleted),
      );

      await tester.tap(confirmButton());
      await tester.pumpAndSettle();

      expect(results, isEmpty);
    });
  });

  testWidgets('showStreamScheduleTimeSheet says why onSchedule was refused', (tester) async {
    await withClock(Clock.fixed(wednesday), () async {
      await showTimeSheet(
        tester,
        scheduleChannel(),
        onSchedule: (_) async => const SendBlocked(SendBlockedReason.quotedMessageDeleted),
      );

      await tester.tap(confirmButton());
      await tester.pumpAndSettle();

      expect(find.text(translations.scheduleQuotedMessageDeletedError), findsOneWidget);
    });
  });

  testWidgets('showStreamScheduleTimeSheet closes with the time once onSchedule schedules it', (tester) async {
    final scheduledAt = DateTime(2026, 10, 23, 9);

    await withClock(Clock.fixed(wednesday), () async {
      final results = await showTimeSheet(
        tester,
        scheduleChannel(),
        initialScheduledAt: scheduledAt,
        onSchedule: (_) async => MessageComposerSendResult.scheduled(scheduledMessage('scheduled-id')),
      );

      await tester.tap(confirmButton());
      await tester.pumpAndSettle();

      expect(results, [scheduledAt]);
    });
  });

  testWidgets('showStreamScheduleTimeSheet says scheduling failed when onSchedule throws', (tester) async {
    await withClock(Clock.fixed(wednesday), () async {
      await _refuse(tester, Exception('Something broke'));

      expect(find.text(translations.scheduleMessageError), findsOneWidget);
    });
  });

  testWidgets('showStreamScheduleTimeSheet says a command was refused', (tester) async {
    await withClock(Clock.fixed(wednesday), () async {
      await _refuse(tester, _refusal(ScheduledMessageErrorReason.scheduledMessageIsCommand));

      expect(find.text(translations.scheduleCommandRefusedError), findsOneWidget);
    });
  });

  testWidgets('showStreamScheduleTimeSheet says the quoted message was deleted', (tester) async {
    await withClock(Clock.fixed(wednesday), () async {
      await _refuse(tester, _refusal(ScheduledMessageErrorReason.scheduledMessageQuoteDeleted));

      expect(find.text(translations.scheduleQuotedMessageDeletedError), findsOneWidget);
    });
  });

  testWidgets('showStreamScheduleTimeSheet says a time too far ahead was refused', (tester) async {
    await withClock(Clock.fixed(wednesday), () async {
      await _refuse(tester, _refusal(ScheduledMessageErrorReason.scheduledAtTooFar));

      expect(find.text(translations.scheduleTooFarError), findsOneWidget);
    });
  });

  testWidgets("showStreamScheduleTimeSheet says the channel's limit was reached", (tester) async {
    final config = ChannelConfig(scheduledMessagesMaxPerChannel: 20);

    await withClock(Clock.fixed(wednesday), () async {
      await _refuse(tester, _refusal(ScheduledMessageErrorReason.scheduledLimitChannel), config: config);

      expect(find.text(translations.scheduleLimitReachedLabel(limit: 20)), findsOneWidget);
    });
  });

  testWidgets("showStreamScheduleTimeSheet says scheduling failed at a channel limit it doesn't know", (tester) async {
    await withClock(Clock.fixed(wednesday), () async {
      await _refuse(tester, _refusal(ScheduledMessageErrorReason.scheduledLimitChannel));

      expect(find.text(translations.scheduleMessageError), findsOneWidget);
    });
  });

  testWidgets("showStreamScheduleTimeSheet says the user's limit was reached", (tester) async {
    final config = ChannelConfig(scheduledMessagesMaxPerUser: 10);

    await withClock(Clock.fixed(wednesday), () async {
      await _refuse(tester, _refusal(ScheduledMessageErrorReason.scheduledLimitUser), config: config);

      expect(find.text(translations.scheduleUserLimitReachedError(limit: 10)), findsOneWidget);
    });
  });

  testWidgets("showStreamScheduleTimeSheet says scheduling failed at a user limit it doesn't know", (tester) async {
    await withClock(Clock.fixed(wednesday), () async {
      await _refuse(tester, _refusal(ScheduledMessageErrorReason.scheduledLimitUser));

      expect(find.text(translations.scheduleMessageError), findsOneWidget);
    });
  });

  testWidgets('showStreamScheduleTimeSheet says a time too soon was refused', (tester) async {
    await withClock(Clock.fixed(wednesday), () async {
      await _refuse(tester, _refusal(ScheduledMessageErrorReason.scheduledAtTooSoon));

      expect(find.text(translations.scheduleMessageRefusedError), findsOneWidget);
    });
  });

  testWidgets('showStreamScheduleTimeSheet says the message was refused for any other reason', (tester) async {
    await withClock(Clock.fixed(wednesday), () async {
      await _refuse(tester, _refusal(ScheduledMessageErrorReason.scheduledMessagesDisabled));

      expect(find.text(translations.scheduleMessageRefusedError), findsOneWidget);
    });
  });
}

// A refusal of a message to schedule, for [reason].
ScheduledMessageRefusedError _refusal(ScheduledMessageErrorReason reason) {
  return ScheduledMessageRefusedError(reason, 'Refused');
}

// Opens the time sheet in a channel with [config], and confirms it with an
// onSchedule that fails with [error].
Future<void> _refuse(
  WidgetTester tester,
  Exception error, {
  ChannelConfig? config,
}) async {
  final channel = scheduleChannel();
  if (config != null) when(() => channel.config).thenReturn(config);
  await showTimeSheet(tester, channel, onSchedule: (_) async => throw error);

  await tester.tap(confirmButton());
  await tester.pumpAndSettle();
}

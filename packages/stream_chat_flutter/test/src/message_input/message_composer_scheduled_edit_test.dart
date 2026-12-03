import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';
import 'message_composer_harness.dart';

void main() {
  setUpAll(() => registerFallbackValue(Message()));

  testWidgets('send saves the edit of a scheduled message', (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    final scheduled = _scheduled(ScheduledMessageStatus.scheduled);
    final client = _updatesScheduled(channel, scheduled);
    final controller = composerController(channel: channel)..editScheduled(scheduled);

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    await tester.enterText(find.byType(EditableText), 'Good evening');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();

    final [message] = verify(
      () => client.updateScheduledMessage(scheduled.id, captureAny(), scheduledAt: any(named: 'scheduledAt')),
    ).captured;
    expect((message as Message).text, 'Good evening');
  });

  testWidgets('send ends the edit of a scheduled message once saved', (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    final scheduled = _scheduled(ScheduledMessageStatus.scheduled);
    _updatesScheduled(channel, scheduled);
    final controller = composerController(channel: channel)..editScheduled(scheduled);

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();

    expect(controller.isEditingScheduled, isFalse);
  });

  testWidgets('a failed save of a scheduled message closes the edit and shows why', (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    final scheduled = _scheduled(ScheduledMessageStatus.scheduled);
    final client = channel.client as MockClient;
    when(
      () => client.updateScheduledMessage(any(), any(), scheduledAt: any(named: 'scheduledAt')),
    ).thenThrow(const StreamNetworkException(message: 'offline'));
    final controller = composerController(channel: channel)..editScheduled(scheduled);

    // Shown only while the edit lasts, as an app's editor of a scheduled
    // message is.
    await pumpComposer(
      tester,
      channel: channel,
      composer: ValueListenableBuilder(
        valueListenable: controller.content,
        builder: (context, _, _) {
          if (!controller.isEditingScheduled) return const SizedBox.shrink();
          return StreamMessageComposer(controller: controller, enableVoiceRecording: false);
        },
      ),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();

    expect(find.byType(StreamMessageComposer), findsNothing);
    expect(find.text(DefaultTranslations.instance.scheduleMessageError), findsOneWidget);
  });

  testWidgets('send asks for a time to save a scheduled message whose send failed', (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    final controller = composerController(channel: channel)..editScheduled(_scheduled(ScheduledMessageStatus.failed));

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();

    expect(find.text('Schedule message'), findsOneWidget);
  });
}

// The client of [channel], saving an edit of a scheduled message as
// [scheduled].
MockClient _updatesScheduled(MockChannel channel, ScheduledMessage scheduled) {
  final client = channel.client as MockClient;
  when(
    () => client.updateScheduledMessage(any(), any(), scheduledAt: any(named: 'scheduledAt')),
  ).thenAnswer((_) async => UpdateScheduledMessageResponse()..scheduledMessage = scheduled);
  return client;
}

// A message scheduled in the composer's channel, with the [status] given.
ScheduledMessage _scheduled(ScheduledMessageStatus status) {
  return ScheduledMessage(
    cid: 'test-channel-type:test-channel-id',
    user: User(id: 'user-id'),
    message: Message(id: 'scheduled-1', text: 'Good morning'),
    scheduledAt: DateTime.now().add(const Duration(days: 1)),
    status: status,
  );
}

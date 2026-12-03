import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';
import 'message_composer_harness.dart';

void main() {
  testWidgets('offers a long press for a new message', (tester) async {
    final controller = composerController()..text = 'Hello';

    await pumpTrailing(tester, controller: controller, onSendLongPress: () {});

    expect(sendButton(tester).props.onLongPress, isNotNull);
  });

  testWidgets('hints that a long press schedules a new message', (tester) async {
    final handle = tester.ensureSemantics();
    // Cleaned up in the test, as the handle is checked before teardown runs.
    try {
      final controller = composerController()..text = 'Hello';

      await pumpTrailing(tester, controller: controller, onSendLongPress: () {});

      expect(
        tester.getSemantics(find.byType(StreamButton)),
        containsSemantics(tooltip: 'Send message', hasLongPressAction: true, onLongPressHint: 'Schedule message'),
      );
    } finally {
      handle.dispose();
    }
  });

  testWidgets("doesn't hint at scheduling while editing", (tester) async {
    final handle = tester.ensureSemantics();
    // Cleaned up in the test, as the handle is checked before teardown runs.
    try {
      final controller = composerController(channel: _editingChannel())
        ..edit(
          Message(
            id: 'message-id',
            text: 'Hello',
            user: User(id: 'user-id'),
            createdAt: DateTime.utc(2026, 10, 29),
          ),
        );

      await pumpTrailing(tester, controller: controller, onSendLongPress: () {});

      expect(
        tester.getSemantics(find.byType(StreamButton)),
        isNot(containsSemantics(onLongPressHint: 'Schedule message')),
      );
    } finally {
      handle.dispose();
    }
  });

  testWidgets("doesn't hint at scheduling when there is nothing to send", (tester) async {
    final handle = tester.ensureSemantics();
    // Cleaned up in the test, as the handle is checked before teardown runs.
    try {
      final controller = composerController();

      await pumpTrailing(tester, controller: controller, onSendLongPress: () {});

      expect(
        tester.getSemantics(find.byType(StreamButton)),
        isNot(containsSemantics(onLongPressHint: 'Schedule message')),
      );
    } finally {
      handle.dispose();
    }
  });

  testWidgets('offers no long press while editing', (tester) async {
    final controller = composerController(channel: _editingChannel())
      ..edit(
        Message(
          id: 'message-id',
          text: 'Hello',
          user: User(id: 'user-id'),
          createdAt: DateTime.utc(2026, 10, 29),
        ),
      );

    await pumpTrailing(tester, controller: controller, onSendLongPress: () {});

    expect(sendButton(tester).props.onPressed, isNotNull);
    expect(sendButton(tester).props.onLongPress, isNull);
  });

  testWidgets('opens the schedule sheet on a long press, without sending', (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    final controller = composerController(channel: channel);

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pump();
    await tester.longPress(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();

    expect(find.text('Schedule message'), findsOneWidget);
    expect(controller.text, 'Hello');
    verifyNever(() => channel.sendMessage(any()));
  });

  testWidgets('hides the keyboard when the long press opens the schedule sheet', (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: composerController(channel: channel),
        focusNode: focusNode,
        enableVoiceRecording: false,
      ),
    );
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pump();
    expect(focusNode.hasFocus, isTrue);

    await tester.longPress(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();
    // The sheet takes the focus while open; dismissing it hands the focus
    // back to whatever held it before.
    await tester.tapAt(Offset.zero);
    await tester.pumpAndSettle();

    expect(find.text('Schedule message'), findsNothing);
    expect(focusNode.hasFocus, isFalse);
  });

  testWidgets('schedules with onScheduleMessage in place of the controller', (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    final controller = composerController(channel: channel);
    final picked = <DateTime>[];

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: controller,
        enableVoiceRecording: false,
        onScheduleMessage: (scheduledAt) async {
          picked.add(scheduledAt);
          return MessageComposerSendResult.scheduled(_scheduled(scheduledAt));
        },
      ),
    );
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pump();
    await tester.longPress(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(StreamListTile).first);
    await tester.pumpAndSettle();

    expect(picked, hasLength(1));
    // The controller didn't schedule it, so the text is still there.
    expect(controller.text, 'Hello');
    expect(find.text('Schedule message'), findsNothing);
  });

  testWidgets('keeps the schedule sheet open with the reason onScheduleMessage was refused', (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    final controller = composerController(channel: channel);

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: controller,
        enableVoiceRecording: false,
        onScheduleMessage: (_) async => const SendBlocked(SendBlockedReason.quotedMessageDeleted),
      ),
    );
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pump();
    await tester.longPress(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(StreamListTile).first);
    await tester.pumpAndSettle();

    expect(find.text('Schedule message'), findsOneWidget);
    expect(find.text('The quoted message was deleted'), findsOneWidget);
  });

  testWidgets('offers a long press that schedules where the user may schedule', (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    final controller = composerController(channel: channel);

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pump();

    expect(sendButton(tester).props.onLongPress, isNotNull);
  });

  testWidgets('offers no long press where the user may not schedule', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    final controller = composerController(channel: channel);

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pump();

    expect(sendButton(tester).props.onLongPress, isNull);
  });

  testWidgets('offers no long press with scheduling off', (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    final controller = composerController(channel: channel);

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: controller,
        enableVoiceRecording: false,
        enableScheduling: false,
      ),
    );
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pump();

    expect(sendButton(tester).props.onLongPress, isNull);
  });

  testWidgets('offers no long press while the message runs a command', (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    final controller = composerController(channel: channel)..setCommand(Command(name: 'giphy'));

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    await tester.enterText(find.byType(EditableText), 'cats');
    await tester.pump();

    expect(sendButton(tester).props.onLongPress, isNull);
  });
}

// A channel where the user may change their own messages.
MockChannel _editingChannel() {
  return composerChannel(
    capabilities: const [ChannelCapability.sendMessage, ChannelCapability.updateOwnMessage],
  );
}

// A message scheduled in the composer's channel for [scheduledAt].
ScheduledMessage _scheduled(DateTime scheduledAt) {
  return ScheduledMessage(
    cid: 'test-channel-type:test-channel-id',
    user: User(id: 'user-id'),
    message: Message(id: 'scheduled-1', text: 'Hello'),
    scheduledAt: scheduledAt,
    status: ScheduledMessageStatus.scheduled,
  );
}

import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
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
        isSemantics(tooltip: 'Send message', hasLongPressAction: true, onLongPressHint: 'Schedule message'),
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
        isNot(isSemantics(onLongPressHint: 'Schedule message')),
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
        isNot(isSemantics(onLongPressHint: 'Schedule message')),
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

  testWidgets('the schedule sheet takes the focus while open and hands it back when closed', (tester) async {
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
    expect(focusNode.hasFocus, isFalse);

    await tester.tapAt(Offset.zero);
    await tester.pumpAndSettle();

    expect(find.text('Schedule message'), findsNothing);
    expect(focusNode.hasFocus, isTrue);
  });

  testWidgets('calls onSendLongPress in place of scheduling', (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    final controller = composerController(channel: channel);
    var pressed = 0;

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: controller,
        enableVoiceRecording: false,
        onSendLongPress: () => pressed++,
      ),
    );
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pump();
    await tester.longPress(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();

    expect(pressed, 1);
    expect(find.text('Schedule message'), findsNothing);
    // Nothing was scheduled, so the text is still there.
    expect(controller.text, 'Hello');
  });

  testWidgets('offers onSendLongPress with scheduling off and where the user may not schedule', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    var pressed = 0;

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: composerController(channel: channel),
        enableVoiceRecording: false,
        enableScheduling: false,
        onSendLongPress: () => pressed++,
      ),
    );
    await tester.enterText(find.byType(EditableText), 'Hello');
    await tester.pump();
    await tester.longPress(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();

    expect(pressed, 1);
  });

  testWidgets('picking a time closes the sheet and schedules the message', (tester) async {
    final channel = schedulingChannel();
    _stubSchedule(channel, (invocation) async {
      final scheduledAt = invocation.namedArguments[#scheduledAt] as DateTime;
      return ScheduleMessageResponse()..scheduledMessage = _scheduled(scheduledAt);
    });

    await _pickScheduleTime(tester, channel);

    expect(find.text('Schedule message'), findsNothing);
    final scheduled = verify(
      () => channel.scheduleMessage(captureAny(), scheduledAt: any(named: 'scheduledAt')),
    ).captured;
    expect((scheduled.single as Message).text, 'Hello');
  });

  testWidgets("a refused schedule says it wasn't scheduled in a snackbar, with the sheet closed", (tester) async {
    final channel = schedulingChannel();
    const refused = StreamApiException(message: 'Refused', statusCode: 400, code: StreamErrorCode.inputError);
    _stubSchedule(channel, (_) async => throw refused);

    await _pickScheduleTime(tester, channel);

    expect(find.text('Schedule message'), findsNothing);
    expect(find.text(DefaultTranslations.instance.scheduleMessageError), findsOneWidget);
  });

  testWidgets("a failed schedule says it wasn't scheduled even when listed as failed", (tester) async {
    final channel = schedulingChannel();
    final controller = composerController(channel: channel);
    final clientState = channel.client.state as MockClientState;
    _stubSchedule(channel, (invocation) async {
      // Listed as failed, to be retried from the scheduled messages.
      final message = invocation.positionalArguments.first as Message;
      final failed = _scheduled(clock.now(), id: message.id, status: ScheduledMessageStatus.failed);
      when(() => clientState.scheduledMessages).thenReturn([failed]);
      throw const StreamNetworkException(message: 'offline');
    });

    await _pickScheduleTime(tester, channel, controller: controller);

    expect(find.text(DefaultTranslations.instance.scheduleMessageError), findsOneWidget);
  });

  testWidgets('a blocked schedule shows why without opening the sheet, and keeps the text', (tester) async {
    final channel = schedulingChannel();
    final channelState = channel.state! as MockChannelState;
    when(() => channelState.threads).thenReturn({});
    final quoted = Message(id: 'quoted-id', text: 'Hi', type: MessageType.deleted, deletedAt: DateTime.utc(2026));
    final controller = composerController(channel: channel)..quote(quoted);

    await _longPressSend(tester, channel, controller: controller);

    expect(find.text('Schedule message'), findsNothing);
    expect(find.text(DefaultTranslations.instance.scheduleQuotedMessageDeletedError), findsOneWidget);
    expect(controller.text, 'Hello');
  });

  testWidgets("explains that text starting with '/' can't be scheduled", (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    final config = ChannelConfig(commands: [Command(name: 'giphy')]);
    final channelState = channel.state! as MockChannelState;
    when(() => channel.config).thenReturn(config);
    when(() => channelState.channelState).thenReturn(
      ChannelState(
        channel: ChannelModel(cid: 'test-channel-type:test-channel-id', config: config),
      ),
    );
    final controller = composerController(channel: channel);

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
    );
    await tester.enterText(find.byType(EditableText), '/r/flutter rocks');
    await tester.pump();
    await tester.longPress(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();

    expect(find.text('Schedule message'), findsNothing);
    expect(find.text(DefaultTranslations.instance.scheduleCommandRefusedError), findsOneWidget);
    expect(find.text(DefaultTranslations.instance.commandUnavailableWhileQuotingError), findsNothing);
    expect(controller.text, '/r/flutter rocks');
    verifyNever(() => channel.scheduleMessage(any(), scheduledAt: any(named: 'scheduledAt')));
  });

  testWidgets('a blocked schedule closes the open suggestions and keeps the focus', (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    final config = ChannelConfig(commands: [Command(name: 'giphy')]);
    final channelState = channel.state! as MockChannelState;
    when(() => channel.config).thenReturn(config);
    when(() => channelState.channelState).thenReturn(
      ChannelState(
        channel: ChannelModel(cid: 'test-channel-type:test-channel-id', config: config),
      ),
    );

    await pumpComposer(
      tester,
      channel: channel,
      composer: Align(
        alignment: .bottomCenter,
        child: StreamMessageComposer(
          controller: composerController(channel: channel),
          enableVoiceRecording: false,
        ),
      ),
    );
    await tester.enterText(find.byType(EditableText), '/giphy');
    await tester.pumpAndSettle();
    final commands = find.byType(StreamAutocompleteOptions<StreamCommandOption>);
    expect(commands, findsOneWidget);

    await tester.longPress(find.byKey(const ValueKey('send_key')));
    await tester.pumpAndSettle();

    expect(commands, findsNothing);
    expect(find.text(DefaultTranslations.instance.scheduleCommandRefusedError).hitTestable(), findsOneWidget);
    expect(tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus, isTrue);
  });

  testWidgets('a blocked schedule goes to onError instead of a snackbar', (tester) async {
    final channel = schedulingChannel();
    final channelState = channel.state! as MockChannelState;
    when(() => channelState.threads).thenReturn({});
    final quoted = Message(id: 'quoted-id', text: 'Hi', type: MessageType.deleted, deletedAt: DateTime.utc(2026));
    final controller = composerController(channel: channel)..quote(quoted);
    final errors = <Object>[];

    await _longPressSend(tester, channel, controller: controller, onError: (error, _) => errors.add(error));

    expect(errors, [
      isA<SendBlockedError>().having((it) => it.reason, 'reason', SendBlockedReason.quotedMessageDeleted),
    ]);
    expect(find.text(DefaultTranslations.instance.scheduleQuotedMessageDeletedError), findsNothing);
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

  testWidgets('offers no long press before the channel is created', (tester) async {
    useFakeRecordPlatform();
    final channel = schedulingChannel();
    when(() => channel.state).thenReturn(null);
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
ScheduledMessage _scheduled(
  DateTime scheduledAt, {
  String? id,
  ScheduledMessageStatus status = ScheduledMessageStatus.scheduled,
}) {
  return ScheduledMessage(
    cid: 'test-channel-type:test-channel-id',
    user: User(id: 'user-id'),
    message: Message(id: id ?? 'scheduled-1', text: 'Hello'),
    scheduledAt: scheduledAt,
    status: status,
  );
}

// Answers [channel]'s scheduleMessage with [answer].
void _stubSchedule(MockChannel channel, Answer<Future<ScheduleMessageResponse>> answer) {
  registerFallbackValue(DateTime(2026));
  when(
    () => channel.scheduleMessage(
      any(),
      scheduledAt: any(named: 'scheduledAt'),
      skipPush: any(named: 'skipPush'),
      skipEnrichUrl: any(named: 'skipEnrichUrl'),
    ),
  ).thenAnswer(answer);
}

// Writes "Hello" in a composer of [channel], long-presses send, and picks the
// schedule sheet's first time.
Future<void> _pickScheduleTime(
  WidgetTester tester,
  MockChannel channel, {
  StreamMessageComposerController? controller,
  ErrorListener? onError,
}) async {
  await _longPressSend(tester, channel, controller: controller, onError: onError);
  await tester.tap(find.byType(StreamListTile).first);
  await tester.pumpAndSettle();
}

// Writes "Hello" in a composer of [channel], and long-presses send.
Future<void> _longPressSend(
  WidgetTester tester,
  MockChannel channel, {
  StreamMessageComposerController? controller,
  ErrorListener? onError,
}) async {
  useFakeRecordPlatform();
  await pumpComposer(
    tester,
    channel: channel,
    composer: StreamMessageComposer(
      controller: controller ?? composerController(channel: channel),
      enableVoiceRecording: false,
      onError: onError,
    ),
  );
  await tester.enterText(find.byType(EditableText), 'Hello');
  await tester.pump();
  await tester.longPress(find.byKey(const ValueKey('send_key')));
  await tester.pumpAndSettle();
}

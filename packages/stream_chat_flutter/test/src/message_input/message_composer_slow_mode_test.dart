import 'dart:math' as math;

import 'package:alchemist/alchemist.dart';
import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:record/record.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../fakes.dart';
import '../mocks.dart';

void main() {
  final originalRecordPlatform = RecordPlatform.instance;
  setUp(() => RecordPlatform.instance = FakeRecordPlatform());
  tearDown(() => RecordPlatform.instance = originalRecordPlatform);

  goldenTest(
    'slow mode active',
    fileName: 'message_composer_slow_mode',
    constraints: const BoxConstraints.tightFor(width: 400, height: 120),
    builder: () {
      final (:client, :channel) = _slowModeChannel();
      return _composerApp(client, channel, StreamMessageComposer());
    },
  );

  testWidgets('an edit during the cooldown keeps the input and its save button', (tester) async {
    final (:client, :channel) = _slowModeChannel(
      capabilities: const [
        ChannelCapability.sendMessage,
        ChannelCapability.uploadFile,
        ChannelCapability.updateOwnMessage,
      ],
    );
    final controller = StreamMessageComposerController(channel: channel);

    await tester.pumpWidget(
      _composerApp(client, channel, StreamMessageComposer(controller: controller)),
    );
    await tester.pump();
    expect(controller.isSlowModeActive, isTrue);
    expect(tester.widget<TextField>(find.byType(TextField)).enabled, isFalse);

    controller.edit(
      Message(
        id: 'sent',
        text: 'typo',
        user: User(id: 'user-id'),
        createdAt: DateTime(2026),
      ),
    );
    await tester.pump();

    expect(controller.cooldown.value, greaterThan(Duration.zero));
    expect((controller.isSlowModeActive, controller.canSend), (true, true));
    expect(tester.widget<TextField>(find.byType(TextField)).enabled, isTrue);
    expect(find.byType(SlowModePlaceholder), findsNothing);

    // Stops the cooldown's timer before the test ends.
    await tester.pumpWidget(const SizedBox());
    controller.dispose();
  });
  testWidgets('the send button counts the cooldown down on its own', (tester) async {
    final (:client, :channel) = _slowModeChannel();
    final controller = StreamMessageComposerController(channel: channel);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: DefaultStreamMessageComposerInputTrailing(
            props: MessageComposerComponentProps(
              controller: controller,
              onSendPressed: () {},
              audioRecorderState: const RecordStateIdle(),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('10'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));

    expect(find.text('7'), findsOneWidget);

    // Stops the cooldown's timer before the test ends.
    await tester.pumpWidget(const SizedBox());
    controller.dispose();
  });
}

({MockClient client, MockChannel channel}) _slowModeChannel({
  List<ChannelCapability> capabilities = const [ChannelCapability.sendMessage, ChannelCapability.uploadFile],
}) {
  final client = MockClient();
  final clientState = MockClientState();
  final channel = MockChannel(ownCapabilities: capabilities);
  final channelState = MockChannelState();
  final lastMessageAt = DateTime.parse('2020-06-22 12:00:00');

  when(() => client.state).thenReturn(clientState);
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'user-id'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'user-id')));
  when(() => channel.lastMessageAt).thenReturn(lastMessageAt);
  when(() => channel.lastMessageAtStream).thenAnswer((_) => Stream.value(lastMessageAt));
  when(() => channel.state).thenReturn(channelState);
  when(() => channel.client).thenReturn(client);
  // A 10s wait from a message just sent, counting down as the client does.
  final sentAt = clock.now();
  when(channel.getRemainingCooldown).thenAnswer(
    (_) => math.max(0, 10 - clock.now().difference(sentAt).inSeconds),
  );
  when(() => channel.currentUserLastMessageAt).thenReturn(lastMessageAt);
  when(() => channel.currentUserLastMessageAtStream).thenAnswer((_) => Stream.value(lastMessageAt));
  when(() => channel.isMuted).thenReturn(false);
  when(() => channel.isMutedStream).thenAnswer((_) => Stream.value(false));
  when(() => channel.isPinned).thenReturn(false);
  when(() => channel.isPinnedStream).thenAnswer((_) => Stream.value(false));
  when(() => channel.isDistinct).thenReturn(false);
  when(() => channel.customStream).thenAnswer((_) => Stream.value({'name': 'test'}));
  when(() => channel.custom).thenReturn({'name': 'test'});
  when(() => channel.name).thenReturn('test');
  when(() => channel.nameStream).thenAnswer((_) => Stream.value('test'));
  when(() => channel.image).thenReturn(null);
  when(() => channel.imageStream).thenAnswer((_) => Stream.value(null));
  when(() => channelState.membersStream).thenAnswer(
    (_) => Stream.value([
      Member(
        userId: 'user-id',
        user: User(id: 'user-id'),
      ),
    ]),
  );
  when(() => channelState.members).thenReturn([
    Member(
      userId: 'user-id',
      user: User(id: 'user-id'),
    ),
  ]);
  when(() => channelState.messages).thenReturn([]);
  when(() => channelState.messagesStream).thenAnswer((_) => Stream.value([]));
  when(() => channelState.draft).thenReturn(null);
  when(() => channelState.draftStream).thenAnswer((_) => Stream.value(null));
  when(() => channelState.pinnedMessages).thenReturn([]);
  when(() => channelState.pinnedMessagesStream).thenAnswer((_) => Stream.value([]));
  when(() => channelState.read).thenReturn([]);
  when(() => channelState.readStream).thenAnswer((_) => Stream.value([]));
  when(() => channelState.currentUserReadStream).thenAnswer((_) => Stream.value(null));
  when(() => channelState.channelState).thenReturn(const ChannelState());
  when(() => channelState.channelStateStream).thenAnswer((_) => Stream.value(const ChannelState()));

  return (client: client, channel: channel);
}

Widget _composerApp(MockClient client, MockChannel channel, Widget composer) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: StreamChat(
      client: client,
      connectivityStream: Stream.value([ConnectivityResult.mobile]),
      child: StreamChannel(
        channel: channel,
        child: Scaffold(
          body: Column(
            children: [
              const Expanded(child: SizedBox()),
              composer,
            ],
          ),
        ),
      ),
    ),
  );
}

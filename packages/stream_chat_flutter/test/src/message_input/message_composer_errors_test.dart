import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:record/record.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../fakes.dart';
import '../mocks.dart';

const _offline = StreamNetworkException(message: 'offline');

void main() {
  final originalRecordPlatform = RecordPlatform.instance;
  setUp(() => RecordPlatform.instance = FakeRecordPlatform());
  tearDown(() => RecordPlatform.instance = originalRecordPlatform);

  testWidgets('passes a failed send to onError', (tester) async {
    final errors = <Object>[];
    await _pumpComposer(tester, onError: (error, _) => errors.add(error));

    await _sendHello(tester);

    expect(errors, [_offline]);
  });

  testWidgets('without onError, reports a failed send to Flutter rather than in an alert', (tester) async {
    final reported = <FlutterErrorDetails>[];
    final originalOnError = FlutterError.onError;
    FlutterError.onError = reported.add;
    await _pumpComposer(tester);

    await _sendHello(tester);
    FlutterError.onError = originalOnError;

    expect(reported.single.exception, _offline);
    expect(find.byType(BottomSheet), findsNothing);
  });

  testWidgets('without onError, reports a failed connection quietly', (tester) async {
    final reported = <FlutterErrorDetails>[];
    final originalOnError = FlutterError.onError;
    FlutterError.onError = reported.add;
    await _pumpComposer(tester);

    await _sendHello(tester);
    FlutterError.onError = originalOnError;

    expect(reported.single.silent, isTrue);
  });
}

Future<void> _sendHello(WidgetTester tester) async {
  await tester.enterText(find.byType(EditableText), 'Hello');
  await tester.pump();
  await tester.tap(find.byKey(const ValueKey('send_key')));
  // Lets the timers the send starts in the composer run out.
  await tester.pump(const Duration(seconds: 5));
}

// Pumps a composer on a channel whose sends fail as if offline.
Future<void> _pumpComposer(WidgetTester tester, {ErrorListener? onError}) async {
  final client = MockClient();
  final clientState = MockClientState();
  final channel = MockChannel();
  final channelState = MockChannelState();
  final member = Member(
    userId: 'user-id',
    user: User(id: 'user-id'),
  );

  when(() => client.state).thenReturn(clientState);
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'user-id'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'user-id')));
  when(() => channel.state).thenReturn(channelState);
  when(() => channel.client).thenReturn(client);
  when(() => channel.lastMessageAt).thenReturn(DateTime.parse('2020-06-22 12:00:00'));
  when(() => channel.custom).thenReturn({'name': 'test'});
  when(() => channel.customStream).thenAnswer((_) => Stream.value({'name': 'test'}));
  when(() => channelState.members).thenReturn([member]);
  when(() => channelState.membersStream).thenAnswer((_) => Stream.value([member]));
  when(() => channelState.messages).thenReturn([]);
  when(() => channelState.messagesStream).thenAnswer((_) => Stream.value([]));
  when(() => channelState.draft).thenReturn(null);
  when(() => channelState.draftStream).thenAnswer((_) => Stream.value(null));
  registerFallbackValue(Message());
  when(() => channel.sendMessage(any(), skipEnrichUrl: any(named: 'skipEnrichUrl'))).thenThrow(_offline);

  final controller = StreamMessageComposerController(channel: channel);
  addTearDown(controller.dispose);

  await tester.pumpWidget(
    MaterialApp(
      home: StreamChat(
        client: client,
        child: StreamChannel(
          channel: channel,
          child: Scaffold(
            body: StreamMessageComposer(controller: controller, onError: onError, enableVoiceRecording: false),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

import 'package:clock/clock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

void main() {
  setUpAll(() => registerFallbackValue(Message()));

  const window = Duration(minutes: 15);
  final expiredAge = window + const Duration(minutes: 5);
  const freshAge = Duration(minutes: 1);

  testWidgets('shows a snackbar instead of editing a message past its edit window', (tester) async {
    final client = MockClient();
    final channel = _mockChannel(client, window: window);
    final editTaps = <Message>[];

    await tester.pumpWidget(
      _app(
        client: client,
        channel: channel,
        age: expiredAge,
        onEditMessageTap: editTaps.add,
      ),
    );
    await _openActions(tester);
    await tester.tap(find.text('Edit Message'));
    await tester.pumpAndSettle();

    expect(find.text('You can no longer edit this message'), findsOneWidget);
    expect(editTaps, isEmpty);
  });

  testWidgets('edits a message inside its edit window', (tester) async {
    final client = MockClient();
    final channel = _mockChannel(client, window: window);
    final editTaps = <Message>[];

    await tester.pumpWidget(
      _app(
        client: client,
        channel: channel,
        age: freshAge,
        onEditMessageTap: editTaps.add,
      ),
    );
    await _openActions(tester);
    await tester.tap(find.text('Edit Message'));
    await tester.pumpAndSettle();

    expect(find.text('You can no longer edit this message'), findsNothing);
    expect(editTaps, hasLength(1));
  });

  testWidgets('shows a snackbar instead of asking to delete a message past its delete window', (tester) async {
    final client = MockClient();
    final channel = _mockChannel(client, window: window);

    await tester.pumpWidget(
      _app(
        client: client,
        channel: channel,
        age: expiredAge,
      ),
    );
    await _openActions(tester);
    await tester.tap(find.text('Delete Message'));
    await tester.pumpAndSettle();

    expect(find.text('You can no longer delete this message'), findsOneWidget);
    expect(find.text('Are you sure you want to permanently delete this message?'), findsNothing);
    verifyNever(() => channel.deleteMessage(any()));
  });

  testWidgets('shows a snackbar when the server refuses a confirmed delete', (tester) async {
    final client = MockClient();
    final channel = _mockChannel(client, window: window);
    when(() => channel.deleteMessage(any())).thenThrow(
      StreamChatNetworkError.raw(
        code: 142,
        message: 'This message can no longer be deleted',
        statusCode: 403,
        data: ErrorResponse()
          ..code = 142
          ..message = 'This message can no longer be deleted'
          ..statusCode = 403,
      ),
    );

    await tester.pumpWidget(
      _app(
        client: client,
        channel: channel,
        age: freshAge,
      ),
    );
    await _openActions(tester);
    await tester.tap(find.text('Delete Message'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pump();

    expect(find.text('You can no longer delete this message'), findsOneWidget);
  });

  testWidgets('deletes a message inside its delete window after confirming', (tester) async {
    final client = MockClient();
    final channel = _mockChannel(client, window: window);
    when(() => channel.deleteMessage(any())).thenAnswer((_) async => EmptyResponse());

    await tester.pumpWidget(
      _app(
        client: client,
        channel: channel,
        age: freshAge,
      ),
    );
    await _openActions(tester);
    await tester.tap(find.text('Delete Message'));
    await tester.pumpAndSettle();

    expect(find.text('You can no longer delete this message'), findsNothing);
    expect(find.text('Are you sure you want to permanently delete this message?'), findsOneWidget);

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    verify(() => channel.deleteMessage(any())).called(1);
  });
}

final _currentUser = OwnUser(id: 'current-user');

MockChannel _mockChannel(MockClient client, {required Duration window}) {
  final clientState = MockClientState();
  final channel = MockChannel(
    ownCapabilities: const [
      ChannelCapability.sendMessage,
      ChannelCapability.updateOwnMessage,
      ChannelCapability.deleteOwnMessage,
    ],
  );
  final channelState = MockChannelState();

  when(() => client.state).thenReturn(clientState);
  when(() => clientState.currentUser).thenReturn(_currentUser);
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(_currentUser));
  when(() => channel.client).thenReturn(client);
  when(() => channel.state).thenReturn(channelState);
  when(() => channelState.read).thenReturn(const []);
  when(() => channelState.readStream).thenAnswer((_) => Stream.value(const []));
  when(() => channel.config).thenReturn(
    ChannelConfig(messageEditWindow: window, messageDeleteWindow: window),
  );

  return channel;
}

Widget _app({
  required MockClient client,
  required MockChannel channel,
  required Duration age,
  void Function(Message)? onEditMessageTap,
}) {
  final message = Message(
    id: 'test-message',
    text: 'Long press me',
    createdAt: clock.now().subtract(age),
    user: _currentUser,
    state: MessageState.sent,
  );

  return MaterialApp(
    builder: (context, child) => StreamChat(client: client, child: child),
    home: StreamChannel(
      channel: channel,
      child: Scaffold(
        body: StreamMessageItem(message: message, onEditMessageTap: onEditMessageTap),
      ),
    ),
  );
}

// Holds past kLongPressTimeout, which a plain tester.longPress does not
// reliably cross.
Future<void> _openActions(WidgetTester tester) async {
  await tester.pumpAndSettle();
  final gesture = await tester.startGesture(tester.getCenter(find.byType(StreamMessageItem)));
  await tester.pump(const Duration(milliseconds: 700));
  await gesture.up();
  await tester.pumpAndSettle();
}

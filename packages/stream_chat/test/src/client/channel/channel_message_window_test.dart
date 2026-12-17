import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../../fakes.dart';
import '../../mocks.dart';

void main() {
  setUpAll(() => registerFallbackValue(Message()));

  group('a refused edit', () {
    test('shows the stored copy again instead of failing', () async {
      final stored = _storedMessage();
      final (channel, client) = _channel();
      channel.state!.addNewMessage(stored);
      when(() => client.updateMessage(any())).thenThrow(_windowExpired);
      when(() => client.getMessage(stored.id)).thenAnswer(
        (_) async => GetMessageResponse()..message = stored,
      );

      await expectLater(
        channel.updateMessage(stored.copyWith(text: 'Hello, edited')),
        throwsA(_isWindowExpired),
      );

      final message = channel.state!.messages.single;
      expect(message.text, 'Hello');
      expect(message.state.isFailed, isFalse);
    });

    test('fails when the stored copy cannot be loaded', () async {
      final stored = _storedMessage();
      final (channel, client) = _channel();
      channel.state!.addNewMessage(stored);
      when(() => client.updateMessage(any())).thenThrow(_windowExpired);
      when(() => client.getMessage(stored.id)).thenThrow(
        StreamChatNetworkError.raw(code: 0, message: 'No connection'),
      );

      await expectLater(
        channel.updateMessage(stored.copyWith(text: 'Hello, edited')),
        throwsA(_isWindowExpired),
      );

      final message = channel.state!.messages.single;
      expect(message.text, 'Hello, edited');
      expect(message.state.isUpdatingFailed, isTrue);
    });

    test('of a partial update shows the stored copy again', () async {
      final stored = _storedMessage();
      final (channel, client) = _channel();
      channel.state!.addNewMessage(stored);
      when(
        () => client.partialUpdateMessage(
          stored.id,
          set: any(named: 'set'),
          unset: any(named: 'unset'),
          skipEnrichUrl: any(named: 'skipEnrichUrl'),
        ),
      ).thenThrow(_windowExpired);
      when(() => client.getMessage(stored.id)).thenAnswer(
        (_) async => GetMessageResponse()..message = stored,
      );

      await expectLater(
        channel.partialUpdateMessage(stored, set: {'text': 'Hello, edited'}),
        throwsA(_isWindowExpired),
      );

      final message = channel.state!.messages.single;
      expect(message.text, 'Hello');
      expect(message.state.isFailed, isFalse);
    });
  });

  group('a refused delete', () {
    test('shows the message again instead of failing', () async {
      final stored = _storedMessage();
      final (channel, client) = _channel();
      channel.state!.addNewMessage(stored);
      when(() => client.deleteMessage(stored.id)).thenThrow(_windowExpired);

      await expectLater(channel.deleteMessage(stored), throwsA(_isWindowExpired));

      final message = channel.state!.messages.single;
      expect(message.isDeleted, isFalse);
      expect(message.state.isFailed, isFalse);
    });

    test('shows a hard-deleted message again', () async {
      final stored = _storedMessage();
      final (channel, client) = _channel();
      channel.state!.addNewMessage(stored);
      when(
        () => client.deleteMessage(stored.id, hard: true),
      ).thenThrow(_windowExpired);

      await expectLater(
        channel.deleteMessage(stored, hard: true),
        throwsA(_isWindowExpired),
      );

      final message = channel.state!.messages.single;
      expect(message.isDeleted, isFalse);
      expect(message.state.isFailed, isFalse);
    });
  });
}

Message _storedMessage() {
  return Message(
    id: 'message-id',
    text: 'Hello',
    createdAt: DateTime.utc(2026, 12, 16, 12),
    state: MessageState.sent,
  );
}

final _windowExpired = StreamChatNetworkError.raw(
  code: 142,
  message: 'This message can no longer be edited',
  statusCode: 403,
  data: ErrorResponse()
    ..code = 142
    ..message = 'This message can no longer be edited'
    ..statusCode = 403,
);

final _isWindowExpired = isA<StreamChatNetworkError>().having(
  (it) => it.isMessageWindowExpired,
  'isMessageWindowExpired',
  isTrue,
);

(Channel, MockStreamChatClient) _channel() {
  final client = MockStreamChatClient();
  when(
    () => client.detachedLogger(any()),
  ).thenAnswer((invocation) => Logger.detached(invocation.positionalArguments.first as String));
  when(() => client.logger).thenReturn(Logger.detached('client'));
  when(() => client.state).thenReturn(FakeClientState());
  when(() => client.channelDeliveryReporter.submitForDelivery(any())).thenAnswer((_) async {});
  when(() => client.retryPolicy).thenReturn(
    RetryPolicy(shouldRetry: (_, __, ___) => false, delayFactor: Duration.zero),
  );
  final channel = Channel.fromState(
    client,
    ChannelState(
      channel: ChannelModel(type: 'messaging', id: 'message-window'),
    ),
  );
  addTearDown(channel.dispose);
  return (channel, client);
}

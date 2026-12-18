import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../../fakes.dart';
import '../../mocks.dart';

void main() {
  test(
    'a reply the server built before its quoted message was deleted '
    'keeps the deleted quote',
    () {
      final state = _channel().state!;
      final sentAt = DateTime.utc(2026, 12, 18, 12, 13);
      final quoted = Message(id: 'quoted', text: 'Test message', createdAt: sentAt);
      final reply = Message(
        id: 'reply',
        text: 'Alright',
        quotedMessageId: quoted.id,
        quotedMessage: quoted,
        createdAt: sentAt.add(const Duration(seconds: 1)),
        state: MessageState.sending,
      );
      state
        ..addNewMessage(quoted)
        ..addNewMessage(reply)
        ..updateMessage(
          quoted.copyWith(
            type: MessageType.deleted,
            deletedAt: sentAt.add(const Duration(seconds: 2)),
          ),
        )
        ..updateMessage(reply.copyWith(state: MessageState.sent));

      final quote = state.messages.firstWhere((it) => it.id == reply.id).quotedMessage;
      expect(quote?.isDeleted, isTrue);
    },
  );
}

Channel _channel() {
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
      channel: ChannelModel(type: 'messaging', id: 'quoted-message'),
    ),
  );
  addTearDown(channel.dispose);
  return channel;
}

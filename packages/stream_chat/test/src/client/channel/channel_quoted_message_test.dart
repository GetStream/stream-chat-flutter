import 'dart:async';

import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../../fakes.dart';
import '../../mocks.dart';

void main() {
  setUpAll(() => registerFallbackValue(Reaction(type: 'like')));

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
  test('a reaction that fails keeps the deleted quote of its message', () async {
    final channel = _channel();
    final state = channel.state!;
    final sentAt = DateTime.utc(2026, 12, 18, 12, 13);
    final quoted = Message(id: 'quoted', text: 'Test message', createdAt: sentAt);
    final reply = Message(
      id: 'reply',
      text: 'Alright',
      quotedMessageId: quoted.id,
      quotedMessage: quoted,
      createdAt: sentAt.add(const Duration(seconds: 1)),
      state: MessageState.sent,
    );
    state
      ..addNewMessage(quoted)
      ..addNewMessage(reply);
    final response = Completer<SendReactionResponse>();
    when(
      () => channel.client.sendReaction(
        reply.id,
        any(),
        skipPush: any(named: 'skipPush'),
        enforceUnique: any(named: 'enforceUnique'),
      ),
    ).thenAnswer((_) => response.future);

    final sending = channel.sendReaction(reply, Reaction(type: 'like'));
    state.updateMessage(
      quoted.copyWith(
        type: MessageType.deleted,
        deletedAt: sentAt.add(const Duration(seconds: 2)),
      ),
    );
    response.completeError(StreamChatNetworkError.raw(code: 0, message: 'No connection'));
    await expectLater(sending, throwsA(isA<StreamChatNetworkError>()));

    final quote = state.messages.firstWhere((it) => it.id == reply.id).quotedMessage;
    expect(quote?.isDeleted, isTrue);
  });

  test('a thread reply quoting a deleted channel message shows it deleted', () {
    final state = _channel().state!;
    final sentAt = DateTime.utc(2026, 12, 18, 12, 13);
    final quoted = Message(id: 'quoted', text: 'Test message', createdAt: sentAt);
    final threadReply = Message(
      id: 'thread-reply',
      text: 'Alright',
      parentId: 'parent',
      quotedMessageId: quoted.id,
      quotedMessage: quoted,
      createdAt: sentAt.add(const Duration(seconds: 1)),
      state: MessageState.sent,
    );
    state
      ..addNewMessage(quoted)
      ..addNewMessage(threadReply)
      ..updateMessage(
        quoted.copyWith(
          type: MessageType.deleted,
          deletedAt: sentAt.add(const Duration(seconds: 2)),
        ),
      );

    final quote = state.threads['parent']?.single.quotedMessage;
    expect(quote?.isDeleted, isTrue);
  });

  test('a channel message quoting a deleted thread reply shows it deleted', () {
    final state = _channel().state!;
    final sentAt = DateTime.utc(2026, 12, 18, 12, 13);
    final threadReply = Message(
      id: 'thread-reply',
      text: 'In the thread',
      parentId: 'parent',
      createdAt: sentAt,
      state: MessageState.sent,
    );
    final channelMessage = Message(
      id: 'channel-message',
      text: 'Alright',
      quotedMessageId: threadReply.id,
      quotedMessage: threadReply,
      createdAt: sentAt.add(const Duration(seconds: 1)),
      state: MessageState.sent,
    );
    state
      ..addNewMessage(threadReply)
      ..addNewMessage(channelMessage)
      ..updateMessage(
        threadReply.copyWith(
          type: MessageType.deleted,
          deletedAt: sentAt.add(const Duration(seconds: 2)),
        ),
      );

    final quote = state.messages.firstWhere((it) => it.id == channelMessage.id).quotedMessage;
    expect(quote?.isDeleted, isTrue);
  });
  test('a delete quoted in the same list updates the channel state once', () async {
    final state = _channel().state!;
    final sentAt = DateTime.utc(2026, 12, 18, 12, 13);
    final quoted = Message(id: 'quoted', text: 'Test message', createdAt: sentAt);
    final reply = Message(
      id: 'reply',
      text: 'Alright',
      quotedMessageId: quoted.id,
      quotedMessage: quoted,
      createdAt: sentAt.add(const Duration(seconds: 1)),
      state: MessageState.sent,
    );
    state
      ..addNewMessage(quoted)
      ..addNewMessage(reply);
    await pumpEventQueue();
    var updates = 0;
    final subscription = state.channelStateStream.skip(1).listen((_) => updates++);
    addTearDown(subscription.cancel);

    state.updateMessage(
      quoted.copyWith(
        type: MessageType.deleted,
        deletedAt: sentAt.add(const Duration(seconds: 2)),
      ),
    );
    await pumpEventQueue();

    expect(updates, 1);
  });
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

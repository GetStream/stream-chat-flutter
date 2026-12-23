import 'dart:async';

import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../../fakes.dart';
import '../../mocks.dart';

void main() {
  setUpAll(() => registerFallbackValue(Message()));

  test('a failed message deleted while another one is retried is not sent', () async {
    final client = _DeliveringClient();
    final channel = _channel(client);
    final firstRequest = Completer<SendMessageResponse>();
    final requests = _onSend(client, (message, _) {
      if (message.id == 'first') return firstRequest.future;
      return Future.value(_sent(message));
    });
    final first = _failedMessage('first', createdAt: DateTime(2026));
    final second = _failedMessage('second', createdAt: DateTime(2027));
    channel.state!.updateMessage(first);
    channel.state!.updateMessage(second);
    client.handleEvent(Event(type: EventType.connectionRecovered, online: true));
    await pumpEventQueue();

    await channel.deleteMessage(second, hard: true);
    firstRequest.complete(_sent(first));
    await pumpEventQueue();

    expect(requests, ['first']);
    expect(channel.state!.messages.map((it) => it.id), ['first']);
  });

  test('a failed message deleted between its own retries is not sent', () async {
    final client = _DeliveringClient();
    final shouldRetry = Completer<bool>();
    final channel = _channel(client, shouldRetry: () => shouldRetry.future);
    final requests = _onSend(client, (_, __) => Future.error(_networkError));
    await _send(channel, Message(id: 'message', text: 'Hello'));
    await pumpEventQueue();
    final requestsBeforeDelete = requests.length;

    await channel.deleteMessage(channel.state!.messages.single, hard: true);
    shouldRetry.complete(true);
    await pumpEventQueue();

    expect(requests, hasLength(requestsBeforeDelete));
    expect(channel.state!.messages, isEmpty);
  });

  test('a message deleted during a retry that fails stays deleted', () async {
    final client = _DeliveringClient();
    final channel = _channel(client);
    final retry = Completer<SendMessageResponse>();
    final requests = _onSend(client, (_, attempt) {
      return attempt == 2 ? retry.future : Future.error(_networkError);
    });
    await _send(channel, Message(id: 'message', text: 'Hello'));
    await pumpEventQueue();

    await channel.deleteMessage(channel.state!.messages.single, hard: true);
    retry.completeError(_networkError);
    await pumpEventQueue();

    expect(requests, hasLength(2));
    expect(channel.state!.messages, isEmpty);
  });

  test('a message deleted during its last retry stays deleted when it fails', () async {
    final client = _DeliveringClient();
    final channel = _channel(client, shouldRetry: () => false);
    final retry = Completer<SendMessageResponse>();
    _onSend(client, (_, attempt) {
      return attempt == 2 ? retry.future : Future.error(_networkError);
    });
    await _send(channel, Message(id: 'message', text: 'Hello'));
    await pumpEventQueue();

    await channel.deleteMessage(channel.state!.messages.single, hard: true);
    retry.completeError(_networkError);
    await pumpEventQueue();

    expect(channel.state!.messages, isEmpty);
  });

  test('a message deleted during a first send that fails is not retried', () async {
    final client = _DeliveringClient();
    final channel = _channel(client);
    final request = Completer<SendMessageResponse>();
    final requests = _onSend(client, (message, attempt) {
      return attempt == 1 ? request.future : Future.value(_sent(message));
    });
    final sending = _send(channel, Message(id: 'message', text: 'Hello'));
    await pumpEventQueue();

    await channel.deleteMessage(channel.state!.messages.single, hard: true);
    request.completeError(_networkError);
    await sending;
    await pumpEventQueue();

    expect(requests, hasLength(1));
    expect(channel.state!.messages, isEmpty);
  });

  test('a failed message deleted while its retry waits for another send is not sent', () async {
    final client = _DeliveringClient();
    final channel = _channel(client);
    final otherRequest = Completer<SendMessageResponse>();
    final requests = _onSend(client, (message, _) {
      if (message.id == 'other') return otherRequest.future;
      return Future.value(_sent(message));
    });
    channel.state!.updateMessage(_failedMessage('failed', createdAt: DateTime(2026)));
    final other = Message(id: 'other', text: 'Hello');
    final sending = _send(channel, other);
    await pumpEventQueue();
    client.handleEvent(Event(type: EventType.connectionRecovered, online: true));
    await pumpEventQueue();

    final failed = channel.state!.messages.firstWhere((it) => it.id == 'failed');
    await channel.deleteMessage(failed, hard: true);
    otherRequest.complete(_sent(other));
    await sending;
    await pumpEventQueue();

    expect(requests, ['other']);
    expect(channel.state!.messages.map((it) => it.id), ['other']);
  });

  test('a message deleted during a request that succeeds is shown as sent', () async {
    final client = _DeliveringClient();
    final channel = _channel(client);
    final request = Completer<SendMessageResponse>();
    _onSend(client, (_, __) => request.future);
    final message = Message(id: 'message', text: 'Hello');
    final sending = _send(channel, message);
    await pumpEventQueue();

    await channel.deleteMessage(channel.state!.messages.single, hard: true);
    request.complete(_sent(message));
    await sending;

    expect(channel.state!.messages.single.state.isSent, isTrue);
  });

  test('a message sent again after its deletion is retried when it fails', () async {
    final client = _DeliveringClient();
    final channel = _channel(client);
    final requests = _onSend(client, (message, attempt) {
      return attempt == 1 ? Future.error(_networkError) : Future.value(_sent(message));
    });
    final message = Message(id: 'message', text: 'Hello');
    await channel.deleteMessage(message, hard: true);

    await _send(channel, message);
    await pumpEventQueue();

    expect(requests, hasLength(2));
    expect(channel.state!.messages.single.state.isSent, isTrue);
  });

  test('a failed hard delete is retried', () async {
    final client = _DeliveringClient();
    final channel = _channel(client);
    var attempts = 0;
    when(() => client.deleteMessage(any(), hard: true)).thenAnswer((_) async {
      if (++attempts == 1) throw _networkError;
      return EmptyResponse();
    });
    final message = Message(id: 'message', createdAt: DateTime(2026), state: MessageState.sent);
    channel.state!.updateMessage(message);

    await expectLater(channel.deleteMessage(message, hard: true), throwsA(_networkError));
    await pumpEventQueue();

    expect(attempts, 2);
    expect(channel.state!.messages, isEmpty);
  });

  test('a hard delete whose retries all fail brings the message back as failed', () async {
    final client = _DeliveringClient();
    final channel = _channel(client, shouldRetry: () => false);
    when(() => client.deleteMessage(any(), hard: true)).thenThrow(_networkError);
    final message = Message(id: 'message', createdAt: DateTime(2026), state: MessageState.sent);
    channel.state!.updateMessage(message);

    await expectLater(channel.deleteMessage(message, hard: true), throwsA(_networkError));
    await pumpEventQueue();

    expect(channel.state!.messages.single.state.isDeletingFailed, isTrue);
  });
}

// A failure that can be retried.
final _networkError = StreamChatNetworkError.raw(code: -1, message: 'No connection');

Message _failedMessage(String id, {required DateTime createdAt}) {
  return Message(
    id: id,
    text: 'Hello',
    localCreatedAt: createdAt,
    state: MessageState.sendingFailed(skipPush: false, skipEnrichUrl: false),
  );
}

SendMessageResponse _sent(Message message) {
  return SendMessageResponse()..message = message.copyWith(createdAt: DateTime(2026));
}

// Sends [message], ignoring its failure.
Future<void> _send(Channel channel, Message message) async {
  try {
    await channel.sendMessage(message);
  } on StreamChatError catch (_) {}
}

// Answers the send requests with [answer], which is given how many times the
// message was sent. Returns the message ids of the requests as they are made.
List<String> _onSend(
  StreamChatClient client,
  Future<SendMessageResponse> Function(Message message, int attempt) answer,
) {
  final requests = <String>[];
  when(
    () => client.sendMessage(
      any(),
      any(),
      any(),
      skipPush: any(named: 'skipPush'),
      skipEnrichUrl: any(named: 'skipEnrichUrl'),
    ),
  ).thenAnswer((invocation) {
    final message = invocation.positionalArguments.first as Message;
    requests.add(message.id);
    return answer(message, requests.where((it) => it == message.id).length);
  });
  return requests;
}

// A client that delivers the events the SDK raises, as the real one does.
class _DeliveringClient extends MockStreamChatClient {
  @override
  void handleEvent(Event event) => addEvent(event);
}

// A channel created from a state, whose failed requests are retried without a
// delay while [shouldRetry] allows it.
Channel _channel(
  StreamChatClient client, {
  FutureOr<bool> Function()? shouldRetry,
}) {
  when(
    () => client.detachedLogger(any()),
  ).thenAnswer((invocation) => Logger.detached(invocation.positionalArguments.first as String));
  when(() => client.logger).thenReturn(Logger.detached('client'));
  when(() => client.state).thenReturn(FakeClientState());
  when(() => client.channelDeliveryReporter.submitForDelivery(any())).thenAnswer((_) async {});
  when(() => client.retryPolicy).thenReturn(
    RetryPolicy(
      shouldRetry: (_, __, ___) => shouldRetry?.call() ?? true,
      delayFactor: Duration.zero,
    ),
  );
  final channel = Channel.fromState(
    client,
    ChannelState(
      channel: ChannelModel(type: 'messaging', id: 'delete-while-retrying'),
    ),
  );
  addTearDown(channel.dispose);
  return channel;
}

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
    final requests = _onSend(client, (message) {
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
    final requests = _onSend(client, (_) => Future.error(_networkError));
    await _send(channel, Message(id: 'message', text: 'Hello'));
    await pumpEventQueue();
    final requestsBeforeDelete = requests.length;

    await channel.deleteMessage(channel.state!.messages.single, hard: true);
    shouldRetry.complete(true);
    await pumpEventQueue();

    expect(requests, hasLength(requestsBeforeDelete));
    expect(channel.state!.messages, isEmpty);
  });

  test('a failed message deleted before its retries stop does not reappear', () async {
    final client = _DeliveringClient();
    final shouldRetry = Completer<bool>();
    final channel = _channel(client, shouldRetry: () => shouldRetry.future);
    _onSend(client, (_) => Future.error(_networkError));
    await _send(channel, Message(id: 'message', text: 'Hello'));
    await pumpEventQueue();

    await channel.deleteMessage(channel.state!.messages.single, hard: true);
    shouldRetry.complete(false);
    await pumpEventQueue();

    expect(channel.state!.messages, isEmpty);
  });

  test('a failed edit is not sent after its message is deleted', () async {
    final client = _DeliveringClient();
    final shouldRetry = Completer<bool>();
    final channel = _channel(client, shouldRetry: () => shouldRetry.future);
    final edits = _onFailingEdit(client);
    when(() => client.deleteMessage(any(), hard: true)).thenAnswer((_) async => EmptyResponse());
    final message = await _failEdit(channel);
    final editsBeforeDelete = edits.length;

    await channel.deleteMessage(message, hard: true);
    shouldRetry.complete(true);
    await pumpEventQueue();

    expect(edits, hasLength(editsBeforeDelete));
    expect(channel.state!.messages, isEmpty);
  });

  test('a failed delete is retried instead of the failed edit before it', () async {
    final client = _DeliveringClient();
    final shouldRetry = Completer<bool>();
    final channel = _channel(client, shouldRetry: () => shouldRetry.future);
    final edits = _onFailingEdit(client);
    final deletes = _onHardDelete(client, failures: 1);
    final message = await _failEdit(channel);
    final editsBeforeDelete = edits.length;

    await expectLater(
      channel.deleteMessage(message, hard: true),
      throwsA(_networkError),
    );
    shouldRetry.complete(true);
    await pumpEventQueue();

    expect(edits, hasLength(editsBeforeDelete));
    expect(deletes, hasLength(2));
    expect(channel.state!.messages, isEmpty);
  });

  test('a failed edit is not sent after its message is soft deleted', () async {
    final client = _DeliveringClient();
    final shouldRetry = Completer<bool>();
    final channel = _channel(client, shouldRetry: () => shouldRetry.future);
    final edits = _onFailingEdit(client);
    when(() => client.deleteMessage(any())).thenAnswer((_) async => EmptyResponse());
    final message = await _failEdit(channel);
    final editsBeforeDelete = edits.length;

    await channel.deleteMessage(message);
    shouldRetry.complete(true);
    await pumpEventQueue();

    expect(edits, hasLength(editsBeforeDelete));
    expect(channel.state!.messages.single.state.isSoftDeleted, isTrue);
  });

  test('a failed edit is not sent after its message is deleted for me', () async {
    final client = _DeliveringClient();
    final shouldRetry = Completer<bool>();
    final channel = _channel(client, shouldRetry: () => shouldRetry.future);
    final edits = _onFailingEdit(client);
    when(() => client.deleteMessageForMe(any())).thenAnswer((_) async => EmptyResponse());
    final message = await _failEdit(channel);
    final editsBeforeDelete = edits.length;

    await channel.deleteMessageForMe(message);
    shouldRetry.complete(true);
    await pumpEventQueue();

    expect(edits, hasLength(editsBeforeDelete));
    expect(channel.state!.messages.single.state.isDeletedForMe, isTrue);
  });

  test('a failed edit is not sent after its message is hard deleted by someone else', () async {
    final client = _DeliveringClient();
    final shouldRetry = Completer<bool>();
    final channel = _channel(client, shouldRetry: () => shouldRetry.future);
    final edits = _onFailingEdit(client);
    final message = await _failEdit(channel);
    final editsBeforeDelete = edits.length;

    client.handleEvent(
      Event(
        type: EventType.messageDeleted,
        cid: channel.cid,
        message: message,
        hardDelete: true,
      ),
    );
    await pumpEventQueue();
    shouldRetry.complete(true);
    await pumpEventQueue();

    expect(edits, hasLength(editsBeforeDelete));
    expect(channel.state!.messages, isEmpty);
  });

  test('a deleted message does not reappear when the retries of its failed edit stop', () async {
    final client = _DeliveringClient();
    final shouldRetry = Completer<bool>();
    final channel = _channel(client, shouldRetry: () => shouldRetry.future);
    _onFailingEdit(client);
    _onHardDelete(client, failures: 1);
    final message = await _failEdit(channel);
    await expectLater(
      channel.deleteMessage(message, hard: true),
      throwsA(_networkError),
    );
    final shown = <Message>[];
    final subscription = channel.state!.messagesStream.listen(shown.addAll);
    addTearDown(subscription.cancel);

    shouldRetry.complete(false);
    await pumpEventQueue();

    expect(shown, isEmpty);
  });

  test('a hard delete that keeps failing is retried up to the limit', () async {
    final client = _DeliveringClient();
    final channel = _channel(client);
    final deletes = _onHardDelete(client, failures: 20);
    final message = _sentMessage();
    channel.state!.updateMessage(message);

    await expectLater(channel.deleteMessage(message, hard: true), throwsA(_networkError));
    await pumpEventQueue(times: 200);

    // The delete itself, then its retries.
    expect(deletes, hasLength(1 + client.retryPolicy.maxRetryAttempts));
  });

  test('a hard delete whose retries all fail brings the message back as failed', () async {
    final client = _DeliveringClient();
    final channel = _channel(client, shouldRetry: () => false);
    _onHardDelete(client, failures: 20);
    final message = _sentMessage();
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

Message _sentMessage() {
  return Message(
    id: 'message',
    text: 'Hello',
    createdAt: DateTime(2026),
    state: MessageState.sent,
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

// Edits a sent message and waits for the edit to fail and be queued. Returns
// the message with its failed edit.
Future<Message> _failEdit(Channel channel) async {
  final message = _sentMessage();
  channel.state!.updateMessage(message);
  await expectLater(
    channel.updateMessage(message.copyWith(text: 'Edited')),
    throwsA(_networkError),
  );
  await pumpEventQueue();
  return channel.state!.messages.single;
}

// Fails the edit requests. Returns the message ids of the requests as they
// are made.
List<String> _onFailingEdit(StreamChatClient client) {
  final requests = <String>[];
  when(
    () => client.updateMessage(
      any(),
      skipPush: any(named: 'skipPush'),
      skipEnrichUrl: any(named: 'skipEnrichUrl'),
    ),
  ).thenAnswer((invocation) async {
    requests.add((invocation.positionalArguments.first as Message).id);
    throw _networkError;
  });
  return requests;
}

// Fails the first [failures] hard delete requests, then lets them succeed so
// that a test cannot retry forever. Returns the message ids of the requests as
// they are made.
List<String> _onHardDelete(StreamChatClient client, {required int failures}) {
  final requests = <String>[];
  when(() => client.deleteMessage(any(), hard: true)).thenAnswer((invocation) async {
    requests.add(invocation.positionalArguments.first as String);
    if (requests.length <= failures) throw _networkError;
    return EmptyResponse();
  });
  return requests;
}

// Answers the send requests with [answer]. Returns the message ids of the
// requests as they are made.
List<String> _onSend(
  StreamChatClient client,
  Future<SendMessageResponse> Function(Message message) answer,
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
    return answer(message);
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

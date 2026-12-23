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

  test('a failed message deleted before its retries stop does not reappear', () async {
    final client = _DeliveringClient();
    final shouldRetry = Completer<bool>();
    final channel = _channel(client, shouldRetry: () => shouldRetry.future);
    _onSend(client, (_, __) => Future.error(_networkError));
    await _send(channel, Message(id: 'message', text: 'Hello'));
    await pumpEventQueue();

    await channel.deleteMessage(channel.state!.messages.single, hard: true);
    shouldRetry.complete(false);
    await pumpEventQueue();

    expect(channel.state!.messages, isEmpty);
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

  test('a failed edit is not sent after its message is deleted', () async {
    final client = _DeliveringClient();
    final shouldRetry = Completer<bool>();
    final channel = _channel(client, shouldRetry: () => shouldRetry.future);
    final edits = _onEdit(client, () => Future.error(_networkError));
    when(() => client.deleteMessage(any(), hard: true)).thenAnswer((_) async => EmptyResponse());
    final message = _sentMessage();
    channel.state!.updateMessage(message);
    await _edit(channel, message.copyWith(text: 'Edited'));
    await pumpEventQueue();
    final editsBeforeDelete = edits.length;

    await channel.deleteMessage(channel.state!.messages.single, hard: true);
    shouldRetry.complete(true);
    await pumpEventQueue();

    expect(edits, hasLength(editsBeforeDelete));
    expect(channel.state!.messages, isEmpty);
  });

  test('a failed delete is retried instead of the failed edit before it', () async {
    final client = _DeliveringClient();
    final shouldRetry = Completer<bool>();
    final channel = _channel(client, shouldRetry: () => shouldRetry.future);
    final edits = _onEdit(client, () => Future.error(_networkError));
    var deletes = 0;
    when(() => client.deleteMessage(any(), hard: true)).thenAnswer((_) async {
      deletes += 1;
      if (deletes == 1) throw _networkError;
      return EmptyResponse();
    });
    final message = _sentMessage();
    channel.state!.updateMessage(message);
    await _edit(channel, message.copyWith(text: 'Edited'));
    await pumpEventQueue();
    final editsBeforeDelete = edits.length;

    await expectLater(
      channel.deleteMessage(channel.state!.messages.single, hard: true),
      throwsA(_networkError),
    );
    shouldRetry.complete(true);
    await pumpEventQueue();

    expect(edits, hasLength(editsBeforeDelete));
    expect(deletes, 2);
    expect(channel.state!.messages, isEmpty);
  });

  test('a failed edit is not sent after its message is soft deleted', () async {
    final client = _DeliveringClient();
    final shouldRetry = Completer<bool>();
    final channel = _channel(client, shouldRetry: () => shouldRetry.future);
    final edits = _onEdit(client, () => Future.error(_networkError));
    when(() => client.deleteMessage(any())).thenAnswer((_) async => EmptyResponse());
    final message = _sentMessage();
    channel.state!.updateMessage(message);
    await _edit(channel, message.copyWith(text: 'Edited'));
    await pumpEventQueue();
    final editsBeforeDelete = edits.length;

    await channel.deleteMessage(channel.state!.messages.single);
    shouldRetry.complete(true);
    await pumpEventQueue();

    expect(edits, hasLength(editsBeforeDelete));
    expect(channel.state!.messages.single.state.isSoftDeleted, isTrue);
  });

  test('a failed edit is not sent after its message is deleted for me', () async {
    final client = _DeliveringClient();
    final shouldRetry = Completer<bool>();
    final channel = _channel(client, shouldRetry: () => shouldRetry.future);
    final edits = _onEdit(client, () => Future.error(_networkError));
    when(() => client.deleteMessageForMe(any())).thenAnswer((_) async => EmptyResponse());
    final message = _sentMessage();
    channel.state!.updateMessage(message);
    await _edit(channel, message.copyWith(text: 'Edited'));
    await pumpEventQueue();
    final editsBeforeDelete = edits.length;

    await channel.deleteMessageForMe(channel.state!.messages.single);
    shouldRetry.complete(true);
    await pumpEventQueue();

    expect(edits, hasLength(editsBeforeDelete));
    expect(channel.state!.messages.single.state.isDeletedForMe, isTrue);
  });

  test('a deleted message does not reappear when the retries of its failed edit stop', () async {
    final client = _DeliveringClient();
    final shouldRetry = Completer<bool>();
    final channel = _channel(client, shouldRetry: () => shouldRetry.future);
    _onEdit(client, () => Future.error(_networkError));
    var deletes = 0;
    when(() => client.deleteMessage(any(), hard: true)).thenAnswer((_) async {
      deletes += 1;
      if (deletes == 1) throw _networkError;
      return EmptyResponse();
    });
    final message = _sentMessage();
    channel.state!.updateMessage(message);
    await _edit(channel, message.copyWith(text: 'Edited'));
    await pumpEventQueue();
    await expectLater(
      channel.deleteMessage(channel.state!.messages.single, hard: true),
      throwsA(_networkError),
    );
    final shown = <Message>[];
    final subscription = channel.state!.messagesStream.listen(shown.addAll);
    addTearDown(subscription.cancel);

    shouldRetry.complete(false);
    await pumpEventQueue();

    expect(shown, isEmpty);
  });

  test('a failed hard delete is retried', () async {
    final client = _DeliveringClient();
    final channel = _channel(client);
    var attempts = 0;
    when(() => client.deleteMessage(any(), hard: true)).thenAnswer((_) async {
      attempts += 1;
      if (attempts == 1) throw _networkError;
      return EmptyResponse();
    });
    final message = _sentMessage();
    channel.state!.updateMessage(message);

    await expectLater(channel.deleteMessage(message, hard: true), throwsA(_networkError));
    await pumpEventQueue();

    expect(attempts, 2);
    expect(channel.state!.messages, isEmpty);
  });

  test('a hard delete that keeps failing is retried up to the limit', () async {
    final client = _DeliveringClient();
    final channel = _channel(client);
    var deletes = 0;
    when(() => client.deleteMessage(any(), hard: true)).thenAnswer((_) async {
      deletes += 1;
      // Ends the test if the retries never stop.
      if (deletes > 20) return EmptyResponse();
      throw _networkError;
    });
    final message = _sentMessage();
    channel.state!.updateMessage(message);

    await expectLater(channel.deleteMessage(message, hard: true), throwsA(_networkError));
    await pumpEventQueue(times: 200);

    // The delete itself, then its retries.
    expect(deletes, 1 + client.retryPolicy.maxRetryAttempts);
  });

  test('a hard delete whose retries all fail brings the message back as failed', () async {
    final client = _DeliveringClient();
    final channel = _channel(client, shouldRetry: () => false);
    var deletes = 0;
    when(() => client.deleteMessage(any(), hard: true)).thenAnswer((_) async {
      deletes += 1;
      // Ends the test if the retries never stop.
      if (deletes > 20) return EmptyResponse();
      throw _networkError;
    });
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

// Edits [message], ignoring its failure.
Future<void> _edit(Channel channel, Message message) async {
  try {
    await channel.updateMessage(message);
  } on StreamChatError catch (_) {}
}

// Answers the edit requests with [answer]. Returns the message ids of the
// requests as they are made.
List<String> _onEdit(
  StreamChatClient client,
  Future<UpdateMessageResponse> Function() answer,
) {
  final requests = <String>[];
  when(
    () => client.updateMessage(
      any(),
      skipPush: any(named: 'skipPush'),
      skipEnrichUrl: any(named: 'skipEnrichUrl'),
    ),
  ).thenAnswer((invocation) {
    requests.add((invocation.positionalArguments.first as Message).id);
    return answer();
  });
  return requests;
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

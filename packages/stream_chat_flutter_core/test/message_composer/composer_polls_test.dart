import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('sendPoll creates the poll and sends it with its id', () async {
    final channel = FakeChannel();
    final composer = _composer(channel);

    final result = await composer.sendPoll(_poll());

    expect(result, isA<SendSucceeded>());
    expect(channel.client.createdPolls.single.name, 'Lunch?');
    expect(channel.sent.single.message.pollId, channel.client.createdPolls.single.id);
  });

  test('sendPoll leaves what is being written', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'still writing');

    await composer.sendPoll(_poll());

    expect(composer.value.text, 'still writing');
    expect(channel.sent.single.message.text, isNull);
  });

  test('sendPoll whose poll cannot be created fails with nothing sent', () async {
    final channel = FakeChannel();
    channel.client.createPollError = StateError('rejected');
    final composer = _composer(channel);

    final result = await composer.sendPoll(_poll());

    expect(result, isA<SendFailed>());
    expect(channel.sent, isEmpty);
  });

  test('onSend sees the poll before it is created, and may change it', () async {
    final channel = FakeChannel();
    final config = StreamMessageComposerConfig(
      interceptors: [
        HookInterceptor(
          send: (details) => details.message.copyWith(poll: details.message.poll?.copyWith(name: 'Dinner?')),
        ),
      ],
    );
    final composer = _composer(channel, config: config);

    await composer.sendPoll(_poll());

    expect(channel.client.createdPolls.single.name, 'Dinner?');
  });

  test('onSend is told the send is of a poll', () async {
    final kinds = <MessageComposerSendKind>[];
    final config = StreamMessageComposerConfig(
      interceptors: [
        HookInterceptor(
          send: (details) {
            kinds.add(details.kind);
            return details.message;
          },
        ),
      ],
    );
    final composer = _composer(FakeChannel(), config: config);

    await composer.sendPoll(_poll());

    expect(kinds, [MessageComposerSendKind.poll]);
  });

  test('a poll canceled by onSend is not created', () async {
    final channel = FakeChannel();
    final config = StreamMessageComposerConfig(interceptors: [HookInterceptor(send: (_) => null)]);
    final composer = _composer(channel, config: config);

    expect(await composer.sendPoll(_poll()), const SendCanceled());
    expect(channel.client.createdPolls, isEmpty);
  });

  test('sendPoll is refused in a thread', () async {
    final composer = _composer(FakeChannel(), parentId: 'parent');

    expect(await composer.sendPoll(_poll()), const SendBlocked(SendBlockedReason.unavailable));
  });

  test('sendPoll is refused while editing', () async {
    final composer = _composer(FakeChannel())..edit(sentMessage());

    expect(await composer.sendPoll(_poll()), const SendBlocked(SendBlockedReason.unavailable));
  });

  test('sendPoll is refused when polls are off for the channel', () async {
    final composer = _composer(FakeChannel(polls: false));

    expect(await composer.sendPoll(_poll()), const SendBlocked(SendBlockedReason.unavailable));
  });

  test('sendPoll is refused before the channel is created', () async {
    final channel = FakeChannel(created: false);
    final composer = _composer(channel);

    expect(await composer.sendPoll(_poll()), const SendBlocked(SendBlockedReason.unavailable));
    expect(channel.client.createdPolls, isEmpty);
  });

  test('sendPoll is refused without the right to send polls', () async {
    final composer = _composer(FakeChannel(capabilities: const [ChannelCapability.sendMessage]));

    expect(await composer.sendPoll(_poll()), const SendBlocked(SendBlockedReason.noPermission));
  });

  test('sendPoll waits for slow mode', () async {
    final composer = _composer(FakeChannel(cooldown: 10), text: 'first');
    await composer.sendMessage();

    expect(await composer.sendPoll(_poll()), const SendBlocked(SendBlockedReason.slowModeActive));
  });

  test('sendPoll says a poll waits in a frozen channel because it is frozen', () async {
    final composer = _composer(FakeChannel(frozen: true));

    expect(await composer.sendPoll(_poll()), const SendBlocked(SendBlockedReason.frozen));
  });

  test('sendPoll refuses a poll that breaks the poll rules', () async {
    final channel = FakeChannel();
    const config = StreamMessageComposerConfig(pollConfig: PollConfig(optionsRange: (min: 3, max: null)));
    final composer = _composer(channel, config: config);

    expect(await composer.sendPoll(_poll()), const SendBlocked(SendBlockedReason.invalid));
    expect(channel.client.createdPolls, isEmpty);
  });

  test('capabilities allow polls in a channel with polls', () {
    final composer = _composer(FakeChannel());

    expect(composer.capabilities.value.canSendPoll, isTrue);
  });

  test('capabilities refuse polls before the channel is created', () {
    final composer = _composer(FakeChannel(created: false));

    expect(composer.capabilities.value.canSendPoll, isFalse);
  });
}

Poll _poll() => Poll(
  name: 'Lunch?',
  options: const [
    PollOption(text: 'Pizza'),
    PollOption(text: 'Salad'),
  ],
);

StreamMessageComposerController _composer(
  FakeChannel channel, {
  StreamMessageComposerConfig config = const StreamMessageComposerConfig(),
  String? parentId,
  String? text,
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    config: config,
    parentId: parentId,
    value: MessageComposerValue(text: text ?? ''),
  );
  addTearDown(composer.dispose);
  return composer;
}

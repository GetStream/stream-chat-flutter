import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';

void main() {
  test('sendPoll creates the poll', () async {
    final channel = FakeChannel();
    final composer = _composer(channel);

    await composer.sendPoll(_poll());

    expect(channel.client.createdPolls.single.name, 'Lunch?');
  });

  test("sendPoll sends a message with the poll's id", () async {
    final channel = FakeChannel();
    final composer = _composer(channel);

    await composer.sendPoll(_poll());

    expect(channel.sent.single.message.pollId, channel.client.createdPolls.single.id);
  });

  test('sendPoll leaves what is being written', () async {
    final composer = _composer(FakeChannel(), text: 'still writing');

    await composer.sendPoll(_poll());

    expect(composer.value.text, 'still writing');
  });

  test('sendPoll sends none of what is being written', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'still writing');

    await composer.sendPoll(_poll());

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
    // Slow mode starts once the sent message's time arrives.
    await pumpEventQueue();

    expect(await composer.sendPoll(_poll()), const SendBlocked(SendBlockedReason.slowModeActive));
  });

  test('sendPoll is refused as frozen in a frozen channel', () async {
    // A frozen channel takes the right to send polls away too.
    final capabilities = [...allCapabilities]..remove(ChannelCapability.sendPoll);
    final composer = _composer(FakeChannel(frozen: true, capabilities: capabilities));

    expect(await composer.sendPoll(_poll()), const SendBlocked(SendBlockedReason.frozen));
  });

  test('sendPoll is refused as banned for a banned user', () async {
    final channel = FakeChannel();
    final composer = _composer(channel);
    // A ban takes the right to send polls away too.
    channel
      ..capabilities = ([...allCapabilities]..remove(ChannelCapability.sendPoll))
      ..banCurrentUser();
    await pumpEventQueue();

    expect(await composer.sendPoll(_poll()), const SendBlocked(SendBlockedReason.banned));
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
  String? parentId,
  String? text,
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    parentId: parentId,
    value: MessageComposerValue(text: text ?? ''),
  );
  addTearDown(composer.dispose);
  return composer;
}

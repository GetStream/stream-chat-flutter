// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';

void main() {
  test('canSend is true once the message has text', () {
    final composer = _composer(FakeChannel(), text: 'hi');

    expect(composer.canSend, isTrue);
  });

  test('sendBlockedReason reports an empty message', () {
    final composer = _composer(FakeChannel());

    expect(composer.sendBlockedReason, SendBlockedReason.empty);
  });

  test('canSend follows the text as it is typed', () {
    final composer = _composer(FakeChannel());

    composer.textEditingController.text = 'h';

    expect(composer.canSend, isTrue);
  });

  test('canSend is false in a frozen channel', () {
    final composer = _composer(FakeChannel(frozen: true), text: 'hi');

    expect(composer.canSend, isFalse);
  });

  test('sendMessage while banned is blocked', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi');
    channel.banCurrentUser();
    await pumpEventQueue();

    final result = await composer.sendMessage();

    expect(result, const SendBlocked(SendBlockedReason.banned));
  });

  test('sendBlockedReason reports a link the channel does not allow', () {
    final composer = _composer(
      FakeChannel(capabilities: const [ChannelCapability.sendMessage]),
      text: 'see https://getstream.io',
    );

    expect(composer.sendBlockedReason, SendBlockedReason.linksNotAllowed);
  });

  test('sendMessage of a link the channel does not allow is blocked', () async {
    final composer = _composer(
      FakeChannel(capabilities: const [ChannelCapability.sendMessage]),
      text: 'see https://getstream.io',
    );

    expect(await composer.sendMessage(), const SendBlocked(SendBlockedReason.linksNotAllowed));
  });

  test('sendBlockedReason counts a domain written without a scheme as a link', () {
    final composer = _composer(
      FakeChannel(capabilities: const [ChannelCapability.sendMessage]),
      text: 'watch youtube.com',
    );

    expect(composer.sendBlockedReason, SendBlockedReason.linksNotAllowed);
  });

  test('sendBlockedReason reports the reason the validator gives', () {
    const tooLong = SendBlockedReason('tooLong');
    final config = StreamMessageComposerConfig(
      validator: (details) => details.value.text.length > 3 ? tooLong : null,
    );
    final composer = _composer(FakeChannel(), config: config, text: 'too long');

    expect(composer.sendBlockedReason, tooLong);
  });

  test('the validator receives the value with its text', () {
    final texts = <String>[];
    final config = StreamMessageComposerConfig(
      validator: (details) {
        texts.add(details.value.text);
        return null;
      },
    );
    final composer = _composer(FakeChannel(), config: config);

    composer.textEditingController.text = 'checked';

    expect(composer.sendBlockedReason, isNull);
    expect(texts.last, 'checked');
  });

  test('sendMessage of a message the validator rejects is blocked with its reason', () async {
    final config = StreamMessageComposerConfig(validator: (_) => SendBlockedReason.invalid);
    final composer = _composer(FakeChannel(), config: config, text: 'hi');

    final result = await composer.sendMessage();

    expect(result, const SendBlocked(SendBlockedReason.invalid));
  });

  test('an empty message is reported as empty before the validator', () {
    final config = StreamMessageComposerConfig(validator: (_) => const SendBlockedReason('never'));
    final composer = _composer(FakeChannel(), config: config);

    expect(composer.sendBlockedReason, SendBlockedReason.empty);
  });

  test("sendBlockedReason gives the channel's reason before the validator's", () {
    final config = StreamMessageComposerConfig(validator: (_) => const SendBlockedReason('never'));
    final composer = _composer(FakeChannel(frozen: true), config: config, text: 'hi');

    expect(composer.sendBlockedReason, SendBlockedReason.frozen);
  });

  test("sendMessage is refused with the channel's reason before the validator's", () async {
    final config = StreamMessageComposerConfig(validator: (_) => const SendBlockedReason('never'));
    final composer = _composer(FakeChannel(frozen: true), config: config, text: 'hi');

    expect(await composer.sendMessage(), const SendBlocked(SendBlockedReason.frozen));
  });

  test('a channel change does not run the validator', () async {
    final channel = FakeChannel();
    var validations = 0;
    _composer(
      channel,
      config: StreamMessageComposerConfig(
        validator: (_) {
          validations += 1;
          return null;
        },
      ),
      text: 'hi',
    );
    await pumpEventQueue();
    final before = validations;

    channel.state!.notifyChanged();
    await pumpEventQueue();

    expect(validations, before);
  });
}

StreamMessageComposerController _composer(
  FakeChannel channel, {
  StreamMessageComposerConfig config = const StreamMessageComposerConfig(),
  String? text,
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    config: config,
    value: MessageComposerValue(text: text ?? ''),
  );
  addTearDown(composer.dispose);
  return composer;
}

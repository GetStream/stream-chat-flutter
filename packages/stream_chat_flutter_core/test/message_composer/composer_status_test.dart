// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('status allows sending once the message has text', () {
    final composer = _composer(FakeChannel(), text: 'hi');

    expect(composer.canSend, isTrue);
  });

  test('status reports an empty message', () {
    final composer = _composer(FakeChannel());

    expect(composer.sendBlockedReason, SendBlockedReason.empty);
  });

  test('status follows the text as it is typed', () {
    final composer = _composer(FakeChannel());

    composer.textEditingController.text = 'h';

    expect(composer.canSend, isTrue);
  });

  test('status reports a frozen channel before anything is written', () {
    final composer = _composer(FakeChannel(frozen: true));

    expect(composer.capabilities.value.isFrozen, isTrue);
  });

  test('status reports a channel frozen while writing', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi');

    channel.changeSettings(frozen: true);
    await pumpEventQueue();

    expect(composer.capabilities.value.isFrozen, isTrue);
  });

  test('status reports a ban while writing', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi');

    channel.banCurrentUser();
    await pumpEventQueue();

    expect(composer.capabilities.value.isBanned, isTrue);
  });

  test('sendMessage while banned is blocked', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi');
    channel.banCurrentUser();
    await pumpEventQueue();

    final result = await composer.sendMessage();

    expect(result, const SendBlocked(SendBlockedReason.banned));
  });

  test('status reports a missing right to send messages', () {
    final composer = _composer(FakeChannel(capabilities: const [ChannelCapability.uploadFile]), text: 'hi');

    expect(composer.capabilities.value.canSendMessage, isFalse);
  });

  test('status follows capabilities that change while writing', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi');

    channel.capabilities = const [ChannelCapability.readEvents];
    await pumpEventQueue();

    expect(composer.capabilities.value.canSendMessage, isFalse);
  });

  test('status allows a thread reply with the right to reply alone', () {
    final channel = FakeChannel(capabilities: const [ChannelCapability.sendReply]);
    final composer = _composer(
      channel,
      parentId: 'parent',
      text: 'hi',
    );

    expect(composer.capabilities.value.canWrite, isTrue);
  });

  test('status refuses a thread reply without the right to reply', () {
    final channel = FakeChannel(capabilities: const [ChannelCapability.sendMessage]);
    final composer = _composer(channel, parentId: 'parent', text: 'hi');

    expect(composer.capabilities.value.canSendMessage, isFalse);
  });

  test('a link the channel does not allow stops sending, and send says why', () async {
    final composer = _composer(
      FakeChannel(capabilities: const [ChannelCapability.sendMessage]),
      text: 'see https://getstream.io',
    );

    expect(composer.sendBlockedReason, SendBlockedReason.linksNotAllowed);
    expect(await composer.sendMessage(), const SendBlocked(SendBlockedReason.linksNotAllowed));
  });

  test('a domain written without a scheme is a link the channel may not allow', () {
    final composer = _composer(
      FakeChannel(capabilities: const [ChannelCapability.sendMessage]),
      text: 'watch youtube.com',
    );

    expect(composer.sendBlockedReason, SendBlockedReason.linksNotAllowed);
  });

  test('a validator that throws makes the message invalid rather than breaking the composer', () async {
    final config = StreamMessageComposerConfig(validator: (_) => throw StateError('bug'));
    final composer = _composer(FakeChannel(), config: config);

    composer.textEditingController.text = 'hi';

    expect(composer.sendBlockedReason, SendBlockedReason.invalid);
    expect(await composer.sendMessage(), const SendBlocked(SendBlockedReason.invalid));
  });

  test('status reports the reason the validator gives', () {
    const tooLong = SendBlockedReason('tooLong');
    final config = StreamMessageComposerConfig(validator: (details) => details.value.text.length > 3 ? tooLong : null);
    final composer = _composer(FakeChannel(), config: config, text: 'too long');

    expect(composer.sendBlockedReason, tooLong);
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

  test("sendBlockedReason matches what sendMessage returns, the channel's reason before the validator's", () async {
    final config = StreamMessageComposerConfig(validator: (_) => const SendBlockedReason('never'));
    final composer = _composer(FakeChannel(frozen: true), config: config, text: 'hi');

    expect(composer.sendBlockedReason, SendBlockedReason.frozen);
    expect(await composer.sendMessage(), const SendBlocked(SendBlockedReason.frozen));
  });

  test('canSend is false in a frozen channel', () {
    final composer = _composer(FakeChannel(frozen: true), text: 'hi');

    expect(composer.canSend, isFalse);
  });

  test('capabilities give the slow mode wait', () {
    final composer = _composer(FakeChannel(cooldown: 10));

    expect(composer.capabilities.value.slowModeDuration, const Duration(seconds: 10));
  });

  test('capabilities give no slow mode wait to a user who may skip it', () {
    final channel = FakeChannel(
      cooldown: 10,
      capabilities: [...allCapabilities, ChannelCapability.skipSlowMode],
    );
    final composer = _composer(channel);

    expect(composer.capabilities.value.slowModeDuration, Duration.zero);
  });

  test('capabilities give no slow mode wait before the channel is created', () {
    final composer = _composer(FakeChannel(cooldown: 10, created: false));

    expect(composer.capabilities.value.slowModeDuration, Duration.zero);
  });

  test('status allows uploads with the right to upload files', () {
    final composer = _composer(FakeChannel());

    expect(composer.capabilities.value.canUploadFile, isTrue);
  });

  test('status refuses uploads without the right to upload files', () {
    final composer = _composer(FakeChannel(capabilities: const [ChannelCapability.sendMessage]));

    expect(composer.capabilities.value.canUploadFile, isFalse);
  });

  test('status refuses links without the right to send links', () {
    final composer = _composer(FakeChannel(capabilities: const [ChannelCapability.sendMessage]));

    expect(composer.capabilities.value.canSendLinks, isFalse);
  });

  test('capabilities preview links where links are allowed and the channel enriches them', () {
    final previewing = _composer(FakeChannel()).capabilities.value.canPreviewLinks;
    final notEnriching = _composer(FakeChannel(urlEnrichment: false)).capabilities.value.canPreviewLinks;
    final noLinks = _composer(FakeChannel(capabilities: const [ChannelCapability.sendMessage]));
    final notCreated = _composer(FakeChannel(created: false)).capabilities.value.canPreviewLinks;

    expect(
      (previewing, notEnriching, noLinks.capabilities.value.canPreviewLinks, notCreated),
      (true, false, false, false),
    );
  });

  test('a change in the channel that the status does not read does not run the validator', () async {
    final channel = FakeChannel();
    var validations = 0;
    final composer = _composer(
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
    composer.dispose();
  });
}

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

// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('status allows sending on a channel that has not been created yet', () {
    final composer = _composer(FakeChannel(created: false), text: 'hi');

    expect(composer.canSend, isTrue);
  });

  test('sendMessage creates the channel before sending', () async {
    final channel = FakeChannel(created: false);
    final composer = _composer(channel, text: 'first message');

    await composer.sendMessage();

    expect((channel.watchCalls, channel.sent.single.message.text), (1, 'first message'));
  });

  test('sendMessage does not create a channel that exists', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi');

    await composer.sendMessage();

    expect(channel.watchCalls, 0);
  });

  test('sendMessage fails and keeps the text when the channel cannot be created', () async {
    final channel = FakeChannel(created: false)..watchError = StateError('offline');
    final composer = _composer(channel, text: 'first message');

    final result = await composer.sendMessage();

    expect(result, isA<SendFailed>());
    expect(composer.value.text, 'first message');
  });

  test('sendMessage after a failed creation creates the channel and sends', () async {
    final channel = FakeChannel(created: false)..watchError = StateError('offline');
    final composer = _composer(channel, text: 'first message');
    await composer.sendMessage();

    await composer.sendMessage();

    expect(channel.sent.single.message.text, 'first message');
  });

  test('a channel created by a send after a failed creation is followed for slow mode', () async {
    final channel = FakeChannel(created: false, cooldown: 10)..watchError = StateError('offline');
    final composer = _composer(channel, text: 'first message');
    await composer.sendMessage();

    await composer.sendMessage();
    await pumpEventQueue();

    expect(composer.isSlowModeActive, isTrue);
  });

  test('a channel created by a send after a failed creation is followed for its capabilities', () async {
    final channel = FakeChannel(created: false)..watchError = StateError('offline');
    final composer = _composer(channel, text: 'first message');
    await composer.sendMessage();
    await composer.sendMessage();
    await pumpEventQueue();

    channel.capabilities = [...allCapabilities]..remove(ChannelCapability.sendMessage);
    await pumpEventQueue();

    expect(composer.capabilities.value.canSendMessage, isFalse);
  });

  test('sendMessage checks the channel again once it is created', () async {
    final channel = FakeChannel(created: false, frozen: true);
    final composer = _composer(channel, text: 'first message');

    final result = await composer.sendMessage();

    expect(result, const SendBlocked(SendBlockedReason.frozen));
  });

  test("a send that creates the channel is checked against the created channel's capabilities", () async {
    final channel = FakeChannel(created: false, frozen: true);
    final composer = _composer(channel, text: 'hi');

    final result = await composer.sendMessage();

    expect(result, const SendBlocked(SendBlockedReason.frozen));
    expect(composer.capabilities.value.isFrozen, isTrue);
    expect(channel.sent, isEmpty);
  });

  test('sendMessage refuses a link the created channel does not allow', () async {
    final capabilities = [...allCapabilities]..remove(ChannelCapability.sendLinks);
    final channel = FakeChannel(created: false, capabilities: capabilities);
    final composer = _composer(channel, text: 'see https://getstream.io');

    final result = await composer.sendMessage();

    expect(result, const SendBlocked(SendBlockedReason.linksNotAllowed));
    expect(channel.sent, isEmpty);
  });

  test('sendMessage refuses files the created channel does not allow', () async {
    final capabilities = [...allCapabilities]..remove(ChannelCapability.uploadFile);
    final channel = FakeChannel(created: false, capabilities: capabilities);
    final composer = _composer(channel);
    await composer.addAttachments([
      Attachment(
        type: AttachmentType.file,
        file: AttachmentFile(path: '/picked/a.pdf', size: 100),
      ),
    ]);

    final result = await composer.sendMessage();

    expect(result, const SendBlocked(SendBlockedReason.filesNotAllowed));
    expect(channel.sent, isEmpty);
  });

  test('sendMessage refuses a message the channel froze while onSend ran', () async {
    final channel = FakeChannel();
    final config = StreamMessageComposerConfig(
      interceptors: [
        HookInterceptor(
          send: (details) {
            channel.changeSettings(frozen: true);
            return details.message;
          },
        ),
      ],
    );
    final composer = StreamMessageComposerController(
      channel: channel,
      config: config,
      value: const MessageComposerValue(text: 'hi'),
    );
    addTearDown(composer.dispose);

    final result = await composer.sendMessage();

    expect(result, const SendBlocked(SendBlockedReason.frozen));
    expect(composer.value.text, 'hi');
  });

  test('sendMessage sends an attachment without a file to a created channel that does not allow uploads', () async {
    final capabilities = [...allCapabilities]..remove(ChannelCapability.uploadFile);
    final channel = FakeChannel(created: false, capabilities: capabilities);
    final composer = _composer(channel, text: 'look');
    composer.value = composer.value.copyWith(attachments: [Attachment(type: 'custom')]);

    final result = await composer.sendMessage();

    expect(result, isA<SendSucceeded>());
  });

  test('typing reports keystrokes once the channel is created', () async {
    final channel = FakeChannel(created: false);
    final composer = _composer(channel, text: 'first');
    await composer.sendMessage();

    composer.textEditingController.text = 'second';

    expect(channel.keyStrokes, [null]);
  });

  test('typing reports no keystrokes before the channel is created', () {
    final channel = FakeChannel(created: false);
    final composer = _composer(channel);

    composer.textEditingController.text = 'h';

    expect(channel.keyStrokes, isEmpty);
  });

  test('a channel created elsewhere starts the channel work', () async {
    final channel = FakeChannel(created: false);
    final composer = _composer(channel);

    await channel.watch();
    await pumpEventQueue();
    composer.textEditingController.text = 'h';

    expect(channel.keyStrokes, [null]);
  });

  test('dispose saves no draft for a channel that was never created', () async {
    final channel = FakeChannel(created: false);

    StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'unfinished'),
    ).dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
  });

  test('a channel created elsewhere gets the status it allows', () async {
    final channel = FakeChannel(created: false, frozen: true);
    final composer = _composer(channel, text: 'hi');

    await channel.watch();
    await pumpEventQueue();

    expect(composer.capabilities.value.isFrozen, isTrue);
  });
}

StreamMessageComposerController _composer(FakeChannel channel, {String? text}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    value: MessageComposerValue(text: text ?? ''),
  );
  addTearDown(composer.dispose);
  return composer;
}

// ignore_for_file: cascade_invocations

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('an edited bounced message is sent as a new message', () async {
    final channel = FakeChannel();
    final bounced = _bounced(text: 'bad word');
    channel.state!.messages = [bounced];
    final composer = _composer(channel)..edit(bounced);
    composer.textEditingController.text = 'kind words';

    final result = await composer.sendMessage();

    expect(result, isA<SendSucceeded>());
    expect(channel.updated, isEmpty);
    expect(channel.sent.single.message.id, 'bounced-1');
    expect(channel.sent.single.message.text, 'kind words');
  });

  test('an edited bounced message needs the right to send, not to edit', () {
    final channel = FakeChannel(capabilities: const [ChannelCapability.sendMessage]);
    final composer = _composer(channel)..edit(_bounced());

    expect(composer.canSend, isTrue);
  });

  test('an edited bounced message waits for slow mode, as it is a new message', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(cooldown: 10), text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();

      composer.edit(_bounced());

      expect(composer.isSlowModeActive, isTrue);
    });
  });

  test('onSend is told an edited bounced message is a new message', () async {
    MessageComposerSendDetails? details;
    final config = StreamMessageComposerConfig(
      interceptors: [
        HookInterceptor(
          send: (it) {
            details = it;
            return it.message;
          },
        ),
      ],
    );
    final channel = FakeChannel();
    final bounced = _bounced();
    channel.state!.messages = [bounced];
    final composer = _composer(channel, config: config)..edit(bounced);
    await pumpEventQueue();

    await composer.sendMessage();

    expect(details?.kind, MessageComposerSendKind.message);
  });

  test('an edited bounced message deleted meanwhile is not sent again', () async {
    final channel = FakeChannel();
    final bounced = _bounced();
    channel.state!.messages = [bounced];
    final composer = _composer(channel, text: 'what I was writing')..edit(bounced);

    // A bounced message is deleted on the device alone, with no event.
    channel.state!.messages = [];
    final result = await composer.sendMessage();

    expect(result, const SendBlocked(SendBlockedReason.editedMessageDeleted));
    expect(channel.sent, isEmpty);
    expect(composer.isEditing, isFalse);
    expect(composer.value.text, 'what I was writing');
  });

  test('an edited bounced thread reply is found in its thread', () async {
    final channel = FakeChannel();
    final bounced = _bounced().copyWith(parentId: 'parent');
    channel.state!.threads = {
      'parent': [bounced],
    };
    final composer = StreamMessageComposerController(channel: channel, parentId: 'parent')..edit(bounced);
    addTearDown(composer.dispose);

    final result = await composer.sendMessage();

    expect(result, isA<SendSucceeded>());
    expect(channel.sent.single.message.id, 'bounced-1');
  });
}

Message _bounced({String text = 'bad word'}) {
  return Message(
    id: 'bounced-1',
    text: text,
    type: MessageType.error,
    user: signedInUser,
    moderation: Moderation(action: ModerationAction.bounce, originalText: text),
  );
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

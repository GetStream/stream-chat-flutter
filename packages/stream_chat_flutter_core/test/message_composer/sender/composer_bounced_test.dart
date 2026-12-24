// ignore_for_file: cascade_invocations

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';

void main() {
  test('an edited bounced message is sent rather than updated', () async {
    final channel = FakeChannel();
    final bounced = _bounced(text: 'bad word');
    channel.state!.messages = [bounced];
    final composer = _composer(channel)..edit(bounced);
    composer.textEditingController.text = 'kind words';

    final result = await composer.updateMessage();

    expect(result, isA<SendSucceeded>());
    expect(channel.updated, isEmpty);
  });

  test('an edited bounced message is sent with its own id', () async {
    final channel = FakeChannel();
    final bounced = _bounced(text: 'bad word');
    channel.state!.messages = [bounced];
    final composer = _composer(channel)..edit(bounced);
    composer.textEditingController.text = 'kind words';

    await composer.updateMessage();

    expect(channel.sent.single.message.id, 'bounced-1');
  });

  test('an edited bounced message is sent with the edited text', () async {
    final channel = FakeChannel();
    final bounced = _bounced(text: 'bad word');
    channel.state!.messages = [bounced];
    final composer = _composer(channel)..edit(bounced);
    composer.textEditingController.text = 'kind words';

    await composer.updateMessage();

    expect(channel.sent.single.message.text, 'kind words');
  });

  test('an edited bounced message needs the right to send', () {
    final channel = FakeChannel(capabilities: const [ChannelCapability.uploadFile]);
    final composer = _composer(channel)..edit(_bounced());

    expect(composer.sendBlockedReason, SendBlockedReason.noPermission);
  });

  test('an edited bounced message waits for slow mode, as it is a new message', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(cooldown: 10), text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();

      composer.edit(_bounced());

      expect(composer.sendBlockedReason, SendBlockedReason.slowModeActive);
    });
  });

  test('an edited bounced message whose live location ends within the minute is refused', () async {
    final channel = FakeChannel();
    final location = Location(
      latitude: 52.37,
      longitude: 4.89,
      endAt: DateTime.now().add(const Duration(seconds: 30)),
    );
    final bounced = _bounced().copyWith(sharedLocation: location);
    channel.state!.messages = [bounced];
    final composer = _composer(channel)..edit(bounced);

    final result = await composer.updateMessage();

    expect(result, const SendBlocked(SendBlockedReason.invalid));
    expect(channel.sent, isEmpty);
  });

  test('an edited bounced message deleted meanwhile is sent as a new message', () async {
    final channel = FakeChannel();
    final bounced = _bounced();
    channel.state!.messages = [bounced];
    final composer = _composer(channel)..edit(bounced);
    composer.textEditingController.text = 'kind words';

    // A bounced message is deleted on the device alone, with no event.
    channel.state!.messages = [];
    final result = await composer.updateMessage();

    expect(result, isA<SendSucceeded>());
    expect(channel.sent.single.message.text, 'kind words');
  });

  test('updateMessage of a bounced message starting with a command is not refused for it', () async {
    final channel = FakeChannel(commands: [Command(name: 'giphy')]);
    final bounced = _bounced();
    channel.state!.messages = [bounced];
    final composer = _composer(channel)..edit(bounced);
    composer.textEditingController.text = '/giphy cats';

    final result = await composer.updateMessage();

    expect(result, isA<SendSucceeded>());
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
  String? text,
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    value: MessageComposerValue(text: text ?? ''),
  );
  addTearDown(composer.dispose);
  return composer;
}

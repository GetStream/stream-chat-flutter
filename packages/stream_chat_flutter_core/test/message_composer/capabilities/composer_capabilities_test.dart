import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';

void main() {
  test('capabilities report a frozen channel', () {
    final composer = _composer(FakeChannel(frozen: true));

    expect(composer.capabilities.value.isFrozen, isTrue);
  });

  test('capabilities report a channel frozen while writing', () async {
    final channel = FakeChannel();
    final composer = _composer(channel);

    channel.changeSettings(frozen: true);
    await pumpEventQueue();

    expect(composer.capabilities.value.isFrozen, isTrue);
  });

  test('capabilities report a ban while writing', () async {
    final channel = FakeChannel();
    final composer = _composer(channel);

    channel.banCurrentUser();
    await pumpEventQueue();

    expect(composer.capabilities.value.isBanned, isTrue);
  });

  test('capabilities report a missing right to send messages', () {
    final composer = _composer(FakeChannel(capabilities: const [ChannelCapability.uploadFile]));

    expect(composer.capabilities.value.canSendMessage, isFalse);
  });

  test('capabilities follow a change while writing', () async {
    final channel = FakeChannel();
    final composer = _composer(channel);

    channel.capabilities = const [ChannelCapability.readEvents];
    await pumpEventQueue();

    expect(composer.capabilities.value.canSendMessage, isFalse);
  });

  test('capabilities allow a thread reply with the right to reply alone', () {
    final channel = FakeChannel(capabilities: const [ChannelCapability.sendReply]);
    final composer = _composer(channel, parentId: 'parent');

    expect(composer.capabilities.value.canSendMessage, isTrue);
  });

  test('capabilities refuse a thread reply without the right to reply', () {
    final channel = FakeChannel(capabilities: const [ChannelCapability.sendMessage]);
    final composer = _composer(channel, parentId: 'parent');

    expect(composer.capabilities.value.canSendMessage, isFalse);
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

  test('capabilities allow uploads with the right to upload files', () {
    final composer = _composer(FakeChannel());

    expect(composer.capabilities.value.canUploadFile, isTrue);
  });

  test('capabilities refuse uploads without the right to upload files', () {
    final composer = _composer(FakeChannel(capabilities: const [ChannelCapability.sendMessage]));

    expect(composer.capabilities.value.canUploadFile, isFalse);
  });

  test('capabilities refuse links without the right to send links', () {
    final composer = _composer(FakeChannel(capabilities: const [ChannelCapability.sendMessage]));

    expect(composer.capabilities.value.canSendLinks, isFalse);
  });

  test('capabilities preview links where links are allowed and the channel enriches them', () {
    final composer = _composer(FakeChannel());

    expect(composer.capabilities.value.canPreviewLinks, isTrue);
  });

  test('capabilities preview no links in a channel that does not enrich them', () {
    final composer = _composer(FakeChannel(urlEnrichment: false));

    expect(composer.capabilities.value.canPreviewLinks, isFalse);
  });

  test('capabilities preview no links without the right to send links', () {
    final composer = _composer(FakeChannel(capabilities: const [ChannelCapability.sendMessage]));

    expect(composer.capabilities.value.canPreviewLinks, isFalse);
  });

  test('capabilities preview no links before the channel is created', () {
    final composer = _composer(FakeChannel(created: false));

    expect(composer.capabilities.value.canPreviewLinks, isFalse);
  });

  test('capabilities allow sharing a location in a channel with sharing on', () {
    final composer = _composer(FakeChannel());

    expect(composer.capabilities.value.canShareLocation, isTrue);
  });

  test('capabilities refuse sharing a location without the share-location capability', () {
    final composer = _composer(FakeChannel(capabilities: const [ChannelCapability.sendMessage]));

    expect(composer.capabilities.value.canShareLocation, isFalse);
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

StreamMessageComposerController _composer(
  FakeChannel channel, {
  String? parentId,
}) {
  final composer = StreamMessageComposerController(channel: channel, parentId: parentId);
  addTearDown(composer.dispose);
  return composer;
}

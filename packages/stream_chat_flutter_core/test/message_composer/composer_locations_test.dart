import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('shareLocation stages the location, and sendMessage sends it with the text', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)
      ..text = 'here'
      ..shareLocation(_amsterdam);

    await composer.sendMessage();

    final message = channel.sent.single.message;
    expect((message.text, message.sharedLocation?.latitude, message.sharedLocation?.longitude), ('here', 52.37, 4.89));
  });

  test('a location alone is something to send', () {
    final composer = _composer(FakeChannel())..shareLocation(_amsterdam);

    expect(composer.canSend, isTrue);
  });

  test('removeSharedLocation takes the location out of the message', () {
    final composer = _composer(FakeChannel())
      ..shareLocation(_amsterdam)
      ..removeSharedLocation();

    expect((composer.value.sharedLocation, composer.canSend), (null, false));
  });

  test('the sent location names its message and channel', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..shareLocation(_amsterdam);

    await composer.sendMessage();

    final message = channel.sent.single.message;
    expect((message.sharedLocation?.messageId, message.sharedLocation?.channelCid), (message.id, channel.cid));
  });

  test('a live location is shared until the time given, from the device given', () async {
    final channel = FakeChannel();
    final until = DateTime.now().add(const Duration(hours: 1));
    final composer = _composer(channel)..shareLocation(_amsterdam, until: until, createdByDeviceId: 'phone');

    await composer.sendMessage();

    final location = channel.sent.single.message.sharedLocation;
    expect((location?.endAt, location?.createdByDeviceId), (until.toUtc(), 'phone'));
  });

  test('a live location ending within a minute is invalid', () {
    final until = DateTime.now().add(const Duration(seconds: 30));
    final composer = _composer(FakeChannel())..shareLocation(_amsterdam, until: until);

    expect(composer.sendBlockedReason, SendBlockedReason.invalid);
  });

  test('a location is shared in the thread of a thread composer', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, parentId: 'parent')..shareLocation(_amsterdam);

    await composer.sendMessage();

    expect(channel.sent.single.message.parentId, 'parent');
  });

  test('a location is unavailable when sharing is off for the channel', () {
    final composer = _composer(FakeChannel(sharedLocations: false))..shareLocation(_amsterdam);

    expect(composer.sendBlockedReason, SendBlockedReason.unavailable);
  });

  test('a location is unavailable before the channel is created', () {
    final composer = _composer(FakeChannel(created: false))..shareLocation(_amsterdam);

    expect(composer.sendBlockedReason, SendBlockedReason.unavailable);
  });

  test('capabilities allow sharing a location in a channel with sharing on', () {
    final composer = _composer(FakeChannel());

    expect(composer.capabilities.value.canShareLocation, isTrue);
  });

  test('capabilities refuse sharing a location without the share-location capability', () {
    final composer = _composer(FakeChannel(capabilities: const [ChannelCapability.sendMessage]));

    expect(composer.capabilities.value.canShareLocation, isFalse);
  });

  test('shareLocation does nothing while editing', () {
    final composer = _composer(FakeChannel())
      ..edit(sentMessage())
      ..shareLocation(_amsterdam);

    expect(composer.value.sharedLocation, isNull);
  });
}

const _amsterdam = LocationCoordinate(latitude: 52.37, longitude: 4.89);

StreamMessageComposerController _composer(
  FakeChannel channel, {
  StreamMessageComposerConfig config = const StreamMessageComposerConfig(),
  String? parentId,
}) {
  final composer = StreamMessageComposerController(channel: channel, config: config, parentId: parentId);
  addTearDown(composer.dispose);
  return composer;
}

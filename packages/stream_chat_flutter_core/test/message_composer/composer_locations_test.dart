import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('sendMessage sends the shared location with the text', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)
      ..text = 'here'
      ..shareLocation(_amsterdam);

    await composer.sendMessage();

    final message = channel.sent.single.message;
    expect(message.text, 'here');
    expect(message.sharedLocation?.latitude, 52.37);
    expect(message.sharedLocation?.longitude, 4.89);
  });

  test('a location alone is something to send', () {
    final composer = _composer(FakeChannel())..shareLocation(_amsterdam);

    expect(composer.canSend, isTrue);
  });

  test('removeSharedLocation takes the location out of the message', () {
    final composer = _composer(FakeChannel())
      ..shareLocation(_amsterdam)
      ..removeSharedLocation();

    expect(composer.value.sharedLocation, isNull);
  });

  test('a live location is shared until the time given', () async {
    final channel = FakeChannel();
    final until = DateTime.now().add(const Duration(hours: 1));
    final composer = _composer(channel)..shareLocation(_amsterdam, until: until, createdByDeviceId: 'phone');

    await composer.sendMessage();

    expect(channel.sent.single.message.sharedLocation?.endAt, until.toUtc());
  });

  test('a live location is shared from the device given', () async {
    final channel = FakeChannel();
    final until = DateTime.now().add(const Duration(hours: 1));
    final composer = _composer(channel)..shareLocation(_amsterdam, until: until, createdByDeviceId: 'phone');

    await composer.sendMessage();

    expect(channel.sent.single.message.sharedLocation?.createdByDeviceId, 'phone');
  });

  test('a live location ending within a minute of the clock is invalid', () {
    final now = DateTime(2030, 1, 1, 12);
    withClock(Clock.fixed(now), () {
      final until = now.add(const Duration(seconds: 30));
      final composer = _composer(FakeChannel())..shareLocation(_amsterdam, until: until);

      expect(composer.sendBlockedReason, SendBlockedReason.invalid);
    });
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
  String? parentId,
}) {
  final composer = StreamMessageComposerController(channel: channel, parentId: parentId);
  addTearDown(composer.dispose);
  return composer;
}

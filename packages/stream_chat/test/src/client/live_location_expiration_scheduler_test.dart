import 'package:stream_chat/src/client/live_location_expiration_scheduler.dart';
import 'package:stream_chat/src/core/models/location.dart';
import 'package:stream_chat/src/core/models/message.dart';
import 'package:test/test.dart';

import '../utils.dart';

Location _location({
  String? messageId = 'msg1',
  String userId = 'user1',
  double latitude = 40.7128,
  double longitude = -74.0060,
  Duration? endsIn = const Duration(milliseconds: 200),
}) {
  return Location(
    channelCid: 'messaging:123',
    messageId: messageId,
    userId: userId,
    latitude: latitude,
    longitude: longitude,
    endAt: endsIn == null ? null : DateTime.now().add(endsIn),
  );
}

void main() {
  group('LiveLocationExpirationScheduler', () {
    late List<Location> expired;
    late LiveLocationExpirationScheduler scheduler;

    setUp(() {
      expired = <Location>[];
      scheduler = LiveLocationExpirationScheduler(onExpired: expired.add);
    });

    tearDown(() => scheduler.cancel());

    test('fires onExpired exactly once at endAt', () async {
      scheduler.schedule([_location(endsIn: const Duration(milliseconds: 800))]);

      // Before endAt nothing fires.
      await delay(200);
      expect(expired, isEmpty);

      // After endAt it fires exactly once.
      await delay(900);
      expect(expired, hasLength(1));
      expect(expired.single.messageId, 'msg1');

      // The timer is one-shot: no repeats even after more time passes.
      await delay(300);
      expect(expired, hasLength(1));
    });

    test('ignores static and message-id-less locations', () async {
      scheduler.schedule([
        _location(messageId: 'static', endsIn: null),
        _location(messageId: null),
      ]);

      await delay(150);
      expect(expired, isEmpty);
    });

    test('fires once for a location already expired when scheduled', () async {
      // A live location can already be past its endAt by the local clock when
      // it arrives, e.g. when the device clock runs ahead of the server or
      // endAt passed while the response was in flight.
      scheduler.schedule([_location(endsIn: const Duration(milliseconds: -1))]);

      await delay(150);
      expect(expired, hasLength(1));
      expect(expired.single.messageId, 'msg1');
    });

    test('reports latest coordinates and keeps expiry time on update', () async {
      // A moving live location updates its coordinates but keeps the same
      // endAt.
      final original = _location(
        latitude: 1,
        longitude: 1,
        endsIn: const Duration(milliseconds: 800),
      );
      scheduler.schedule([original]);

      await delay(200);
      // Same messageId and endAt, only the coordinates differ.
      final moved = original.copyWith(latitude: 2, longitude: 2);
      scheduler.schedule([moved]);

      // Still fires once at the original endAt (the update didn't shift it)...
      await delay(850);
      expect(expired, hasLength(1));
      // ...and reports the latest coordinates, not the original ones.
      expect(expired.single.latitude, 2);
    });

    test('reschedules when endAt changes', () async {
      final original = _location(endsIn: const Duration(milliseconds: 1500));
      scheduler.schedule([original]);

      await delay(300);
      final rescheduled = original.copyWith(
        endAt: DateTime.now().add(const Duration(milliseconds: 500)),
      );
      scheduler.schedule([rescheduled]);

      // Fires at the new (earlier) endAt, before the original one.
      await delay(700);
      expect(expired, hasLength(1));
      expect(expired.single.endAt, rescheduled.endAt);

      // The original timer was cancelled, so it never fires.
      await delay(700);
      expect(expired, hasLength(1));
    });

    test('does not fire for a location removed before expiry', () async {
      scheduler.schedule([_location(endsIn: const Duration(milliseconds: 1000))]);

      await delay(250);
      scheduler.schedule([]); // Removed from the active set.

      await delay(1050);
      expect(expired, isEmpty);
    });

    test('cancel() prevents pending timers from firing', () async {
      scheduler
        ..schedule([_location(endsIn: const Duration(milliseconds: 200))])
        ..cancel();

      await delay(300);
      expect(expired, isEmpty);
    });
  });

  group('expiredLocationMessage', () {
    test('keeps the rest of a loaded message', () {
      final location = _location();
      final loaded = Message(id: 'msg1', text: 'here', replyCount: 2, sharedLocation: location);

      final message = expiredLocationMessage(location, [loaded]);

      expect(message.text, 'here');
      expect(message.replyCount, 2);
    });

    test('rebuilds a message not loaded from its location', () {
      final location = _location();

      final message = expiredLocationMessage(location, const []);

      expect(message.id, 'msg1');
      expect(message.text, isNull);
      expect(message.createdAt, location.createdAt);
    });
  });
}

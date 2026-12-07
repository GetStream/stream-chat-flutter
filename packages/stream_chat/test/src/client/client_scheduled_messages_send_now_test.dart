import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/open_api/api.dart' as api;
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../utils.dart';
import 'scheduled_messages_harness.dart';

void main() {
  final harness = useScheduledMessageClient();

  final original = fakeScheduledMessage('a');
  final accepted = fakeScheduledMessage('a', updatedAt: DateTime.utc(2026, 10, 30));
  final refused = apiException(message: 'Not allowed');
  final sendingError = apiException(
    code: const StreamErrorCode(scheduledMessageSendingCode),
    message: 'Sending',
    statusCode: 409,
  );

  void stubSendNow(Future<Result<api.SendScheduledMessageNowResponse>> Function() answer) {
    when(() => harness.defaultApi.sendScheduledMessageNow(id: 'a')).thenAnswer((_) => answer());
  }

  Future<List<ScheduledMessageStatus?>> sendNow({Object? fails}) async {
    await harness.hold([original]);
    return harness.statusesDuring(() => expectRequest(harness.client.sendScheduledMessageNow(original.id), fails));
  }

  test('sendScheduledMessageNow lists it as preparing while the request runs, then as the server answers', () async {
    stubSendNow(() async => fakeSendNow(accepted));

    expect(await sendNow(), [
      ScheduledMessageStatus.preparingToSchedule,
      ScheduledMessageStatus.scheduled,
    ]);
    expect(harness.client.state.scheduledMessages, [accepted]);
  });

  test('sendScheduledMessageNow lists the server copy of the version it had over the one being prepared', () async {
    stubSendNow(() async => fakeSendNow(original));

    await sendNow();

    final [listed] = harness.client.state.scheduledMessages;
    expect(listed.status, ScheduledMessageStatus.scheduled);
    expect(listed.updatedAt, original.updatedAt);
  });

  test("sendScheduledMessageNow doesn't list it again when it was sent before the server answered", () async {
    await harness.hold([original]);
    stubSendNow(() async {
      await harness.receive(EventType.scheduledMessageSent, original);
      return fakeSendNow(accepted);
    });

    await harness.client.sendScheduledMessageNow(original.id);

    expect(harness.client.state.scheduledMessages, isEmpty);
  });

  test('sendScheduledMessageNow lists it as it was when the server is unreachable', () async {
    stubSendNow(() async => const Result.failure(offline));

    expect(await sendNow(fails: offline), [
      ScheduledMessageStatus.preparingToSchedule,
      ScheduledMessageStatus.scheduled,
    ]);
    expect(harness.client.state.scheduledMessages.single.updatedAt, original.updatedAt);
  });

  test('sendScheduledMessageNow lists it as it was when the server refuses', () async {
    stubSendNow(() async => Result.failure(refused));

    expect(await sendNow(fails: refused), [
      ScheduledMessageStatus.preparingToSchedule,
      ScheduledMessageStatus.scheduled,
    ]);
  });

  test('sendScheduledMessageNow lists one already being sent as it was, until its own events', () async {
    stubSendNow(() async => Result.failure(sendingError));

    expect(await sendNow(fails: sendingError), [
      ScheduledMessageStatus.preparingToSchedule,
      ScheduledMessageStatus.scheduled,
    ]);
  });

  test('sendScheduledMessageNow stops listing one the server no longer has', () async {
    stubSendNow(() async => Result.failure(missingError));

    expect(await sendNow(fails: missingError), [
      ScheduledMessageStatus.preparingToSchedule,
      null,
    ]);
    expect(harness.client.state.scheduledMessages, isEmpty);
  });
}

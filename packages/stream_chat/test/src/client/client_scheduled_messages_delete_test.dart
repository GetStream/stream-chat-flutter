import 'dart:async';

import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/open_api/api.dart' as api;
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../utils.dart';
import 'scheduled_messages_harness.dart';

void main() {
  final harness = useScheduledMessageClient();

  final original = fakeScheduledMessage('a');
  final refused = apiException(message: 'Not allowed');
  final sendingError = apiException(
    code: const StreamErrorCode(scheduledMessageSendingCode),
    message: 'Sending',
    statusCode: 409,
  );

  void stubDelete(Future<Result<api.DeleteScheduledMessageResponse>> Function() answer) {
    when(() => harness.defaultApi.deleteScheduledMessage(id: 'a')).thenAnswer((_) => answer());
  }

  Future<List<ScheduledMessageStatus?>> delete({Object? fails}) async {
    await harness.hold([original]);
    return harness.statusesDuring(() => expectRequest(harness.client.deleteScheduledMessage(original.id), fails));
  }

  test('deleteScheduledMessage stops listing it right away', () async {
    final answer = Completer<Result<api.DeleteScheduledMessageResponse>>();
    stubDelete(() => answer.future);
    await harness.hold([original]);

    harness.client.deleteScheduledMessage(original.id).ignore();
    await settle();

    expect(harness.client.state.scheduledMessages, isEmpty);
  });

  test('deleteScheduledMessage stops listing it once, before the server answers', () async {
    // The server's copy isn't reported again.
    final deleted = original.copyWith(status: ScheduledMessageStatus.failed);
    stubDelete(() async => fakeDelete(deleted));

    expect(await delete(), [
      null,
    ]);
    expect(harness.client.state.scheduledMessages, isEmpty);
  });

  test('deleteScheduledMessage lists it again when the server is unreachable', () async {
    stubDelete(() async => const Result.failure(offline));

    expect(await delete(fails: offline), [
      null,
      ScheduledMessageStatus.scheduled,
    ]);
    expect(harness.client.state.scheduledMessages, [original]);
  });

  test('deleteScheduledMessage lists it again when the server refuses', () async {
    stubDelete(() async => Result.failure(refused));

    expect(await delete(fails: refused), [
      null,
      ScheduledMessageStatus.scheduled,
    ]);
    expect(harness.client.state.scheduledMessages, [original]);
  });

  test("deleteScheduledMessage doesn't list one being sent again, as it may be sent by now", () async {
    stubDelete(() async => Result.failure(sendingError));

    expect(await delete(fails: sendingError), [
      null,
    ]);
    expect(harness.client.state.scheduledMessages, isEmpty);
  });

  test('deleteScheduledMessage keeps it unlisted and rethrows when the server no longer has it', () async {
    stubDelete(() async => Result.failure(missingError));
    await harness.hold([original]);

    await expectLater(harness.client.deleteScheduledMessage(original.id), completesWithFailure(missingError));

    expect(harness.client.state.scheduledMessages, isEmpty);
  });

  group('deleteScheduledMessage while the message is being scheduled', () {
    final message = Message(id: 'a', text: 'Good morning');
    final server = fakeScheduledMessage('a', scheduledAt: scheduledAt);

    void stubDelete(Future<Result<api.DeleteScheduledMessageResponse>> Function() answer) {
      when(() => harness.defaultApi.deleteScheduledMessage(id: 'a')).thenAnswer((_) => answer());
    }

    // Schedules [message], with the server answering [answer], and deletes it
    // before the server answers.
    Future<(Future<Result<ScheduleMessageResponse>>, DeleteScheduledMessageResponse)> deleteWhileScheduling(
      Completer<Result<api.SendMessageResponse>> answer,
    ) async {
      harness.stubSchedule(message, () => answer.future);
      final request = harness.schedule(message);
      await settle();

      final deleted = (await harness.client.deleteScheduledMessage('a')).getOrThrow();
      return (request, deleted);
    }

    test('takes it out of the list at once, and deletes it on the server once it is scheduled', () async {
      final listed = <List<(String, ScheduledMessageStatus)>>[];
      final subscription = harness.client.state.scheduledMessagesStream.listen(
        (it) => listed.add([for (final m in it) (m.id, m.status)]),
      );
      addTearDown(subscription.cancel);
      stubDelete(() async => fakeDelete(server.copyWith(status: ScheduledMessageStatus.canceled)));
      final answer = Completer<Result<api.SendMessageResponse>>();

      final (request, deleted) = await deleteWhileScheduling(answer);
      expect(deleted.scheduledMessage.status, ScheduledMessageStatus.canceled);
      expect(harness.client.state.scheduledMessages, isEmpty);
      verifyNever(() => harness.defaultApi.deleteScheduledMessage(id: any(named: 'id')));

      answer.complete(scheduled(message, server));
      await request;

      verify(() => harness.defaultApi.deleteScheduledMessage(id: 'a')).called(1);
      expect(listed, [
        <(String, ScheduledMessageStatus)>[],
        [('a', ScheduledMessageStatus.preparingToSchedule)],
        <(String, ScheduledMessageStatus)>[],
      ]);
    });

    test('asks the server to delete it when scheduling it fails in a way the server may have stored', () async {
      stubDelete(() async => Result.failure(missingError));
      final answer = Completer<Result<api.SendMessageResponse>>();

      final (request, _) = await deleteWhileScheduling(answer);
      answer.complete(const Result.failure(offline));
      await expectLater(request, completesWithFailure(offline));

      verify(() => harness.defaultApi.deleteScheduledMessage(id: 'a')).called(1);
      expect(harness.client.state.scheduledMessages, isEmpty);
      expect(harness.logs, isNot(contains('Failed to delete the scheduled message a')));
    });

    test('lists it as failed again when scheduling it fails and so does deleting it', () async {
      stubDelete(() async => const Result.failure(offline));
      final answer = Completer<Result<api.SendMessageResponse>>();

      final (request, _) = await deleteWhileScheduling(answer);
      answer.complete(const Result.failure(offline));
      await expectLater(request, completesWithFailure(offline));

      final [listed] = harness.client.state.scheduledMessages;
      expect(listed.failure, const ScheduledMessageSchedulingFailed());
    });

    test("doesn't ask the server when the server refuses to schedule it", () async {
      final answer = Completer<Result<api.SendMessageResponse>>();

      final (request, _) = await deleteWhileScheduling(answer);
      answer.complete(Result.failure(rejected));
      await expectLater(request, completesWithFailure(rejected));

      verifyNever(() => harness.defaultApi.deleteScheduledMessage(id: any(named: 'id')));
      expect(harness.client.state.scheduledMessages, isEmpty);
    });

    test('lists nothing when it was sent right away', () async {
      final answer = Completer<Result<api.SendMessageResponse>>();

      final (request, _) = await deleteWhileScheduling(answer);
      answer.complete(sentRightAway(message));
      await request;

      verifyNever(() => harness.defaultApi.deleteScheduledMessage(id: any(named: 'id')));
      expect(harness.client.state.scheduledMessages, isEmpty);
    });

    test('lists it again, and still schedules, when deleting it on the server fails', () async {
      stubDelete(() async => const Result.failure(offline));
      final answer = Completer<Result<api.SendMessageResponse>>();

      final (request, _) = await deleteWhileScheduling(answer);
      answer.complete(scheduled(message, server));
      final response = (await request).getOrThrow();
      await settle();

      expect(response.scheduledMessage, server);
      expect(harness.logs, contains('Failed to delete the scheduled message a'));
      expect(harness.client.state.scheduledMessages, [server]);
    });

    test('keeps it out of the list when the server no longer has it', () async {
      stubDelete(() async => Result.failure(missingError));
      final answer = Completer<Result<api.SendMessageResponse>>();

      final (request, _) = await deleteWhileScheduling(answer);
      answer.complete(scheduled(message, server));
      await request;

      expect(harness.logs, isNot(contains('Failed to delete the scheduled message a')));
      expect(harness.client.state.scheduledMessages, isEmpty);
    });

    test("lists it again, and keeps it scheduled, when the server's own created event comes first", () async {
      final answer = Completer<Result<api.SendMessageResponse>>();

      final (request, _) = await deleteWhileScheduling(answer);
      await harness.receive(EventType.scheduledMessageCreated, server);
      answer.complete(scheduled(message, server));
      await request;

      verifyNever(() => harness.defaultApi.deleteScheduledMessage(id: any(named: 'id')));
      expect(idsOf(harness.client.state.scheduledMessages), ['a']);
    });

    test('leaves it scheduled on the server when the user disconnects before scheduling it ends', () async {
      final answer = Completer<Result<api.SendMessageResponse>>();

      final (request, _) = await deleteWhileScheduling(answer);
      await harness.client.disconnectUser();
      answer.complete(scheduled(message, server));
      await request;

      verifyNever(() => harness.defaultApi.deleteScheduledMessage(id: any(named: 'id')));
    });
  });

  test('deleteScheduledMessage stops listing one whose request failed at once, without asking the server', () async {
    final failed = await harness.scheduleUnreachable(Message(id: 'a', text: 'Good morning'));

    final statuses = await harness.statusesDuring(() => harness.client.deleteScheduledMessage(failed.id));

    expect(statuses, [null]);
    verifyNever(() => harness.defaultApi.deleteScheduledMessage(id: any(named: 'id')));
  });

  test('deleteScheduledMessage returns one whose request failed canceled', () async {
    final failed = await harness.scheduleUnreachable(Message(id: 'a', text: 'Good morning'));

    final response = (await harness.client.deleteScheduledMessage(failed.id)).getOrThrow();

    expect(response.scheduledMessage.id, 'a');
    expect(response.scheduledMessage.status, ScheduledMessageStatus.canceled);
  });

  test('deleteScheduledMessage deletes one whose request failed while the server is unreachable', () async {
    final failed = await harness.scheduleUnreachable(Message(id: 'a', text: 'Good morning'));
    when(
      () => harness.defaultApi.deleteScheduledMessage(id: 'a'),
    ).thenAnswer((_) async => const Result.failure(offline));

    await harness.client.deleteScheduledMessage(failed.id);
    await settle();

    expect(harness.client.state.scheduledMessages, isEmpty);
  });
}

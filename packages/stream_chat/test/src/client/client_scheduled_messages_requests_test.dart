// ignore_for_file: avoid_redundant_argument_values

import 'dart:async';

import 'package:clock/clock.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/open_api/api.dart' as api;
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../mocks.dart';
import '../utils.dart';
import 'scheduled_messages_harness.dart';

void main() {
  final harness = useScheduledMessageClient();

  final a = fakeScheduledMessage('a');

  test('rescheduleMessage asks for only the time', () async {
    await harness.hold([a]);
    final scheduledAt = DateTime.utc(2026, 11, 3, 9);
    when(
      () => harness.updateCall('a', scheduledAt: scheduledAt),
    ).thenAnswer((_) async => fakeUpdate(fakeScheduledMessage('a', scheduledAt: scheduledAt)));

    await harness.client.rescheduleMessage(a.id, scheduledAt: scheduledAt);

    verify(() => harness.updateCall('a', scheduledAt: scheduledAt)).called(1);
  });

  test('rescheduleMessage lists the result', () async {
    await harness.hold([a]);
    final scheduledAt = DateTime.utc(2026, 11, 3, 9);
    final moved = fakeScheduledMessage('a', scheduledAt: scheduledAt, updatedAt: DateTime.utc(2026, 10, 30));
    when(
      () => harness.updateCall('a', scheduledAt: scheduledAt),
    ).thenAnswer((_) async => fakeUpdate(moved));

    await harness.client.rescheduleMessage(a.id, scheduledAt: scheduledAt);

    expect(harness.client.state.scheduledMessages, [moved]);
  });

  test('an update event repeating the listed copy emits nothing more', () async {
    await harness.hold([a]);
    final scheduledAt = DateTime.utc(2026, 11, 3, 9);
    ScheduledMessage moved() {
      return fakeScheduledMessage('a', scheduledAt: scheduledAt, updatedAt: DateTime.utc(2026, 10, 30));
    }

    when(
      () => harness.updateCall('a', scheduledAt: scheduledAt),
    ).thenAnswer((_) async => fakeUpdate(moved()));
    final emitted = <List<ScheduledMessage>?>[];
    final subscription = harness.client.state.scheduledMessagesStream.skip(1).listen(emitted.add);
    addTearDown(subscription.cancel);

    await harness.client.rescheduleMessage(a.id, scheduledAt: scheduledAt);
    await settle();
    final before = emitted.length;
    await harness.receive(EventType.scheduledMessageUpdated, moved());

    expect(emitted.last, [moved()]);
    expect(emitted, hasLength(before));
  });

  test('updateScheduledMessage sends the message and time', () async {
    await harness.hold([a]);
    final edited = Message(id: 'a', text: 'Good evening');
    final scheduledAt = DateTime.utc(2026, 11, 3, 9);
    when(
      () => harness.updateCall('a', message: edited, scheduledAt: scheduledAt),
    ).thenAnswer((_) async => fakeUpdate(a));

    await harness.client.updateScheduledMessage(a.id, edited, scheduledAt: scheduledAt);

    verify(
      () => harness.updateCall('a', message: edited, scheduledAt: scheduledAt),
    ).called(1);
  });

  test('updateScheduledMessage lists the result', () async {
    await harness.hold([a]);
    final edited = Message(id: 'a', text: 'Good evening');
    final scheduledAt = DateTime.utc(2026, 11, 3, 9);
    final updated = fakeScheduledMessage(
      'a',
      text: 'Good evening',
      scheduledAt: scheduledAt,
      updatedAt: DateTime.utc(2026, 10, 30),
    );
    when(
      () => harness.updateCall('a', message: edited, scheduledAt: scheduledAt),
    ).thenAnswer((_) async => fakeUpdate(updated));

    await harness.client.updateScheduledMessage(a.id, edited, scheduledAt: scheduledAt);

    expect(harness.client.state.scheduledMessages, [updated]);
  });

  test(
    "updateScheduledMessage doesn't list the saved copy when the user disconnects before the server answers",
    () async {
      await harness.hold([a]);
      final edited = Message(id: 'a', text: 'Good evening');
      final answer = Completer<Result<api.UpdateScheduledMessageResponse>>();
      when(
        () => harness.updateCall('a', message: edited),
      ).thenAnswer((_) => answer.future);
      final request = harness.client.updateScheduledMessage(a.id, edited);

      await harness.client.disconnectUser();
      await harness.client.connectUser(testUser, testToken);
      answer.complete(fakeUpdate(fakeScheduledMessage('a', text: 'Good evening')));
      await request;

      expect(harness.client.state.scheduledMessages, isEmpty);
    },
  );

  test('deleteScheduledMessage drops it', () async {
    await harness.hold([a]);
    when(
      () => harness.defaultApi.deleteScheduledMessage(id: 'a'),
    ).thenAnswer((_) async => fakeDelete(fakeScheduledMessage('a', status: ScheduledMessageStatus.canceled)));

    await harness.client.deleteScheduledMessage(a.id);

    expect(harness.client.state.scheduledMessages, isEmpty);
  });

  test('sendScheduledMessageNow lists it as sending', () async {
    await harness.hold([a]);
    final sending = fakeScheduledMessage(
      'a',
      status: ScheduledMessageStatus.sending,
      updatedAt: DateTime.utc(2026, 10, 30),
    );
    when(
      () => harness.defaultApi.sendScheduledMessageNow(id: 'a'),
    ).thenAnswer((_) async => fakeSendNow(sending));

    await harness.client.sendScheduledMessageNow(a.id);

    final [listed] = harness.client.state.scheduledMessages;
    expect(listed.status, ScheduledMessageStatus.sending);
    expect(listed.remoteUpdatedAt, sending.remoteUpdatedAt);
  });

  final requests = [
    (
      'updateScheduledMessage',
      (MockDefaultApi defaultApi, StreamChatException error) => when(
        () => defaultApi.updateScheduledMessage(
          id: 'a',
          updateScheduledMessageRequest: any(named: 'updateScheduledMessageRequest'),
        ),
      ).thenAnswer((_) async => Result.failure(error)),
      (StreamChatClient client) => client.updateScheduledMessage(a.id, Message(id: 'a')),
    ),
    (
      'rescheduleMessage',
      (MockDefaultApi defaultApi, StreamChatException error) => when(
        () => defaultApi.updateScheduledMessage(
          id: 'a',
          updateScheduledMessageRequest: any(named: 'updateScheduledMessageRequest'),
        ),
      ).thenAnswer((_) async => Result.failure(error)),
      (StreamChatClient client) => client.rescheduleMessage(a.id, scheduledAt: DateTime.utc(2026, 11, 3)),
    ),
    (
      'deleteScheduledMessage',
      (MockDefaultApi defaultApi, StreamChatException error) => when(
        () => defaultApi.deleteScheduledMessage(id: 'a'),
      ).thenAnswer((_) async => Result.failure(error)),
      (StreamChatClient client) => client.deleteScheduledMessage(a.id),
    ),
    (
      'sendScheduledMessageNow',
      (MockDefaultApi defaultApi, StreamChatException error) => when(
        () => defaultApi.sendScheduledMessageNow(id: 'a'),
      ).thenAnswer((_) async => Result.failure(error)),
      (StreamChatClient client) => client.sendScheduledMessageNow(a.id),
    ),
  ];

  for (final (name, stub, request) in requests) {
    test('$name keeps one when something else is not found', () async {
      await harness.hold([a]);
      stub(harness.defaultApi, quoteDeletedError);

      await expectLater(request(harness.client), completesWithFailure(quoteDeletedError));

      expect(idsOf(harness.client.state.scheduledMessages), ['a']);
    });

    test('$name stops listing one that no longer exists', () async {
      await harness.hold([a]);
      stub(harness.defaultApi, missingError);

      await expectLater(request(harness.client), completesWithFailure(missingError));

      expect(harness.client.state.scheduledMessages, isEmpty);
    });
  }

  test('a request refused while the message is being sent keeps it', () async {
    await harness.hold([a]);
    const error = StreamApiException(
      code: StreamErrorCode(scheduledMessageSendingCode),
      message: 'Sending',
      statusCode: 409,
    );
    when(
      () => harness.defaultApi.sendScheduledMessageNow(id: 'a'),
    ).thenAnswer((_) async => const Result.failure(error));

    await expectLater(harness.client.sendScheduledMessageNow(a.id), completesWithFailure(error));

    expect(idsOf(harness.client.state.scheduledMessages), ['a']);
  });

  test('a request that fails otherwise keeps it', () async {
    await harness.hold([a]);
    final error = apiException();
    when(() => harness.defaultApi.sendScheduledMessageNow(id: 'a')).thenAnswer((_) async => Result.failure(error));

    await expectLater(harness.client.sendScheduledMessageNow(a.id), completesWithFailure(error));

    expect(idsOf(harness.client.state.scheduledMessages), ['a']);
  });

  final now = DateTime.utc(2026, 10, 30, 12);
  final scheduledAt = now.add(const Duration(days: 1));

  Future<Result<ScheduleMessageResponse>> schedule(Message message, DateTime time) {
    return withClock(
      Clock.fixed(now),
      () => harness.client.scheduleMessage(message, 'general', 'messaging', scheduledAt: time),
    );
  }

  test('scheduleMessage passes skipPush and skipEnrichUrl on', () async {
    final message = Message(id: 'b', text: 'Good morning');
    Future<Result<api.SendMessageResponse>> request() => harness.defaultApi.sendMessage(
      type: 'messaging',
      id: 'general',
      sendMessageRequest: scheduleRequest(message, scheduledAt, skipPush: true, skipEnrichUrl: true),
    );
    when(request).thenAnswer((_) async => scheduled(message, fakeScheduledMessage('b', scheduledAt: scheduledAt)));

    await withClock(
      Clock.fixed(now),
      () => harness.client.scheduleMessage(
        message,
        'general',
        'messaging',
        scheduledAt: scheduledAt,
        skipPush: true,
        skipEnrichUrl: true,
      ),
    );

    verify(request).called(1);
  });

  test('scheduleMessage refuses a time that is not in the future', () async {
    final past = now.subtract(const Duration(minutes: 5));

    await expectLater(
      schedule(Message(text: 'Good morning'), past),
      throwsA(isA<ArgumentError>().having((it) => it.message, 'message', contains('sendMessage'))),
    );
  });

  group('a request answered that the message is already gone', () {
    final alreadySent = apiException(
      code: const StreamErrorCode(scheduledMessageAlreadySentCode),
      message: 'Already sent',
      statusCode: 400,
    );
    final canceled = apiException(
      code: const StreamErrorCode(scheduledMessageCanceledCode),
      message: 'Canceled',
      statusCode: 400,
    );

    test('updateScheduledMessage stops listing one already sent', () async {
      await harness.hold([a]);
      final edited = Message(id: 'a', text: 'Good evening');
      when(
        () => harness.updateCall('a', message: edited),
      ).thenAnswer((_) async => Result.failure(alreadySent));

      final statuses = await harness.statusesDuring(
        () => expectRequest(harness.client.updateScheduledMessage(a.id, edited), alreadySent),
      );

      expect(statuses.last, isNull);
      expect(harness.client.state.scheduledMessages, isEmpty);
    });

    test("deleteScheduledMessage doesn't list again one already canceled", () async {
      await harness.hold([a]);
      when(() => harness.defaultApi.deleteScheduledMessage(id: 'a')).thenAnswer((_) async => Result.failure(canceled));

      await expectRequest(harness.client.deleteScheduledMessage(a.id), canceled);
      await settle();

      expect(harness.client.state.scheduledMessages, isEmpty);
    });

    test('sendScheduledMessageNow stops listing one already sent', () async {
      await harness.hold([a]);
      when(
        () => harness.defaultApi.sendScheduledMessageNow(id: 'a'),
      ).thenAnswer((_) async => Result.failure(alreadySent));

      await expectRequest(harness.client.sendScheduledMessageNow(a.id), alreadySent);
      await settle();

      expect(harness.client.state.scheduledMessages, isEmpty);
    });
  });

  group('a scheduled message the server failed to send', () {
    final frozen = fakeScheduledMessage(
      'frozen',
      status: ScheduledMessageStatus.failed,
      failure: const ScheduledMessageSendingFailed(reason: ScheduledMessageSendingFailureReason.channelFrozen),
    );

    test("can't be resent", () async {
      await harness.hold([frozen]);

      await expectLater(harness.client.resendScheduledMessage(frozen.id), throwsStateError);
      verifyNever(
        () => harness.defaultApi.updateScheduledMessage(
          id: any(named: 'id'),
          updateScheduledMessageRequest: any(named: 'updateScheduledMessageRequest'),
        ),
      );
    });

    final notEditable = isA<ScheduledMessageRefusedError>().having(
      (it) => it.reason,
      'reason',
      ScheduledMessageErrorReason.scheduledMessageNotEditable,
    );
    final changes = <String, Future<Result<Object?>> Function(StreamChatClient)>{
      'updateScheduledMessage': (client) => client.updateScheduledMessage(frozen.id, Message(text: 'Hi')),
      'rescheduleMessage': (client) => client.rescheduleMessage(frozen.id, scheduledAt: DateTime.utc(2026, 11, 3)),
      'sendScheduledMessageNow': (client) => client.sendScheduledMessageNow(frozen.id),
    };

    for (final MapEntry(key: name, value: change) in changes.entries) {
      test('$name refuses it without a request, and leaves it listed as it was', () async {
        await harness.hold([frozen]);

        await expectLater(change(harness.client), completesWithFailure(notEditable));

        verifyNoMoreInteractions(harness.defaultApi);
        expect(harness.client.state.scheduledMessages, [frozen]);
      });
    }
  });

  group('a change the server refuses as no longer editable', () {
    final notEditable = refusedWith(scheduledMessageNotEditableCode);
    final later = DateTime.utc(2026, 11, 3);
    final changes = <String, Future<Result<Object?>> Function(StreamChatClient)>{
      'updateScheduledMessage': (client) => client.updateScheduledMessage(a.id, Message(id: 'a', text: 'Hi')),
      'rescheduleMessage': (client) => client.rescheduleMessage(a.id, scheduledAt: later),
      'sendScheduledMessageNow': (client) => client.sendScheduledMessageNow(a.id),
    };

    setUp(() {
      when(
        () => harness.defaultApi.updateScheduledMessage(
          id: 'a',
          updateScheduledMessageRequest: any(named: 'updateScheduledMessageRequest'),
        ),
      ).thenAnswer((_) async => Result.failure(notEditable));
      when(
        () => harness.defaultApi.sendScheduledMessageNow(id: 'a'),
      ).thenAnswer((_) async => Result.failure(notEditable));
    });

    for (final MapEntry(key: name, value: change) in changes.entries) {
      test('$name lists a stale copy again as it was, not as a failed change', () async {
        await harness.hold([a]);

        await expectRequest(change(harness.client), notEditable);
        await settle();

        final [listed] = harness.client.state.scheduledMessages;
        expect(listed.status, ScheduledMessageStatus.scheduled);
        expect(listed.failure, isNull);
        expect((listed.message.text, listed.scheduledAt), (a.message.text, a.scheduledAt));
      });
    }

    test('updateScheduledMessage of one not listed lists nothing', () async {
      await expectRequest(harness.client.updateScheduledMessage(a.id, Message(id: 'a', text: 'Hi')), notEditable);
      await settle();

      expect(harness.client.state.scheduledMessages, isEmpty);
    });
  });
}

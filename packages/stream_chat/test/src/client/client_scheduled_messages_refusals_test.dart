import 'package:clock/clock.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/open_api/api.dart' as api;
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import 'scheduled_messages_harness.dart';

void main() {
  final harness = useScheduledMessageClient();

  final now = DateTime.utc(2026, 10, 30, 12);
  final scheduledAt = now.add(const Duration(days: 1));

  Future<Result<ScheduleMessageResponse>> schedule(Message message, {DateTime? at}) {
    return withClock(
      Clock.fixed(now),
      () => harness.client.scheduleMessage(message, 'general', 'messaging', scheduledAt: at ?? scheduledAt),
    );
  }

  // Loads the channel [testCid], with [commands] and [messages].
  void loadChannel({
    List<Command> commands = const [],
    List<Message> messages = const [],
  }) {
    final model = ChannelModel(
      cid: testCid,
      config: ChannelConfig(commands: commands),
    );
    Channel.fromState(harness.client, ChannelState(channel: model, messages: messages));
  }

  void stubSchedule() {
    when(harness.anyScheduleCall).thenAnswer((invocation) async {
      final request = invocation.namedArguments[#sendMessageRequest] as api.SendMessageRequest;
      final message = Message(id: request.message.id, text: request.message.text);
      return scheduled(message, fakeScheduledMessage('b', scheduledAt: scheduledAt));
    });
  }

  void verifyNotScheduled() {
    verifyNever(harness.anyScheduleCall);
  }

  void verifyNotUpdated() {
    verifyNever(
      () => harness.defaultApi.updateScheduledMessage(
        id: any(named: 'id'),
        updateScheduledMessageRequest: any(named: 'updateScheduledMessageRequest'),
      ),
    );
  }

  Matcher refusedFor(ScheduledMessageErrorReason reason) {
    return isA<ScheduledMessageRefusedError>().having((it) => it.reason, 'reason', reason);
  }

  final giphy = Command(name: 'giphy');
  final deleted = Message(id: 'quoted', text: 'Gone', type: MessageType.deleted);

  test('scheduleMessage refuses a command in a channel that has commands, without a request', () async {
    loadChannel(commands: [giphy]);

    await expectLater(
      schedule(Message(id: 'b', text: '/giphy cats')),
      completesWithFailure(refusedFor(.scheduledMessageIsCommand)),
    );

    verifyNotScheduled();
  });

  test('scheduleMessage lists nothing for a command it refuses', () async {
    loadChannel(commands: [giphy]);

    await expectLater(
      schedule(Message(id: 'b', text: '/unknown')),
      completesWithFailure(refusedFor(.scheduledMessageIsCommand)),
    );

    expect(harness.client.state.scheduledMessages, isEmpty);
  });

  test('scheduleMessage schedules a command in a channel without commands', () async {
    loadChannel();
    stubSchedule();

    await schedule(Message(id: 'b', text: '/giphy cats'));

    verify(harness.anyScheduleCall).called(1);
  });

  test('scheduleMessage schedules text that only contains a command after a space', () async {
    loadChannel(commands: [giphy]);
    stubSchedule();

    await schedule(Message(id: 'b', text: ' /giphy cats'));

    verify(harness.anyScheduleCall).called(1);
  });

  test('updateScheduledMessage refuses editing the text into a command, without a request', () async {
    loadChannel(commands: [giphy]);
    final a = fakeScheduledMessage('a');
    await harness.hold([a]);

    await expectLater(
      harness.client.updateScheduledMessage(a.id, a.message.copyWith(text: '/giphy cats')),
      completesWithFailure(refusedFor(.scheduledMessageIsCommand)),
    );

    verifyNotUpdated();
  });

  test('scheduleMessage refuses a quote of a deleted message, without a request', () async {
    final message = Message(id: 'b', text: 'About that', quotedMessageId: 'quoted', quotedMessage: deleted);

    await expectLater(schedule(message), completesWithFailure(refusedFor(.scheduledMessageQuoteDeleted)));

    verifyNotScheduled();
  });

  test('scheduleMessage refuses a quote the loaded channel knows was deleted', () async {
    loadChannel(messages: [deleted]);
    final message = Message(id: 'b', text: 'About that', quotedMessageId: 'quoted');

    await expectLater(schedule(message), completesWithFailure(refusedFor(.scheduledMessageQuoteDeleted)));

    verifyNotScheduled();
  });

  test('updateScheduledMessage refuses a quote of a deleted message, without a request', () async {
    final a = fakeScheduledMessage('a');
    await harness.hold([a]);
    final edited = a.message.copyWith(quotedMessageId: 'quoted', quotedMessage: deleted);

    await expectLater(
      harness.client.updateScheduledMessage(a.id, edited),
      completesWithFailure(refusedFor(.scheduledMessageQuoteDeleted)),
    );

    verifyNotUpdated();
  });

  test('rescheduleMessage refuses moving one that quotes a deleted message, without a request', () async {
    loadChannel(messages: [deleted]);
    final a = fakeScheduledMessage('a');
    final quoting = a.copyWith(message: a.message.copyWith(quotedMessageId: 'quoted'));
    await harness.hold([quoting]);

    await expectLater(
      harness.client.rescheduleMessage(quoting.id, scheduledAt: DateTime.utc(2026, 11, 3)),
      completesWithFailure(refusedFor(.scheduledMessageQuoteDeleted)),
    );

    verifyNotUpdated();
  });

  test("rescheduleMessage doesn't refuse keeping one that quotes a deleted message at its time", () async {
    loadChannel(messages: [deleted]);
    final a = fakeScheduledMessage('a');
    final quoting = a.copyWith(message: a.message.copyWith(quotedMessageId: 'quoted'));
    await harness.hold([quoting]);
    when(
      () => harness.updateCall('a', scheduledAt: quoting.scheduledAt),
    ).thenAnswer((_) async => fakeUpdate(quoting));

    await harness.client.rescheduleMessage(quoting.id, scheduledAt: quoting.scheduledAt);

    verify(
      () => harness.updateCall('a', scheduledAt: quoting.scheduledAt),
    ).called(1);
  });

  test('sendScheduledMessageNow refuses one that quotes a deleted message, without a request', () async {
    loadChannel(messages: [deleted]);
    final a = fakeScheduledMessage('a');
    final quoting = a.copyWith(message: a.message.copyWith(quotedMessageId: 'quoted'));
    await harness.hold([quoting]);

    await expectLater(
      harness.client.sendScheduledMessageNow(quoting.id),
      completesWithFailure(refusedFor(.scheduledMessageQuoteDeleted)),
    );

    verifyNever(() => harness.defaultApi.sendScheduledMessageNow(id: any(named: 'id')));
  });

  test(
    'rescheduleMessage refuses moving one that is a command in a channel that has commands, without a request',
    () async {
      loadChannel(commands: [giphy]);
      final a = fakeScheduledMessage('a');
      final command = a.copyWith(message: a.message.copyWith(text: '/giphy cats'));
      await harness.hold([command]);

      await expectLater(
        harness.client.rescheduleMessage(command.id, scheduledAt: DateTime.utc(2026, 11, 3)),
        completesWithFailure(refusedFor(.scheduledMessageIsCommand)),
      );

      verifyNotUpdated();
    },
  );

  test("rescheduleMessage doesn't refuse keeping a command at its time", () async {
    loadChannel(commands: [giphy]);
    final a = fakeScheduledMessage('a');
    final command = a.copyWith(message: a.message.copyWith(text: '/giphy cats'));
    await harness.hold([command]);
    when(
      () => harness.updateCall('a', scheduledAt: command.scheduledAt),
    ).thenAnswer((_) async => fakeUpdate(command));

    await harness.client.rescheduleMessage(command.id, scheduledAt: command.scheduledAt);

    verify(
      () => harness.updateCall('a', scheduledAt: command.scheduledAt),
    ).called(1);
  });

  group('a scheduled message that is not listed', () {
    final missing = fakeScheduledMessage('missing');
    final saved = fakeScheduledMessage('missing', text: 'Good evening', updatedAt: DateTime.utc(2026, 10, 30));

    // The statuses [run] lists it with, and the list just before its request
    // answers.
    Future<(List<ScheduledMessageStatus?>, List<ScheduledMessage>)> requestWith(
      Future<void> Function() run,
      void Function(Future<void> Function() answered) stub,
    ) async {
      late List<ScheduledMessage> listedBeforeAnswer;
      stub(() async => listedBeforeAnswer = harness.client.state.scheduledMessages);
      final statuses = await harness.statusesDuring(run, id: 'missing');
      return (statuses, listedBeforeAnswer);
    }

    test('updateScheduledMessage makes the request, then lists the server copy', () async {
      final edited = Message(id: 'missing', text: 'Good evening');
      final (statuses, listedBeforeAnswer) = await requestWith(
        () => harness.client.updateScheduledMessage(missing.id, edited),
        (answered) =>
            when(
              () => harness.updateCall('missing', message: edited),
            ).thenAnswer((_) async {
              await answered();
              return fakeUpdate(saved);
            }),
      );

      expect(listedBeforeAnswer, isEmpty);
      expect(statuses, [ScheduledMessageStatus.scheduled]);
      expect(harness.client.state.scheduledMessages, [saved]);
    });

    test('rescheduleMessage makes the request, then lists the server copy', () async {
      final later = DateTime.utc(2026, 11, 3, 9);
      final moved = fakeScheduledMessage('missing', scheduledAt: later, updatedAt: DateTime.utc(2026, 10, 30));
      final (statuses, listedBeforeAnswer) = await requestWith(
        () => harness.client.rescheduleMessage(missing.id, scheduledAt: later),
        (answered) =>
            when(
              () => harness.updateCall('missing', scheduledAt: later),
            ).thenAnswer((_) async {
              await answered();
              return fakeUpdate(moved);
            }),
      );

      expect(listedBeforeAnswer, isEmpty);
      expect(statuses, [ScheduledMessageStatus.scheduled]);
      expect(harness.client.state.scheduledMessages, [moved]);
    });

    test('sendScheduledMessageNow makes the request without changing the list', () async {
      when(
        () => harness.defaultApi.sendScheduledMessageNow(id: 'missing'),
      ).thenAnswer((_) async => fakeSendNow(missing));

      final statuses = await harness.statusesDuring(
        () => harness.client.sendScheduledMessageNow(missing.id),
        id: 'missing',
      );

      expect(statuses, isEmpty);
      expect(harness.client.state.scheduledMessages, isEmpty);
      verify(() => harness.defaultApi.sendScheduledMessageNow(id: 'missing')).called(1);
    });

    test('resendScheduledMessage has nothing to resend, so it throws without a request', () async {
      await expectLater(harness.client.resendScheduledMessage(missing.id), throwsStateError);

      verifyNotScheduled();
      verifyNotUpdated();
    });

    test('deleteScheduledMessage asks the server to delete it without changing the list', () async {
      final deleted = fakeDelete(missing);
      when(() => harness.defaultApi.deleteScheduledMessage(id: 'missing')).thenAnswer((_) async => deleted);

      late DeleteScheduledMessageResponse response;
      final statuses = await harness.statusesDuring(() async {
        response = (await harness.client.deleteScheduledMessage(missing.id)).getOrThrow();
      }, id: 'missing');

      expect(response, DeleteScheduledMessageResponse(duration: '0.01ms', scheduledMessage: missing));
      expect(statuses, isEmpty);
      verify(() => harness.defaultApi.deleteScheduledMessage(id: 'missing')).called(1);
    });

    test('deleteScheduledMessage rethrows when the server no longer has it either', () async {
      when(
        () => harness.defaultApi.deleteScheduledMessage(id: 'missing'),
      ).thenAnswer((_) async => Result.failure(missingError));

      await expectLater(harness.client.deleteScheduledMessage(missing.id), completesWithFailure(missingError));
    });
  });
}

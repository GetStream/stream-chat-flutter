// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../drafts/drafts_helpers.dart';
import '../fake_chat.dart';

void main() {
  final later = DateTime.now().add(const Duration(days: 1));

  test('scheduleMessage schedules what is written at the time given', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'good morning');

    final result = await composer.scheduleMessage(scheduledAt: later);

    final scheduled = channel.scheduled.single;
    expect(result, isA<SendScheduled>());
    expect(scheduled.message.text, 'good morning');
    expect(scheduled.scheduledAt, later);
  });

  test('scheduleMessage with skipPush schedules it without a push notification', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'good morning');

    await composer.scheduleMessage(scheduledAt: later, skipPush: true);

    expect(channel.scheduled.single.skipPush, isTrue);
  });

  test('scheduleMessage empties the composer', () async {
    final composer = _composer(FakeChannel(), text: 'good morning');

    await composer.scheduleMessage(scheduledAt: later);

    expect(composer.value.text, isEmpty);
  });

  test('scheduleBlockedReason is null where what is written can be scheduled', () {
    final composer = _composer(FakeChannel(), text: 'good morning');

    expect(composer.scheduleBlockedReason(), isNull);
    expect(composer.canSchedule(), isTrue);
  });

  test('scheduleBlockedReason says nothing written cannot be scheduled', () {
    final composer = _composer(FakeChannel());

    expect(composer.scheduleBlockedReason(), SendBlockedReason.empty);
    expect(composer.canSchedule(), isFalse);
  });

  test('scheduleBlockedReason needs the right to schedule messages', () {
    final channel = FakeChannel(
      capabilities: [...allCapabilities]..remove(ChannelCapability.scheduleMessage),
    );
    final composer = _composer(channel, text: 'good morning');

    expect(composer.scheduleBlockedReason(), SendBlockedReason.noPermission);
  });

  test('scheduleBlockedReason checks a live location against the time given', () {
    final composer = _composer(FakeChannel());
    composer.shareLocation(
      const LocationCoordinate(latitude: 1, longitude: 2),
      until: DateTime.now().add(const Duration(hours: 1)),
    );

    expect(composer.scheduleBlockedReason(scheduledAt: later), SendBlockedReason.invalid);
  });

  test('scheduleMessage deletes the draft', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('good morning'));
    final composer = _composer(channel);
    await pumpEventQueue();

    await composer.scheduleMessage(scheduledAt: later);
    await pumpEventQueue();

    expect(channel.deletedDrafts, [null]);
  });

  test('scheduleMessage is not held back by slow mode', () async {
    final channel = FakeChannel(cooldown: 60);
    final composer = _composer(channel, text: 'first');
    await composer.sendMessage();
    await pumpEventQueue();
    composer.text = 'later';

    final result = await composer.scheduleMessage(scheduledAt: later);

    expect(composer.cooldown.value, greaterThan(Duration.zero));
    expect(result, isA<SendScheduled>());
  });

  test('scheduleMessage refuses a user who may not schedule, and keeps the text', () async {
    final channel = FakeChannel(
      capabilities: [...allCapabilities]..remove(ChannelCapability.scheduleMessage),
    );
    final composer = _composer(channel, text: 'good morning');

    final result = await composer.scheduleMessage(scheduledAt: later);

    expect(result, const SendBlocked(SendBlockedReason.noPermission));
    expect(composer.value.text, 'good morning');
  });

  test('scheduleMessage refuses a command', () async {
    final giphy = Command(name: 'giphy');
    final composer = _composer(FakeChannel(commands: [giphy]), text: 'cats');
    composer.setCommand(giphy);
    composer.text = 'cats';

    final result = await composer.scheduleMessage(scheduledAt: later);

    expect(result, const SendBlocked(SendBlockedReason.commandNotSchedulable));
  });

  test('scheduleMessage refuses a command typed as text', () async {
    final channel = FakeChannel(commands: [Command(name: 'giphy')]);
    final composer = _composer(channel, text: '/giphy cats');

    final result = await composer.scheduleMessage(scheduledAt: later);

    expect(result, const SendBlocked(SendBlockedReason.commandNotSchedulable));
    expect(channel.scheduled, isEmpty);
  });

  test('scheduleMessage refuses an edit of a sent message', () async {
    final composer = _composer(FakeChannel())..edit(sentMessage());

    final result = await composer.scheduleMessage(scheduledAt: later);

    expect(result, const SendBlocked(SendBlockedReason.unavailable));
  });

  test('scheduleMessage the channel refuses ends as SendFailed', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'now');

    final passed = DateTime.now().subtract(const Duration(minutes: 1));

    final result = await composer.scheduleMessage(scheduledAt: passed);

    expect(result, isA<SendFailed>());
  });

  test('scheduleMessage whose time passes while it is scheduled sends the message at once', () async {
    final channel = FakeChannel()..sendsScheduleAtOnce = true;
    final composer = _composer(channel, text: 'now');

    final result = await composer.scheduleMessage(scheduledAt: later);

    expect(result, isA<SendSucceeded>());
    expect(channel.sent.single.message.text, 'now');
  });

  test('scheduleMessage refuses a live location that ends within a minute of the scheduled time', () async {
    final channel = FakeChannel();
    final until = later.add(const Duration(seconds: 30));
    final composer = _composer(channel)..shareLocation(_amsterdam, until: until);

    final result = await composer.scheduleMessage(scheduledAt: later);

    expect(result, const SendBlocked(SendBlockedReason.invalid));
    expect(channel.scheduled, isEmpty);
  });

  test('scheduleMessage accepts a live location that ends after the scheduled time', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..shareLocation(_amsterdam, until: later.add(const Duration(hours: 1)));

    final result = await composer.scheduleMessage(scheduledAt: later);

    expect(result, isA<SendScheduled>());
  });

  test('a refused schedule leaves the composer cleared', () async {
    final channel = FakeChannel()
      ..scheduleError = const ScheduledMessageRefusedError(
        ScheduledMessageErrorReason.scheduledAtTooSoon,
        'Too soon',
      );
    final composer = _composer(channel, text: 'good morning');

    await composer.scheduleMessage(scheduledAt: later);

    expect(composer.value.text, isEmpty);
  });

  test('scheduleMessage of a thread reply schedules it in the thread', () async {
    final channel = FakeChannel();
    final composer = StreamMessageComposerController(
      channel: channel,
      parentId: 'parent-1',
      value: const MessageComposerValue(text: 'reply', alsoSendToChannel: true),
    );
    addTearDown(composer.dispose);

    await composer.scheduleMessage(scheduledAt: later);

    final message = channel.scheduled.single.message;
    expect(message.parentId, 'parent-1');
    expect(message.showInChannel, isTrue);
  });

  test('scheduleMessage of a message whose link preview was dismissed skips the preview', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'see https://getstream.io');
    composer.dismissLinkPreview();

    await composer.scheduleMessage(scheduledAt: later);

    expect(channel.scheduled.single.skipEnrichUrl, isTrue);
  });

  test('editScheduled fills the composer with the scheduled message', () {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel, text: 'my draft');

    composer.editScheduled(scheduled);

    expect(composer.isEditingScheduled, isTrue);
    expect(composer.value.text, 'good morning');
  });

  group('when the edit of a scheduled message is saved', () {
    // Edits a scheduled 'good morning' into 'good evening' and saves it.
    Future<(FakeChannel, ScheduledMessage, MessageComposerSendResult)> saveEdit() async {
      final channel = FakeChannel();
      final scheduled = _listed(channel, text: 'good morning');
      final composer = _composer(channel)..editScheduled(scheduled);
      composer.text = 'good evening';
      final result = await composer.updateScheduledMessage();
      return (channel, scheduled, result);
    }

    test('updateScheduledMessage saves the edited content', () async {
      final (channel, _, result) = await saveEdit();

      expect(result, isA<SendScheduled>());
      expect(channel.client.scheduledEdits.single.message.text, 'good evening');
    });

    test('updateScheduledMessage saves the scheduled message being edited', () async {
      final (channel, scheduled, _) = await saveEdit();

      expect(channel.client.scheduledEdits.single.id, scheduled.id);
    });

    test('updateScheduledMessage keeps the scheduled time', () async {
      final (channel, _, _) = await saveEdit();

      expect(channel.client.scheduledEdits.single.scheduledAt, isNull);
    });
  });

  test('saving the edit of a scheduled message puts back what was written', () async {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel, text: 'my draft')..editScheduled(scheduled);

    await composer.updateScheduledMessage();

    expect(composer.isEditingScheduled, isFalse);
    expect(composer.value.text, 'my draft');
  });

  test('a failed save of a scheduled message ends the edit', () async {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel, text: 'my draft')..editScheduled(scheduled);
    composer.text = 'good evening';
    channel.client.updateScheduledError = const ScheduledMessageRefusedError(
      ScheduledMessageErrorReason.scheduledAtTooSoon,
      'Too soon',
    );

    final result = await composer.updateScheduledMessage();

    expect(result, isA<SendFailed>());
    expect(composer.isEditingScheduled, isFalse);
    expect(composer.value.text, 'my draft');
  });

  test('sendBlockedReason during the edit of a scheduled message ignores slow mode', () async {
    final channel = FakeChannel(cooldown: 60);
    final composer = _composer(channel, text: 'first');
    await composer.sendMessage();
    await pumpEventQueue();

    composer.editScheduled(_listed(channel, text: 'good morning'));

    expect(composer.sendBlockedReason, isNull);
  });

  test('nothing can be scheduled during the edit of a scheduled message', () {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel)..editScheduled(scheduled);

    expect(composer.scheduleBlockedReason(), SendBlockedReason.unavailable);
  });

  test('editScheduled does nothing for a scheduled message whose send failed', () {
    final channel = FakeChannel();
    final failed = _listed(channel, text: 'good morning', status: ScheduledMessageStatus.failed);
    final composer = _composer(channel, text: 'my draft')..editScheduled(failed);

    expect(composer.isEditingScheduled, isFalse);
    expect(composer.value.text, 'my draft');
  });

  group('when the scheduled message being edited is rescheduled', () {
    // Edits a scheduled 'good morning' into 'good evening' and moves it ten
    // hours later.
    Future<(FakeChannel, ScheduledMessage, DateTime, MessageComposerSendResult)> reschedule() async {
      final channel = FakeChannel();
      final scheduled = _listed(channel, text: 'good morning');
      final composer = _composer(channel)..editScheduled(scheduled);
      composer.text = 'good evening';
      final evening = scheduled.scheduledAt.add(const Duration(hours: 10));
      final result = await composer.rescheduleMessage(scheduledAt: evening);
      return (channel, scheduled, evening, result);
    }

    test('rescheduleMessage moves the scheduled message being edited', () async {
      final (channel, scheduled, _, result) = await reschedule();

      expect(result, isA<SendScheduled>());
      expect(channel.client.reschedules.single.id, scheduled.id);
    });

    test('rescheduleMessage moves it to the new time', () async {
      final (channel, _, evening, _) = await reschedule();

      expect(channel.client.reschedules.single.scheduledAt, evening);
    });

    test('rescheduleMessage saves no content', () async {
      final (channel, _, _, _) = await reschedule();

      expect(channel.client.scheduledEdits, isEmpty);
    });
  });

  group('a scheduling request the server refuses', () {
    const tooFar = StreamApiException(message: 'Too far', statusCode: 400, code: StreamErrorCode(116));

    // Each scheduling request, made with the server failing it with an error.
    final requests = <(String, Future<MessageComposerSendResult> Function(Object))>[
      (
        'scheduleMessage',
        (error) {
          final channel = FakeChannel()..scheduleError = error;
          return _composer(channel, text: 'good morning').scheduleMessage(scheduledAt: later);
        },
      ),
      (
        'updateScheduledMessage',
        (error) {
          final channel = FakeChannel();
          final scheduled = _listed(channel, text: 'good morning');
          channel.client.updateScheduledError = error;
          return (_composer(channel)..editScheduled(scheduled)).updateScheduledMessage();
        },
      ),
      (
        'rescheduleMessage',
        (error) {
          final channel = FakeChannel();
          final scheduled = _listed(channel, text: 'good morning');
          channel.client.rescheduleError = error;
          final composer = _composer(channel)..editScheduled(scheduled);
          return composer.rescheduleMessage(scheduledAt: scheduled.scheduledAt.add(const Duration(hours: 1)));
        },
      ),
    ];

    for (final (name, request) in requests) {
      test('$name fails with the reason the server gives', () async {
        final result = await request(tooFar);

        final failed = result as SendFailed;
        expect(failed.error, const ScheduledMessageRefusedError(.scheduledAtTooFar, 'Too far'));
      });

      for (final error in [
        const StreamApiException(message: 'Unavailable', statusCode: 503, code: StreamErrorCode(116)),
        const StreamNetworkException(message: 'Offline'),
      ]) {
        test('$name passes on a ${error.runtimeType} that can be retried', () async {
          final result = await request(error);

          expect((result as SendFailed).error, error);
        });
      }
    }
  });

  test('rescheduleMessage leaves what is written as it was', () async {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel)..editScheduled(scheduled);
    composer.text = 'good evening';

    await composer.rescheduleMessage(scheduledAt: scheduled.scheduledAt.add(const Duration(hours: 10)));

    expect(composer.value.text, 'good evening');
  });

  test('rescheduleMessage moves the edit to the new time', () async {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel)..editScheduled(scheduled);
    final evening = scheduled.scheduledAt.add(const Duration(hours: 10));

    await composer.rescheduleMessage(scheduledAt: evening);

    final mode = composer.value.mode as ScheduledEditingMode;
    expect(mode.scheduledMessage.scheduledAt, evening);
  });

  test('saving the edit of a scheduled message leaves the draft alone', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('my draft'));
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel);
    await pumpEventQueue();
    composer.editScheduled(scheduled);

    await composer.updateScheduledMessage();
    await pumpEventQueue();

    expect(channel.deletedDrafts, isEmpty);
    expect(channel.savedDrafts, isEmpty);
  });

  test('the edit of a scheduled message sends no typing events', () {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel)..editScheduled(scheduled);

    composer.text = 'good evening';

    expect(channel.keyStrokes, isEmpty);
  });

  test('clear during the edit of a scheduled message keeps the edit', () {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel)..editScheduled(scheduled);

    composer.clear();

    expect(composer.isEditingScheduled, isTrue);
    expect(composer.value.text, isEmpty);
  });

  test('the edit of a scheduled message checks its live location against its time', () async {
    final channel = FakeChannel();
    final listed = _listed(channel, text: 'on my way');
    final endsBefore = listed.scheduledAt.subtract(const Duration(hours: 1));
    final location = Location(
      latitude: _amsterdam.latitude,
      longitude: _amsterdam.longitude,
      createdByDeviceId: 'phone',
      endAt: endsBefore,
    );
    final scheduled = listed.copyWith(message: listed.message.copyWith(sharedLocation: location));
    channel.client.listScheduled(scheduled);
    final composer = _composer(channel)..editScheduled(scheduled);

    expect(composer.canSend, isFalse);
    expect(await composer.updateScheduledMessage(), const SendBlocked(SendBlockedReason.invalid));
  });

  test('saving a scheduled message that quotes a deleted message is refused', () async {
    final channel = FakeChannel();
    final quoted = sentMessage(id: 'quoted').copyWith(type: MessageType.deleted);
    channel.state!.messages = [quoted];
    final scheduled = _listed(channel, text: 'reply', quotedMessage: quoted);
    final composer = _composer(channel)..editScheduled(scheduled);

    final result = await composer.updateScheduledMessage();

    expect(result, const SendBlocked(SendBlockedReason.quotedMessageDeleted));
  });
}

StreamMessageComposerController _composer(
  FakeChannel channel, {
  String text = '',
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    value: MessageComposerValue(text: text),
  );
  addTearDown(composer.dispose);
  return composer;
}

// A message scheduled in [channel] for tomorrow, listed in its client.
ScheduledMessage _listed(
  FakeChannel channel, {
  required String text,
  ScheduledMessageStatus status = ScheduledMessageStatus.scheduled,
  Message? quotedMessage,
}) {
  final scheduled = ScheduledMessage(
    cid: channel.cid,
    user: signedInUser,
    message: Message(
      id: 'scheduled-1',
      text: text,
      quotedMessage: quotedMessage,
      quotedMessageId: quotedMessage?.id,
    ),
    scheduledAt: DateTime.now().add(const Duration(days: 1)),
    status: status,
  );
  channel.client.listScheduled(scheduled);
  return scheduled;
}

const _amsterdam = LocationCoordinate(latitude: 52.37, longitude: 4.89);

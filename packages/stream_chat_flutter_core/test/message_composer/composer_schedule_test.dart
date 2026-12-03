// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'drafts_helpers.dart';
import 'fake_chat.dart';

void main() {
  final later = DateTime.now().add(const Duration(days: 1));

  test('scheduleMessage schedules what is written at the time given', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'good morning');

    final result = await composer.scheduleMessage(later);

    final scheduled = channel.scheduled.single;
    expect(result, isA<SendScheduled>());
    expect((scheduled.message.text, scheduled.scheduledAt), ('good morning', later));
  });

  test('scheduleMessage empties the composer', () async {
    final composer = _composer(FakeChannel(), text: 'good morning');

    await composer.scheduleMessage(later);

    expect(composer.value.text, isEmpty);
  });

  test('scheduleBlockedReason is null where what is written can be scheduled', () {
    final composer = _composer(FakeChannel(), text: 'good morning');

    expect((composer.scheduleBlockedReason, composer.canSchedule), (null, true));
  });

  test('scheduleBlockedReason says nothing written cannot be scheduled', () {
    final composer = _composer(FakeChannel());

    expect((composer.scheduleBlockedReason, composer.canSchedule), (SendBlockedReason.empty, false));
  });

  test('scheduleBlockedReason needs the right to schedule messages', () {
    final channel = FakeChannel(
      capabilities: [...allCapabilities]..remove(ChannelCapability.scheduleMessage),
    );
    final composer = _composer(channel, text: 'good morning');

    expect(composer.scheduleBlockedReason, SendBlockedReason.noPermission);
  });

  test('an interceptor canceling a schedule keeps the text', () async {
    final channel = FakeChannel();
    final composer = _composer(
      channel,
      text: 'good morning',
      interceptors: [HookInterceptor(send: (_) => null)],
    );

    final result = await composer.scheduleMessage(later);

    expect(result, const SendCanceled());
    expect(channel.scheduled, isEmpty);
    expect(composer.value.text, 'good morning');
  });

  test('onSendResult is told a schedule ended as a scheduled message', () async {
    final told = <(MessageComposerSendKind, MessageComposerSendResult)>[];
    final composer = _composer(
      FakeChannel(),
      text: 'good morning',
      interceptors: [HookInterceptor(sendResult: (details) => told.add((details.kind, details.result)))],
    );

    await composer.scheduleMessage(later);

    final [(kind, result)] = told;
    expect(kind, MessageComposerSendKind.scheduledMessage);
    expect(result, isA<SendScheduled>());
  });

  test('scheduleMessage deletes the draft', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('good morning'));
    final composer = _composer(channel);
    await pumpEventQueue();

    await composer.scheduleMessage(later);
    await pumpEventQueue();

    expect(channel.deletedDrafts, [null]);
  });

  test('scheduleMessage is not held back by slow mode', () async {
    final channel = FakeChannel(cooldown: 60);
    final composer = _composer(channel, text: 'first');
    await composer.sendMessage();
    await pumpEventQueue();
    composer.text = 'later';

    final result = await composer.scheduleMessage(later);

    expect(composer.isSlowModeActive, isTrue);
    expect(result, isA<SendScheduled>());
  });

  test('scheduleMessage refuses a user who may not schedule, and keeps the text', () async {
    final channel = FakeChannel(
      capabilities: [...allCapabilities]..remove(ChannelCapability.scheduleMessage),
    );
    final composer = _composer(channel, text: 'good morning');

    final result = await composer.scheduleMessage(later);

    expect(result, const SendBlocked(SendBlockedReason.noPermission));
    expect(composer.value.text, 'good morning');
  });

  test('scheduleMessage refuses a command', () async {
    final giphy = Command(name: 'giphy');
    final composer = _composer(FakeChannel(commands: [giphy]), text: 'cats');
    composer.setCommand(giphy);
    composer.text = 'cats';

    final result = await composer.scheduleMessage(later);

    expect(result, const SendBlocked(SendBlockedReason.commandNotAllowed));
  });

  test('scheduleMessage refuses an edit of a sent message', () async {
    final composer = _composer(FakeChannel())..edit(sentMessage());

    final result = await composer.scheduleMessage(later);

    expect(result, const SendBlocked(SendBlockedReason.unavailable));
  });

  test('scheduleMessage at a time already passed is refused, and the content comes back', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'now');

    final result = await composer.scheduleMessage(DateTime.now().subtract(const Duration(minutes: 1)));

    expect(result, isA<SendFailed>());
    expect(composer.value.text, 'now');
  });

  test('scheduleMessage whose time passes while it is scheduled sends the message at once', () async {
    final channel = FakeChannel()..sendsScheduleAtOnce = true;
    final composer = _composer(channel, text: 'now');

    final result = await composer.scheduleMessage(later);

    expect(result, isA<SendSucceeded>());
    expect(channel.sent.single.message.text, 'now');
  });

  test('scheduleMessage refuses a live location that ends within a minute of the scheduled time', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..shareLocation(_amsterdam, until: later.add(const Duration(seconds: 30)));

    final result = await composer.scheduleMessage(later);

    expect(result, const SendBlocked(SendBlockedReason.invalid));
    expect(channel.scheduled, isEmpty);
  });

  test('scheduleMessage accepts a live location that ends after the scheduled time', () async {
    final channel = FakeChannel();
    final composer = _composer(channel)..shareLocation(_amsterdam, until: later.add(const Duration(hours: 1)));

    final result = await composer.scheduleMessage(later);

    expect(result, isA<SendScheduled>());
  });

  test('a refused schedule puts the text back', () async {
    final channel = FakeChannel()
      ..scheduleError = const ScheduledMessageRefusedError(ScheduledMessageErrorReason.scheduledAtTooSoon, 'Too soon');
    final composer = _composer(channel, text: 'good morning');

    final result = await composer.scheduleMessage(later);

    expect(result, isA<SendFailed>());
    expect(composer.value.text, 'good morning');
  });

  test('a schedule that fails but stays listed leaves the composer empty', () async {
    final channel = FakeChannel()
      ..scheduleError = const StreamNetworkException(message: 'offline')
      ..listsFailedSchedule = true;
    final composer = _composer(channel, text: 'good morning');

    final result = await composer.scheduleMessage(later);

    expect(result, isA<SendFailedButQueued>());
    expect(composer.value.text, isEmpty);
  });

  test('onSend is told a schedule is a schedule, and when it is sent', () async {
    MessageComposerSendDetails? given;
    final composer = _composer(
      FakeChannel(),
      text: 'good morning',
      interceptors: [
        HookInterceptor(
          send: (details) {
            given = details;
            return details.message;
          },
        ),
      ],
    );

    await composer.scheduleMessage(later);

    expect((given?.kind, given?.scheduledAt), (MessageComposerSendKind.scheduledMessage, later));
  });

  test('scheduleMessage of a thread reply schedules it in the thread', () async {
    final channel = FakeChannel();
    final composer = StreamMessageComposerController(
      channel: channel,
      parentId: 'parent-1',
      value: const MessageComposerValue(text: 'reply', alsoSendToChannel: true),
    );
    addTearDown(composer.dispose);

    await composer.scheduleMessage(later);

    final message = channel.scheduled.single.message;
    expect((message.parentId, message.showInChannel), ('parent-1', true));
  });

  test('scheduleMessage of a message whose link preview was dismissed skips the preview', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'see https://getstream.io');
    composer.dismissLinkPreview();

    await composer.scheduleMessage(later);

    expect(channel.scheduled.single.skipEnrichUrl, isTrue);
  });

  test('editScheduled fills the composer with the scheduled message', () {
    final scheduled = _listed(FakeChannel(), text: 'good morning');
    final composer = _composer(FakeChannel(), text: 'my draft');

    composer.editScheduled(scheduled);

    expect((composer.isEditingScheduled, composer.value.text), (true, 'good morning'));
  });

  test('sendMessage saves the edit of a scheduled message at its time', () async {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel)..editScheduled(scheduled);
    composer.text = 'good evening';

    final result = await composer.sendMessage();

    final edit = channel.client.scheduledEdits.single;
    expect(result, isA<SendScheduled>());
    expect((edit.id, edit.message.text, edit.scheduledAt), (scheduled.id, 'good evening', null));
  });

  test('saving the edit of a scheduled message puts back what was written', () async {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel, text: 'my draft')..editScheduled(scheduled);

    await composer.sendMessage();

    expect((composer.isEditingScheduled, composer.value.text), (false, 'my draft'));
  });

  test('a failed save of a scheduled message leaves the edit', () async {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel, text: 'my draft')..editScheduled(scheduled);
    composer.text = 'good evening';
    channel.client.updateScheduledError = const ScheduledMessageRefusedError(
      ScheduledMessageErrorReason.scheduledAtTooSoon,
      'Too soon',
    );

    final result = await composer.sendMessage();

    expect(result, isA<SendFailed>());
    expect((composer.isEditingScheduled, composer.value.text), (false, 'my draft'));
  });

  test('sendMessage saves a scheduled message whose move failed at its listed time', () async {
    final channel = FakeChannel();
    final moveFailed = _listed(
      channel,
      text: 'good morning',
      status: ScheduledMessageStatus.failed,
      failure: const ScheduledMessageUpdatingFailed(isRetriable: true),
    );
    final composer = _composer(channel)..editScheduled(moveFailed);

    await composer.sendMessage();

    expect(channel.client.scheduledEdits.single.scheduledAt, moveFailed.scheduledAt);
  });

  test('sendBlockedReason during the edit of a scheduled message is its scheduleBlockedReason', () {
    final channel = FakeChannel(cooldown: 60);
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel)..editScheduled(scheduled);
    composer.text = '';

    expect(composer.sendBlockedReason, composer.scheduleBlockedReason);
    expect(composer.sendBlockedReason, SendBlockedReason.empty);
  });

  test('onSend is told the save of a scheduled message is a scheduled edit', () async {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'good morning');
    final kinds = <MessageComposerSendKind>[];
    final composer = _composer(
      channel,
      interceptors: [
        HookInterceptor(
          send: (details) {
            kinds.add(details.kind);
            return details.message;
          },
        ),
      ],
    );
    composer.editScheduled(scheduled);
    await pumpEventQueue();

    await composer.sendMessage();

    expect(kinds, [MessageComposerSendKind.scheduledEdit]);
  });

  test('onSendResult is told the save of a scheduled message ended as a scheduled edit', () async {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'good morning');
    final kinds = <MessageComposerSendKind>[];
    final composer = _composer(
      channel,
      interceptors: [HookInterceptor(sendResult: (details) => kinds.add(details.kind))],
    )..editScheduled(scheduled);
    await pumpEventQueue();

    await composer.sendMessage();

    expect(kinds, [MessageComposerSendKind.scheduledEdit]);
  });

  test('scheduleMessage during the edit of a scheduled message moves it', () async {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel)..editScheduled(scheduled);
    final evening = later.add(const Duration(hours: 10));

    await composer.scheduleMessage(evening);

    expect(channel.client.scheduledEdits.single.scheduledAt, evening);
  });

  test('sendMessage asks for a new time for a scheduled message whose send failed', () async {
    final channel = FakeChannel();
    final failed = _listed(channel, text: 'good morning', status: ScheduledMessageStatus.failed);
    final composer = _composer(channel)..editScheduled(failed);

    final result = await composer.sendMessage();

    expect(result, const SendBlocked(SendBlockedReason.rescheduleRequired));
    expect(composer.isEditingScheduled, isTrue);
  });

  test('scheduleMessage schedules a failed scheduled message again under a new id', () async {
    final channel = FakeChannel();
    final failed = _listed(channel, text: 'good morning', status: ScheduledMessageStatus.failed);
    final composer = _composer(channel)..editScheduled(failed);

    final result = await composer.scheduleMessage(later);

    expect(result, isA<SendScheduled>());
    expect(channel.scheduled.single.message.id, isNot(failed.id));
  });

  test('scheduling a failed scheduled message again deletes the failed one', () async {
    final channel = FakeChannel();
    final failed = _listed(channel, text: 'good morning', status: ScheduledMessageStatus.failed);
    final composer = _composer(channel)..editScheduled(failed);
    await pumpEventQueue();

    await composer.scheduleMessage(later);
    await pumpEventQueue();

    expect(channel.client.deletedScheduled, [failed.id]);
  });

  test('scheduling a failed scheduled message again drops a quote of a deleted message', () async {
    final channel = FakeChannel();
    final quoted = sentMessage(id: 'quoted').copyWith(type: MessageType.deleted);
    channel.state!.messages = [quoted];
    final failed = _listed(
      channel,
      text: 'reply',
      status: ScheduledMessageStatus.failed,
      quotedMessage: quoted,
    );
    final composer = _composer(channel)..editScheduled(failed);

    final result = await composer.scheduleMessage(later);

    final message = channel.scheduled.single.message;
    expect(result, isA<SendScheduled>());
    expect((message.quotedMessageId, message.quotedMessage), (null, null));
  });

  test('saving the edit of a scheduled message leaves the draft alone', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('my draft'));
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel);
    await pumpEventQueue();
    composer.editScheduled(scheduled);

    await composer.sendMessage();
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

    expect((composer.isEditingScheduled, composer.value.text), (true, ''));
  });

  test('onStartEdit opens a scheduled message for editing', () async {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'sealed');
    final composer = _composer(
      channel,
      interceptors: [
        HookInterceptor(startEdit: (details) => details.message.copyWith(text: 'opened')),
      ],
    );

    composer.editScheduled(scheduled);
    await pumpEventQueue();

    expect(composer.value.text, 'opened');
  });

  test('a scheduled message whose move failed is saved at the time it was moved to', () async {
    final channel = FakeChannel();
    final scheduled = _listed(channel, text: 'good morning');
    final composer = _composer(channel)..editScheduled(scheduled);
    final evening = later.add(const Duration(hours: 10));
    channel.client.updateScheduledError = const StreamNetworkException(message: 'offline');
    await composer.scheduleMessage(evening);
    await pumpEventQueue();

    // Opened again from the message as it was before the move.
    composer.editScheduled(scheduled);
    await composer.sendMessage();

    expect(channel.client.scheduledEdits.single.scheduledAt, evening);
  });

  test('a failed scheduled message scheduled again but left failed is kept', () async {
    final channel = FakeChannel()
      ..scheduleError = const StreamNetworkException(message: 'offline')
      ..listsFailedSchedule = true;
    final failed = _listed(channel, text: 'good morning', status: ScheduledMessageStatus.failed);
    final composer = _composer(channel)..editScheduled(failed);
    await pumpEventQueue();

    final result = await composer.scheduleMessage(later);
    await pumpEventQueue();

    expect(result, isA<SendFailedButQueued>());
    expect(channel.client.deletedScheduled, isEmpty);
  });

  test('saving a scheduled message that quotes a deleted message is refused', () async {
    final channel = FakeChannel();
    final quoted = sentMessage(id: 'quoted').copyWith(type: MessageType.deleted);
    channel.state!.messages = [quoted];
    final scheduled = _listed(channel, text: 'reply', quotedMessage: quoted);
    final composer = _composer(channel)..editScheduled(scheduled);

    final result = await composer.sendMessage();

    expect(result, const SendBlocked(SendBlockedReason.quotedMessageDeleted));
  });
}

StreamMessageComposerController _composer(
  FakeChannel channel, {
  String text = '',
  List<StreamMessageComposerInterceptor> interceptors = const [],
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    config: StreamMessageComposerConfig(interceptors: interceptors),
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
  ScheduledMessageFailure? failure,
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
    failure: failure,
  );
  channel.client.listScheduled(scheduled);
  return scheduled;
}

const _amsterdam = LocationCoordinate(latitude: 52.37, longitude: 4.89);

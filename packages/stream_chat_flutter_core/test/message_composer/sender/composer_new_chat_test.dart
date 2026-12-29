// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../drafts/drafts_helpers.dart';
import '../fake_chat.dart';

void main() {
  test('canSend is true on a channel that has not been created yet', () {
    final composer = _composer(FakeChannel(created: false), text: 'hi');

    expect(composer.canSend, isTrue);
  });

  test('sendMessage creates the channel before sending', () async {
    final channel = FakeChannel(created: false);
    final composer = _composer(channel, text: 'first message');

    await composer.sendMessage();

    expect(channel.watchCalls, 1);
    expect(channel.sent.single.message.text, 'first message');
  });

  test('sendMessage does not create a channel that exists', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi');

    await composer.sendMessage();

    expect(channel.watchCalls, 0);
  });

  test('sendMessage after a failed creation creates the channel and sends', () async {
    final channel = FakeChannel(created: false)..watchError = StateError('offline');
    final composer = _composer(channel, text: 'first message');
    await composer.sendMessage();

    await composer.sendMessage();

    expect(channel.sent.single.message.text, 'first message');
  });

  test('a channel created by a send after a failed creation is followed for slow mode', () async {
    final channel = FakeChannel(created: false, cooldown: 10)..watchError = StateError('offline');
    final composer = _composer(channel, text: 'first message');
    await composer.sendMessage();

    await composer.sendMessage();
    await pumpEventQueue();

    expect(composer.cooldown.value, greaterThan(Duration.zero));
  });

  test('a channel created by a send after a failed creation is followed for its capabilities', () async {
    final channel = FakeChannel(created: false)..watchError = StateError('offline');
    final composer = _composer(channel, text: 'first message');
    await composer.sendMessage();

    await composer.sendMessage();
    await pumpEventQueue();

    channel.capabilities = [...allCapabilities]..remove(ChannelCapability.sendMessage);
    await pumpEventQueue();

    expect(composer.capabilities.value.canSendMessage, isFalse);
  });

  test('a send on a frozen channel that is not yet created is sent', () async {
    final channel = FakeChannel(created: false, frozen: true);
    final composer = _composer(channel, text: 'hi');

    final result = await composer.sendMessage();

    expect(result, isA<SendSucceeded>());
    expect(channel.sent.single.message.text, 'hi');
  });

  test('updateMessage on a channel not yet watched watches it first, then saves the edit', () async {
    final channel = FakeChannel(created: false);
    final composer = _composer(channel)..edit(sentMessage(text: 'typo'));
    composer.text = 'fixed';

    final result = await composer.updateMessage();

    expect(result, isA<SendSucceeded>());
    expect(channel.watchCalls, 1);
    expect(channel.updated.single.message.text, 'fixed');
  });

  test('updateScheduledMessage on a channel not yet watched watches it first', () async {
    final channel = FakeChannel(created: false);
    final composer = _composer(channel)..editScheduled(_scheduled(channel));
    composer.text = 'good evening';

    final result = await composer.updateScheduledMessage();

    expect(result, isA<SendScheduled>());
    expect(channel.watchCalls, 1);
    expect(channel.client.scheduledEdits.single.message.text, 'good evening');
  });

  test('rescheduleMessage on a channel not yet watched watches it first', () async {
    final channel = FakeChannel(created: false);
    final scheduled = _scheduled(channel);
    final composer = _composer(channel)..editScheduled(scheduled);
    final evening = scheduled.scheduledAt.add(const Duration(hours: 10));

    final result = await composer.rescheduleMessage(scheduledAt: evening);

    expect(result, isA<SendScheduled>());
    expect(channel.watchCalls, 1);
    expect(channel.client.reschedules.single.scheduledAt, evening);
  });

  test('updateMessage whose watch fails ends as SendFailed and saves nothing', () async {
    final channel = FakeChannel(created: false)..watchError = StateError('offline');
    final composer = _composer(channel)..edit(sentMessage(text: 'typo'));

    final result = await composer.updateMessage();

    expect(result, isA<SendFailed>());
    expect(channel.updated, isEmpty);
  });

  test('updateScheduledMessage whose watch fails ends as SendFailed and saves nothing', () async {
    final channel = FakeChannel(created: false)..watchError = StateError('offline');
    final composer = _composer(channel)..editScheduled(_scheduled(channel));

    final result = await composer.updateScheduledMessage();

    expect(result, isA<SendFailed>());
    expect(channel.client.scheduledEdits, isEmpty);
  });

  test('rescheduleMessage whose watch fails ends as SendFailed and moves nothing', () async {
    final channel = FakeChannel(created: false)..watchError = StateError('offline');
    final scheduled = _scheduled(channel);
    final composer = _composer(channel)..editScheduled(scheduled);

    final later = scheduled.scheduledAt.add(const Duration(hours: 1));

    final result = await composer.rescheduleMessage(scheduledAt: later);

    expect(result, isA<SendFailed>());
    expect(channel.client.reschedules, isEmpty);
  });

  test('a channel created by an update after a failed creation is followed for its capabilities', () async {
    final channel = FakeChannel(created: false)..watchError = StateError('offline');
    final composer = _composer(channel)..edit(sentMessage(text: 'typo'));
    await composer.updateMessage();

    composer.edit(sentMessage(text: 'typo'));
    await composer.updateMessage();
    await pumpEventQueue();

    channel.capabilities = [...allCapabilities]..remove(ChannelCapability.sendMessage);
    await pumpEventQueue();

    expect(composer.capabilities.value.canSendMessage, isFalse);
  });

  test('typing reports keystrokes once the channel is created', () async {
    final channel = FakeChannel(created: false);
    final composer = _composer(channel, text: 'first');
    await composer.sendMessage();

    composer.textEditingController.text = 'second';

    expect(channel.keyStrokes, [null]);
  });

  test('typing reports no keystrokes before the channel is created', () {
    final channel = FakeChannel(created: false);
    final composer = _composer(channel);

    composer.textEditingController.text = 'h';

    expect(channel.keyStrokes, isEmpty);
  });

  test('typing reports keystrokes once the channel is created elsewhere', () async {
    final channel = FakeChannel(created: false);
    final composer = _composer(channel);

    await channel.watch();
    await pumpEventQueue();
    composer.textEditingController.text = 'h';

    expect(channel.keyStrokes, [null]);
  });

  test('dispose saves no draft for a channel that was never created', () async {
    final channel = FakeChannel(created: false);

    StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'unfinished'),
    ).dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
  });

  test('a send that creates the channel deletes its saved draft instead of restoring it', () async {
    final channel = FakeChannel(created: false)..saveDraftElsewhere(savedDraft('unfinished'));
    final composer = _composer(channel, text: 'hi');

    await composer.sendMessage();
    await pumpEventQueue();

    expect(composer.value.text, '');
    expect(channel.deletedDrafts, [null]);
  });

  test('a failed delete of the draft a send replaced is logged under SCh:Composer:Draft', () async {
    final records = <StreamLogRecord>[];
    StreamLogger.handler = StreamLogHandler.from(records.add);
    StreamLogger.priority = StreamLogPriority.verbose;
    addTearDown(StreamLogger.reset);
    final channel = FakeChannel(created: false)
      ..saveDraftElsewhere(savedDraft('unfinished'))
      ..deleteDraftError = StateError('offline');
    final composer = StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'hi'),
    );
    addTearDown(composer.dispose);

    await composer.sendMessage();
    await pumpEventQueue();

    expect(records.map((it) => it.tag), ['SCh:Composer:Draft']);
  });

  test('capabilities report a frozen channel created after its first creation failed', () async {
    final channel = FakeChannel(created: false, frozen: true)..watchError = StateError('offline');
    final composer = _composer(channel, text: 'hi');
    await expectLater(channel.watch(), throwsStateError);

    await channel.watch();
    await pumpEventQueue();

    expect(composer.capabilities.value.isFrozen, isTrue);
  });

  test('capabilities report a frozen channel once it is created elsewhere', () async {
    final channel = FakeChannel(created: false, frozen: true);
    final composer = _composer(channel, text: 'hi');

    await channel.watch();
    await pumpEventQueue();

    expect(composer.capabilities.value.isFrozen, isTrue);
  });
}

StreamMessageComposerController _composer(FakeChannel channel, {String? text}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    value: MessageComposerValue(text: text ?? ''),
  );
  addTearDown(composer.dispose);
  return composer;
}

// A pending scheduled message of [channel], listed by its client.
ScheduledMessage _scheduled(FakeChannel channel) {
  final scheduled = ScheduledMessage(
    cid: channel.cid,
    user: signedInUser,
    message: Message(id: 'scheduled-1', text: 'good morning', user: signedInUser),
    scheduledAt: DateTime.now().add(const Duration(days: 1)),
    status: ScheduledMessageStatus.scheduled,
  );
  channel.client.listScheduled(scheduled);
  return scheduled;
}

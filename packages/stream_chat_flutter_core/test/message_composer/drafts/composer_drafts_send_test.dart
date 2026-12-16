// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';
import 'drafts_helpers.dart';

void main() {
  test('a failed delete of the draft on send is logged under SCh:Composer:Draft', () async {
    final records = <StreamLogRecord>[];
    final channel = FakeChannel();
    final composer = draftsComposer(channel, text: 'unfinished');
    await composer.updateDraft();
    StreamLogger.handler = StreamLogHandler.from(records.add);
    StreamLogger.priority = StreamLogPriority.verbose;
    addTearDown(StreamLogger.reset);
    channel.deleteDraftError = StateError('offline');

    await composer.sendMessage();
    await pumpEventQueue();

    expect(records.map((it) => it.tag), ['SCh:Composer:Draft']);
  });

  test('a thread send deletes the draft saved there, though its parent is not loaded', () async {
    final channel = FakeChannel()..unloadedParents.add('parent');
    final composer = draftsComposer(channel, parentId: 'parent', text: 'reply');
    await composer.updateDraft();

    await composer.sendMessage();
    await pumpEventQueue();

    expect(channel.deletedDrafts, ['parent']);
  });

  test('a send drops a save waiting for one under way', () async {
    final channel = FakeChannel()..createDraftGate = Completer<void>();
    final composer = draftsComposer(channel, text: 'first');
    composer.updateDraft().ignore();
    composer.text = 'second';
    composer.updateDraft().ignore();
    composer.text = 'hello';
    composer.sendMessage().ignore();
    await pumpEventQueue();

    channel.createDraftGate!.complete();
    await pumpEventQueue();

    expect(channel.savedDrafts.map((it) => it.text), ['first']);
  });

  test('a send deletes the draft only after the save under way lands', () async {
    final channel = FakeChannel()..createDraftGate = Completer<void>();
    final composer = draftsComposer(channel, text: 'first');
    composer.updateDraft().ignore();
    composer.text = 'hello';
    composer.sendMessage().ignore();
    await pumpEventQueue();
    final deletedWhileSaving = [...channel.deletedDrafts];

    channel.createDraftGate!.complete();
    await pumpEventQueue();

    expect(deletedWhileSaving, isEmpty);
    expect(channel.deletedDrafts, [null]);
  });

  test('leaving during a send keeps what was written meanwhile as the draft', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('sending'));
    final gate = Completer<void>();
    channel.sendGate = gate;
    final composer = draftsComposer(channel, dispose: false);
    await pumpEventQueue();
    final sending = composer.sendMessage();
    composer.textEditingController.text = 'written meanwhile';

    composer.updateDraft().ignore();
    composer.dispose();
    gate.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.savedDrafts.single.text, 'written meanwhile');
    expect(channel.state?.draft?.message.text, 'written meanwhile');
  });

  test('leaving while an edit is sent saves what was written before the edit', () async {
    final channel = FakeChannel();
    final gate = Completer<void>();
    final composer = slowSendComposer(channel, gate, text: 'my draft', dispose: false)..edit(sentMessage());
    final sending = composer.updateMessage();

    composer.updateDraft().ignore();
    composer.dispose();
    gate.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.savedDrafts.single.text, 'my draft');
  });

  test('leaving while a command is sent saves nothing of what the command set aside', () async {
    final channel = FakeChannel();
    final gate = Completer<void>();
    final composer = slowSendComposer(channel, gate, text: 'my draft', dispose: false)
      ..setCommand(Command(name: 'giphy'));
    composer.textEditingController.text = 'cats';
    final sending = composer.sendMessage();

    composer.updateDraft().ignore();
    composer.dispose();
    gate.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
  });

  for (final parentId in [null, 'parent']) {
    final where = parentId == null ? 'channel' : 'thread';

    test('a $where send deletes its draft even when the draft was read again meanwhile', () async {
      final channel = FakeChannel()..saveDraftElsewhere(savedDraft('hi'), parentId: parentId);
      final gate = Completer<void>();
      final composer = slowSendComposer(channel, gate, parentId: parentId);
      await pumpEventQueue();
      final sending = composer.sendMessage();

      // The same draft, read again, as on a reconnect.
      channel.saveDraftElsewhere(savedDraft('hi'), parentId: parentId);
      gate.complete();
      await sending;
      await pumpEventQueue();

      expect(channel.deletedDrafts, [parentId]);
    });
  }

  test('a send deletes its draft even when reading it again changed when it was created', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('hi'));
    final gate = Completer<void>();
    final composer = slowSendComposer(channel, gate);
    await pumpEventQueue();
    final sending = composer.sendMessage();

    // As a cached read can return the same draft without its creation time.
    channel.saveDraftElsewhere(
      Draft(
        channelCid: 'messaging:test',
        createdAt: DateTime.utc(1),
        message: DraftMessage(text: 'hi'),
      ),
    );
    gate.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.deletedDrafts, [null]);
  });

  test('updateDraft does not save what a new message being sent takes', () async {
    final channel = FakeChannel();
    final gate = Completer<void>();
    final composer = slowSendComposer(channel, gate, text: 'on its way');
    final sending = composer.sendMessage();

    await composer.updateDraft();
    gate.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
  });

  test('leaving while a send with a link waits saves no draft', () async {
    final channel = FakeChannel();
    final gate = Completer<void>();
    final composer = slowSendComposer(channel, gate, dispose: false);
    await pumpEventQueue();
    composer.textEditingController.text = 'see https://getstream.io';
    final sending = composer.sendMessage();
    await pumpEventQueue();

    composer.updateDraft().ignore();
    composer.dispose();
    gate.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
    expect(channel.state!.draft, isNull);
  });

  test('a send deletes the draft updateDraft saved before more was written', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel, text: 'hel');
    await composer.updateDraft();

    composer.textEditingController.text = 'hello world';
    await composer.sendMessage();
    await pumpEventQueue();

    expect(channel.state!.draft, isNull);
  });

  test('sendMessage deletes the saved draft', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('saved draft'));
    final composer = draftsComposer(channel);
    await pumpEventQueue();

    await composer.sendMessage();
    await pumpEventQueue();

    expect(channel.deletedDrafts, [null]);
  });

  test('text typed right after a send survives the deleted draft', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('saved draft'));
    final composer = draftsComposer(channel);
    await pumpEventQueue();
    final sending = composer.sendMessage();

    composer.textEditingController.text = 'next message';
    await sending;
    await pumpEventQueue();

    expect(composer.value.text, 'next message');
  });

  test('a send deletes the draft the composer showed even after saving it failed', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('a'));
    final composer = draftsComposer(channel);
    await pumpEventQueue();
    composer.textEditingController.text = 'ab';
    channel.createDraftError = StateError('offline');
    await composer.updateDraft();

    await composer.sendMessage();
    await pumpEventQueue();

    expect(channel.state!.draft, isNull);
  });

  test('clearing a command while its send waits leaves nothing the send took', () async {
    final channel = FakeChannel(commands: [Command(name: 'giphy')]);
    final gate = Completer<void>();
    final composer = slowSendComposer(channel, gate, text: 'hello');
    composer.setCommand(Command(name: 'giphy'));
    composer.textEditingController.text = 'cats';
    final sending = composer.sendMessage();

    composer.clearCommand();
    gate.complete();
    await sending;
    await pumpEventQueue();

    expect(composer.value.text, isEmpty);
    expect(channel.state!.draft, isNull);
  });

  test('text typed again while a send waits is saved when leaving', () async {
    final channel = FakeChannel()..sendGate = Completer<void>();
    final composer = draftsComposer(channel, text: 'ok', dispose: false);
    final sending = composer.sendMessage();
    await pumpEventQueue();

    composer.textEditingController.text = 'ok';
    composer.updateDraft().ignore();
    composer.dispose();
    channel.sendGate!.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.savedDrafts.map((it) => it.text), ['ok']);
  });

  test('a send logs nothing when its draft was already deleted elsewhere', () async {
    final records = <StreamLogRecord>[];
    StreamLogger.handler = StreamLogHandler.from(records.add);
    StreamLogger.priority = StreamLogPriority.verbose;
    addTearDown(StreamLogger.reset);
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('old'));
    final composer = draftsComposer(channel);
    await pumpEventQueue();
    channel.deleteDraftError = const StreamApiException(statusCode: 404, message: 'draft not found');

    composer.textEditingController.text = 'hi';
    await composer.sendMessage();
    await pumpEventQueue();

    expect(records.where((it) => it.priority >= StreamLogPriority.warning), isEmpty);
  });
}

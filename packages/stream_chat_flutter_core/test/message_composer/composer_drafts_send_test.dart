// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'drafts_helpers.dart';
import 'fake_chat.dart';

void main() {
  test('a thread send deletes the draft saved there, though its parent is not loaded', () async {
    final channel = FakeChannel()..unloadedParents.add('parent');
    final composer = draftsComposer(channel, parentId: 'parent', text: 'reply');
    await composer.saveDraft();

    await composer.sendMessage();
    await pumpEventQueue();

    expect(channel.deletedDrafts, ['parent']);
  });

  test('text put back by a canceled send stays when the draft delete lands', () async {
    final channel = FakeChannel()..createDraftGate = Completer<void>();
    final composer = StreamMessageComposerController(
      channel: channel,
      config: StreamMessageComposerConfig(interceptors: [HookInterceptor(send: (_) => null)]),
      value: const MessageComposerValue(text: 'hi'),
    );
    addTearDown(composer.dispose);
    composer.saveDraft().ignore();
    await composer.sendMessage();

    channel.createDraftGate!.complete();
    await pumpEventQueue();

    expect(composer.value.text, 'hi');
  });

  test('a send drops a save waiting for one under way', () async {
    final channel = FakeChannel()..createDraftGate = Completer<void>();
    final composer = StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'first'),
    );
    addTearDown(composer.dispose);
    composer.saveDraft().ignore();
    composer.text = 'second';
    composer.saveDraft().ignore();
    composer.text = 'hello';
    composer.sendMessage().ignore();
    await pumpEventQueue();

    channel.createDraftGate!.complete();
    await pumpEventQueue();

    expect(channel.savedDrafts.map((it) => it.text), ['first']);
  });

  test('a send deletes the draft only after the save under way lands', () async {
    final channel = FakeChannel()..createDraftGate = Completer<void>();
    final composer = StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'first'),
    );
    addTearDown(composer.dispose);
    composer.saveDraft().ignore();
    composer.text = 'hello';
    composer.sendMessage().ignore();
    await pumpEventQueue();
    final deletedWhileSaving = [...channel.deletedDrafts];

    channel.createDraftGate!.complete();
    await pumpEventQueue();

    expect(deletedWhileSaving, isEmpty);
    expect(channel.deletedDrafts, [null]);
  });

  test('dispose during a send keeps what was written meanwhile as the draft', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('sending'));
    final hook = Completer<void>();
    final composer = StreamMessageComposerController(
      channel: channel,
      config: StreamMessageComposerConfig(
        interceptors: [
          HookInterceptor(
            send: (details) async {
              await hook.future;
              return details.message;
            },
          ),
        ],
      ),
    );
    await pumpEventQueue();
    final sending = composer.sendMessage();
    composer.textEditingController.text = 'written meanwhile';

    composer.dispose();
    hook.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.savedDrafts.single.text, 'written meanwhile');
    expect(channel.state?.draft?.message.text, 'written meanwhile');
  });

  test("a cancelled send's content is saved as the draft again on dispose", () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('unsent'));
    final composer = StreamMessageComposerController(
      channel: channel,
      config: StreamMessageComposerConfig(interceptors: [HookInterceptor(send: (_) => null)]),
    );
    await pumpEventQueue();

    await composer.sendMessage();
    composer.dispose();
    await pumpEventQueue();

    expect(channel.state?.draft?.message.text, 'unsent');
  });

  test('dispose while an edit is sent saves what was written before the edit', () async {
    final channel = FakeChannel();
    final hook = Completer<void>();
    final composer = slowSendComposer(channel, hook, text: 'my draft')..edit(sentMessage());
    final sending = composer.sendMessage();

    composer.dispose();
    hook.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.savedDrafts.single.text, 'my draft');
  });

  test('dispose while a command is sent saves nothing of what the command set aside', () async {
    final channel = FakeChannel();
    final hook = Completer<void>();
    final composer = slowSendComposer(channel, hook, text: 'my draft')..setCommand(Command(name: 'giphy'));
    composer.textEditingController.text = 'cats';
    final sending = composer.sendMessage();

    composer.dispose();
    hook.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
  });

  test('a send deletes its draft even when the draft was read again meanwhile', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('hi'));
    final hook = Completer<void>();
    final composer = slowSendComposer(channel, hook);
    await pumpEventQueue();
    final sending = composer.sendMessage();

    // The same draft, read again, as on a reconnect.
    channel.saveDraftElsewhere(savedDraft('hi'));
    hook.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.deletedDrafts, [null]);
    composer.dispose();
  });

  test('a thread send deletes its draft even when the draft was read again meanwhile', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('hi'), parentId: 'parent');
    final hook = Completer<void>();
    final composer = slowSendComposer(channel, hook, parentId: 'parent');
    await pumpEventQueue();
    final sending = composer.sendMessage();

    channel.saveDraftElsewhere(savedDraft('hi'), parentId: 'parent');
    hook.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.deletedDrafts, ['parent']);
    composer.dispose();
  });

  test('a send deletes its draft even when reading it again changed when it was created', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('hi'));
    final hook = Completer<void>();
    final composer = slowSendComposer(channel, hook);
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
    hook.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.deletedDrafts, [null]);
    composer.dispose();
  });

  test('saveDraft does not save what a new message being sent takes', () async {
    final channel = FakeChannel();
    final hook = Completer<void>();
    final composer = slowSendComposer(channel, hook, text: 'on its way');
    final sending = composer.sendMessage();

    await composer.saveDraft();
    hook.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
  });

  test('leaving once a link preview loaded for a waiting send does not keep the sent text', () async {
    final channel = FakeChannel();
    final hook = Completer<void>();
    final composer = slowSendComposer(channel, hook);
    await pumpEventQueue();
    composer.textEditingController.text = 'see https://getstream.io';
    final sending = composer.sendMessage();
    await pumpEventQueue();

    composer.dispose();
    hook.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
    expect(channel.state!.draft, isNull);
  });

  test('a send deletes the draft saveDraft saved before more was written', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel, text: 'hel');
    await composer.saveDraft();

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
    await composer.saveDraft();

    await composer.sendMessage();
    await pumpEventQueue();

    expect(channel.state!.draft, isNull);
    expect(composer.value.text, isEmpty);
  });

  test('clearing a command while its send waits leaves nothing the send took', () async {
    final channel = FakeChannel(commands: [Command(name: 'giphy')]);
    final hook = Completer<void>();
    final composer = slowSendComposer(channel, hook, text: 'hello');
    addTearDown(composer.dispose);
    composer.setCommand(Command(name: 'giphy'));
    composer.textEditingController.text = 'cats';
    final sending = composer.sendMessage();

    composer.clearCommand();
    hook.complete();
    await sending;
    await pumpEventQueue();

    expect(composer.value.text, isEmpty);
    expect(channel.state!.draft, isNull);
  });

  test('clearing the composer while a send waits stops saving what the send took if it is canceled', () async {
    final channel = FakeChannel();
    final hook = Completer<Message?>();
    final composer = StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'hi'),
      config: StreamMessageComposerConfig(interceptors: [HookInterceptor(send: (_) => hook.future)]),
    );
    addTearDown(composer.dispose);
    final sending = composer.sendMessage();
    await composer.saveDraft();

    composer.clear();
    await composer.saveDraft();
    hook.complete(null);
    await sending;
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
  });

  test('text typed again once a send is let through is saved when leaving', () async {
    final channel = FakeChannel()..sendGate = Completer<void>();
    final composer = draftsComposer(channel, text: 'ok');
    final sending = composer.sendMessage();
    await pumpEventQueue();

    composer.textEditingController.text = 'ok';
    composer.dispose();
    channel.sendGate!.complete();
    await sending;
    await pumpEventQueue();

    expect(channel.savedDrafts.map((it) => it.text), ['ok']);
  });

  test('a draft saved elsewhere while a send waits does not fill the composer when the send is canceled', () async {
    final channel = FakeChannel();
    final hook = Completer<Message?>();
    final composer = StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'hi'),
      config: StreamMessageComposerConfig(interceptors: [HookInterceptor(send: (_) => hook.future)]),
    );
    addTearDown(composer.dispose);
    final sending = composer.sendMessage();

    channel.saveDraftElsewhere(savedDraft('from the tablet'));
    await pumpEventQueue();
    hook.complete(null);
    await sending;

    expect(composer.value.text, 'hi');
  });

  test('a send deletes the draft a save still on its way creates', () async {
    final channel = FakeChannel()..createDraftGate = Completer<void>();
    final composer = draftsComposer(channel, text: 'on its way');
    final saving = composer.saveDraft();
    await pumpEventQueue();

    final sending = composer.sendMessage();
    channel.createDraftGate!.complete();
    await saving;
    await sending;
    await pumpEventQueue();

    expect(channel.deletedDrafts, [null]);
    expect(channel.state?.draft, isNull);
  });
}

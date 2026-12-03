// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'drafts_helpers.dart';
import 'fake_chat.dart';

void main() {
  test('a draft that appears after the first one does not fill the composer', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('first'));
    final composer = draftsComposer(channel);
    await pumpEventQueue();
    composer.text = '';

    channel.saveDraftElsewhere(null);
    channel.saveDraftElsewhere(savedDraft('second'));
    await pumpEventQueue();

    expect(composer.value.text, isEmpty);
  });

  test('the composer stops following drafts once it saves', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel);
    await pumpEventQueue();
    await composer.saveDraft();

    channel.saveDraftElsewhere(savedDraft('from the tablet'));
    await pumpEventQueue();

    expect(composer.value.text, isEmpty);
  });

  // Mirrors the e2e case 12692, "user updates a channel draft message".
  test('a channel draft left, restored, cleared and left again is gone the next time', () async {
    final channel = FakeChannel();
    StreamMessageComposerController(channel: channel)
      ..text = 'unfinished'
      ..dispose();
    await pumpEventQueue();
    expect(channel.state!.draft?.message.text, 'unfinished');

    final back = StreamMessageComposerController(channel: channel);
    await pumpEventQueue();
    expect(back.value.text, 'unfinished');
    back
      ..text = ''
      ..dispose();
    await pumpEventQueue();
    expect(channel.deletedDrafts, [null]);

    final again = draftsComposer(channel);
    await pumpEventQueue();
    expect(again.value.text, isEmpty);
  });

  // Mirrors the e2e case 12693, "user updates a thread draft message".
  test('a thread draft left, restored, cleared and left again is gone the next time', () async {
    final channel = FakeChannel();
    StreamMessageComposerController(channel: channel, parentId: 'parent')
      ..text = 'unfinished'
      ..dispose();
    await pumpEventQueue();
    expect(channel.state!.threadDraft('parent')?.message.text, 'unfinished');

    final back = StreamMessageComposerController(channel: channel, parentId: 'parent');
    await pumpEventQueue();
    expect(back.value.text, 'unfinished');
    back
      ..text = ''
      ..dispose();
    await pumpEventQueue();
    expect(channel.deletedDrafts, ['parent']);

    final again = draftsComposer(channel, parentId: 'parent');
    await pumpEventQueue();
    expect(again.value.text, isEmpty);
  });

  // Mirrors the e2e case 12694, "user updates a draft message while offline".
  test('a draft left while offline is restored the next time', () async {
    final channel = FakeChannel()..createDraftError = const StreamNetworkException(message: 'offline');
    StreamMessageComposerController(channel: channel)
      ..text = 'unfinished'
      ..dispose();
    await pumpEventQueue();

    final back = draftsComposer(channel);
    await pumpEventQueue();

    expect(back.value.text, 'unfinished');
  });

  test("a late copy of the composer's own saved draft, changed by the server, does not refill it", () async {
    final jane = User(id: 'jane', name: 'Jane');
    final channel = FakeChannel();
    final composer = draftsComposer(channel, text: 'hi @Jane')..addMention(StreamUserMention(user: jane));
    await composer.saveDraft();
    await pumpEventQueue();
    final saved = channel.savedDrafts.single;
    await composer.sendMessage();
    await pumpEventQueue();

    // The server's copy, with the mentioned user as it knows them now.
    final copy = saved.copyWith(mentionedUsers: [jane.copyWith(online: true)]);
    channel.saveDraftElsewhere(Draft(channelCid: channel.cid, createdAt: DateTime(2026), message: copy));
    await pumpEventQueue();

    expect(composer.value.text, isEmpty);
  });

  test('a draft deleted while it is being opened does not fill the composer', () async {
    final opening = Completer<void>();
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('hi'));
    final composer = StreamMessageComposerController(
      channel: channel,
      config: StreamMessageComposerConfig(
        interceptors: [
          HookInterceptor(
            restoreDraft: (details) async {
              await opening.future;
              return details.message;
            },
          ),
        ],
      ),
    );
    addTearDown(composer.dispose);
    await pumpEventQueue();

    channel.saveDraftElsewhere(null);
    opening.complete();
    await pumpEventQueue();

    expect(composer.value.text, isEmpty);
  });

  test('no saved draft leaves what the composer started with', () async {
    final composer = draftsComposer(FakeChannel(), text: 'handed over')..quote(sentMessage(id: 'quoted'));
    await pumpEventQueue();

    expect((composer.value.text, composer.value.quotedMessage?.id), ('handed over', 'quoted'));
  });

  test('a draft saved elsewhere does not replace a command being written', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel, text: 'hi ')..setCommand(Command(name: 'giphy'));
    await pumpEventQueue();

    channel.saveDraftElsewhere(savedDraft('from elsewhere'));
    await pumpEventQueue();

    expect(composer.value.command?.name, 'giphy');
    composer.clearCommand();
    expect(composer.value.text, 'hi ');
  });

  test('a saved draft does not replace a reply that has nothing written yet', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel)..quote(sentMessage(id: 'quoted'));

    channel.saveDraftElsewhere(savedDraft('from elsewhere'));
    await pumpEventQueue();

    expect((composer.value.text, composer.value.quotedMessage?.id), ('', 'quoted'));
  });

  test('a saved draft is restored as soon as the composer is created', () {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('saved draft'));

    final composer = draftsComposer(channel);

    expect(composer.value.text, 'saved draft');
  });

  test('a saved draft is restored into the composer', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('saved draft'));
    final composer = draftsComposer(channel);

    await pumpEventQueue();

    expect(composer.value.text, 'saved draft');
  });

  test('a saved draft with a link preview restores it as the link preview', () async {
    final preview = Attachment.fromOGAttachment(
      const OGAttachmentResponse(duration: '1ms', ogScrapeUrl: 'https://getstream.io', title: 'Stream'),
    );
    final draft = Draft(
      channelCid: 'messaging:test',
      createdAt: DateTime(2026),
      message: DraftMessage(text: 'see https://getstream.io', attachments: [preview]),
    );
    final channel = FakeChannel()..saveDraftElsewhere(draft);
    final composer = draftsComposer(channel);

    await pumpEventQueue();

    expect(
      (composer.value.attachments.length, composer.value.linkPreview?.title, channel.client.enrichedUrls.length),
      (0, 'Stream', 0),
    );
  });

  test('a saved thread draft is restored into the thread composer', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('thread draft'), parentId: 'parent');
    final composer = draftsComposer(channel, parentId: 'parent');

    await pumpEventQueue();

    expect(composer.value.text, 'thread draft');
  });

  test('a draft saved elsewhere does not replace what is being written', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel, text: 'typing');
    await pumpEventQueue();

    channel.saveDraftElsewhere(savedDraft('from another device'));
    await pumpEventQueue();

    expect(composer.value.text, 'typing');
  });

  test('a slow save does not bring its text back into a composer cleared meanwhile', () async {
    final channel = FakeChannel();
    final hook = Completer<void>();
    final composer = slowDraftComposer(channel, hook, value: const MessageComposerValue(text: 'abc'));
    addTearDown(composer.dispose);
    final saving = composer.saveDraft();

    composer.clear();
    hook.complete();
    await saving;
    await pumpEventQueue();

    expect(composer.value.text, isEmpty);
  });

  test('a save on its way does not bring its text back into a composer cleared meanwhile', () async {
    final channel = FakeChannel()..createDraftGate = Completer<void>();
    final composer = draftsComposer(channel, text: 'abc');
    final saving = composer.saveDraft();
    await pumpEventQueue();

    composer.clear();
    channel.createDraftGate!.complete();
    await saving;
    await pumpEventQueue();

    expect(composer.value.text, isEmpty);
  });

  test('a draft saved for another thread is not restored', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel, parentId: 'parent');
    await pumpEventQueue();

    channel.saveDraftElsewhere(
      Draft(
        channelCid: channel.cid,
        createdAt: DateTime(2026),
        parentId: 'other',
        message: DraftMessage(text: 'elsewhere', parentId: 'other'),
      ),
    );
    await pumpEventQueue();

    expect(composer.value.text, isEmpty);
  });

  test('a draft saved elsewhere is not restored while drafts are off', () async {
    final channel = FakeChannel();
    final composer = StreamMessageComposerController(
      channel: channel,
      config: const StreamMessageComposerConfig(draftsEnabled: false),
    );
    addTearDown(composer.dispose);
    await pumpEventQueue();

    channel.saveDraftElsewhere(savedDraft('from the tablet'));
    await pumpEventQueue();

    expect(composer.value.text, isEmpty);
  });

  test('a late copy of the restored draft does not refill a cleared composer', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('saved'));
    final composer = draftsComposer(channel);
    await pumpEventQueue();
    expect(composer.value.text, 'saved');

    composer.clear();
    channel.saveDraftElsewhere(
      Draft(
        channelCid: 'messaging:test',
        createdAt: DateTime(2026, 1, 2),
        message: DraftMessage(text: 'saved'),
      ),
    );
    await pumpEventQueue();

    expect(composer.value.text, isEmpty);
  });

  test('a saved draft that mentions a user restores the mention', () async {
    final jane = User(id: 'jane', name: 'Jane');
    final channel = FakeChannel()
      ..saveDraftElsewhere(
        Draft(
          channelCid: 'messaging:test',
          createdAt: DateTime(2026),
          message: DraftMessage(text: 'hi @Jane', mentionedUsers: [jane]),
        ),
      );
    final composer = draftsComposer(channel);
    await pumpEventQueue();

    expect(composer.value.mentions, [StreamUserMention(user: jane)]);
  });

  test('a draft deleted elsewhere leaves the composer as it is', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('from the tablet'));
    final composer = draftsComposer(channel);
    await pumpEventQueue();

    channel.saveDraftElsewhere(null);
    await pumpEventQueue();

    expect(composer.value.text, 'from the tablet');
  });

  test('a draft deleted elsewhere leaves a composer as it was last saved', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel, text: 'unfinished');
    await composer.saveDraft();
    await pumpEventQueue();

    channel.saveDraftElsewhere(null);
    await pumpEventQueue();

    expect(composer.value.text, 'unfinished');
  });

  test('a late copy of a saved draft arriving after the send deleted it does not refill the composer', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel, text: 'hello');
    await composer.saveDraft();
    await pumpEventQueue();
    final saved = channel.savedDrafts.single;
    await composer.sendMessage();
    await pumpEventQueue();

    // As a late draft.updated would bring it back.
    channel.saveDraftElsewhere(Draft(channelCid: channel.cid, createdAt: DateTime(2026), message: saved));
    await pumpEventQueue();

    expect(composer.value.text, isEmpty);
  });

  test('a draft saved elsewhere does not replace a message being edited', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel)..edit(sentMessage(text: 'editing'));
    await pumpEventQueue();

    channel.saveDraftElsewhere(savedDraft('from the tablet'));
    await pumpEventQueue();

    expect((composer.isEditing, composer.value.text), (true, 'editing'));
  });
}

// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';
import 'drafts_helpers.dart';

void main() {
  test('dispose does not save the draft', () async {
    final channel = FakeChannel();

    StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'unfinished'),
    ).dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
  });

  test('updateDraft leaves a saved draft the composer did not show', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('saved'));
    final composer = draftsComposer(channel, text: 'mine');
    await pumpEventQueue();

    composer.text = '';
    await composer.updateDraft();

    expect(channel.deletedDrafts, isEmpty);
  });

  test('a save that failed is made again when asked again', () async {
    final channel = FakeChannel()..createDraftError = StateError('offline');
    final composer = draftsComposer(channel, text: 'unfinished');
    await composer.updateDraft();

    await composer.updateDraft();

    expect(channel.savedDrafts.map((it) => it.text), ['unfinished']);
  });

  test('updateDraft saves the text of a message that shares a location', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel, text: 'unfinished')
      ..shareLocation(const LocationCoordinate(latitude: 1, longitude: 2));

    await composer.updateDraft();

    expect(channel.savedDrafts.single.text, 'unfinished');
  });

  test('updateDraft saves the reply as part of the draft', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel, text: 'unfinished')..quote(sentMessage(id: 'quoted'));

    await composer.updateDraft();

    expect(channel.savedDrafts.single.quotedMessageId, 'quoted');
  });

  test('updateDraft in a thread saves the draft for the thread', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel, parentId: 'parent', text: 'unfinished');

    await composer.updateDraft();

    expect(channel.savedDrafts.single.parentId, 'parent');
  });

  test('updateDraft does not save a reply with nothing written, which could not be sent', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel)..quote(sentMessage(id: 'quoted'));

    await composer.updateDraft();

    expect(channel.savedDrafts, isEmpty);
  });

  test('updateDraft saves what the validator would not let be sent', () async {
    final channel = FakeChannel();
    const config = StreamMessageComposerConfig(validator: _noSecrets);
    final composer = StreamMessageComposerController(
      channel: channel,
      config: config,
      value: const MessageComposerValue(text: 'a secret'),
    );
    addTearDown(composer.dispose);

    await composer.updateDraft();

    expect(channel.savedDrafts.single.text, 'a secret');
  });

  test('updateDraft does not save drafts when drafts are off', () async {
    final channel = FakeChannel();
    final composer = StreamMessageComposerController(
      channel: channel,
      config: const StreamMessageComposerConfig(draftsEnabled: false),
      value: const MessageComposerValue(text: 'plain'),
    );
    addTearDown(composer.dispose);

    await composer.updateDraft();

    expect(channel.savedDrafts, isEmpty);
  });

  test('updateDraft deletes the saved draft once the composer is cleared', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('old draft'));
    final composer = draftsComposer(channel);
    await pumpEventQueue();

    composer.clear();
    await composer.updateDraft();

    expect(channel.deletedDrafts, [null]);
  });

  test('updateDraft does not save a draft that matches the saved one', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('same'));
    final composer = draftsComposer(channel);
    await pumpEventQueue();

    await composer.updateDraft();

    expect(channel.savedDrafts, isEmpty);
  });

  test('updateDraft does not save a draft whose only attachment has not uploaded', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel);
    await composer.addAttachments([
      Attachment(
        type: AttachmentType.file,
        file: AttachmentFile(size: 1, path: '/a.pdf'),
      ),
    ]);

    await composer.updateDraft();

    expect(channel.savedDrafts, isEmpty);
  });

  test('updateDraft during an edit saves what was written before the edit', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel, text: 'before the edit')..edit(sentMessage());

    await composer.updateDraft();

    expect(channel.savedDrafts.single.text, 'before the edit');
  });

  test('updateDraft with a command saves what was written before the command', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel, text: 'before the command')..setCommand(Command(name: 'giphy'));

    await composer.updateDraft();

    expect(channel.savedDrafts.single.text, 'before the command');
  });

  test('updateDraft succeeds', () async {
    final composer = draftsComposer(FakeChannel(), text: 'for later');

    final result = await composer.updateDraft();

    expect(result.isSuccess, isTrue);
  });

  test('updateDraft saves what is written', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel, text: 'for later');

    await composer.updateDraft();

    expect(channel.savedDrafts.single.text, 'for later');
  });

  test('updateDraft keeps what is written in the composer', () async {
    final composer = draftsComposer(FakeChannel(), text: 'for later');

    await composer.updateDraft();

    expect(composer.value.text, 'for later');
  });

  test('updateDraft deletes the draft the composer showed once it is emptied', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('old'));
    final composer = draftsComposer(channel);
    await pumpEventQueue();

    composer.textEditingController.text = '';
    await composer.updateDraft();

    expect(channel.deletedDrafts, [null]);
  });

  test('updateDraft counts a draft already deleted elsewhere as deleted', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('old'));
    final composer = draftsComposer(channel);
    await pumpEventQueue();
    channel.deleteDraftError = const StreamApiException(statusCode: 404, message: 'draft not found');

    composer.textEditingController.text = '';
    final result = await composer.updateDraft();

    expect(result.isSuccess, isTrue);
  });

  test('a draft with a link is kept in a channel that does not allow links', () async {
    final channel = FakeChannel(capabilities: [...allCapabilities]..remove(ChannelCapability.sendLinks))
      ..saveDraftElsewhere(savedDraft('see'));
    final composer = draftsComposer(channel);
    await pumpEventQueue();

    composer.textEditingController.text = 'see https://getstream.io';
    await composer.updateDraft();

    expect(channel.deletedDrafts, isEmpty);
    expect(channel.savedDrafts.single.text, 'see https://getstream.io');
  });

  test('a draft keeps only the attachments that are uploaded', () async {
    final channel = FakeChannel();
    final composer = StreamMessageComposerController(
      channel: channel,
      value: MessageComposerValue(
        text: 'hi',
        attachments: [
          Attachment(
            type: AttachmentType.image,
            imageUrl: 'https://getstream.io/a.png',
            uploadState: const UploadState.success(),
          ),
          Attachment(
            type: AttachmentType.file,
            file: AttachmentFile(path: '/picked/b.pdf', size: 10),
          ),
        ],
      ),
    );
    addTearDown(composer.dispose);

    await composer.updateDraft();

    expect(channel.savedDrafts.single.attachments, hasLength(1));
  });

  test('a composer started with a value saves it over the saved draft on updateDraft', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('from the tablet'));
    final composer = draftsComposer(channel, text: 'mine');
    await pumpEventQueue();

    await composer.updateDraft();

    expect(channel.savedDrafts.single.text, 'mine');
  });

  test('updateDraft saves no draft and does not throw once the channel is disposed', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel, text: 'unfinished');

    channel.dispose();
    await composer.updateDraft();

    expect(channel.savedDrafts, isEmpty);
  });

  test('a save made while another is under way reaches the server after it', () async {
    final firstGate = Completer<void>();
    final secondGate = Completer<void>();
    final channel = FakeChannel();
    channel.createDraftGates.addAll([firstGate, secondGate]);
    final composer = draftsComposer(channel, text: 'first');
    final first = composer.updateDraft();
    composer.text = 'second';
    composer.updateDraft().ignore();

    // Released in reverse, so a second save sent at once would land first.
    secondGate.complete();
    await pumpEventQueue();
    firstGate.complete();
    await first;
    await pumpEventQueue();

    expect(channel.savedDrafts.map((it) => it.text), ['first', 'second']);
  });

  test('of saves waiting for one under way, only the newest reaches the server', () async {
    final channel = FakeChannel()..createDraftGate = Completer<void>();
    final composer = draftsComposer(channel, text: 'first');
    composer.updateDraft().ignore();
    composer.text = 'second';
    composer.updateDraft().ignore();
    composer.text = 'third';
    composer.updateDraft().ignore();

    channel.createDraftGate!.complete();
    await pumpEventQueue();

    expect(channel.savedDrafts.map((it) => it.text), ['first', 'third']);
  });

  test('leaving while a save is under way still saves what was written, after it', () async {
    final channel = FakeChannel()..createDraftGate = Completer<void>();
    final composer = StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'first'),
    );
    composer.updateDraft().ignore();
    composer.text = 'second';
    composer.updateDraft().ignore();
    composer.dispose();

    channel.createDraftGate!.complete();
    await pumpEventQueue();

    expect(channel.savedDrafts.map((it) => it.text), ['first', 'second']);
  });
}

SendBlockedReason? _noSecrets(MessageComposerValidationDetails details) {
  return details.value.text.contains('secret') ? SendBlockedReason.invalid : null;
}

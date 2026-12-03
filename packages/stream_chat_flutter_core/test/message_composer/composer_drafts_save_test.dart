// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'drafts_helpers.dart';
import 'fake_chat.dart';

void main() {
  test('a draft a composer with text declined is deleted once that text is cleared and the composer left', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('saved'));
    final composer = StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'mine'),
    );
    await pumpEventQueue();

    composer.text = '';
    composer.dispose();
    await pumpEventQueue();

    expect(channel.deletedDrafts, [null]);
  });

  test('a draft that failed to open is not deleted by a dispose with nothing written', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('sealed'));
    final composer = StreamMessageComposerController(
      channel: channel,
      config: StreamMessageComposerConfig(
        interceptors: [HookInterceptor(restoreDraft: (_) => throw StateError('no key'))],
      ),
    );
    await pumpEventQueue();

    composer.dispose();
    await pumpEventQueue();

    expect(channel.deletedDrafts, isEmpty);
  });

  test('a save that failed is made again when asked again', () async {
    final channel = FakeChannel()..createDraftError = StateError('offline');
    final composer = _composer(channel, text: 'unfinished');
    await composer.saveDraft();

    await composer.saveDraft();

    expect(channel.savedDrafts.map((it) => it.text), ['unfinished']);
  });

  test('dispose saves what was written as the draft', () async {
    final channel = FakeChannel();

    StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'unfinished'),
    ).dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts.single.text, 'unfinished');
  });

  test('a draft keeps the text, but not the location', () async {
    final channel = FakeChannel();

    StreamMessageComposerController(
        channel: channel,
        value: const MessageComposerValue(text: 'unfinished'),
      )
      ..shareLocation(const LocationCoordinate(latitude: 1, longitude: 2))
      ..dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts.single.text, 'unfinished');
  });

  test('dispose saves the reply as part of the draft', () async {
    final channel = FakeChannel();

    StreamMessageComposerController(
        channel: channel,
        value: const MessageComposerValue(text: 'unfinished'),
      )
      ..quote(sentMessage(id: 'quoted'))
      ..dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts.single.quotedMessageId, 'quoted');
  });

  test('dispose in a thread saves the draft for the thread', () async {
    final channel = FakeChannel();

    StreamMessageComposerController(
      channel: channel,
      parentId: 'parent',
      value: const MessageComposerValue(text: 'unfinished'),
    ).dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts.single.parentId, 'parent');
  });

  test('dispose saves the draft onSaveDraft returns', () async {
    final channel = FakeChannel();
    final config = StreamMessageComposerConfig(
      interceptors: [HookInterceptor(saveDraft: (details) => details.message.copyWith(text: 'sealed'))],
    );

    StreamMessageComposerController(
      channel: channel,
      config: config,
      value: const MessageComposerValue(text: 'plain'),
    ).dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts.single.text, 'sealed');
  });

  test('dispose skips the save when onSaveDraft returns null', () async {
    final channel = FakeChannel();
    final config = StreamMessageComposerConfig(interceptors: [HookInterceptor(saveDraft: (_) => null)]);

    StreamMessageComposerController(
      channel: channel,
      config: config,
      value: const MessageComposerValue(text: 'plain'),
    ).dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
  });

  test('dispose does not save a reply with nothing written, which could not be sent', () async {
    final channel = FakeChannel();

    StreamMessageComposerController(channel: channel)
      ..quote(sentMessage(id: 'quoted'))
      ..dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
  });

  test('dispose saves what the validator would not let be sent', () async {
    final channel = FakeChannel();
    const config = StreamMessageComposerConfig(validator: _noSecrets);

    StreamMessageComposerController(
      channel: channel,
      config: config,
      value: const MessageComposerValue(text: 'a secret'),
    ).dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts.single.text, 'a secret');
  });

  test('dispose does not run onSaveDraft for an empty composer', () async {
    var calls = 0;
    final config = StreamMessageComposerConfig(
      interceptors: [
        HookInterceptor(
          saveDraft: (details) {
            calls += 1;
            return details.message;
          },
        ),
      ],
    );

    StreamMessageComposerController(channel: FakeChannel(), config: config).dispose();
    await pumpEventQueue();

    expect(calls, 0);
  });

  test('dispose does not save drafts when drafts are off', () async {
    final channel = FakeChannel();

    StreamMessageComposerController(
      channel: channel,
      config: const StreamMessageComposerConfig(draftsEnabled: false),
      value: const MessageComposerValue(text: 'plain'),
    ).dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
  });

  test('dispose deletes the saved draft once the composer is empty', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('old draft'));
    final composer = StreamMessageComposerController(channel: channel);
    await pumpEventQueue();

    composer.clear();
    composer.dispose();
    await pumpEventQueue();

    expect(channel.deletedDrafts, [null]);
  });

  test('dispose does not save a draft that matches the saved one', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('same'));
    final composer = StreamMessageComposerController(channel: channel);
    await pumpEventQueue();

    composer.dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
  });

  test('dispose does not save a draft whose only attachment has not uploaded', () async {
    final channel = FakeChannel();
    final composer = StreamMessageComposerController(channel: channel);
    await composer.addAttachments([
      Attachment(
        type: AttachmentType.file,
        file: AttachmentFile(size: 1, path: '/a.pdf'),
      ),
    ]);

    composer.dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
  });

  test('dispose during an edit saves what was written before the edit', () async {
    final channel = FakeChannel();

    StreamMessageComposerController(
        channel: channel,
        value: const MessageComposerValue(text: 'before the edit'),
      )
      ..edit(sentMessage())
      ..dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts.single.text, 'before the edit');
  });

  test('dispose with a command saves what was written before the command', () async {
    final channel = FakeChannel();

    StreamMessageComposerController(
        channel: channel,
        value: const MessageComposerValue(text: 'before the command'),
      )
      ..setCommand(Command(name: 'giphy'))
      ..dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts.single.text, 'before the command');
  });

  test('saveDraft saves what is written without disposing', () async {
    final channel = FakeChannel();
    final composer = draftsComposer(channel, text: 'for later');

    final result = await composer.saveDraft();

    expect(result.isSuccess, isTrue);
    expect(channel.savedDrafts.single.text, 'for later');
    expect(composer.value.text, 'for later');
  });

  test('saveDraft deletes the draft the composer showed once it is emptied', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('old'));
    final composer = draftsComposer(channel);
    await pumpEventQueue();

    composer.textEditingController.text = '';
    await composer.saveDraft();

    expect(channel.deletedDrafts, [null]);
  });

  test('a draft with a link is kept in a channel that does not allow links', () async {
    final channel = FakeChannel(capabilities: [...allCapabilities]..remove(ChannelCapability.sendLinks))
      ..saveDraftElsewhere(savedDraft('see'));
    final composer = draftsComposer(channel);
    await pumpEventQueue();

    composer.textEditingController.text = 'see https://getstream.io';
    composer.dispose();
    await pumpEventQueue();

    expect(channel.deletedDrafts, isEmpty);
    expect(channel.savedDrafts.single.text, 'see https://getstream.io');
  });

  test('onSaveDraft is given only the attachments that are uploaded', () async {
    final channel = FakeChannel();
    late Message given;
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
      config: StreamMessageComposerConfig(
        interceptors: [
          HookInterceptor(
            saveDraft: (details) {
              given = details.message;
              return details.message;
            },
          ),
        ],
      ),
    );

    composer.dispose();
    await pumpEventQueue();

    expect(given.attachments, hasLength(1));
  });

  test('a draft written the same is not saved again, though onSaveDraft changes it each time', () async {
    final channel = FakeChannel();
    var saves = 0;
    final composer = StreamMessageComposerController(
      channel: channel,
      config: StreamMessageComposerConfig(
        interceptors: [
          HookInterceptor(
            saveDraft: (details) {
              final message = details.message;
              saves += 1;
              return message.copyWith(extraData: {...message.extraData, 'nonce': saves});
            },
          ),
        ],
      ),
      value: const MessageComposerValue(text: 'unchanged'),
    );
    addTearDown(composer.dispose);

    await composer.saveDraft();
    await composer.saveDraft();

    expect(channel.savedDrafts, hasLength(1));
  });

  test('a composer started with a value keeps it over the saved draft, and saves it when disposed', () async {
    final channel = FakeChannel()..saveDraftElsewhere(savedDraft('from the tablet'));
    final composer = draftsComposer(channel, text: 'mine');
    await pumpEventQueue();
    expect(composer.value.text, 'mine');

    composer.dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts.single.text, 'mine');
  });

  test('dispose saves no draft and does not throw once the channel is disposed', () async {
    final channel = FakeChannel();
    final composer = StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'unfinished'),
    );

    channel.dispose();
    composer.dispose();
    await pumpEventQueue();

    expect(channel.savedDrafts, isEmpty);
  });

  test('a save made while another is under way reaches the server after it', () async {
    final firstGate = Completer<void>();
    final secondGate = Completer<void>();
    final channel = FakeChannel();
    channel.createDraftGates.addAll([firstGate, secondGate]);
    final composer = _composer(channel, text: 'first');
    final first = composer.saveDraft();
    composer.text = 'second';
    composer.saveDraft().ignore();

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
    final composer = _composer(channel, text: 'first');
    composer.saveDraft().ignore();
    composer.text = 'second';
    composer.saveDraft().ignore();
    composer.text = 'third';
    composer.saveDraft().ignore();

    channel.createDraftGate!.complete();
    await pumpEventQueue();

    expect(channel.savedDrafts.map((it) => it.text), ['first', 'third']);
  });

  test('dispose while a save is under way still saves what was written, after it', () async {
    final channel = FakeChannel()..createDraftGate = Completer<void>();
    final composer = StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'first'),
    );
    composer.saveDraft().ignore();
    composer.text = 'second';
    composer.dispose();

    channel.createDraftGate!.complete();
    await pumpEventQueue();

    expect(channel.savedDrafts.map((it) => it.text), ['first', 'second']);
  });
}

SendBlockedReason? _noSecrets(MessageComposerValidationDetails details) {
  return details.value.text.contains('secret') ? SendBlockedReason.invalid : null;
}

StreamMessageComposerController _composer(
  FakeChannel channel, {
  required String text,
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    value: MessageComposerValue(text: text),
  );
  addTearDown(composer.dispose);
  return composer;
}

// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('addAttachments adds the copy of the file', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store);
    final picked = _picked('photo.png');

    await composer.addAttachments([picked]);

    expect(composer.value.attachments.single.file?.path, '/staged/${picked.id}');
  });

  test('addAttachments adds the file as it is with the store that keeps no copies', () async {
    final composer = _composer(FakeChannel(), store: const StreamMessageComposerFileStore.none());

    await composer.addAttachments([_picked('photo.png')]);

    expect(composer.value.attachments.single.file?.path, '/picked/photo.png');
  });

  test('addAttachments adds an uploaded attachment without copying it', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store);

    await composer.addAttachments([_picked('doc.pdf', uploadState: const UploadState.success())]);

    expect(store.copied, isEmpty);
  });

  test('addAttachments copies nothing for an attachment the upload rules refuse', () async {
    final store = _RecordingFileStore();
    final channel = FakeChannel();
    channel.client.appSettings = const AppSettings(
      fileUploadConfig: UploadConfig(blockedFileExtensions: ['.exe']),
    );
    final composer = _composer(channel, store: store);

    final result = await composer.addAttachments([_picked('virus.exe')]);

    expect((result.rejected.length, store.copied.length), (1, 0));
  });

  test('addAttachments does not copy an attachment past the limit', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store, attachmentLimit: 0);

    await composer.addAttachments([_picked('photo.png')]);

    expect(store.copied, isEmpty);
  });

  test('addAttachments releases the copy of an attachment the message filled up for meanwhile', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store, attachmentLimit: 1);
    final picked = _picked('photo.png');

    final adding = composer.addAttachments([picked]);
    composer.value = composer.value.copyWith(
      attachments: [Attachment(type: AttachmentType.image, imageUrl: 'https://getstream.io/a.png')],
    );
    await adding;
    await pumpEventQueue();

    expect(store.deleted, [picked.id]);
  });

  test('addAttachments refuses a file of unknown size whose copy breaks the size limit', () async {
    final store = _RecordingFileStore()..copiedSize = 200;
    final channel = FakeChannel();
    channel.client.appSettings = const AppSettings(fileUploadConfig: UploadConfig(sizeLimit: 100));
    final composer = _composer(channel, store: store);
    final unsized = Attachment(
      type: AttachmentType.file,
      file: AttachmentFile(path: '/picked/big.pdf', size: null),
    );

    final result = await composer.addAttachments([unsized]);

    expect(result.rejected.single.reason, isA<AttachmentTooLargeError>());
  });

  test('addAttachments copies nothing when the channel does not allow uploads', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(capabilities: const [ChannelCapability.sendMessage]), store: store);

    await composer.addAttachments([_picked('photo.png')]);

    expect(store.copied, isEmpty);
  });

  test('addAttachments copies nothing for an id already in the message', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store);
    final picked = _picked('photo.png');
    await composer.addAttachments([picked]);

    await composer.addAttachments([picked]);

    expect(store.copied, [picked.id]);
  });

  test('addAttachments adds the attachment as it is when its file cannot be copied', () async {
    final composer = _composer(FakeChannel(), store: _FailingFileStore());
    final picked = _picked('photo.png');

    await composer.addAttachments([picked]);

    expect(composer.value.attachments.single.file?.path, picked.file?.path);
  });

  test('addAttachments adds the attachment as it is without a file store', () async {
    final composer = _composer(FakeChannel());
    final picked = _picked('photo.png');

    await composer.addAttachments([picked]);

    expect(composer.value.attachments.single.file?.path, picked.file?.path);
  });

  test('removeAttachments releases the copy of its file', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store);
    final picked = _picked('photo.png');
    await composer.addAttachments([picked]);

    composer.removeAttachments([picked.id]);
    await pumpEventQueue();

    expect(store.deleted, [picked.id]);
  });

  test('addAttachment reports why a file was refused', () async {
    final channel = FakeChannel();
    channel.client.appSettings = const AppSettings(
      fileUploadConfig: UploadConfig(blockedFileExtensions: ['.exe']),
    );
    final composer = _composer(channel, store: _RecordingFileStore());

    final result = await composer.addAttachment(_picked('virus.exe'));

    expect(result.rejected.single.reason, isA<AttachmentBlockedError>());
  });

  test('addAttachment adds a file that passes', () async {
    final composer = _composer(FakeChannel(), store: _RecordingFileStore());
    final picked = _picked('photo.png');

    final result = await composer.addAttachment(picked);

    expect(result.rejected, isEmpty);
    expect(composer.value.attachments.single.id, picked.id);
  });

  test('removeAttachment removes it and deletes its copy', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store);
    final picked = _picked('photo.png');
    await composer.addAttachment(picked);

    composer.removeAttachment(picked.id);
    await pumpEventQueue();

    expect(composer.value.attachments, isEmpty);
    expect(store.deleted, [picked.id]);
  });

  test('sendMessage keeps the copies of the files when the message is not sent', () async {
    final store = _RecordingFileStore();
    final channel = FakeChannel()..sendError = StateError('offline');
    final composer = _composer(channel, store: store);
    await composer.addAttachments([_picked('photo.png')]);

    await composer.sendMessage();
    await pumpEventQueue();

    expect(store.deleted, isEmpty);
  });

  test('sendMessage of an edit keeps the copies of what was set aside for it', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store);
    final picked = _picked('photo.png');
    await composer.addAttachments([picked]);
    composer.edit(sentMessage(text: 'original'));

    await composer.sendMessage();
    await pumpEventQueue();

    expect(store.deleted, isEmpty);
    expect(composer.value.attachments.single.id, picked.id);
  });

  test('addAttachments finished after dispose adds nothing and releases the copies', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store);
    final picked = _picked('photo.png');

    final adding = composer.addAttachments([picked]);
    composer.dispose();
    final result = await adding;
    await pumpEventQueue();

    expect(result.accepted, isEmpty);
    expect(store.deleted, [picked.id]);
  });

  test('a canceled send puts back its file, whose copy stays', () async {
    final store = _RecordingFileStore();
    final composer = StreamMessageComposerController(
      channel: FakeChannel(),
      value: const MessageComposerValue(text: 'hi'),
      config: StreamMessageComposerConfig(
        fileStore: store,
        interceptors: [HookInterceptor(send: (_) => null)],
      ),
    );
    addTearDown(composer.dispose);
    final picked = _picked('photo.png');
    await composer.addAttachments([picked]);

    await composer.sendMessage();
    await pumpEventQueue();

    expect(composer.value.attachments.single.id, picked.id);
    expect(store.deleted, isEmpty);
  });
}

// An attachment just picked, whose file is still at the picker's path.
Attachment _picked(String name, {UploadState uploadState = const UploadState.preparing()}) {
  return Attachment(
    type: AttachmentType.file,
    uploadState: uploadState,
    file: AttachmentFile(path: '/picked/$name', size: 100),
  );
}

StreamMessageComposerController _composer(
  FakeChannel channel, {
  StreamMessageComposerFileStore? store,
  int? attachmentLimit,
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    config: StreamMessageComposerConfig(
      fileStore: store,
      attachmentValidator: attachmentLimit == null
          ? null
          : StreamAttachmentValidator(maxAttachmentCount: attachmentLimit),
    ),
  );
  addTearDown(composer.dispose);
  return composer;
}

// A file store that copies nothing, and records what it was asked to copy
// and delete.
final class _RecordingFileStore extends StreamMessageComposerFileStore {
  final copied = <String>[];
  final deleted = <String>[];

  // The size its copies have; the size of the file when null.
  int? copiedSize;

  @override
  Future<AttachmentFile> copy(String attachmentId, AttachmentFile file) async {
    copied.add(attachmentId);
    return AttachmentFile(path: '/staged/$attachmentId', name: file.name, size: copiedSize ?? file.size);
  }

  @override
  Future<void> delete(String attachmentId) async => deleted.add(attachmentId);
}

// A file store whose copies fail.
final class _FailingFileStore extends StreamMessageComposerFileStore {
  @override
  Future<AttachmentFile> copy(String attachmentId, AttachmentFile file) async => throw StateError('disk full');

  @override
  Future<void> delete(String attachmentId) async {}
}

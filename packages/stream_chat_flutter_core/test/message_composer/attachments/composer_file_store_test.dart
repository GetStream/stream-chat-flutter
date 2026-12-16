// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';

void main() {
  test('addAttachments adds the copy of the file', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store);
    final picked = _picked('photo.png');

    await composer.addAttachments([picked]);

    expect(composer.value.attachments.single.file?.path, '/staged/${picked.id}');
  });

  test('addAttachments deletes the copies already made when another copy fails', () async {
    final store = _RecordingFileStore()..failingPath = '/picked/broken.png';
    final composer = _composer(FakeChannel(), store: store);
    final photo = _picked('photo.png');

    await expectLater(composer.addAttachments([photo, _picked('broken.png')]), throwsStateError);
    await pumpEventQueue();

    expect(store.deleted, [photo.id]);
  });

  test('clear deletes the copies of the attachments it drops', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store);
    final photo = _picked('photo.png');
    await composer.addAttachments([photo]);

    composer.clear();

    expect(store.deleted, [photo.id]);
  });

  test('a send whose channel cannot be created puts the attachment back', () async {
    final store = _RecordingFileStore();
    final channel = FakeChannel(created: false);
    final composer = _composer(channel, store: store);
    final photo = _picked('photo.png');
    await composer.addAttachments([photo]);
    channel.watchError = StateError('offline');

    await composer.sendMessage();

    expect(composer.value.attachments.single.id, photo.id);
  });

  test('a send whose channel cannot be created keeps the copy of its file', () async {
    final store = _RecordingFileStore();
    final channel = FakeChannel(created: false);
    final composer = _composer(channel, store: store);
    await composer.addAttachments([_picked('photo.png')]);
    channel.watchError = StateError('offline');

    await composer.sendMessage();
    await pumpEventQueue();

    expect(store.deleted, isEmpty);
  });

  test('a send whose channel cannot be created deletes the copy when something was written meanwhile', () async {
    final store = _RecordingFileStore();
    final channel = FakeChannel(created: false);
    final composer = _composer(channel, store: store);
    final photo = _picked('photo.png');
    await composer.addAttachments([photo]);
    channel.watchError = StateError('offline');

    final sent = composer.sendMessage();
    composer.text = 'second thought';
    await sent;
    await pumpEventQueue();

    expect(store.deleted, [photo.id]);
  });

  test('a send whose channel cannot be created deletes the copy when the composer is disposed meanwhile', () async {
    final store = _RecordingFileStore();
    final channel = FakeChannel(created: false);
    final composer = StreamMessageComposerController(
      channel: channel,
      config: StreamMessageComposerConfig(fileStore: store),
    );
    final photo = _picked('photo.png');
    await composer.addAttachments([photo]);
    channel.watchError = StateError('offline');

    final sent = composer.sendMessage();
    composer.dispose();
    await sent;
    await pumpEventQueue();

    expect(store.deleted, [photo.id]);
  });

  test('a send that fails on an existing channel keeps the copies of its files', () async {
    final store = _RecordingFileStore();
    final channel = FakeChannel();
    final composer = _composer(channel, store: store);
    await composer.addAttachments([_picked('photo.png')]);
    channel.sendError = StateError('rejected');

    final sent = composer.sendMessage();
    composer.text = 'second thought';
    await sent;
    await pumpEventQueue();

    expect(store.deleted, isEmpty);
  });

  test('a command send whose channel cannot be created deletes the copies the command set aside', () async {
    final store = _RecordingFileStore();
    final giphy = Command(name: 'giphy');
    final channel = FakeChannel(created: false, commands: [giphy]);
    final composer = _composer(channel, store: store);
    final photo = _picked('photo.png');
    await composer.addAttachments([photo]);
    composer.setCommand(giphy);
    composer.text = 'cats';
    channel.watchError = StateError('offline');

    final sent = composer.sendMessage();
    composer.text = 'second thought';
    await sent;
    await pumpEventQueue();

    expect(store.deleted, [photo.id]);
  });

  test('clear deletes the copies of the attachments a command set aside', () async {
    final store = _RecordingFileStore();
    final giphy = Command(name: 'giphy');
    final composer = _composer(FakeChannel(commands: [giphy]), store: store);
    final photo = _picked('photo.png');
    await composer.addAttachments([photo]);
    composer.setCommand(giphy);

    composer.clear();

    expect(store.deleted, [photo.id]);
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

    expect(result.rejected, hasLength(1));
    expect(store.copied, isEmpty);
  });

  test('addAttachments does not copy an attachment past the limit', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store, attachmentLimit: 0);

    await composer.addAttachments([_picked('photo.png')]);

    expect(store.copied, isEmpty);
  });

  test('addAttachments deletes the copy when the message fills up meanwhile', () async {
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

  test('addAttachments refuses attachments while a command is set', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store)..setCommand(_giphy);

    final result = await composer.addAttachments([_picked('photo.png')]);

    expect(result.rejected.single.reason, isA<AttachmentNotAllowedWithCommandError>());
    expect(composer.value.attachments, isEmpty);
    expect(store.copied, isEmpty);
  });

  test('addAttachments refuses a file whose copy finishes after a command is set, and deletes the copy', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store);
    final picked = _picked('photo.png');

    final adding = composer.addAttachments([picked]);
    composer.setCommand(_giphy);
    final result = await adding;
    await pumpEventQueue();

    expect(result.rejected.single.reason, isA<AttachmentNotAllowedWithCommandError>());
    expect(composer.value.attachments, isEmpty);
    expect(store.deleted, [picked.id]);
  });

  test('addAttachments adds attachments again once the command is cleared', () async {
    final composer = _composer(FakeChannel(), store: _RecordingFileStore())
      ..setCommand(_giphy)
      ..clearCommand();

    final result = await composer.addAttachments([_picked('photo.png')]);

    expect(result.accepted, hasLength(1));
    expect(result.rejected, isEmpty);
  });

  test('addAttachments copies nothing for an id already in the message', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store);
    final picked = _picked('photo.png');
    await composer.addAttachments([picked]);

    await composer.addAttachments([picked]);

    expect(store.copied, [picked.id]);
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

  test('updateMessage keeps the copies of what was set aside for it', () async {
    final store = _RecordingFileStore();
    final composer = _composer(FakeChannel(), store: store);
    final picked = _picked('photo.png');
    await composer.addAttachments([picked]);
    composer.edit(sentMessage(text: 'original'));

    await composer.updateMessage();
    await pumpEventQueue();

    expect(store.deleted, isEmpty);
    expect(composer.value.attachments.single.id, picked.id);
  });

  test('addAttachments finished after dispose adds nothing and releases the copies', () async {
    final store = _RecordingFileStore();
    final composer = StreamMessageComposerController(
      channel: FakeChannel(),
      config: StreamMessageComposerConfig(fileStore: store),
    );
    final picked = _picked('photo.png');

    final adding = composer.addAttachments([picked]);
    composer.dispose();
    final result = await adding;
    await pumpEventQueue();

    expect(result.accepted, isEmpty);
    expect(store.deleted, [picked.id]);
  });

  test('sendMessage does not delete the copies of the sent files', () async {
    final store = _RecordingFileStore();
    final channel = FakeChannel();
    final composer = _composer(channel, store: store);
    await composer.addAttachments([_picked('photo.png')]);

    await composer.sendMessage();
    await pumpEventQueue();

    expect(channel.sent, hasLength(1));
    expect(store.deleted, isEmpty);
  });
}

final _giphy = Command(name: 'giphy', set: CommandSet.fun);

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

  // The path of a file whose copy fails, if any.
  String? failingPath;

  @override
  Future<AttachmentFile> copy(String attachmentId, AttachmentFile file) async {
    if (file.path == failingPath) throw StateError('cannot copy');
    copied.add(attachmentId);
    return AttachmentFile(path: '/staged/$attachmentId', name: file.name, size: copiedSize ?? file.size);
  }

  @override
  Future<void> delete(String attachmentId) async => deleted.add(attachmentId);
}

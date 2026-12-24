import 'dart:io';
import 'dart:typed_data';

import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
// Imported from src: the store's disk I/O has no public seam to test it through.
import 'package:stream_chat_flutter/src/message_input/attachment_picker/composer_staged_file_store.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

void main() {
  late Directory root;
  late ComposerStagedFileStore staged;
  setUp(() {
    root = Directory.systemTemp.createTempSync('staged_attachment_files_test');
    staged = ComposerStagedFileStore(root: () async => root);
  });
  tearDown(() => root.deleteSync(recursive: true));

  String folderOf(String id) => p.join(root.path, 'stream_chat', 'attachments', id);

  test('ComposerStagedFileStore.copy copies a file into a folder of its attachment', () async {
    final original = _fileWith(root, 'photo.png', [1, 2, 3]);

    final copy = await staged.copy('a1', AttachmentFile(path: original.path, size: 3));

    expect(copy.path, p.join(folderOf('a1'), 'photo.png'));
  });

  test('ComposerStagedFileStore.copy keeps the content of the file', () async {
    final original = _fileWith(root, 'photo.png', [1, 2, 3]);

    final copy = await staged.copy('a1', AttachmentFile(path: original.path, size: 3));

    expect(File(copy.path!).readAsBytesSync(), [1, 2, 3]);
  });

  test('ComposerStagedFileStore.copy gives the copy its real size', () async {
    final original = _fileWith(root, 'photo.png', [1, 2, 3]);

    final copy = await staged.copy('a1', AttachmentFile(path: original.path, size: null));

    expect(copy.size, 3);
  });

  test('ComposerStagedFileStore.copy writes a file held in memory', () async {
    final file = AttachmentFile(name: 'pasted.png', size: 3, bytes: Uint8List.fromList([1, 2, 3]));

    final copy = await staged.copy('a1', file);

    expect(File(copy.path!).readAsBytesSync(), [1, 2, 3]);
  });

  test('ComposerStagedFileStore.copy returns the copy without the bytes it wrote', () async {
    final file = AttachmentFile(name: 'pasted.png', size: 3, bytes: Uint8List.fromList([1, 2, 3]));

    final copy = await staged.copy('a1', file);

    expect(copy.bytes, isNull);
  });

  test('ComposerStagedFileStore.copy keeps two files with the same name apart', () async {
    final first = _fileWith(Directory(p.join(root.path, 'first'))..createSync(), 'Invoice.pdf', [1]);
    final second = _fileWith(Directory(p.join(root.path, 'second'))..createSync(), 'Invoice.pdf', [2]);

    final firstCopy = await staged.copy('a1', AttachmentFile(path: first.path, size: 1));
    await staged.copy('a2', AttachmentFile(path: second.path, size: 1));

    expect(File(firstCopy.path!).readAsBytesSync(), [1]);
  });

  test('ComposerStagedFileStore.copy puts the file of an id with a slash in one folder', () async {
    final original = _fileWith(root, 'photo.png', [1]);

    final copy = await staged.copy('ABC/L0/001', AttachmentFile(path: original.path, size: 1));

    expect(copy.path, p.join(folderOf('ABC_L0_001'), 'photo.png'));
  });

  test('ComposerStagedFileStore.copy keeps the copy inside its folder whatever the file name', () async {
    final file = AttachmentFile(name: '../escape.png', size: 1, bytes: Uint8List.fromList([1]));

    final copy = await staged.copy('a1', file);

    expect(p.isWithin(folderOf('a1'), copy.path!), isTrue);
  });

  test('ComposerStagedFileStore.delete deletes the copy of the attachment', () async {
    final original = _fileWith(root, 'photo.png', [1]);
    final copy = await staged.copy('a1', AttachmentFile(path: original.path, size: 1));

    await staged.delete('a1');

    expect(File(copy.path!).existsSync(), isFalse);
  });

  test('ComposerStagedFileStore.delete of an attachment never staged does nothing', () async {
    await expectLater(staged.delete('unknown'), completes);
  });

  test('ComposerStagedFileStore.copy that fails returns the original file', () async {
    final missing = AttachmentFile(path: p.join(root.path, 'missing.png'), size: 3);

    final copy = await staged.copy('a1', missing);

    expect(copy, same(missing));
  });

  test('ComposerStagedFileStore.copy that fails logs under its tag', () async {
    final records = <StreamLogRecord>[];
    StreamLogger.handler = StreamLogHandler.from(records.add);
    StreamLogger.priority = StreamLogPriority.verbose;
    addTearDown(StreamLogger.reset);
    final store = ComposerStagedFileStore(root: () async => root, tag: 'X');

    await store.copy('a1', AttachmentFile(path: p.join(root.path, 'missing.png'), size: 3));

    expect(records.map((it) => it.tag), ['X']);
  });

  test('ComposerStagedFileStore deletes copies older than maxAge once it is created', () async {
    final copy = await staged.copy('a1', _fileIn(root, 'old.png'));

    await _nextRunAfter(ComposerStagedFileStore.maxAge * 2, root).store().debugSwept;

    expect(File(copy.path!).existsSync(), isFalse);
  });

  test('ComposerStagedFileStore.copy waits for the copies older than maxAge to be deleted', () async {
    final copy = await staged.copy('a1', _fileIn(root, 'old.png'));

    await _nextRunAfter(ComposerStagedFileStore.maxAge * 2, root).copy('a2', _fileIn(root, 'new.png'));

    expect(File(copy.path!).existsSync(), isFalse);
  });

  test('ComposerStagedFileStore of a later run keeps copies younger than maxAge', () async {
    final copy = await staged.copy('a1', _fileIn(root, 'old.png'));

    await _nextRunAfter(ComposerStagedFileStore.maxAge ~/ 2, root).copy('a2', _fileIn(root, 'new.png'));

    expect(File(copy.path!).existsSync(), isTrue);
  });

  test('ComposerStagedFileStore.copy does not take the copy of an old file for a stale one in the next run', () async {
    final old = File(_fileIn(root, 'old.png').path!)
      ..setLastModifiedSync(clock.now().subtract(ComposerStagedFileStore.maxAge * 2));
    final copy = await staged.copy('a1', AttachmentFile(path: old.path, size: 1));

    await _nextRunAfter(Duration.zero, root).copy('a2', _fileIn(root, 'new.png'));

    expect(File(copy.path!).existsSync(), isTrue);
  });
}

// A store for the next run of the app, [elapsed] from now.
_NextRun _nextRunAfter(Duration elapsed, Directory root) => _NextRun(clock.now().add(elapsed), root);

// Copies in a run of the app that happens at [now].
class _NextRun {
  _NextRun(this.now, this.root);

  final DateTime now;
  final Directory root;

  Future<AttachmentFile> copy(String attachmentId, AttachmentFile file) {
    return withClock(Clock.fixed(now), () => store().copy(attachmentId, file));
  }

  // The store of this run; it is created at [now], as it sweeps then.
  ComposerStagedFileStore store() {
    return withClock(Clock.fixed(now), () => ComposerStagedFileStore(root: () async => root));
  }
}

// A file named [name] in [directory], ready to be copied.
AttachmentFile _fileIn(Directory directory, String name) {
  final file = _fileWith(directory, name, [1]);
  return AttachmentFile(path: file.path, size: 1);
}

File _fileWith(Directory directory, String name, List<int> bytes) {
  return File(p.join(directory.path, name))..writeAsBytesSync(bytes);
}

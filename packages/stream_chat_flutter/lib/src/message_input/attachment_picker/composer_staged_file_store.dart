import 'dart:io';

import 'package:clock/clock.dart';
import 'package:meta/meta.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';
import 'package:stream_core/stream_core.dart' show runSafely;

/// The [StreamMessageComposerFileStore] that copies files into the app's cache.
///
/// Each attachment has a folder of its own. Copies older than [maxAge] are
/// deleted the first time a file is copied in a run, which catches the ones
/// nothing deleted, such as sent messages' files or those left by a crash.
///
/// On the web, files are kept in memory and nothing is copied.
@internal
final class ComposerStagedFileStore extends StreamMessageComposerFileStore {
  /// Creates a store that keeps its copies under the [root] directory.
  ComposerStagedFileStore({
    this.root = getApplicationCacheDirectory,
  });

  /// How long a copy is kept when nothing deletes it.
  ///
  /// A failed message can be retried for this long.
  static const maxAge = Duration(days: 1);

  static final _unsafeNameCharacters = RegExp(r'[^\w-]');

  /// The directory the folder of copies is created in.
  final Future<Directory> Function() root;

  late final Future<String> _path = root().then(
    (it) => p.join(it.path, 'stream_chat', 'attachments'),
  );

  // A sweep that fails leaves the stale copies for the next run.
  late final Future<void> _sweep = runSafely(_deleteStale);

  /// The copy has a path and no bytes, so the file is not held in memory.
  @override
  Future<AttachmentFile> copy(String attachmentId, AttachmentFile file) async {
    if (CurrentPlatform.isWeb) return file;
    await _sweep;

    final path = await _folderOf(attachmentId);
    final folder = await Directory(path).create(recursive: true);
    final name = p.basename(file.name ?? attachmentId);
    final copy = File(p.join(folder.path, name));
    if (file.bytes case final bytes?) {
      await copy.writeAsBytes(bytes);
    } else {
      await File(file.path!).copy(copy.path);
    }
    // A copy can keep the original's time, which would make it look stale.
    await copy.setLastModified(clock.now());
    return AttachmentFile(
      path: copy.path,
      name: file.name,
      size: await copy.length(),
    );
  }

  @override
  Future<void> delete(String attachmentId) async {
    if (CurrentPlatform.isWeb) return;
    final folder = Directory(await _folderOf(attachmentId));
    if (!folder.existsSync()) return;
    await folder.delete(recursive: true);
  }

  Future<String> _folderOf(String attachmentId) async {
    final name = attachmentId.replaceAll(_unsafeNameCharacters, '_');
    return p.join(await _path, name);
  }

  Future<void> _deleteStale() async {
    final directory = Directory(await _path);
    if (!directory.existsSync()) return;

    final oldest = clock.now().subtract(maxAge);
    await for (final folder in directory.list()) {
      if (folder is! Directory) continue;
      final files = folder.listSync();
      if (files.any((it) => it.statSync().modified.isAfter(oldest))) continue;
      await folder.delete(recursive: true);
    }
  }
}

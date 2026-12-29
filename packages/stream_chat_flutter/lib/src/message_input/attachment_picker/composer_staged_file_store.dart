import 'dart:async';
import 'dart:io';

import 'package:clock/clock.dart';
import 'package:meta/meta.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';
import 'package:stream_core/stream_core.dart' show runSafely;

/// The [StreamMessageComposerFileStore] that copies files into the app's cache.
///
/// When this store is created, it deletes the copies older than [maxAge]. It
/// never throws: a failed copy returns the original file, and a failed delete
/// leaves the copy. On the web, nothing is copied.
///
/// See also:
///
///  * [StreamMessageComposerConfig.fileStore], which sets the store a composer
///    uses.
@internal
final class ComposerStagedFileStore extends StreamMessageComposerFileStore {
  /// Creates a store that keeps its copies under [root].
  ///
  /// It starts deleting the copies older than [maxAge] right away. Failures
  /// are logged under `tag`.
  ComposerStagedFileStore({
    this.root = getApplicationCacheDirectory,
    String tag = 'SCh:StagedFiles',
  }) : _logger = StreamLogger(tag) {
    if (!CurrentPlatform.isWeb) unawaited(_sweep);
  }

  /// The directory the folder of copies is created in.
  final Future<Directory> Function() root;

  /// The age past which a copy is deleted when a store is created.
  ///
  /// A failed message can be retried for this long.
  static const maxAge = Duration(days: 1);

  static final _unsafeNameCharacters = RegExp(r'[^\w-]');

  final StreamLogger _logger;

  late final Future<String> _path = root().then(
    (it) => p.join(it.path, 'stream_chat', 'attachments'),
  );

  // A sweep that fails leaves the stale copies for the next run.
  late final Future<void> _sweep = runSafely(_deleteStale);

  /// A future that completes once the copies older than [maxAge] are deleted.
  Future<void> get debugSwept => _sweep;

  /// Copies `file` into a folder for `attachmentId`, and returns the copy.
  ///
  /// The copy has a path and no bytes, so the file isn't held in memory. On
  /// the web, `file` is returned unchanged.
  @override
  Future<AttachmentFile> copy(String attachmentId, AttachmentFile file) async {
    if (CurrentPlatform.isWeb) return file;
    final copied = await runSafely(() => _copy(attachmentId, file));
    return copied.getOrElse((error, stackTrace) {
      _logger.e(() => 'Failed to copy a file', error: error, stackTrace: stackTrace);
      return file;
    });
  }

  /// Deletes the copy made for `attachmentId`, if there is one.
  ///
  /// On the web, it does nothing.
  @override
  Future<void> delete(String attachmentId) async {
    if (CurrentPlatform.isWeb) return;
    final deleted = await runSafely(() => _delete(attachmentId));
    deleted.onFailure((error, stackTrace) {
      _logger.e(() => 'Failed to delete a file', error: error, stackTrace: stackTrace);
    });
  }

  Future<AttachmentFile> _copy(String attachmentId, AttachmentFile file) async {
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

  Future<void> _delete(String attachmentId) async {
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

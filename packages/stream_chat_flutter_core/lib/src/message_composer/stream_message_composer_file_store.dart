import 'package:meta/meta.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show runSafely;

import 'stream_message_composer_config.dart';
import 'stream_message_composer_controller.dart';

/// Keeps the files of picked attachments readable until they are uploaded.
///
/// A picked file may not stay readable until the message is sent, and a
/// message keeps the path of a file rather than its content, so a composer
/// [copy]s each file before adding it, and [delete]s the copy when its
/// attachment is removed. Any other copy is left for the store to clean up, so
/// a send or a retry keeps its files.
///
/// See also:
///
///  * [StreamMessageComposerConfig.fileStore], which sets the one used.
///  * [StreamMessageComposerController.addAttachments], which copies the
///    files.
abstract base class StreamMessageComposerFileStore {
  /// Lets subclasses be `const`.
  const StreamMessageComposerFileStore();

  /// A store that keeps no copies, so files are added as they are.
  const factory StreamMessageComposerFileStore.none() = _NoFileStore;

  /// Copies [file] of the attachment with [attachmentId].
  ///
  /// Returns the copy.
  ///
  /// The copy has its real [AttachmentFile.size]: the composer checks it
  /// against the upload rules again.
  Future<AttachmentFile> copy(String attachmentId, AttachmentFile file);

  /// Deletes the copy of the attachment with [attachmentId].
  ///
  /// An id without one is ignored.
  Future<void> delete(String attachmentId);
}

final class _NoFileStore extends StreamMessageComposerFileStore {
  const _NoFileStore();

  @override
  Future<AttachmentFile> copy(String attachmentId, AttachmentFile file) async => file;

  @override
  Future<void> delete(String attachmentId) async {}
}

/// How a composer copies and deletes the files of its attachments.
@internal
extension ComposerFileStoreX on StreamMessageComposerFileStore {
  /// Copies the files of [attachments] still to be uploaded.
  ///
  /// Returns the attachments with their copies; one whose copy fails is
  /// returned as it is.
  Future<List<Attachment>> copyAll(
    Iterable<Attachment> attachments, {
    required void Function(String, Object, StackTrace?) onError,
  }) {
    Future<Attachment> copyOne(Attachment attachment) async {
      final file = attachment.file;
      if (file == null || attachment.uploadState.isSuccess) return attachment;
      final copy = await runSafely(() => this.copy(attachment.id, file));
      return copy.fold(
        onSuccess: (copy) => attachment.copyWith(file: copy),
        onFailure: (error, stackTrace) {
          onError('Failed to copy a file', error, stackTrace);
          return attachment;
        },
      );
    }

    return Future.wait(attachments.map(copyOne));
  }

  /// Deletes the copies of the files of [attachments].
  void deleteAll(
    Iterable<Attachment> attachments, {
    required void Function(String, Object, StackTrace?) onError,
  }) {
    void report(Object error, StackTrace? stackTrace) {
      onError('Failed to delete a file', error, stackTrace);
    }

    for (final attachment in attachments) {
      if (attachment.file == null) continue;
      final deleted = runSafely(() => delete(attachment.id));
      deleted.then((it) => it.onFailure(report)).ignore();
    }
  }
}

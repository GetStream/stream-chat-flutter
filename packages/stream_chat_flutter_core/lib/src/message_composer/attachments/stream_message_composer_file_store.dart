/// @docImport '../stream_message_composer_config.dart';
/// @docImport '../stream_message_composer_controller.dart';
library;

import 'package:stream_chat/stream_chat.dart';

/// A store that keeps attachment files readable until they are uploaded.
///
/// A composer calls [copy] for each file before adding it, and [delete] for
/// the copy of an attachment that is removed, cleared, or not added. The
/// store decides when to delete the copies of sent files.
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

  /// Returns a copy of [file], which belongs to the attachment with
  /// [attachmentId].
  ///
  /// The copy's [AttachmentFile.size] is checked against the upload rules.
  Future<AttachmentFile> copy(String attachmentId, AttachmentFile file);

  /// Deletes the copy of the attachment with [attachmentId].
  ///
  /// An id without a copy is ignored. Errors are never reported, so an
  /// implementation handles its own.
  Future<void> delete(String attachmentId);
}

final class _NoFileStore extends StreamMessageComposerFileStore {
  const _NoFileStore();

  @override
  Future<AttachmentFile> copy(String attachmentId, AttachmentFile file) async => file;

  @override
  Future<void> delete(String attachmentId) async {}
}

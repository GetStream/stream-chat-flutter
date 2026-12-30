/// @docImport '../stream_message_composer_controller.dart';
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_chat/stream_chat.dart';

part 'stream_attachment_validator.freezed.dart';

/// Checks attachments against the app's upload rules and attachment limit.
///
/// [validate] runs the checks.
///
/// See also:
///
///  * [UploadConfig], which holds the per-category rules.
base class StreamAttachmentValidator {
  /// Creates a validator, with any rule left out at its default.
  const StreamAttachmentValidator({
    this.maxAttachmentCount = defaultMaxAttachmentCount,
    this.fileUploadConfig = const UploadConfig(),
    this.imageUploadConfig = const UploadConfig(),
  });

  /// Creates a validator that applies the app's upload rules in [settings].
  factory StreamAttachmentValidator.fromAppSettings(
    AppSettings settings, {
    int maxAttachmentCount = defaultMaxAttachmentCount,
  }) {
    return StreamAttachmentValidator(
      fileUploadConfig: settings.fileUploadConfig,
      imageUploadConfig: settings.imageUploadConfig,
      maxAttachmentCount: maxAttachmentCount,
    );
  }

  /// The maximum number of attachments in a single message.
  final int maxAttachmentCount;

  /// The rules applied to non-image attachments.
  final UploadConfig fileUploadConfig;

  /// The rules applied to image attachments.
  final UploadConfig imageUploadConfig;

  /// The default for [maxAttachmentCount].
  static const int defaultMaxAttachmentCount = 30;

  /// Checks [attachments] against these rules.
  ///
  /// [alreadyAttached] is the number of attachments the message already has.
  /// If the total would be more than [maxAttachmentCount], all of
  /// [attachments] are rejected; otherwise each one is checked by
  /// [validateFile]. The result lists which can be added, and which were
  /// rejected and why.
  @nonVirtual
  AttachmentsResult validate(
    List<Attachment> attachments, {
    int alreadyAttached = 0,
  }) {
    final total = alreadyAttached + attachments.length;
    if (_validateCount(total) case final error?) {
      return AttachmentsResult(
        rejected: [for (final it in attachments) RejectedAttachment(it, error)],
      );
    }

    final accepted = <Attachment>[];
    final rejected = <RejectedAttachment>[];
    for (final attachment in attachments) {
      final details = StreamAttachmentFileValidationDetails(
        attachment: attachment,
        alreadyAttached: alreadyAttached,
      );
      if (validateFile(details) case final error?) {
        rejected.add(RejectedAttachment(attachment, error));
        continue;
      }
      accepted.add(attachment);
    }
    return AttachmentsResult(accepted: accepted, rejected: rejected);
  }

  // The error for a message with [count] attachments in total, or `null` if
  // that is within the limit.
  StreamAttachmentValidationError? _validateCount(int count) {
    if (count <= maxAttachmentCount) return null;
    return AttachmentLimitExceededError(maxCount: maxAttachmentCount);
  }

  /// Checks one attachment against the per-file rules.
  ///
  /// These are size, extension and MIME type. Consider overriding it to add
  /// rules per file; [validate] calls it for each attachment within the limit.
  @protected
  StreamAttachmentValidationError? validateFile(
    StreamAttachmentFileValidationDetails details,
  ) {
    final attachment = details.attachment;
    final file = attachment.file;
    if (file == null) return null;

    final isImage = attachment.type == AttachmentType.image;
    final config = isImage ? imageUploadConfig : fileUploadConfig;
    final extension = file.extension?.toLowerCase();
    final mimeType = file.mediaType?.mimeType.toLowerCase();

    final extensionBlocked = _isExtensionRejected(extension, config);
    final mimeTypeBlocked = _isMimeTypeRejected(mimeType, config);
    if (extensionBlocked || mimeTypeBlocked) {
      return AttachmentBlockedError(fileExtension: file.extension, mimeType: mimeType);
    }

    final size = attachment.fileSize ?? 0;
    final maxSize = config.sizeLimit;
    if (size > maxSize) {
      return AttachmentTooLargeError(fileSize: size, maxSize: maxSize);
    }

    return null;
  }

  // Whether the lowercased [extension], without its dot, is rejected. List
  // entries match with or without a dot. A file with no extension is rejected
  // only by an allow-list.
  static bool _isExtensionRejected(String? extension, UploadConfig config) {
    if (extension == null) return config.allowedFileExtensions.isNotEmpty;
    bool matches(String entry) => _withoutLeadingDot(entry.toLowerCase()) == extension;
    if (config.blockedFileExtensions.any(matches)) return true;
    if (config.allowedFileExtensions.isEmpty) return false;
    return !config.allowedFileExtensions.any(matches);
  }

  static String _withoutLeadingDot(String entry) {
    return entry.startsWith('.') ? entry.substring(1) : entry;
  }

  // Whether the lowercased [mimeType] is rejected. A file without one is
  // rejected only by an allow-list.
  static bool _isMimeTypeRejected(String? mimeType, UploadConfig config) {
    if (mimeType == null || mimeType.isEmpty) return config.allowedMimeTypes.isNotEmpty;
    bool matches(String entry) => entry.toLowerCase() == mimeType;
    if (config.blockedMimeTypes.any(matches)) return true;
    if (config.allowedMimeTypes.isEmpty) return false;
    return !config.allowedMimeTypes.any(matches);
  }
}

/// The reason an attachment was rejected.
///
/// It is returned in an [AttachmentsResult], not thrown, and [message] always
/// describes it.
///
/// See also:
///
///  * [StreamAttachmentValidator.validate], which returns it.
abstract base class StreamAttachmentValidationError implements Exception {
  /// Creates an error described by [message].
  const StreamAttachmentValidationError(this.message);

  /// A human-readable description of why the attachment was rejected.
  final String message;
}

/// A rejection because a message would have too many attachments.
///
/// See also:
///
///  * [StreamAttachmentValidator.validate], which returns it.
final class AttachmentLimitExceededError extends StreamAttachmentValidationError {
  /// Creates a rejection for a limit of [maxCount].
  const AttachmentLimitExceededError({
    required this.maxCount,
  }) : super('Attachment count exceeds the configured maximum of $maxCount.');

  /// The maximum number of attachments allowed in a single message.
  final int maxCount;

  @override
  String toString() => 'AttachmentLimitExceededError: $message';
}

/// A rejection because an attachment is larger than its
/// [UploadConfig.sizeLimit].
///
/// See also:
///
///  * [StreamAttachmentValidator.validate], which returns it.
final class AttachmentTooLargeError extends StreamAttachmentValidationError {
  /// Creates a rejection for a [fileSize] larger than [maxSize].
  const AttachmentTooLargeError({
    required this.fileSize,
    required this.maxSize,
  }) : super(
         'Attachment size $fileSize exceeds the configured limit of '
         '$maxSize bytes.',
       );

  /// The size of the attachment, in bytes.
  final int fileSize;

  /// The maximum upload size, in bytes.
  final int maxSize;

  @override
  String toString() => 'AttachmentTooLargeError: $message';
}

/// A rejection because an attachment's extension or MIME type isn't allowed.
///
/// [fileExtension] and [mimeType] are both set when known, whichever rule
/// rejected it.
///
/// See also:
///
///  * [StreamAttachmentValidator.validate], which returns it.
final class AttachmentBlockedError extends StreamAttachmentValidationError {
  /// Creates a rejection of a file with [fileExtension] and [mimeType].
  const AttachmentBlockedError({
    this.fileExtension,
    this.mimeType,
  }) : super('Attachment blocked by the upload configuration.');

  /// The extension of the blocked attachment, if known.
  final String? fileExtension;

  /// The MIME type of the blocked attachment, if known.
  final String? mimeType;

  @override
  String toString() {
    final parts = <String>[
      if (fileExtension case final extension? when extension.isNotEmpty) 'extension: $extension',
      if (mimeType case final type? when type.isNotEmpty) 'mime: $type',
    ];
    final suffix = parts.isEmpty ? '' : ' (${parts.join(', ')})';
    return 'AttachmentBlockedError: $message$suffix';
  }
}

/// A rejection because the current user isn't allowed to upload files to
/// the channel.
///
/// See also:
///
///  * [StreamMessageComposerController.addAttachments], which returns it.
final class AttachmentUploadNotAllowedError extends StreamAttachmentValidationError {
  /// Creates a rejection for a user who isn't allowed to upload files.
  const AttachmentUploadNotAllowedError() : super('Uploading files is not allowed in this channel.');

  @override
  String toString() => 'AttachmentUploadNotAllowedError: $message';
}

/// A rejection because a command is set.
///
/// A message with a command can't have attachments.
///
/// See also:
///
///  * [StreamMessageComposerController.addAttachments], which returns it.
final class AttachmentNotAllowedWithCommandError extends StreamAttachmentValidationError {
  /// Creates a rejection of an attachment added while a command is set.
  const AttachmentNotAllowedWithCommandError() : super('Attachments cannot be sent with a command.');

  @override
  String toString() => 'AttachmentNotAllowedWithCommandError: $message';
}

/// The attachments that were accepted, and those that were rejected and
/// why.
@freezed
final class AttachmentsResult with _$AttachmentsResult {
  /// Creates a result listing the [accepted] and [rejected] attachments.
  const AttachmentsResult({
    this.accepted = const [],
    this.rejected = const [],
  });

  /// The attachments that were accepted, in order.
  final List<Attachment> accepted;

  /// The attachments that were rejected, each with its reason.
  final List<RejectedAttachment> rejected;
}

/// The details [StreamAttachmentValidator.validateFile] checks for one
/// attachment.
@freezed
final class StreamAttachmentFileValidationDetails with _$StreamAttachmentFileValidationDetails {
  /// Creates the details for checking [attachment].
  const StreamAttachmentFileValidationDetails({
    required this.attachment,
    this.alreadyAttached = 0,
  });

  /// The attachment being checked.
  final Attachment attachment;

  /// The number of attachments the message already has.
  final int alreadyAttached;
}

/// An attachment that was rejected, with the reason.
///
/// See also:
///
///  * [StreamAttachmentValidator.validate], which rejects it.
///  * [StreamMessageComposerController.addAttachments], which reports it.
@freezed
final class RejectedAttachment with _$RejectedAttachment {
  /// Creates a rejection of [attachment] because of [reason].
  const RejectedAttachment(this.attachment, this.reason);

  /// The attachment that was rejected.
  final Attachment attachment;

  /// The reason it was rejected.
  final StreamAttachmentValidationError reason;
}

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_chat/stream_chat.dart';

import 'stream_message_composer_controller.dart';

part 'stream_attachment_validator.freezed.dart';

/// {@template streamAttachmentValidator}
/// Checks attachments against the app's upload rules and attachment limit.
///
/// [validate] runs the checks.
///
/// See also:
///
///  * [UploadConfig], which holds the per-category rules.
/// {@endtemplate}
base class StreamAttachmentValidator {
  /// {@macro streamAttachmentValidator}
  const StreamAttachmentValidator({
    this.fileUploadConfig = const UploadConfig(),
    this.imageUploadConfig = const UploadConfig(),
    this.maxAttachmentCount = defaultMaxAttachmentCount,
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

  /// The most attachments a single message may carry.
  ///
  /// Used as the default value for [maxAttachmentCount].
  static const defaultMaxAttachmentCount = 30;

  /// The maximum number of attachments allowed in a single message.
  ///
  /// Defaults to [defaultMaxAttachmentCount].
  final int maxAttachmentCount;

  /// The rules applied to non-image attachments.
  final UploadConfig fileUploadConfig;

  /// The rules applied to image attachments.
  final UploadConfig imageUploadConfig;

  /// Checks [attachments] against these rules.
  ///
  /// They are checked next to the [alreadyAttached] ones a message has. The
  /// result says which can be added and which are refused with why.
  ///
  /// Past [maxAttachmentCount], all of them are refused. Otherwise each is
  /// checked on its own by [validateFile].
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

  // Whether a message can carry [count] attachments in all.
  StreamAttachmentValidationError? _validateCount(int count) {
    if (count <= maxAttachmentCount) return null;
    return AttachmentLimitExceededError(maxCount: maxAttachmentCount);
  }

  /// Checks one attachment against the per-file rules.
  ///
  /// These are size, extension and MIME type. Override it to add rules for
  /// each file; [validate] calls it for each attachment within the limit.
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

  // True when [extension] is rejected by the file-extension lists.
  //
  // Only the last extension is compared, so `archive.tar.gz` is checked as
  // `.gz`.
  //
  // Precondition: [extension] is already lowercased and has no leading dot.
  // List entries are lowercased and stripped of their leading dot here, so
  // `.pdf` and `pdf` match the same files.
  //
  // A file without an extension is rejected only when an allow-list is
  // present; when no allow-list is configured it passes.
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

  // True when [mimeType] is rejected by the MIME-type lists.
  //
  // Precondition: [mimeType] is already lowercased. List entries are lowercased
  // here for comparison.
  //
  // A null/empty MIME is rejected only when an allow-list is present.
  static bool _isMimeTypeRejected(String? mimeType, UploadConfig config) {
    if (mimeType == null || mimeType.isEmpty) return config.allowedMimeTypes.isNotEmpty;
    bool matches(String entry) => entry.toLowerCase() == mimeType;
    if (config.blockedMimeTypes.any(matches)) return true;
    if (config.allowedMimeTypes.isEmpty) return false;
    return !config.allowedMimeTypes.any(matches);
  }
}

/// Why an attachment was refused.
///
/// It is returned, not thrown, so an `on StreamChatException` clause does
/// not catch it.
///
/// More kinds may be added, so a `switch` over one needs a default case;
/// [message] always describes it.
abstract base class StreamAttachmentValidationError implements Exception {
  /// Creates a [StreamAttachmentValidationError] described by [message].
  const StreamAttachmentValidationError(this.message);

  /// A human-readable description of why the attachment was refused.
  final String message;
}

/// A refusal because a message would carry too many attachments.
///
/// See also:
///
///  * [StreamAttachmentValidator.validate], which returns it.
final class AttachmentLimitExceededError extends StreamAttachmentValidationError {
  /// Creates a new [AttachmentLimitExceededError].
  const AttachmentLimitExceededError({
    required this.maxCount,
  }) : super('Attachment count exceeds the configured maximum of $maxCount.');

  /// The maximum number of attachments allowed in a single message.
  final int maxCount;

  @override
  String toString() => 'AttachmentLimitExceededError: $message';
}

/// A refusal because an attachment is larger than its [UploadConfig.sizeLimit].
///
/// See also:
///
///  * [StreamAttachmentValidator.validate], which returns it.
final class AttachmentTooLargeError extends StreamAttachmentValidationError {
  /// Creates a new [AttachmentTooLargeError].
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

/// A refusal because an attachment's extension or MIME type is not allowed.
///
/// Both [fileExtension] and [mimeType] are set, whichever rule refused it.
///
/// See also:
///
///  * [StreamAttachmentValidator.validate], which returns it.
final class AttachmentBlockedError extends StreamAttachmentValidationError {
  /// Creates a new [AttachmentBlockedError].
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

/// A refusal because the current user may not upload files to the channel.
final class AttachmentUploadNotAllowedError extends StreamAttachmentValidationError {
  /// Creates a new [AttachmentUploadNotAllowedError].
  const AttachmentUploadNotAllowedError()
    : super(
        'Uploading files is not allowed in this channel.',
      );

  @override
  String toString() => 'AttachmentUploadNotAllowedError: $message';
}

/// Which attachments went through, and which were refused with why.
@freezed
final class AttachmentsResult with _$AttachmentsResult {
  /// Creates a result listing the [accepted] and [rejected] attachments.
  const AttachmentsResult({
    this.accepted = const [],
    this.rejected = const [],
  });

  /// The attachments that passed, in order.
  @override
  final List<Attachment> accepted;

  /// The attachments that were refused, each with its reason.
  @override
  final List<RejectedAttachment> rejected;
}

/// The attachment [StreamAttachmentValidator.validateFile] checks.
@freezed
final class StreamAttachmentFileValidationDetails with _$StreamAttachmentFileValidationDetails {
  /// Creates the details for checking [attachment].
  const StreamAttachmentFileValidationDetails({
    required this.attachment,
    this.alreadyAttached = 0,
  });

  /// The attachment checked.
  @override
  final Attachment attachment;

  /// How many attachments the message already has.
  @override
  final int alreadyAttached;
}

/// An attachment [StreamMessageComposerController.addAttachments] rejected.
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
  @override
  final Attachment attachment;

  /// Why it was refused.
  @override
  final StreamAttachmentValidationError reason;
}

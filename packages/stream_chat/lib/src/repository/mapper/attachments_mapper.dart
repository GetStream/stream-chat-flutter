import '../../../open_api/api.dart' as api;
import '../../core/models/action.dart';
import '../../core/models/attachment.dart';
import '../../core/models/attachment_file.dart';
import '../../core/models/attachment_transcript.dart';

// TODO(openapi-migration): re-point these mappers in group 10.

/// Maps a generated [api.Attachment] to an [Attachment].
extension AttachmentMapper on api.Attachment {
  /// Converts this attachment into an [Attachment].
  ///
  /// The attachment gets a new local [Attachment.id]; an id it was sent with
  /// stays in [Attachment.custom].
  Attachment toModel() => Attachment(
    type: type,
    titleLink: titleLink,
    title: title,
    thumbUrl: thumbUrl,
    text: text,
    pretext: pretext,
    ogScrapeUrl: ogScrapeUrl,
    imageUrl: imageUrl,
    footerIcon: footerIcon,
    footer: footer,
    fields: fields?.map((field) => field.toJson()).toList(),
    fallback: fallback,
    color: color,
    authorName: authorName,
    authorLink: authorLink,
    authorIcon: authorIcon,
    assetUrl: assetUrl,
    actions: actions?.map((action) => action.toModel()).toList() ?? const [],
    originalWidth: originalWidth,
    originalHeight: originalHeight,
    voiceTranscript: voiceTranscript?.toModel(),
    custom: custom,
    giphy: giphy?.toJson(),
    uploadState: const UploadState.success(),
  );
}

/// Maps a generated [api.Action] to an [Action].
extension ActionMapper on api.Action {
  /// Converts this action into an [Action].
  Action toModel() => Action(
    name: name,
    style: style ?? 'default',
    text: text,
    type: type,
    value: value,
  );
}

/// Maps an [api.AttachmentTranscriptResponse] to an [AttachmentTranscript].
extension AttachmentTranscriptResponseMapper on api.AttachmentTranscriptResponse {
  /// Converts this transcript into an [AttachmentTranscript].
  ///
  /// A transcript with no status is failed when it carries an error, and
  /// completed otherwise.
  AttachmentTranscript toModel() => AttachmentTranscript(
    status: _transcriptStatus(status, error),
    text: text,
    languages: [...?languages?.map((language) => language.toModel())],
    error: error == null ? null : TranscriptError(error!),
  );
}

/// Maps an [api.TranscriptLanguageResponse] to a [TranscriptLanguage].
extension TranscriptLanguageResponseMapper on api.TranscriptLanguageResponse {
  /// Converts this language into a [TranscriptLanguage].
  TranscriptLanguage toModel() => TranscriptLanguage(code: code);
}

// A transcript with no status is failed when it carries an error, and
// completed otherwise.
TranscriptStatus _transcriptStatus(String? status, String? error) {
  if (status != null) return TranscriptStatus(status);
  return error == null ? .completed : .failed;
}

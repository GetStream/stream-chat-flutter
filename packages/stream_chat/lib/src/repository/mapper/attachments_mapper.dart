import '../../../open_api/api.dart' as api;
import '../../core/models/action.dart';
import '../../core/models/attachment.dart';
import '../../core/models/attachment_file.dart';
import '../../core/models/attachment_transcript.dart';
import '../../core/util/transcript_decoding.dart';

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

/// Maps an [Attachment] to the generated [api.Attachment] a request sends.
extension AttachmentRequestMapper on Attachment {
  /// Converts this attachment into the shape a request sends.
  ///
  /// The local [id], [uploadState] and [file] are left out.
  api.Attachment toRequest() => api.Attachment(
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
    fields: _fieldsToRequest(fields),
    fallback: fallback,
    color: color,
    authorName: authorName,
    authorLink: authorLink,
    authorIcon: authorIcon,
    assetUrl: assetUrl,
    actions: actions?.map((action) => action.toRequest()).toList(),
    originalWidth: originalWidth,
    originalHeight: originalHeight,
    voiceTranscript: voiceTranscript?.toRequest(),
    giphy: switch (giphy) {
      final giphy? => _imagesToRequest(giphy),
      null => null,
    },
    custom: custom,
  );
}

/// Maps an [Action] to the generated [api.Action] a request sends.
extension ActionRequestMapper on Action {
  /// Converts this action into the shape a request sends.
  api.Action toRequest() => api.Action(name: name, style: style, text: text, type: type, value: value);
}

/// Maps an [AttachmentTranscript] to the generated
/// [api.AttachmentTranscriptResponse] a request sends.
extension AttachmentTranscriptRequestMapper on AttachmentTranscript {
  /// Converts this transcript into the shape a request sends.
  api.AttachmentTranscriptResponse toRequest() => api.AttachmentTranscriptResponse(
    status: status,
    text: text,
    languages: languages.map((language) => language.toRequest()).toList(),
    error: error,
  );
}

/// Maps a [TranscriptLanguage] to the generated
/// [api.TranscriptLanguageResponse] a request sends.
extension TranscriptLanguageRequestMapper on TranscriptLanguage {
  /// Converts this language into the shape a request sends.
  api.TranscriptLanguageResponse toRequest() => api.TranscriptLanguageResponse(code: code);
}

// A key missing from a field reads as its empty value.
List<api.Field>? _fieldsToRequest(Object? fields) => switch (fields) {
  List<Object?>() => [
    for (final field in fields)
      if (field is Map<String, Object?>)
        api.Field(
          title: _stringOrEmpty(field['title']),
          value: _stringOrEmpty(field['value']),
          short: switch (field['short']) {
            final bool short => short,
            _ => false,
          },
        ),
  ],
  _ => null,
};

// A rendition, or a key of one, missing from the Giphy data reads as its empty
// value.
api.Images _imagesToRequest(Map<String, Object?> giphy) {
  api.ImageData rendition(String name) {
    final data = switch (giphy[name]) {
      final Map<String, Object?> data => data,
      _ => const <String, Object?>{},
    };

    return api.ImageData(
      url: _stringOrEmpty(data['url']),
      width: _stringOrEmpty(data['width']),
      height: _stringOrEmpty(data['height']),
      size: _stringOrEmpty(data['size']),
      frames: _stringOrEmpty(data['frames']),
    );
  }

  return api.Images(
    original: rendition('original'),
    fixedHeight: rendition('fixed_height'),
    fixedHeightStill: rendition('fixed_height_still'),
    fixedHeightDownsampled: rendition('fixed_height_downsampled'),
    fixedWidth: rendition('fixed_width'),
    fixedWidthStill: rendition('fixed_width_still'),
    fixedWidthDownsampled: rendition('fixed_width_downsampled'),
  );
}

String _stringOrEmpty(Object? value) => switch (value) {
  String() => value,
  _ => '',
};

/// Maps an [api.AttachmentTranscriptResponse] to an [AttachmentTranscript].
extension AttachmentTranscriptResponseMapper on api.AttachmentTranscriptResponse {
  /// Converts this transcript into an [AttachmentTranscript].
  ///
  /// A transcript with no status is failed when it carries an error, and
  /// completed otherwise.
  AttachmentTranscript toModel() => AttachmentTranscript(
    status: decodeTranscriptStatus(status, error),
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

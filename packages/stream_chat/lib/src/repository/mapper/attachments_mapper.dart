import '../../../open_api/api.dart' as api;
import '../../core/models/action.dart';
import '../../core/models/attachment.dart';
import '../../core/models/attachment_file.dart';
import '../../core/models/attachment_transcript.dart';
import '../../core/models/giphy_image_data.dart';
import '../../core/models/giphy_images.dart';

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
    giphy: giphy?.toModel(),
    uploadState: const UploadState.success(),
  );
}

/// Maps generated [api.Images] to [GiphyImages].
extension ImagesMapper on api.Images {
  /// Converts these renditions into [GiphyImages].
  GiphyImages toModel() => GiphyImages(
    original: original.toModel(),
    fixedHeight: fixedHeight.toModel(),
    fixedHeightStill: fixedHeightStill.toModel(),
    fixedHeightDownsampled: fixedHeightDownsampled.toModel(),
    fixedWidth: fixedWidth.toModel(),
    fixedWidthStill: fixedWidthStill.toModel(),
    fixedWidthDownsampled: fixedWidthDownsampled.toModel(),
  );
}

/// Maps a generated [api.ImageData] to a [GiphyImageData].
extension ImageDataMapper on api.ImageData {
  /// Converts this rendition into a [GiphyImageData].
  GiphyImageData toModel() => GiphyImageData(url: url, width: width, height: height, size: size, frames: frames);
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
    giphy: giphy?.toRequest(),
    custom: custom,
  );
}

/// Maps [GiphyImages] to the generated [api.Images] a request sends.
extension GiphyImagesRequestMapper on GiphyImages {
  /// Converts these renditions into the shape a request sends.
  api.Images toRequest() => api.Images(
    original: original.toRequest(),
    fixedHeight: fixedHeight.toRequest(),
    fixedHeightStill: fixedHeightStill.toRequest(),
    fixedHeightDownsampled: fixedHeightDownsampled.toRequest(),
    fixedWidth: fixedWidth.toRequest(),
    fixedWidthStill: fixedWidthStill.toRequest(),
    fixedWidthDownsampled: fixedWidthDownsampled.toRequest(),
  );
}

/// Maps a [GiphyImageData] to the generated [api.ImageData] a request sends.
extension GiphyImageDataRequestMapper on GiphyImageData {
  /// Converts this rendition into the shape a request sends.
  api.ImageData toRequest() => api.ImageData(url: url, width: width, height: height, size: size, frames: frames);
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
    status: switch (status) {
      final status? => TranscriptStatus(status),
      _ => error == null ? .completed : .failed,
    },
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

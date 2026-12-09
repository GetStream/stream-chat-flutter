import '../../../open_api/api.dart' as api;
import '../../core/models/action.dart';
import '../../core/models/attachment.dart';
import '../../core/models/attachment_file.dart';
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

// A key missing from a field reads as its empty value.
List<api.Field>? _fieldsToRequest(Object? fields) => switch (fields) {
  final List<Object?> fields => [
    for (final field in fields)
      if (field case final Map<String, Object?> field)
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
  final String value => value,
  _ => '',
};

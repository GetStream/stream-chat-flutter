import 'package:stream_chat/stream_chat.dart';

// The keys an attachment's own fields are stored under. Everything else at
// the root of a stored attachment is its custom data.
const _fieldKeys = {
  'type',
  'title_link',
  'title',
  'thumb_url',
  'text',
  'pretext',
  'og_scrape_url',
  'image_url',
  'footer_icon',
  'footer',
  'fields',
  'fallback',
  'color',
  'author_name',
  'author_link',
  'author_icon',
  'asset_url',
  'actions',
  'original_width',
  'original_height',
  'voice_transcript',
  'giphy',
  'file',
  'upload_state',
};

/// Writes an [Attachment] in the format the local database stores.
extension AttachmentData on Attachment {
  /// Serializes this attachment, its local file and upload state included.
  ///
  /// Custom data is written at the root, except an entry named like one of the
  /// attachment's fields or `extra_data`. A custom `id`, the id the attachment was sent with,
  /// replaces the local one.
  Map<String, Object?> toData() {
    final data = <String, Object?>{
      'type': ?rawType,
      'title_link': ?titleLink,
      'title': ?title,
      'thumb_url': ?thumbUrl,
      'text': ?text,
      'pretext': ?pretext,
      'og_scrape_url': ?ogScrapeUrl,
      'image_url': ?imageUrl,
      'footer_icon': ?footerIcon,
      'footer': ?footer,
      'fields': ?fields,
      'fallback': ?fallback,
      'color': ?color,
      'author_name': ?authorName,
      'author_link': ?authorLink,
      'author_icon': ?authorIcon,
      'asset_url': ?assetUrl,
      'actions': ?actions?.map((it) => it.toData()).toList(),
      'original_width': ?originalWidth,
      'original_height': ?originalHeight,
      'voice_transcript': ?voiceTranscript?.toData(),
      'file': ?file?.toData(),
      'upload_state': uploadState.toData(),
      'id': id,
      'giphy': ?giphy?.toData(),
    };

    for (final MapEntry(:key, :value) in custom.entries) {
      if (!_fieldKeys.contains(key) && key != 'extra_data') data[key] = value;
    }

    return data;
  }
}

/// Reads an [Attachment] written by [AttachmentData.toData].
///
/// Every root entry that is not one of the attachment's fields, or its id,
/// becomes custom data. An attachment stored without an upload state reads as
/// uploaded.
Attachment attachmentFromData(Map<String, Object?> data) => Attachment(
  id: data['id'] as String?,
  type: data['type'] as String?,
  titleLink: data['title_link'] as String?,
  title: data['title'] as String?,
  thumbUrl: data['thumb_url'] as String?,
  text: data['text'] as String?,
  pretext: data['pretext'] as String?,
  ogScrapeUrl: data['og_scrape_url'] as String?,
  imageUrl: data['image_url'] as String?,
  footerIcon: data['footer_icon'] as String?,
  footer: data['footer'] as String?,
  fields: data['fields'],
  fallback: data['fallback'] as String?,
  color: data['color'] as String?,
  authorName: data['author_name'] as String?,
  authorLink: data['author_link'] as String?,
  authorIcon: data['author_icon'] as String?,
  assetUrl: data['asset_url'] as String?,
  actions:
      (data['actions'] as List<Object?>?)?.map((it) => actionFromData(it! as Map<String, Object?>)).toList() ??
      const [],
  originalWidth: (data['original_width'] as num?)?.toInt(),
  originalHeight: (data['original_height'] as num?)?.toInt(),
  voiceTranscript: switch (data['voice_transcript']) {
    final Map<String, Object?> transcript => attachmentTranscriptFromData(transcript),
    _ => null,
  },
  custom: {
    for (final MapEntry(:key, :value) in data.entries)
      if (key != 'id' && !_fieldKeys.contains(key)) key: value,
  },
  file: switch (data['file']) {
    final Map<String, Object?> file => attachmentFileFromData(file),
    _ => null,
  },
  uploadState: switch (data['upload_state']) {
    final Map<String, Object?> state => uploadStateFromData(state),
    _ => const UploadState.success(),
  },
  giphy: switch (data['giphy']) {
    final Map<String, Object?> giphy => giphyImagesFromData(giphy),
    _ => null,
  },
);

/// Writes an [AttachmentTranscript] in the format the local database stores.
extension AttachmentTranscriptData on AttachmentTranscript {
  /// Serializes this transcript, leaving out a text or error that is null.
  Map<String, Object?> toData() => {
    'status': status,
    'text': ?text,
    'languages': [
      for (final language in languages) {'code': language.code},
    ],
    'error': ?error,
  };
}

/// Reads an [AttachmentTranscript] written by
/// [AttachmentTranscriptData.toData].
///
/// A missing status reads as failed when there is an error, and as completed
/// otherwise. Missing languages read as none.
AttachmentTranscript attachmentTranscriptFromData(Map<String, Object?> data) {
  final error = data['error'] as TranscriptError?;

  return AttachmentTranscript(
    status: data['status'] as TranscriptStatus? ?? (error == null ? .completed : .failed),
    text: data['text'] as String?,
    languages: [
      for (final language in (data['languages'] as List<Object?>?) ?? const [])
        TranscriptLanguage(code: (language! as Map<String, Object?>)['code']! as String),
    ],
    error: error,
  );
}

/// Writes [GiphyImages] in the format the local database stores.
extension GiphyImagesData on GiphyImages {
  /// Serializes these renditions, keyed by their Giphy names in alphabetical
  /// order.
  Map<String, Object?> toData() => {
    'fixed_height': fixedHeight.toData(),
    'fixed_height_downsampled': fixedHeightDownsampled.toData(),
    'fixed_height_still': fixedHeightStill.toData(),
    'fixed_width': fixedWidth.toData(),
    'fixed_width_downsampled': fixedWidthDownsampled.toData(),
    'fixed_width_still': fixedWidthStill.toData(),
    'original': original.toData(),
  };
}

/// Reads [GiphyImages] written by [GiphyImagesData.toData].
///
/// A missing rendition, or a missing value of one, reads as empty.
GiphyImages giphyImagesFromData(Map<String, Object?> data) {
  GiphyImageData rendition(String name) => switch (data[name]) {
    final Map<String, Object?> rendition => giphyImageDataFromData(rendition),
    _ => giphyImageDataFromData(const {}),
  };

  return GiphyImages(
    original: rendition('original'),
    fixedHeight: rendition('fixed_height'),
    fixedHeightStill: rendition('fixed_height_still'),
    fixedHeightDownsampled: rendition('fixed_height_downsampled'),
    fixedWidth: rendition('fixed_width'),
    fixedWidthStill: rendition('fixed_width_still'),
    fixedWidthDownsampled: rendition('fixed_width_downsampled'),
  );
}

/// Writes a [GiphyImageData] in the format the local database stores.
extension GiphyImageDataData on GiphyImageData {
  /// Serializes this rendition, its keys in alphabetical order.
  Map<String, Object?> toData() => {
    'frames': frames,
    'height': height,
    'size': size,
    'url': url,
    'width': width,
  };
}

/// Reads a [GiphyImageData] written by [GiphyImageDataData.toData].
///
/// A missing value, or one that is not text, reads as empty.
GiphyImageData giphyImageDataFromData(Map<String, Object?> data) {
  String value(String key) => switch (data[key]) {
    final String value => value,
    _ => '',
  };

  return GiphyImageData(
    url: value('url'),
    width: value('width'),
    height: value('height'),
    size: value('size'),
    frames: value('frames'),
  );
}

/// Writes an [Action] in the format the local database stores.
extension ActionData on Action {
  /// Serializes this action, its value included even when it is null.
  Map<String, Object?> toData() => {
    'name': name,
    'style': style,
    'text': text,
    'type': type,
    'value': value,
  };
}

/// Reads an [Action] written by [ActionData.toData].
///
/// A missing style reads as `default`.
Action actionFromData(Map<String, Object?> data) => Action(
  name: data['name']! as String,
  style: data['style'] as String? ?? 'default',
  text: data['text']! as String,
  type: data['type']! as String,
  value: data['value'] as String?,
);

/// Writes an [AttachmentFile] in the format the local database stores.
extension AttachmentFileData on AttachmentFile {
  /// Serializes this file's path, name and size; its bytes are not stored.
  Map<String, Object?> toData() => {
    'path': path,
    'name': name,
    'size': size,
  };
}

/// Reads an [AttachmentFile] written by [AttachmentFileData.toData].
AttachmentFile attachmentFileFromData(Map<String, Object?> data) => AttachmentFile(
  size: (data['size'] as num?)?.toInt(),
  path: data['path'] as String?,
  name: data['name'] as String?,
);

/// Writes an [UploadState] in the format the local database stores.
extension UploadStateData on UploadState {
  /// Serializes this state, tagged with its kind under `runtimeType`.
  Map<String, Object?> toData() => switch (this) {
    UploadStatePreparing() => {'runtimeType': 'preparing'},
    UploadStateInProgress(:final uploaded, :final total) => {
      'uploaded': uploaded,
      'total': total,
      'runtimeType': 'inProgress',
    },
    UploadStateSuccess() => {'runtimeType': 'success'},
    UploadStateFailed(:final error) => {'error': error, 'runtimeType': 'failed'},
  };
}

/// Reads an [UploadState] written by [UploadStateData.toData].
///
/// Throws a [FormatException] for a kind it does not know.
UploadState uploadStateFromData(Map<String, Object?> data) => switch (data['runtimeType']) {
  'preparing' => const UploadState.preparing(),
  'inProgress' => UploadState.inProgress(
    uploaded: (data['uploaded']! as num).toInt(),
    total: (data['total']! as num).toInt(),
  ),
  'success' => const UploadState.success(),
  'failed' => UploadState.failed(error: data['error']! as String),
  final kind => throw FormatException('Unknown upload state: $kind'),
};

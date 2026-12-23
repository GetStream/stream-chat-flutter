// ignore_for_file: public_member_api_docs

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

import 'action.dart';
import 'attachment_file.dart';
import 'attachment_transcript.dart';
import 'giphy_images.dart';
import 'response/og_attachment_response.dart';

part 'attachment.freezed.dart';

/// The class that contains the information about an attachment
@Freezed(copyWith: false, equal: false)
class Attachment with _$Attachment {
  /// Creates an attachment.
  ///
  /// An attachment created without an [id] gets a new random one, and one
  /// without a [title] takes the name of its [file]. The size and media type of
  /// the [file] are added to [custom] as `file_size` and `mime_type`.
  Attachment({
    String? id,
    String? type,
    this.titleLink,
    String? title,
    this.thumbUrl,
    this.text,
    this.pretext,
    this.ogScrapeUrl,
    this.imageUrl,
    this.footerIcon,
    this.footer,
    this.fields,
    this.fallback,
    this.color,
    this.authorName,
    this.authorLink,
    this.authorIcon,
    this.assetUrl,
    this.actions = const [],
    this.originalWidth,
    this.originalHeight,
    this.voiceTranscript,
    Map<String, Object?> custom = const {},
    this.file,
    this.uploadState = const UploadState.preparing(),
    this.giphy,
  }) : id = id ?? const Uuid().v4(),
       _type = switch (type) {
         String() => AttachmentType(type),
         _ => null,
       },
       title = title ?? file?.name,
       localUri = file?.path != null ? Uri.parse(file!.path!) : null,
       // For backwards compatibility, set 'file_size', 'mime_type' in [custom].
       custom = {
         ...custom,
         if (file?.size != null) 'file_size': file?.size,
         if (file?.mediaType != null) 'mime_type': file?.mediaType?.mimeType,
       };

  factory Attachment.fromOGAttachment(OGAttachmentResponse ogAttachment) => Attachment(
    type: ogAttachment.type,
    title: ogAttachment.title,
    titleLink: ogAttachment.titleLink,
    text: ogAttachment.text,
    imageUrl: ogAttachment.imageUrl,
    thumbUrl: ogAttachment.thumbUrl,
    authorName: ogAttachment.authorName,
    authorLink: ogAttachment.authorLink,
    assetUrl: ogAttachment.assetUrl,
    ogScrapeUrl: ogAttachment.ogScrapeUrl,
    uploadState: const UploadState.success(),
  );

  /// The kind of attachment.
  ///
  /// An attachment scraped from a link in the message text is
  /// [AttachmentType.urlPreview], whatever the link points to. [rawType] holds
  /// the type it was created or received with.
  AttachmentType? get type {
    // If the attachment was scraped from a link, we consider it as a
    // urlPreview, whatever the link points to.
    if (ogScrapeUrl != null) return AttachmentType.urlPreview;

    return _type;
  }

  final AttachmentType? _type;

  /// The type this attachment was created or received with.
  String? get rawType => _type;

  ///The link to which the attachment message points to.
  final String? titleLink;

  /// The attachment title
  final String? title;

  /// The URL to the attached file thumbnail. You can use this to represent the
  /// attached link.
  final String? thumbUrl;

  /// The attachment text. It will be displayed in the channel next to the
  /// original message.
  final String? text;

  /// Optional text that appears above the attachment block
  final String? pretext;

  /// The original URL that was used to scrape this attachment.
  final String? ogScrapeUrl;

  /// The URL to the attached image. This is present for URL pointing to an
  /// image article (eg. Unsplash)
  final String? imageUrl;
  final String? footerIcon;
  final String? footer;
  final dynamic fields;
  final String? fallback;
  final String? color;

  /// The name of the author.
  final String? authorName;
  final String? authorLink;
  final String? authorIcon;

  /// The URL to the audio, video or image related to the URL.
  final String? assetUrl;

  /// Actions from a command
  final List<Action>? actions;

  /// The original width of the attached image.
  final int? originalWidth;

  /// The original height of the attached image.
  final int? originalHeight;

  /// The transcript of this voice recording.
  ///
  /// Null until a transcript arrives. On a message loaded in a channel's
  /// state, `Channel.transcribeMessage` sets a pending one right away.
  final AttachmentTranscript? voiceTranscript;

  final Uri? localUri;

  /// The file present inside this attachment.
  final AttachmentFile? file;

  /// The current upload state of the attachment
  final UploadState uploadState;

  /// This attachment's custom data.
  final Map<String, Object?> custom;

  /// The attachment ID.
  ///
  /// This is created locally for uniquely identifying a attachment.
  final String id;

  /// Shortcut for file size.
  ///
  /// {@macro fileSize}
  int? get fileSize => custom['file_size'] as int?;

  /// Shortcut for file mimeType.
  ///
  /// {@macro mimeType}
  String? get mimeType => custom['mime_type'] as String?;

  /// The renditions of this Giphy attachment, or null for an attachment that
  /// is not one.
  final GiphyImages? giphy;

  Attachment copyWith({
    String? id,
    String? type,
    String? titleLink,
    String? title,
    String? thumbUrl,
    String? text,
    String? pretext,
    String? ogScrapeUrl,
    String? imageUrl,
    String? footerIcon,
    String? footer,
    dynamic fields,
    String? fallback,
    String? color,
    String? authorName,
    String? authorLink,
    String? authorIcon,
    String? assetUrl,
    List<Action>? actions,
    int? originalWidth,
    int? originalHeight,
    AttachmentTranscript? voiceTranscript,
    AttachmentFile? file,
    UploadState? uploadState,
    Map<String, Object?>? custom,
    GiphyImages? giphy,
  }) => Attachment(
    id: id ?? this.id,
    type: type ?? rawType,
    titleLink: titleLink ?? this.titleLink,
    title: title ?? this.title,
    thumbUrl: thumbUrl ?? this.thumbUrl,
    text: text ?? this.text,
    pretext: pretext ?? this.pretext,
    ogScrapeUrl: ogScrapeUrl ?? this.ogScrapeUrl,
    imageUrl: imageUrl ?? this.imageUrl,
    footerIcon: footerIcon ?? this.footerIcon,
    footer: footer ?? this.footer,
    fields: fields ?? this.fields,
    fallback: fallback ?? this.fallback,
    color: color ?? this.color,
    authorName: authorName ?? this.authorName,
    authorLink: authorLink ?? this.authorLink,
    authorIcon: authorIcon ?? this.authorIcon,
    assetUrl: assetUrl ?? this.assetUrl,
    actions: actions ?? this.actions,
    originalWidth: originalWidth ?? this.originalWidth,
    originalHeight: originalHeight ?? this.originalHeight,
    voiceTranscript: voiceTranscript ?? this.voiceTranscript,
    file: file ?? this.file,
    uploadState: uploadState ?? this.uploadState,
    custom: custom ?? this.custom,
    giphy: giphy ?? this.giphy,
  );

  Attachment merge(Attachment? other) {
    if (other == null) return this;
    return copyWith(
      type: other.rawType,
      titleLink: other.titleLink,
      title: other.title,
      thumbUrl: other.thumbUrl,
      text: other.text,
      pretext: other.pretext,
      ogScrapeUrl: other.ogScrapeUrl,
      imageUrl: other.imageUrl,
      footerIcon: other.footerIcon,
      footer: other.footer,
      fields: other.fields,
      fallback: other.fallback,
      color: other.color,
      authorName: other.authorName,
      authorLink: other.authorLink,
      authorIcon: other.authorIcon,
      assetUrl: other.assetUrl,
      actions: other.actions,
      originalWidth: other.originalWidth,
      originalHeight: other.originalHeight,
      voiceTranscript: other.voiceTranscript,
      file: other.file,
      uploadState: other.uploadState,
      custom: other.custom,
      giphy: other.giphy,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Attachment && other.runtimeType == runtimeType && _equality.equals(_props, other._props);

  @override
  int get hashCode => _equality.hash(_props);

  // The values two Attachments are compared by.
  List<Object?> get _props => [
    id,
    rawType,
    titleLink,
    title,
    thumbUrl,
    text,
    pretext,
    ogScrapeUrl,
    imageUrl,
    footerIcon,
    footer,
    fields,
    fallback,
    color,
    authorName,
    authorLink,
    authorIcon,
    assetUrl,
    actions,
    originalWidth,
    originalHeight,
    voiceTranscript,
    file,
    uploadState,
    custom,
    giphy,
  ];
}

/// {@template attachmentType}
/// A type of attachment that determines how the attachment is displayed and
/// handled by the system.
///
/// It can be one of the built-in types (image, file, giphy, video,
/// audio, voiceRecording) or application custom types like urlPreview.
/// {@endtemplate}
extension type const AttachmentType(String _) implements String {
  /// Built-in types.
  static const image = AttachmentType('image');
  static const file = AttachmentType('file');
  static const giphy = AttachmentType('giphy');
  static const video = AttachmentType('video');
  static const audio = AttachmentType('audio');
  static const voiceRecording = AttachmentType('voiceRecording');

  /// Application custom types.
  static const urlPreview = AttachmentType('url_preview');

  /// Create a new instance from a json string.
  static AttachmentType? fromJson(String? type) {
    if (type == null) return null;
    return AttachmentType(type);
  }

  /// Serialize to json string.
  static String? toJson(String? type) => type;
}

extension AttachmentTypeHelper on Attachment {
  /// True if the attachment is an image.
  bool get isImage => type == AttachmentType.image;

  /// True if the attachment is a file.
  bool get isFile => type == AttachmentType.file;

  /// True if the attachment is a gif created using Giphy.
  bool get isGiphy => type == AttachmentType.giphy;

  /// True if the attachment is a video.
  bool get isVideo => type == AttachmentType.video;

  /// True if the attachment is an audio file.
  bool get isAudio => type == AttachmentType.audio;

  /// True if the attachment is a voice recording.
  bool get isVoiceRecording => type == AttachmentType.voiceRecording;

  /// True if the attachment is a URL preview.
  bool get isUrlPreview => type == AttachmentType.urlPreview;
}

const _equality = DeepCollectionEquality();

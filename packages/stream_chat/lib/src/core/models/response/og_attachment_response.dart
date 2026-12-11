import 'package:freezed_annotation/freezed_annotation.dart';

part 'og_attachment_response.freezed.dart';

/// The OpenGraph metadata scraped from a URL.
@freezed
class OGAttachmentResponse with _$OGAttachmentResponse {
  /// Creates a new [OGAttachmentResponse].
  const OGAttachmentResponse({
    required this.duration,
    required this.ogScrapeUrl,
    this.assetUrl,
    this.authorLink,
    this.authorName,
    this.imageUrl,
    this.text,
    this.thumbUrl,
    this.title,
    this.titleLink,
    this.type,
  });

  /// How long the request took to handle, such as `4.21ms`.
  final String duration;

  /// The URL of the page that was scraped.
  final String ogScrapeUrl;

  /// The URL of the audio, video or image the page links to.
  final String? assetUrl;

  /// The URL of the page's author.
  final String? authorLink;

  /// The name of the page's author, such as the site it was published on.
  final String? authorName;

  /// The URL of the image the page is previewed with.
  final String? imageUrl;

  /// The description of the page.
  final String? text;

  /// The URL of a thumbnail of the page's image.
  final String? thumbUrl;

  /// The title of the page.
  final String? title;

  /// The URL the title links to.
  final String? titleLink;

  /// The kind of media the page carries, such as `image`, `video` or `audio`.
  final String? type;
}

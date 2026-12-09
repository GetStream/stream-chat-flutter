/// @docImport 'attachment_giphy_info.dart';
library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'giphy_image_data.freezed.dart';

/// One rendition of a Giphy image, such as its original or a smaller version.
///
/// Every value is text, as Giphy gives it, and any of them can be empty;
/// [GiphyInfoX.giphyInfo] reads the dimensions as numbers.
@freezed
class GiphyImageData with _$GiphyImageData {
  /// Creates a Giphy image rendition.
  const GiphyImageData({
    required this.url,
    required this.width,
    required this.height,
    required this.size,
    required this.frames,
  });

  /// The address of this rendition.
  @override
  final String url;

  /// The width of this rendition, in pixels.
  @override
  final String width;

  /// The height of this rendition, in pixels.
  @override
  final String height;

  /// The size of this rendition's file, in bytes.
  @override
  final String size;

  /// The number of frames in this rendition.
  @override
  final String frames;
}

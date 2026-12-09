import 'package:freezed_annotation/freezed_annotation.dart';

import 'giphy_image_data.dart';

part 'giphy_images.freezed.dart';

/// The renditions of a Giphy image an attachment carries.
///
/// The fixed-height renditions keep a fixed height and scale the width to the
/// image's aspect ratio; the fixed-width ones do the opposite. The still
/// renditions are a single frame, and the downsampled ones play fewer frames
/// in a smaller file.
@freezed
class GiphyImages with _$GiphyImages {
  /// Creates the renditions of a Giphy image.
  const GiphyImages({
    required this.original,
    required this.fixedHeight,
    required this.fixedHeightStill,
    required this.fixedHeightDownsampled,
    required this.fixedWidth,
    required this.fixedWidthStill,
    required this.fixedWidthDownsampled,
  });

  /// The image at its original size, the largest of the renditions.
  @override
  final GiphyImageData original;

  /// The image at a fixed height.
  @override
  final GiphyImageData fixedHeight;

  /// The first frame of [fixedHeight].
  @override
  final GiphyImageData fixedHeightStill;

  /// [fixedHeight] at a lower frame rate.
  @override
  final GiphyImageData fixedHeightDownsampled;

  /// The image at a fixed width.
  @override
  final GiphyImageData fixedWidth;

  /// The first frame of [fixedWidth].
  @override
  final GiphyImageData fixedWidthStill;

  /// [fixedWidth] at a lower frame rate.
  @override
  final GiphyImageData fixedWidthDownsampled;
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'giphy_image_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GiphyImageData {
  String get url;
  String get width;
  String get height;
  String get size;
  String get frames;

  /// Create a copy of GiphyImageData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GiphyImageDataCopyWith<GiphyImageData> get copyWith => _$GiphyImageDataCopyWithImpl<GiphyImageData>(
    this as GiphyImageData,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GiphyImageData &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.frames, frames) || other.frames == frames));
  }

  @override
  int get hashCode => Object.hash(runtimeType, url, width, height, size, frames);

  @override
  String toString() {
    return 'GiphyImageData(url: $url, width: $width, height: $height, size: $size, frames: $frames)';
  }
}

/// @nodoc
abstract mixin class $GiphyImageDataCopyWith<$Res> {
  factory $GiphyImageDataCopyWith(
    GiphyImageData value,
    $Res Function(GiphyImageData) _then,
  ) = _$GiphyImageDataCopyWithImpl;
  @useResult
  $Res call({
    String url,
    String width,
    String height,
    String size,
    String frames,
  });
}

/// @nodoc
class _$GiphyImageDataCopyWithImpl<$Res> implements $GiphyImageDataCopyWith<$Res> {
  _$GiphyImageDataCopyWithImpl(this._self, this._then);

  final GiphyImageData _self;
  final $Res Function(GiphyImageData) _then;

  /// Create a copy of GiphyImageData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = null,
    Object? width = null,
    Object? height = null,
    Object? size = null,
    Object? frames = null,
  }) {
    return _then(
      GiphyImageData(
        url: null == url
            ? _self.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        width: null == width
            ? _self.width
            : width // ignore: cast_nullable_to_non_nullable
                  as String,
        height: null == height
            ? _self.height
            : height // ignore: cast_nullable_to_non_nullable
                  as String,
        size: null == size
            ? _self.size
            : size // ignore: cast_nullable_to_non_nullable
                  as String,
        frames: null == frames
            ? _self.frames
            : frames // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

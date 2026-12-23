// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'giphy_image_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GiphyImageData {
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
    final _this = this as GiphyImageData;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GiphyImageData &&
            (identical(other.url, _this.url) || other.url == _this.url) &&
            (identical(other.width, _this.width) || other.width == _this.width) &&
            (identical(other.height, _this.height) || other.height == _this.height) &&
            (identical(other.size, _this.size) || other.size == _this.size) &&
            (identical(other.frames, _this.frames) || other.frames == _this.frames));
  }

  @override
  int get hashCode {
    final _this = this as GiphyImageData;
    return Object.hash(
      runtimeType,
      _this.url,
      _this.width,
      _this.height,
      _this.size,
      _this.frames,
    );
  }

  @override
  String toString() {
    final _this = this as GiphyImageData;
    return 'GiphyImageData(url: ${_this.url}, width: ${_this.width}, height: ${_this.height}, size: ${_this.size}, frames: ${_this.frames})';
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

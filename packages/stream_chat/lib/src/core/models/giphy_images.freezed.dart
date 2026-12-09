// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'giphy_images.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GiphyImages {
  GiphyImageData get original;
  GiphyImageData get fixedHeight;
  GiphyImageData get fixedHeightStill;
  GiphyImageData get fixedHeightDownsampled;
  GiphyImageData get fixedWidth;
  GiphyImageData get fixedWidthStill;
  GiphyImageData get fixedWidthDownsampled;

  /// Create a copy of GiphyImages
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GiphyImagesCopyWith<GiphyImages> get copyWith =>
      _$GiphyImagesCopyWithImpl<GiphyImages>(this as GiphyImages, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GiphyImages &&
            (identical(other.original, original) || other.original == original) &&
            (identical(other.fixedHeight, fixedHeight) || other.fixedHeight == fixedHeight) &&
            (identical(other.fixedHeightStill, fixedHeightStill) || other.fixedHeightStill == fixedHeightStill) &&
            (identical(other.fixedHeightDownsampled, fixedHeightDownsampled) ||
                other.fixedHeightDownsampled == fixedHeightDownsampled) &&
            (identical(other.fixedWidth, fixedWidth) || other.fixedWidth == fixedWidth) &&
            (identical(other.fixedWidthStill, fixedWidthStill) || other.fixedWidthStill == fixedWidthStill) &&
            (identical(other.fixedWidthDownsampled, fixedWidthDownsampled) ||
                other.fixedWidthDownsampled == fixedWidthDownsampled));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    original,
    fixedHeight,
    fixedHeightStill,
    fixedHeightDownsampled,
    fixedWidth,
    fixedWidthStill,
    fixedWidthDownsampled,
  );

  @override
  String toString() {
    return 'GiphyImages(original: $original, fixedHeight: $fixedHeight, fixedHeightStill: $fixedHeightStill, fixedHeightDownsampled: $fixedHeightDownsampled, fixedWidth: $fixedWidth, fixedWidthStill: $fixedWidthStill, fixedWidthDownsampled: $fixedWidthDownsampled)';
  }
}

/// @nodoc
abstract mixin class $GiphyImagesCopyWith<$Res> {
  factory $GiphyImagesCopyWith(
    GiphyImages value,
    $Res Function(GiphyImages) _then,
  ) = _$GiphyImagesCopyWithImpl;
  @useResult
  $Res call({
    GiphyImageData original,
    GiphyImageData fixedHeight,
    GiphyImageData fixedHeightStill,
    GiphyImageData fixedHeightDownsampled,
    GiphyImageData fixedWidth,
    GiphyImageData fixedWidthStill,
    GiphyImageData fixedWidthDownsampled,
  });
}

/// @nodoc
class _$GiphyImagesCopyWithImpl<$Res> implements $GiphyImagesCopyWith<$Res> {
  _$GiphyImagesCopyWithImpl(this._self, this._then);

  final GiphyImages _self;
  final $Res Function(GiphyImages) _then;

  /// Create a copy of GiphyImages
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? original = null,
    Object? fixedHeight = null,
    Object? fixedHeightStill = null,
    Object? fixedHeightDownsampled = null,
    Object? fixedWidth = null,
    Object? fixedWidthStill = null,
    Object? fixedWidthDownsampled = null,
  }) {
    return _then(
      GiphyImages(
        original: null == original
            ? _self.original
            : original // ignore: cast_nullable_to_non_nullable
                  as GiphyImageData,
        fixedHeight: null == fixedHeight
            ? _self.fixedHeight
            : fixedHeight // ignore: cast_nullable_to_non_nullable
                  as GiphyImageData,
        fixedHeightStill: null == fixedHeightStill
            ? _self.fixedHeightStill
            : fixedHeightStill // ignore: cast_nullable_to_non_nullable
                  as GiphyImageData,
        fixedHeightDownsampled: null == fixedHeightDownsampled
            ? _self.fixedHeightDownsampled
            : fixedHeightDownsampled // ignore: cast_nullable_to_non_nullable
                  as GiphyImageData,
        fixedWidth: null == fixedWidth
            ? _self.fixedWidth
            : fixedWidth // ignore: cast_nullable_to_non_nullable
                  as GiphyImageData,
        fixedWidthStill: null == fixedWidthStill
            ? _self.fixedWidthStill
            : fixedWidthStill // ignore: cast_nullable_to_non_nullable
                  as GiphyImageData,
        fixedWidthDownsampled: null == fixedWidthDownsampled
            ? _self.fixedWidthDownsampled
            : fixedWidthDownsampled // ignore: cast_nullable_to_non_nullable
                  as GiphyImageData,
      ),
    );
  }
}

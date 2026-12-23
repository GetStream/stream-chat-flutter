// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'giphy_images.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GiphyImages {
  /// Create a copy of GiphyImages
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GiphyImagesCopyWith<GiphyImages> get copyWith =>
      _$GiphyImagesCopyWithImpl<GiphyImages>(this as GiphyImages, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as GiphyImages;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GiphyImages &&
            (identical(other.original, _this.original) || other.original == _this.original) &&
            (identical(other.fixedHeight, _this.fixedHeight) || other.fixedHeight == _this.fixedHeight) &&
            (identical(other.fixedHeightStill, _this.fixedHeightStill) ||
                other.fixedHeightStill == _this.fixedHeightStill) &&
            (identical(
                  other.fixedHeightDownsampled,
                  _this.fixedHeightDownsampled,
                ) ||
                other.fixedHeightDownsampled == _this.fixedHeightDownsampled) &&
            (identical(other.fixedWidth, _this.fixedWidth) || other.fixedWidth == _this.fixedWidth) &&
            (identical(other.fixedWidthStill, _this.fixedWidthStill) ||
                other.fixedWidthStill == _this.fixedWidthStill) &&
            (identical(
                  other.fixedWidthDownsampled,
                  _this.fixedWidthDownsampled,
                ) ||
                other.fixedWidthDownsampled == _this.fixedWidthDownsampled));
  }

  @override
  int get hashCode {
    final _this = this as GiphyImages;
    return Object.hash(
      runtimeType,
      _this.original,
      _this.fixedHeight,
      _this.fixedHeightStill,
      _this.fixedHeightDownsampled,
      _this.fixedWidth,
      _this.fixedWidthStill,
      _this.fixedWidthDownsampled,
    );
  }

  @override
  String toString() {
    final _this = this as GiphyImages;
    return 'GiphyImages(original: ${_this.original}, fixedHeight: ${_this.fixedHeight}, fixedHeightStill: ${_this.fixedHeightStill}, fixedHeightDownsampled: ${_this.fixedHeightDownsampled}, fixedWidth: ${_this.fixedWidth}, fixedWidthStill: ${_this.fixedWidthStill}, fixedWidthDownsampled: ${_this.fixedWidthDownsampled})';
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

  $GiphyImageDataCopyWith<$Res> get original;
  $GiphyImageDataCopyWith<$Res> get fixedHeight;
  $GiphyImageDataCopyWith<$Res> get fixedHeightStill;
  $GiphyImageDataCopyWith<$Res> get fixedHeightDownsampled;
  $GiphyImageDataCopyWith<$Res> get fixedWidth;
  $GiphyImageDataCopyWith<$Res> get fixedWidthStill;
  $GiphyImageDataCopyWith<$Res> get fixedWidthDownsampled;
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

  /// Create a copy of GiphyImages
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GiphyImageDataCopyWith<$Res> get original {
    return $GiphyImageDataCopyWith<$Res>(_self.original, (value) {
      return _then(_self.copyWith(original: value));
    });
  }

  /// Create a copy of GiphyImages
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GiphyImageDataCopyWith<$Res> get fixedHeight {
    return $GiphyImageDataCopyWith<$Res>(_self.fixedHeight, (value) {
      return _then(_self.copyWith(fixedHeight: value));
    });
  }

  /// Create a copy of GiphyImages
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GiphyImageDataCopyWith<$Res> get fixedHeightStill {
    return $GiphyImageDataCopyWith<$Res>(_self.fixedHeightStill, (value) {
      return _then(_self.copyWith(fixedHeightStill: value));
    });
  }

  /// Create a copy of GiphyImages
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GiphyImageDataCopyWith<$Res> get fixedHeightDownsampled {
    return $GiphyImageDataCopyWith<$Res>(_self.fixedHeightDownsampled, (value) {
      return _then(_self.copyWith(fixedHeightDownsampled: value));
    });
  }

  /// Create a copy of GiphyImages
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GiphyImageDataCopyWith<$Res> get fixedWidth {
    return $GiphyImageDataCopyWith<$Res>(_self.fixedWidth, (value) {
      return _then(_self.copyWith(fixedWidth: value));
    });
  }

  /// Create a copy of GiphyImages
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GiphyImageDataCopyWith<$Res> get fixedWidthStill {
    return $GiphyImageDataCopyWith<$Res>(_self.fixedWidthStill, (value) {
      return _then(_self.copyWith(fixedWidthStill: value));
    });
  }

  /// Create a copy of GiphyImages
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GiphyImageDataCopyWith<$Res> get fixedWidthDownsampled {
    return $GiphyImageDataCopyWith<$Res>(_self.fixedWidthDownsampled, (value) {
      return _then(_self.copyWith(fixedWidthDownsampled: value));
    });
  }
}

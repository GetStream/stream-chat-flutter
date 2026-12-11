// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_size.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImageSize {
  String? get crop;
  int? get height;
  String? get resize;
  int? get width;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ImageSize &&
            (identical(other.crop, crop) || other.crop == crop) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.resize, resize) || other.resize == resize) &&
            (identical(other.width, width) || other.width == width));
  }

  @override
  int get hashCode => Object.hash(runtimeType, crop, height, resize, width);

  @override
  String toString() {
    return 'ImageSize(crop: $crop, height: $height, resize: $resize, width: $width)';
  }
}

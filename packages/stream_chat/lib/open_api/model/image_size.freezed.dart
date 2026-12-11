// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_size.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImageSize {
  @override
  bool operator ==(Object other) {
    final _this = this as ImageSize;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ImageSize &&
            (identical(other.crop, _this.crop) || other.crop == _this.crop) &&
            (identical(other.height, _this.height) || other.height == _this.height) &&
            (identical(other.resize, _this.resize) || other.resize == _this.resize) &&
            (identical(other.width, _this.width) || other.width == _this.width));
  }

  @override
  int get hashCode {
    final _this = this as ImageSize;
    return Object.hash(
      runtimeType,
      _this.crop,
      _this.height,
      _this.resize,
      _this.width,
    );
  }

  @override
  String toString() {
    final _this = this as ImageSize;
    return 'ImageSize(crop: ${_this.crop}, height: ${_this.height}, resize: ${_this.resize}, width: ${_this.width})';
  }
}

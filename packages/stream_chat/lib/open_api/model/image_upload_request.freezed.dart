// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_upload_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImageUploadRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as ImageUploadRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ImageUploadRequest &&
            (identical(other.file, _this.file) || other.file == _this.file) &&
            const DeepCollectionEquality().equals(
              other.uploadSizes,
              _this.uploadSizes,
            ) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ImageUploadRequest;
    return Object.hash(
      runtimeType,
      _this.file,
      const DeepCollectionEquality().hash(_this.uploadSizes),
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ImageUploadRequest;
    return 'ImageUploadRequest(file: ${_this.file}, uploadSizes: ${_this.uploadSizes}, user: ${_this.user})';
  }
}

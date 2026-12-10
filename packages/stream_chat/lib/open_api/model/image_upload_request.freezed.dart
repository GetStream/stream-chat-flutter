// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_upload_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImageUploadRequest {
  String? get file;
  List<ImageSize>? get uploadSizes;
  OnlyUserID? get user;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ImageUploadRequest &&
            (identical(other.file, file) || other.file == file) &&
            const DeepCollectionEquality().equals(
              other.uploadSizes,
              uploadSizes,
            ) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    file,
    const DeepCollectionEquality().hash(uploadSizes),
    user,
  );

  @override
  String toString() {
    return 'ImageUploadRequest(file: $file, uploadSizes: $uploadSizes, user: $user)';
  }
}

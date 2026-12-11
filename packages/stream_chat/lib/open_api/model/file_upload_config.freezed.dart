// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'file_upload_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FileUploadConfig {
  List<String> get allowedFileExtensions;
  List<String> get allowedMimeTypes;
  List<String> get blockedFileExtensions;
  List<String> get blockedMimeTypes;
  int get sizeLimit;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FileUploadConfig &&
            const DeepCollectionEquality().equals(
              other.allowedFileExtensions,
              allowedFileExtensions,
            ) &&
            const DeepCollectionEquality().equals(
              other.allowedMimeTypes,
              allowedMimeTypes,
            ) &&
            const DeepCollectionEquality().equals(
              other.blockedFileExtensions,
              blockedFileExtensions,
            ) &&
            const DeepCollectionEquality().equals(
              other.blockedMimeTypes,
              blockedMimeTypes,
            ) &&
            (identical(other.sizeLimit, sizeLimit) || other.sizeLimit == sizeLimit));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(allowedFileExtensions),
    const DeepCollectionEquality().hash(allowedMimeTypes),
    const DeepCollectionEquality().hash(blockedFileExtensions),
    const DeepCollectionEquality().hash(blockedMimeTypes),
    sizeLimit,
  );

  @override
  String toString() {
    return 'FileUploadConfig(allowedFileExtensions: $allowedFileExtensions, allowedMimeTypes: $allowedMimeTypes, blockedFileExtensions: $blockedFileExtensions, blockedMimeTypes: $blockedMimeTypes, sizeLimit: $sizeLimit)';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'file_upload_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FileUploadConfig {
  @override
  bool operator ==(Object other) {
    final _this = this as FileUploadConfig;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FileUploadConfig &&
            const DeepCollectionEquality().equals(
              other.allowedFileExtensions,
              _this.allowedFileExtensions,
            ) &&
            const DeepCollectionEquality().equals(
              other.allowedMimeTypes,
              _this.allowedMimeTypes,
            ) &&
            const DeepCollectionEquality().equals(
              other.blockedFileExtensions,
              _this.blockedFileExtensions,
            ) &&
            const DeepCollectionEquality().equals(
              other.blockedMimeTypes,
              _this.blockedMimeTypes,
            ) &&
            (identical(other.sizeLimit, _this.sizeLimit) || other.sizeLimit == _this.sizeLimit));
  }

  @override
  int get hashCode {
    final _this = this as FileUploadConfig;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.allowedFileExtensions),
      const DeepCollectionEquality().hash(_this.allowedMimeTypes),
      const DeepCollectionEquality().hash(_this.blockedFileExtensions),
      const DeepCollectionEquality().hash(_this.blockedMimeTypes),
      _this.sizeLimit,
    );
  }

  @override
  String toString() {
    final _this = this as FileUploadConfig;
    return 'FileUploadConfig(allowedFileExtensions: ${_this.allowedFileExtensions}, allowedMimeTypes: ${_this.allowedMimeTypes}, blockedFileExtensions: ${_this.blockedFileExtensions}, blockedMimeTypes: ${_this.blockedMimeTypes}, sizeLimit: ${_this.sizeLimit})';
  }
}

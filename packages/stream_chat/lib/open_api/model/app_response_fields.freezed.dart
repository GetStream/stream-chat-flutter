// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_response_fields.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppResponseFields {
  bool get asyncUrlEnrichEnabled;
  bool get autoTranslationEnabled;
  AppDefaults get defaults;
  FileUploadConfig get fileUploadConfig;
  int get id;
  FileUploadConfig get imageUploadConfig;
  String get name;
  String get placement;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppResponseFields &&
            (identical(other.asyncUrlEnrichEnabled, asyncUrlEnrichEnabled) ||
                other.asyncUrlEnrichEnabled == asyncUrlEnrichEnabled) &&
            (identical(other.autoTranslationEnabled, autoTranslationEnabled) ||
                other.autoTranslationEnabled == autoTranslationEnabled) &&
            (identical(other.defaults, defaults) || other.defaults == defaults) &&
            (identical(other.fileUploadConfig, fileUploadConfig) || other.fileUploadConfig == fileUploadConfig) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.imageUploadConfig, imageUploadConfig) || other.imageUploadConfig == imageUploadConfig) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.placement, placement) || other.placement == placement));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    asyncUrlEnrichEnabled,
    autoTranslationEnabled,
    defaults,
    fileUploadConfig,
    id,
    imageUploadConfig,
    name,
    placement,
  );

  @override
  String toString() {
    return 'AppResponseFields(asyncUrlEnrichEnabled: $asyncUrlEnrichEnabled, autoTranslationEnabled: $autoTranslationEnabled, defaults: $defaults, fileUploadConfig: $fileUploadConfig, id: $id, imageUploadConfig: $imageUploadConfig, name: $name, placement: $placement)';
  }
}

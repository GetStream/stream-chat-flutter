// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_event_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppEventResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as AppEventResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppEventResponse &&
            (identical(
                  other.asyncUrlEnrichEnabled,
                  _this.asyncUrlEnrichEnabled,
                ) ||
                other.asyncUrlEnrichEnabled == _this.asyncUrlEnrichEnabled) &&
            (identical(
                  other.autoTranslationEnabled,
                  _this.autoTranslationEnabled,
                ) ||
                other.autoTranslationEnabled == _this.autoTranslationEnabled) &&
            (identical(other.fileUploadConfig, _this.fileUploadConfig) ||
                other.fileUploadConfig == _this.fileUploadConfig) &&
            (identical(other.imageUploadConfig, _this.imageUploadConfig) ||
                other.imageUploadConfig == _this.imageUploadConfig) &&
            (identical(other.name, _this.name) || other.name == _this.name));
  }

  @override
  int get hashCode {
    final _this = this as AppEventResponse;
    return Object.hash(
      runtimeType,
      _this.asyncUrlEnrichEnabled,
      _this.autoTranslationEnabled,
      _this.fileUploadConfig,
      _this.imageUploadConfig,
      _this.name,
    );
  }

  @override
  String toString() {
    final _this = this as AppEventResponse;
    return 'AppEventResponse(asyncUrlEnrichEnabled: ${_this.asyncUrlEnrichEnabled}, autoTranslationEnabled: ${_this.autoTranslationEnabled}, fileUploadConfig: ${_this.fileUploadConfig}, imageUploadConfig: ${_this.imageUploadConfig}, name: ${_this.name})';
  }
}

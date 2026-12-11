// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_video_config_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AIVideoConfigResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as AIVideoConfigResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AIVideoConfigResponse &&
            (identical(other.async, _this.async) || other.async == _this.async) &&
            (identical(other.audioConfig, _this.audioConfig) || other.audioConfig == _this.audioConfig) &&
            (identical(other.enabled, _this.enabled) || other.enabled == _this.enabled) &&
            (identical(other.keyframeConfig, _this.keyframeConfig) || other.keyframeConfig == _this.keyframeConfig) &&
            const DeepCollectionEquality().equals(
              other.ocrRules,
              _this.ocrRules,
            ) &&
            const DeepCollectionEquality().equals(
              other.ocrSeverityRules,
              _this.ocrSeverityRules,
            ) &&
            const DeepCollectionEquality().equals(other.rules, _this.rules));
  }

  @override
  int get hashCode {
    final _this = this as AIVideoConfigResponse;
    return Object.hash(
      runtimeType,
      _this.async,
      _this.audioConfig,
      _this.enabled,
      _this.keyframeConfig,
      const DeepCollectionEquality().hash(_this.ocrRules),
      const DeepCollectionEquality().hash(_this.ocrSeverityRules),
      const DeepCollectionEquality().hash(_this.rules),
    );
  }

  @override
  String toString() {
    final _this = this as AIVideoConfigResponse;
    return 'AIVideoConfigResponse(async: ${_this.async}, audioConfig: ${_this.audioConfig}, enabled: ${_this.enabled}, keyframeConfig: ${_this.keyframeConfig}, ocrRules: ${_this.ocrRules}, ocrSeverityRules: ${_this.ocrSeverityRules}, rules: ${_this.rules})';
  }
}

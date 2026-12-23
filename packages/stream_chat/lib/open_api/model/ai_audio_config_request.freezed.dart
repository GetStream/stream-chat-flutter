// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_audio_config_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AIAudioConfigRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as AIAudioConfigRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AIAudioConfigRequest &&
            (identical(other.aiTextConfig, _this.aiTextConfig) || other.aiTextConfig == _this.aiTextConfig) &&
            (identical(other.llmConfig, _this.llmConfig) || other.llmConfig == _this.llmConfig) &&
            (identical(other.profile, _this.profile) || other.profile == _this.profile) &&
            const DeepCollectionEquality().equals(other.rules, _this.rules));
  }

  @override
  int get hashCode {
    final _this = this as AIAudioConfigRequest;
    return Object.hash(
      runtimeType,
      _this.aiTextConfig,
      _this.llmConfig,
      _this.profile,
      const DeepCollectionEquality().hash(_this.rules),
    );
  }

  @override
  String toString() {
    final _this = this as AIAudioConfigRequest;
    return 'AIAudioConfigRequest(aiTextConfig: ${_this.aiTextConfig}, llmConfig: ${_this.llmConfig}, profile: ${_this.profile}, rules: ${_this.rules})';
  }
}

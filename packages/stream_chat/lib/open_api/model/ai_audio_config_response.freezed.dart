// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_audio_config_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AIAudioConfigResponse {
  AITextConfig? get aiTextConfig;
  bool get enabled;
  LLMConfig? get llmConfig;
  String get profile;
  List<BodyguardRule> get rules;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AIAudioConfigResponse &&
            (identical(other.aiTextConfig, aiTextConfig) || other.aiTextConfig == aiTextConfig) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.llmConfig, llmConfig) || other.llmConfig == llmConfig) &&
            (identical(other.profile, profile) || other.profile == profile) &&
            const DeepCollectionEquality().equals(other.rules, rules));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    aiTextConfig,
    enabled,
    llmConfig,
    profile,
    const DeepCollectionEquality().hash(rules),
  );

  @override
  String toString() {
    return 'AIAudioConfigResponse(aiTextConfig: $aiTextConfig, enabled: $enabled, llmConfig: $llmConfig, profile: $profile, rules: $rules)';
  }
}

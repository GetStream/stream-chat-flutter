// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'save_config_version_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SaveConfigVersionRequest {
  AIAudioConfigRequest? get aiAudioConfig;
  AIImageConfig? get aiImageConfig;
  AITextConfig? get aiTextConfig;
  AIVideoConfigRequest? get aiVideoConfig;
  bool? get async;
  AutomodPlatformCircumventionConfig? get automodPlatformCircumventionConfig;
  AutomodSemanticFiltersConfig? get automodSemanticFiltersConfig;
  AutomodToxicityConfig? get automodToxicityConfig;
  AIImageConfig? get awsRekognitionConfig;
  int get baseVersion;
  BlockListConfig? get blockListConfig;
  AITextConfig? get bodyguardConfig;
  ModerationEngineConfigRequest? get engine;
  FloodConfig? get floodConfig;
  GoogleVisionConfig? get googleVisionConfig;
  IntentConfigRequest? get intentConfig;
  String get key;
  LLMConfig? get llmConfig;
  RuleBuilderConfig? get ruleBuilderConfig;
  String? get team;
  VelocityFilterConfig? get velocityFilterConfig;
  VideoCallRuleConfig? get videoCallRuleConfig;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SaveConfigVersionRequest &&
            (identical(other.aiAudioConfig, aiAudioConfig) || other.aiAudioConfig == aiAudioConfig) &&
            (identical(other.aiImageConfig, aiImageConfig) || other.aiImageConfig == aiImageConfig) &&
            (identical(other.aiTextConfig, aiTextConfig) || other.aiTextConfig == aiTextConfig) &&
            (identical(other.aiVideoConfig, aiVideoConfig) || other.aiVideoConfig == aiVideoConfig) &&
            (identical(other.async, async) || other.async == async) &&
            (identical(
                  other.automodPlatformCircumventionConfig,
                  automodPlatformCircumventionConfig,
                ) ||
                other.automodPlatformCircumventionConfig == automodPlatformCircumventionConfig) &&
            (identical(
                  other.automodSemanticFiltersConfig,
                  automodSemanticFiltersConfig,
                ) ||
                other.automodSemanticFiltersConfig == automodSemanticFiltersConfig) &&
            (identical(other.automodToxicityConfig, automodToxicityConfig) ||
                other.automodToxicityConfig == automodToxicityConfig) &&
            (identical(other.awsRekognitionConfig, awsRekognitionConfig) ||
                other.awsRekognitionConfig == awsRekognitionConfig) &&
            (identical(other.baseVersion, baseVersion) || other.baseVersion == baseVersion) &&
            (identical(other.blockListConfig, blockListConfig) || other.blockListConfig == blockListConfig) &&
            (identical(other.bodyguardConfig, bodyguardConfig) || other.bodyguardConfig == bodyguardConfig) &&
            (identical(other.engine, engine) || other.engine == engine) &&
            (identical(other.floodConfig, floodConfig) || other.floodConfig == floodConfig) &&
            (identical(other.googleVisionConfig, googleVisionConfig) ||
                other.googleVisionConfig == googleVisionConfig) &&
            (identical(other.intentConfig, intentConfig) || other.intentConfig == intentConfig) &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.llmConfig, llmConfig) || other.llmConfig == llmConfig) &&
            (identical(other.ruleBuilderConfig, ruleBuilderConfig) || other.ruleBuilderConfig == ruleBuilderConfig) &&
            (identical(other.team, team) || other.team == team) &&
            (identical(other.velocityFilterConfig, velocityFilterConfig) ||
                other.velocityFilterConfig == velocityFilterConfig) &&
            (identical(other.videoCallRuleConfig, videoCallRuleConfig) ||
                other.videoCallRuleConfig == videoCallRuleConfig));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    aiAudioConfig,
    aiImageConfig,
    aiTextConfig,
    aiVideoConfig,
    async,
    automodPlatformCircumventionConfig,
    automodSemanticFiltersConfig,
    automodToxicityConfig,
    awsRekognitionConfig,
    baseVersion,
    blockListConfig,
    bodyguardConfig,
    engine,
    floodConfig,
    googleVisionConfig,
    intentConfig,
    key,
    llmConfig,
    ruleBuilderConfig,
    team,
    velocityFilterConfig,
    videoCallRuleConfig,
  ]);

  @override
  String toString() {
    return 'SaveConfigVersionRequest(aiAudioConfig: $aiAudioConfig, aiImageConfig: $aiImageConfig, aiTextConfig: $aiTextConfig, aiVideoConfig: $aiVideoConfig, async: $async, automodPlatformCircumventionConfig: $automodPlatformCircumventionConfig, automodSemanticFiltersConfig: $automodSemanticFiltersConfig, automodToxicityConfig: $automodToxicityConfig, awsRekognitionConfig: $awsRekognitionConfig, baseVersion: $baseVersion, blockListConfig: $blockListConfig, bodyguardConfig: $bodyguardConfig, engine: $engine, floodConfig: $floodConfig, googleVisionConfig: $googleVisionConfig, intentConfig: $intentConfig, key: $key, llmConfig: $llmConfig, ruleBuilderConfig: $ruleBuilderConfig, team: $team, velocityFilterConfig: $velocityFilterConfig, videoCallRuleConfig: $videoCallRuleConfig)';
  }
}

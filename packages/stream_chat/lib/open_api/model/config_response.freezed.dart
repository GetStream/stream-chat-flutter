// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigResponse {
  AIAudioConfigResponse? get aiAudioConfig;
  AIImageConfig? get aiImageConfig;
  List<AIImageLabelDefinition>? get aiImageLabelDefinitions;
  Map<String, List<String>>? get aiImageSubclassifications;
  AITextConfig? get aiTextConfig;
  AIVideoConfigResponse? get aiVideoConfig;
  bool get async;
  AutomodPlatformCircumventionConfig? get automodPlatformCircumventionConfig;
  AutomodSemanticFiltersConfig? get automodSemanticFiltersConfig;
  AutomodToxicityConfig? get automodToxicityConfig;
  List<BodyguardProfileSummary>? get availableBodyguardProfiles;
  BlockListConfig? get blockListConfig;
  DateTime get createdAt;
  ModerationEngineConfigResponse? get engine;
  FloodConfig? get floodConfig;
  IntentConfigResponse? get intentConfig;
  String get key;
  LLMConfig? get llmConfig;
  int? get publishedVersion;
  List<String> get supportedVideoCallHarmTypes;
  String get team;
  DateTime get updatedAt;
  VelocityFilterConfig? get velocityFilterConfig;
  VideoCallRuleConfig? get videoCallRuleConfig;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConfigResponse &&
            (identical(other.aiAudioConfig, aiAudioConfig) || other.aiAudioConfig == aiAudioConfig) &&
            (identical(other.aiImageConfig, aiImageConfig) || other.aiImageConfig == aiImageConfig) &&
            const DeepCollectionEquality().equals(
              other.aiImageLabelDefinitions,
              aiImageLabelDefinitions,
            ) &&
            const DeepCollectionEquality().equals(
              other.aiImageSubclassifications,
              aiImageSubclassifications,
            ) &&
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
            const DeepCollectionEquality().equals(
              other.availableBodyguardProfiles,
              availableBodyguardProfiles,
            ) &&
            (identical(other.blockListConfig, blockListConfig) || other.blockListConfig == blockListConfig) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.engine, engine) || other.engine == engine) &&
            (identical(other.floodConfig, floodConfig) || other.floodConfig == floodConfig) &&
            (identical(other.intentConfig, intentConfig) || other.intentConfig == intentConfig) &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.llmConfig, llmConfig) || other.llmConfig == llmConfig) &&
            (identical(other.publishedVersion, publishedVersion) || other.publishedVersion == publishedVersion) &&
            const DeepCollectionEquality().equals(
              other.supportedVideoCallHarmTypes,
              supportedVideoCallHarmTypes,
            ) &&
            (identical(other.team, team) || other.team == team) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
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
    const DeepCollectionEquality().hash(aiImageLabelDefinitions),
    const DeepCollectionEquality().hash(aiImageSubclassifications),
    aiTextConfig,
    aiVideoConfig,
    async,
    automodPlatformCircumventionConfig,
    automodSemanticFiltersConfig,
    automodToxicityConfig,
    const DeepCollectionEquality().hash(availableBodyguardProfiles),
    blockListConfig,
    createdAt,
    engine,
    floodConfig,
    intentConfig,
    key,
    llmConfig,
    publishedVersion,
    const DeepCollectionEquality().hash(supportedVideoCallHarmTypes),
    team,
    updatedAt,
    velocityFilterConfig,
    videoCallRuleConfig,
  ]);

  @override
  String toString() {
    return 'ConfigResponse(aiAudioConfig: $aiAudioConfig, aiImageConfig: $aiImageConfig, aiImageLabelDefinitions: $aiImageLabelDefinitions, aiImageSubclassifications: $aiImageSubclassifications, aiTextConfig: $aiTextConfig, aiVideoConfig: $aiVideoConfig, async: $async, automodPlatformCircumventionConfig: $automodPlatformCircumventionConfig, automodSemanticFiltersConfig: $automodSemanticFiltersConfig, automodToxicityConfig: $automodToxicityConfig, availableBodyguardProfiles: $availableBodyguardProfiles, blockListConfig: $blockListConfig, createdAt: $createdAt, engine: $engine, floodConfig: $floodConfig, intentConfig: $intentConfig, key: $key, llmConfig: $llmConfig, publishedVersion: $publishedVersion, supportedVideoCallHarmTypes: $supportedVideoCallHarmTypes, team: $team, updatedAt: $updatedAt, velocityFilterConfig: $velocityFilterConfig, videoCallRuleConfig: $videoCallRuleConfig)';
  }
}

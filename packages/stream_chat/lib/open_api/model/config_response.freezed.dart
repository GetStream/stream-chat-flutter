// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ConfigResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConfigResponse &&
            (identical(other.aiAudioConfig, _this.aiAudioConfig) || other.aiAudioConfig == _this.aiAudioConfig) &&
            (identical(other.aiImageConfig, _this.aiImageConfig) || other.aiImageConfig == _this.aiImageConfig) &&
            const DeepCollectionEquality().equals(
              other.aiImageLabelDefinitions,
              _this.aiImageLabelDefinitions,
            ) &&
            const DeepCollectionEquality().equals(
              other.aiImageSubclassifications,
              _this.aiImageSubclassifications,
            ) &&
            (identical(other.aiTextConfig, _this.aiTextConfig) || other.aiTextConfig == _this.aiTextConfig) &&
            (identical(other.aiVideoConfig, _this.aiVideoConfig) || other.aiVideoConfig == _this.aiVideoConfig) &&
            (identical(other.async, _this.async) || other.async == _this.async) &&
            (identical(
                  other.automodPlatformCircumventionConfig,
                  _this.automodPlatformCircumventionConfig,
                ) ||
                other.automodPlatformCircumventionConfig == _this.automodPlatformCircumventionConfig) &&
            (identical(
                  other.automodSemanticFiltersConfig,
                  _this.automodSemanticFiltersConfig,
                ) ||
                other.automodSemanticFiltersConfig == _this.automodSemanticFiltersConfig) &&
            (identical(
                  other.automodToxicityConfig,
                  _this.automodToxicityConfig,
                ) ||
                other.automodToxicityConfig == _this.automodToxicityConfig) &&
            const DeepCollectionEquality().equals(
              other.availableBodyguardProfiles,
              _this.availableBodyguardProfiles,
            ) &&
            (identical(other.blockListConfig, _this.blockListConfig) ||
                other.blockListConfig == _this.blockListConfig) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.engine, _this.engine) || other.engine == _this.engine) &&
            (identical(other.floodConfig, _this.floodConfig) || other.floodConfig == _this.floodConfig) &&
            (identical(other.intentConfig, _this.intentConfig) || other.intentConfig == _this.intentConfig) &&
            (identical(other.key, _this.key) || other.key == _this.key) &&
            (identical(other.llmConfig, _this.llmConfig) || other.llmConfig == _this.llmConfig) &&
            (identical(other.publishedVersion, _this.publishedVersion) ||
                other.publishedVersion == _this.publishedVersion) &&
            const DeepCollectionEquality().equals(
              other.supportedVideoCallHarmTypes,
              _this.supportedVideoCallHarmTypes,
            ) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(
                  other.velocityFilterConfig,
                  _this.velocityFilterConfig,
                ) ||
                other.velocityFilterConfig == _this.velocityFilterConfig) &&
            (identical(other.videoCallRuleConfig, _this.videoCallRuleConfig) ||
                other.videoCallRuleConfig == _this.videoCallRuleConfig));
  }

  @override
  int get hashCode {
    final _this = this as ConfigResponse;
    return Object.hashAll([
      runtimeType,
      _this.aiAudioConfig,
      _this.aiImageConfig,
      const DeepCollectionEquality().hash(_this.aiImageLabelDefinitions),
      const DeepCollectionEquality().hash(_this.aiImageSubclassifications),
      _this.aiTextConfig,
      _this.aiVideoConfig,
      _this.async,
      _this.automodPlatformCircumventionConfig,
      _this.automodSemanticFiltersConfig,
      _this.automodToxicityConfig,
      const DeepCollectionEquality().hash(_this.availableBodyguardProfiles),
      _this.blockListConfig,
      _this.createdAt,
      _this.engine,
      _this.floodConfig,
      _this.intentConfig,
      _this.key,
      _this.llmConfig,
      _this.publishedVersion,
      const DeepCollectionEquality().hash(_this.supportedVideoCallHarmTypes),
      _this.team,
      _this.updatedAt,
      _this.velocityFilterConfig,
      _this.videoCallRuleConfig,
    ]);
  }

  @override
  String toString() {
    final _this = this as ConfigResponse;
    return 'ConfigResponse(aiAudioConfig: ${_this.aiAudioConfig}, aiImageConfig: ${_this.aiImageConfig}, aiImageLabelDefinitions: ${_this.aiImageLabelDefinitions}, aiImageSubclassifications: ${_this.aiImageSubclassifications}, aiTextConfig: ${_this.aiTextConfig}, aiVideoConfig: ${_this.aiVideoConfig}, async: ${_this.async}, automodPlatformCircumventionConfig: ${_this.automodPlatformCircumventionConfig}, automodSemanticFiltersConfig: ${_this.automodSemanticFiltersConfig}, automodToxicityConfig: ${_this.automodToxicityConfig}, availableBodyguardProfiles: ${_this.availableBodyguardProfiles}, blockListConfig: ${_this.blockListConfig}, createdAt: ${_this.createdAt}, engine: ${_this.engine}, floodConfig: ${_this.floodConfig}, intentConfig: ${_this.intentConfig}, key: ${_this.key}, llmConfig: ${_this.llmConfig}, publishedVersion: ${_this.publishedVersion}, supportedVideoCallHarmTypes: ${_this.supportedVideoCallHarmTypes}, team: ${_this.team}, updatedAt: ${_this.updatedAt}, velocityFilterConfig: ${_this.velocityFilterConfig}, videoCallRuleConfig: ${_this.videoCallRuleConfig})';
  }
}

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

  /// Create a copy of SaveConfigVersionRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SaveConfigVersionRequestCopyWith<SaveConfigVersionRequest> get copyWith =>
      _$SaveConfigVersionRequestCopyWithImpl<SaveConfigVersionRequest>(
        this as SaveConfigVersionRequest,
        _$identity,
      );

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

/// @nodoc
abstract mixin class $SaveConfigVersionRequestCopyWith<$Res> {
  factory $SaveConfigVersionRequestCopyWith(
    SaveConfigVersionRequest value,
    $Res Function(SaveConfigVersionRequest) _then,
  ) = _$SaveConfigVersionRequestCopyWithImpl;
  @useResult
  $Res call({
    AIAudioConfigRequest? aiAudioConfig,
    AIImageConfig? aiImageConfig,
    AITextConfig? aiTextConfig,
    AIVideoConfigRequest? aiVideoConfig,
    bool? async,
    AutomodPlatformCircumventionConfig? automodPlatformCircumventionConfig,
    AutomodSemanticFiltersConfig? automodSemanticFiltersConfig,
    AutomodToxicityConfig? automodToxicityConfig,
    AIImageConfig? awsRekognitionConfig,
    int baseVersion,
    BlockListConfig? blockListConfig,
    AITextConfig? bodyguardConfig,
    ModerationEngineConfigRequest? engine,
    FloodConfig? floodConfig,
    GoogleVisionConfig? googleVisionConfig,
    IntentConfigRequest? intentConfig,
    String key,
    LLMConfig? llmConfig,
    RuleBuilderConfig? ruleBuilderConfig,
    String? team,
    VelocityFilterConfig? velocityFilterConfig,
    VideoCallRuleConfig? videoCallRuleConfig,
  });
}

/// @nodoc
class _$SaveConfigVersionRequestCopyWithImpl<$Res> implements $SaveConfigVersionRequestCopyWith<$Res> {
  _$SaveConfigVersionRequestCopyWithImpl(this._self, this._then);

  final SaveConfigVersionRequest _self;
  final $Res Function(SaveConfigVersionRequest) _then;

  /// Create a copy of SaveConfigVersionRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? aiAudioConfig = freezed,
    Object? aiImageConfig = freezed,
    Object? aiTextConfig = freezed,
    Object? aiVideoConfig = freezed,
    Object? async = freezed,
    Object? automodPlatformCircumventionConfig = freezed,
    Object? automodSemanticFiltersConfig = freezed,
    Object? automodToxicityConfig = freezed,
    Object? awsRekognitionConfig = freezed,
    Object? baseVersion = null,
    Object? blockListConfig = freezed,
    Object? bodyguardConfig = freezed,
    Object? engine = freezed,
    Object? floodConfig = freezed,
    Object? googleVisionConfig = freezed,
    Object? intentConfig = freezed,
    Object? key = null,
    Object? llmConfig = freezed,
    Object? ruleBuilderConfig = freezed,
    Object? team = freezed,
    Object? velocityFilterConfig = freezed,
    Object? videoCallRuleConfig = freezed,
  }) {
    return _then(
      SaveConfigVersionRequest(
        aiAudioConfig: freezed == aiAudioConfig
            ? _self.aiAudioConfig
            : aiAudioConfig // ignore: cast_nullable_to_non_nullable
                  as AIAudioConfigRequest?,
        aiImageConfig: freezed == aiImageConfig
            ? _self.aiImageConfig
            : aiImageConfig // ignore: cast_nullable_to_non_nullable
                  as AIImageConfig?,
        aiTextConfig: freezed == aiTextConfig
            ? _self.aiTextConfig
            : aiTextConfig // ignore: cast_nullable_to_non_nullable
                  as AITextConfig?,
        aiVideoConfig: freezed == aiVideoConfig
            ? _self.aiVideoConfig
            : aiVideoConfig // ignore: cast_nullable_to_non_nullable
                  as AIVideoConfigRequest?,
        async: freezed == async
            ? _self.async
            : async // ignore: cast_nullable_to_non_nullable
                  as bool?,
        automodPlatformCircumventionConfig: freezed == automodPlatformCircumventionConfig
            ? _self.automodPlatformCircumventionConfig
            : automodPlatformCircumventionConfig // ignore: cast_nullable_to_non_nullable
                  as AutomodPlatformCircumventionConfig?,
        automodSemanticFiltersConfig: freezed == automodSemanticFiltersConfig
            ? _self.automodSemanticFiltersConfig
            : automodSemanticFiltersConfig // ignore: cast_nullable_to_non_nullable
                  as AutomodSemanticFiltersConfig?,
        automodToxicityConfig: freezed == automodToxicityConfig
            ? _self.automodToxicityConfig
            : automodToxicityConfig // ignore: cast_nullable_to_non_nullable
                  as AutomodToxicityConfig?,
        awsRekognitionConfig: freezed == awsRekognitionConfig
            ? _self.awsRekognitionConfig
            : awsRekognitionConfig // ignore: cast_nullable_to_non_nullable
                  as AIImageConfig?,
        baseVersion: null == baseVersion
            ? _self.baseVersion
            : baseVersion // ignore: cast_nullable_to_non_nullable
                  as int,
        blockListConfig: freezed == blockListConfig
            ? _self.blockListConfig
            : blockListConfig // ignore: cast_nullable_to_non_nullable
                  as BlockListConfig?,
        bodyguardConfig: freezed == bodyguardConfig
            ? _self.bodyguardConfig
            : bodyguardConfig // ignore: cast_nullable_to_non_nullable
                  as AITextConfig?,
        engine: freezed == engine
            ? _self.engine
            : engine // ignore: cast_nullable_to_non_nullable
                  as ModerationEngineConfigRequest?,
        floodConfig: freezed == floodConfig
            ? _self.floodConfig
            : floodConfig // ignore: cast_nullable_to_non_nullable
                  as FloodConfig?,
        googleVisionConfig: freezed == googleVisionConfig
            ? _self.googleVisionConfig
            : googleVisionConfig // ignore: cast_nullable_to_non_nullable
                  as GoogleVisionConfig?,
        intentConfig: freezed == intentConfig
            ? _self.intentConfig
            : intentConfig // ignore: cast_nullable_to_non_nullable
                  as IntentConfigRequest?,
        key: null == key
            ? _self.key
            : key // ignore: cast_nullable_to_non_nullable
                  as String,
        llmConfig: freezed == llmConfig
            ? _self.llmConfig
            : llmConfig // ignore: cast_nullable_to_non_nullable
                  as LLMConfig?,
        ruleBuilderConfig: freezed == ruleBuilderConfig
            ? _self.ruleBuilderConfig
            : ruleBuilderConfig // ignore: cast_nullable_to_non_nullable
                  as RuleBuilderConfig?,
        team: freezed == team
            ? _self.team
            : team // ignore: cast_nullable_to_non_nullable
                  as String?,
        velocityFilterConfig: freezed == velocityFilterConfig
            ? _self.velocityFilterConfig
            : velocityFilterConfig // ignore: cast_nullable_to_non_nullable
                  as VelocityFilterConfig?,
        videoCallRuleConfig: freezed == videoCallRuleConfig
            ? _self.videoCallRuleConfig
            : videoCallRuleConfig // ignore: cast_nullable_to_non_nullable
                  as VideoCallRuleConfig?,
      ),
    );
  }
}

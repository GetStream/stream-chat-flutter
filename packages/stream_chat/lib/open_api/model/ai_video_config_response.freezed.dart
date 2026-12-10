// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_video_config_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AIVideoConfigResponse {
  bool? get async;
  AIAudioConfigResponse? get audioConfig;
  bool get enabled;
  KeyframeConfigResponse? get keyframeConfig;
  List<OCRRule>? get ocrRules;
  List<BodyguardRule>? get ocrSeverityRules;
  List<AWSRekognitionRule> get rules;

  /// Create a copy of AIVideoConfigResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AIVideoConfigResponseCopyWith<AIVideoConfigResponse> get copyWith =>
      _$AIVideoConfigResponseCopyWithImpl<AIVideoConfigResponse>(
        this as AIVideoConfigResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AIVideoConfigResponse &&
            (identical(other.async, async) || other.async == async) &&
            (identical(other.audioConfig, audioConfig) || other.audioConfig == audioConfig) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.keyframeConfig, keyframeConfig) || other.keyframeConfig == keyframeConfig) &&
            const DeepCollectionEquality().equals(other.ocrRules, ocrRules) &&
            const DeepCollectionEquality().equals(
              other.ocrSeverityRules,
              ocrSeverityRules,
            ) &&
            const DeepCollectionEquality().equals(other.rules, rules));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    async,
    audioConfig,
    enabled,
    keyframeConfig,
    const DeepCollectionEquality().hash(ocrRules),
    const DeepCollectionEquality().hash(ocrSeverityRules),
    const DeepCollectionEquality().hash(rules),
  );

  @override
  String toString() {
    return 'AIVideoConfigResponse(async: $async, audioConfig: $audioConfig, enabled: $enabled, keyframeConfig: $keyframeConfig, ocrRules: $ocrRules, ocrSeverityRules: $ocrSeverityRules, rules: $rules)';
  }
}

/// @nodoc
abstract mixin class $AIVideoConfigResponseCopyWith<$Res> {
  factory $AIVideoConfigResponseCopyWith(
    AIVideoConfigResponse value,
    $Res Function(AIVideoConfigResponse) _then,
  ) = _$AIVideoConfigResponseCopyWithImpl;
  @useResult
  $Res call({
    bool? async,
    AIAudioConfigResponse? audioConfig,
    bool enabled,
    KeyframeConfigResponse? keyframeConfig,
    List<OCRRule>? ocrRules,
    List<BodyguardRule>? ocrSeverityRules,
    List<AWSRekognitionRule> rules,
  });
}

/// @nodoc
class _$AIVideoConfigResponseCopyWithImpl<$Res> implements $AIVideoConfigResponseCopyWith<$Res> {
  _$AIVideoConfigResponseCopyWithImpl(this._self, this._then);

  final AIVideoConfigResponse _self;
  final $Res Function(AIVideoConfigResponse) _then;

  /// Create a copy of AIVideoConfigResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? async = freezed,
    Object? audioConfig = freezed,
    Object? enabled = null,
    Object? keyframeConfig = freezed,
    Object? ocrRules = freezed,
    Object? ocrSeverityRules = freezed,
    Object? rules = null,
  }) {
    return _then(
      AIVideoConfigResponse(
        async: freezed == async
            ? _self.async
            : async // ignore: cast_nullable_to_non_nullable
                  as bool?,
        audioConfig: freezed == audioConfig
            ? _self.audioConfig
            : audioConfig // ignore: cast_nullable_to_non_nullable
                  as AIAudioConfigResponse?,
        enabled: null == enabled
            ? _self.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        keyframeConfig: freezed == keyframeConfig
            ? _self.keyframeConfig
            : keyframeConfig // ignore: cast_nullable_to_non_nullable
                  as KeyframeConfigResponse?,
        ocrRules: freezed == ocrRules
            ? _self.ocrRules
            : ocrRules // ignore: cast_nullable_to_non_nullable
                  as List<OCRRule>?,
        ocrSeverityRules: freezed == ocrSeverityRules
            ? _self.ocrSeverityRules
            : ocrSeverityRules // ignore: cast_nullable_to_non_nullable
                  as List<BodyguardRule>?,
        rules: null == rules
            ? _self.rules
            : rules // ignore: cast_nullable_to_non_nullable
                  as List<AWSRekognitionRule>,
      ),
    );
  }
}

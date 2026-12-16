// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_video_config_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AIVideoConfigResponse _$AIVideoConfigResponseFromJson(
  Map<String, dynamic> json,
) => AIVideoConfigResponse(
  async: json['async'] as bool?,
  audioConfig: json['audio_config'] == null
      ? null
      : AIAudioConfigResponse.fromJson(
          json['audio_config'] as Map<String, dynamic>,
        ),
  enabled: json['enabled'] as bool,
  keyframeConfig: json['keyframe_config'] == null
      ? null
      : KeyframeConfigResponse.fromJson(
          json['keyframe_config'] as Map<String, dynamic>,
        ),
  ocrRules: (json['ocr_rules'] as List<dynamic>?)?.map((e) => OCRRule.fromJson(e as Map<String, dynamic>)).toList(),
  ocrSeverityRules: (json['ocr_severity_rules'] as List<dynamic>?)
      ?.map((e) => BodyguardRule.fromJson(e as Map<String, dynamic>))
      .toList(),
  rules: (json['rules'] as List<dynamic>).map((e) => AWSRekognitionRule.fromJson(e as Map<String, dynamic>)).toList(),
);

Map<String, dynamic> _$AIVideoConfigResponseToJson(
  AIVideoConfigResponse instance,
) => <String, dynamic>{
  'async': ?instance.async,
  'audio_config': ?instance.audioConfig?.toJson(),
  'enabled': instance.enabled,
  'keyframe_config': ?instance.keyframeConfig?.toJson(),
  'ocr_rules': ?instance.ocrRules?.map((e) => e.toJson()).toList(),
  'ocr_severity_rules': ?instance.ocrSeverityRules?.map((e) => e.toJson()).toList(),
  'rules': instance.rules.map((e) => e.toJson()).toList(),
};

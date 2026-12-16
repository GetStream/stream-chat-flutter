// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moderation_engine_config_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModerationEngineConfigResponse _$ModerationEngineConfigResponseFromJson(
  Map<String, dynamic> json,
) => ModerationEngineConfigResponse(
  model: json['model'] as String?,
  provider: json['provider'] as ModerationEngineConfigResponseProvider?,
  reasoningEffort: json['reasoning_effort'] as String?,
  strictness: json['strictness'] as ModerationEngineConfigResponseStrictness?,
);

Map<String, dynamic> _$ModerationEngineConfigResponseToJson(
  ModerationEngineConfigResponse instance,
) => <String, dynamic>{
  'model': ?instance.model,
  'provider': ?instance.provider,
  'reasoning_effort': ?instance.reasoningEffort,
  'strictness': ?instance.strictness,
};

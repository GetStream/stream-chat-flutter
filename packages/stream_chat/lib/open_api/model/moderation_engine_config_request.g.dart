// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moderation_engine_config_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModerationEngineConfigRequest _$ModerationEngineConfigRequestFromJson(
  Map<String, dynamic> json,
) => ModerationEngineConfigRequest(
  model: json['model'] as ModerationEngineConfigRequestModel?,
  provider: json['provider'] as ModerationEngineConfigRequestProvider?,
  reasoningEffort: json['reasoning_effort'] as String?,
  strictness: json['strictness'] as ModerationEngineConfigRequestStrictness?,
);

Map<String, dynamic> _$ModerationEngineConfigRequestToJson(
  ModerationEngineConfigRequest instance,
) => <String, dynamic>{
  'model': ?instance.model,
  'provider': ?instance.provider,
  'reasoning_effort': ?instance.reasoningEffort,
  'strictness': ?instance.strictness,
};

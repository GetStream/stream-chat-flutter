// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agent_recommendation_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgentRecommendationPayload _$AgentRecommendationPayloadFromJson(
  Map<String, dynamic> json,
) => AgentRecommendationPayload(
  reason: json['reason'] as String,
  recommendedAction: json['recommended_action'] as AgentRecommendationPayloadRecommendedAction,
);

Map<String, dynamic> _$AgentRecommendationPayloadToJson(
  AgentRecommendationPayload instance,
) => <String, dynamic>{
  'reason': instance.reason,
  'recommended_action': instance.recommendedAction,
};

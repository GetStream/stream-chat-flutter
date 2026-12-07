// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agent_recommendation_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgentRecommendationResponse _$AgentRecommendationResponseFromJson(
  Map<String, dynamic> json,
) => AgentRecommendationResponse(
  reason: json['reason'] as String,
  recommendedAction: json['recommended_action'] as AgentRecommendationResponseRecommendedAction,
);

Map<String, dynamic> _$AgentRecommendationResponseToJson(
  AgentRecommendationResponse instance,
) => <String, dynamic>{
  'reason': instance.reason,
  'recommended_action': instance.recommendedAction,
};

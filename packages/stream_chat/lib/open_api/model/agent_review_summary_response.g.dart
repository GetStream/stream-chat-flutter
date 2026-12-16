// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agent_review_summary_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgentReviewSummaryResponse _$AgentReviewSummaryResponseFromJson(
  Map<String, dynamic> json,
) => AgentReviewSummaryResponse(
  confidence: (json['confidence'] as num).toDouble(),
  flagAssessment: json['flag_assessment'] as String?,
  recommendedAction: json['recommended_action'] as String?,
  status: json['status'] as String,
);

Map<String, dynamic> _$AgentReviewSummaryResponseToJson(
  AgentReviewSummaryResponse instance,
) => <String, dynamic>{
  'confidence': instance.confidence,
  'flag_assessment': ?instance.flagAssessment,
  'recommended_action': ?instance.recommendedAction,
  'status': instance.status,
};

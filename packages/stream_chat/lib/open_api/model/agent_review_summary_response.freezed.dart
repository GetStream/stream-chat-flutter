// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agent_review_summary_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AgentReviewSummaryResponse {
  double get confidence;
  String? get flagAssessment;
  String? get recommendedAction;
  String get status;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AgentReviewSummaryResponse &&
            (identical(other.confidence, confidence) || other.confidence == confidence) &&
            (identical(other.flagAssessment, flagAssessment) || other.flagAssessment == flagAssessment) &&
            (identical(other.recommendedAction, recommendedAction) || other.recommendedAction == recommendedAction) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    confidence,
    flagAssessment,
    recommendedAction,
    status,
  );

  @override
  String toString() {
    return 'AgentReviewSummaryResponse(confidence: $confidence, flagAssessment: $flagAssessment, recommendedAction: $recommendedAction, status: $status)';
  }
}

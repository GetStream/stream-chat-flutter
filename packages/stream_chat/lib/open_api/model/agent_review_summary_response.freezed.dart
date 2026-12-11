// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agent_review_summary_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AgentReviewSummaryResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as AgentReviewSummaryResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AgentReviewSummaryResponse &&
            (identical(other.confidence, _this.confidence) || other.confidence == _this.confidence) &&
            (identical(other.flagAssessment, _this.flagAssessment) || other.flagAssessment == _this.flagAssessment) &&
            (identical(other.recommendedAction, _this.recommendedAction) ||
                other.recommendedAction == _this.recommendedAction) &&
            (identical(other.status, _this.status) || other.status == _this.status));
  }

  @override
  int get hashCode {
    final _this = this as AgentReviewSummaryResponse;
    return Object.hash(
      runtimeType,
      _this.confidence,
      _this.flagAssessment,
      _this.recommendedAction,
      _this.status,
    );
  }

  @override
  String toString() {
    final _this = this as AgentReviewSummaryResponse;
    return 'AgentReviewSummaryResponse(confidence: ${_this.confidence}, flagAssessment: ${_this.flagAssessment}, recommendedAction: ${_this.recommendedAction}, status: ${_this.status})';
  }
}

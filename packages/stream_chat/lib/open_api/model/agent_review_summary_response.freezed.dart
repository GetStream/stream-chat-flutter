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

  /// Create a copy of AgentReviewSummaryResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AgentReviewSummaryResponseCopyWith<AgentReviewSummaryResponse> get copyWith =>
      _$AgentReviewSummaryResponseCopyWithImpl<AgentReviewSummaryResponse>(
        this as AgentReviewSummaryResponse,
        _$identity,
      );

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

/// @nodoc
abstract mixin class $AgentReviewSummaryResponseCopyWith<$Res> {
  factory $AgentReviewSummaryResponseCopyWith(
    AgentReviewSummaryResponse value,
    $Res Function(AgentReviewSummaryResponse) _then,
  ) = _$AgentReviewSummaryResponseCopyWithImpl;
  @useResult
  $Res call({
    double confidence,
    String? flagAssessment,
    String? recommendedAction,
    String status,
  });
}

/// @nodoc
class _$AgentReviewSummaryResponseCopyWithImpl<$Res> implements $AgentReviewSummaryResponseCopyWith<$Res> {
  _$AgentReviewSummaryResponseCopyWithImpl(this._self, this._then);

  final AgentReviewSummaryResponse _self;
  final $Res Function(AgentReviewSummaryResponse) _then;

  /// Create a copy of AgentReviewSummaryResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? confidence = null,
    Object? flagAssessment = freezed,
    Object? recommendedAction = freezed,
    Object? status = null,
  }) {
    return _then(
      AgentReviewSummaryResponse(
        confidence: null == confidence
            ? _self.confidence
            : confidence // ignore: cast_nullable_to_non_nullable
                  as double,
        flagAssessment: freezed == flagAssessment
            ? _self.flagAssessment
            : flagAssessment // ignore: cast_nullable_to_non_nullable
                  as String?,
        recommendedAction: freezed == recommendedAction
            ? _self.recommendedAction
            : recommendedAction // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

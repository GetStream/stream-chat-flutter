// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agent_recommendation_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AgentRecommendationResponse {
  String get reason;
  AgentRecommendationResponseRecommendedAction get recommendedAction;

  /// Create a copy of AgentRecommendationResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AgentRecommendationResponseCopyWith<AgentRecommendationResponse> get copyWith =>
      _$AgentRecommendationResponseCopyWithImpl<AgentRecommendationResponse>(
        this as AgentRecommendationResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AgentRecommendationResponse &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.recommendedAction, recommendedAction) || other.recommendedAction == recommendedAction));
  }

  @override
  int get hashCode => Object.hash(runtimeType, reason, recommendedAction);

  @override
  String toString() {
    return 'AgentRecommendationResponse(reason: $reason, recommendedAction: $recommendedAction)';
  }
}

/// @nodoc
abstract mixin class $AgentRecommendationResponseCopyWith<$Res> {
  factory $AgentRecommendationResponseCopyWith(
    AgentRecommendationResponse value,
    $Res Function(AgentRecommendationResponse) _then,
  ) = _$AgentRecommendationResponseCopyWithImpl;
  @useResult
  $Res call({
    String reason,
    AgentRecommendationResponseRecommendedAction recommendedAction,
  });
}

/// @nodoc
class _$AgentRecommendationResponseCopyWithImpl<$Res> implements $AgentRecommendationResponseCopyWith<$Res> {
  _$AgentRecommendationResponseCopyWithImpl(this._self, this._then);

  final AgentRecommendationResponse _self;
  final $Res Function(AgentRecommendationResponse) _then;

  /// Create a copy of AgentRecommendationResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? reason = null, Object? recommendedAction = null}) {
    return _then(
      AgentRecommendationResponse(
        reason: null == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
        recommendedAction: null == recommendedAction
            ? _self.recommendedAction
            : recommendedAction // ignore: cast_nullable_to_non_nullable
                  as AgentRecommendationResponseRecommendedAction,
      ),
    );
  }
}

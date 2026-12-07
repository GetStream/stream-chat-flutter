// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moderation_engine_config_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ModerationEngineConfigRequest {
  ModerationEngineConfigRequestModel? get model;
  ModerationEngineConfigRequestProvider? get provider;
  String? get reasoningEffort;
  ModerationEngineConfigRequestStrictness? get strictness;

  /// Create a copy of ModerationEngineConfigRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ModerationEngineConfigRequestCopyWith<ModerationEngineConfigRequest> get copyWith =>
      _$ModerationEngineConfigRequestCopyWithImpl<ModerationEngineConfigRequest>(
        this as ModerationEngineConfigRequest,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ModerationEngineConfigRequest &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.provider, provider) || other.provider == provider) &&
            (identical(other.reasoningEffort, reasoningEffort) || other.reasoningEffort == reasoningEffort) &&
            (identical(other.strictness, strictness) || other.strictness == strictness));
  }

  @override
  int get hashCode => Object.hash(runtimeType, model, provider, reasoningEffort, strictness);

  @override
  String toString() {
    return 'ModerationEngineConfigRequest(model: $model, provider: $provider, reasoningEffort: $reasoningEffort, strictness: $strictness)';
  }
}

/// @nodoc
abstract mixin class $ModerationEngineConfigRequestCopyWith<$Res> {
  factory $ModerationEngineConfigRequestCopyWith(
    ModerationEngineConfigRequest value,
    $Res Function(ModerationEngineConfigRequest) _then,
  ) = _$ModerationEngineConfigRequestCopyWithImpl;
  @useResult
  $Res call({
    ModerationEngineConfigRequestModel? model,
    ModerationEngineConfigRequestProvider? provider,
    String? reasoningEffort,
    ModerationEngineConfigRequestStrictness? strictness,
  });
}

/// @nodoc
class _$ModerationEngineConfigRequestCopyWithImpl<$Res> implements $ModerationEngineConfigRequestCopyWith<$Res> {
  _$ModerationEngineConfigRequestCopyWithImpl(this._self, this._then);

  final ModerationEngineConfigRequest _self;
  final $Res Function(ModerationEngineConfigRequest) _then;

  /// Create a copy of ModerationEngineConfigRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? model = freezed,
    Object? provider = freezed,
    Object? reasoningEffort = freezed,
    Object? strictness = freezed,
  }) {
    return _then(
      ModerationEngineConfigRequest(
        model: freezed == model
            ? _self.model
            : model // ignore: cast_nullable_to_non_nullable
                  as ModerationEngineConfigRequestModel?,
        provider: freezed == provider
            ? _self.provider
            : provider // ignore: cast_nullable_to_non_nullable
                  as ModerationEngineConfigRequestProvider?,
        reasoningEffort: freezed == reasoningEffort
            ? _self.reasoningEffort
            : reasoningEffort // ignore: cast_nullable_to_non_nullable
                  as String?,
        strictness: freezed == strictness
            ? _self.strictness
            : strictness // ignore: cast_nullable_to_non_nullable
                  as ModerationEngineConfigRequestStrictness?,
      ),
    );
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'keyframe_config_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KeyframeConfigResponse {
  bool? get earlyStop;
  double? get framesPerSecond;
  KeyframeConfigResponseStrategy? get strategy;

  /// Create a copy of KeyframeConfigResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $KeyframeConfigResponseCopyWith<KeyframeConfigResponse> get copyWith =>
      _$KeyframeConfigResponseCopyWithImpl<KeyframeConfigResponse>(
        this as KeyframeConfigResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is KeyframeConfigResponse &&
            (identical(other.earlyStop, earlyStop) || other.earlyStop == earlyStop) &&
            (identical(other.framesPerSecond, framesPerSecond) || other.framesPerSecond == framesPerSecond) &&
            (identical(other.strategy, strategy) || other.strategy == strategy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, earlyStop, framesPerSecond, strategy);

  @override
  String toString() {
    return 'KeyframeConfigResponse(earlyStop: $earlyStop, framesPerSecond: $framesPerSecond, strategy: $strategy)';
  }
}

/// @nodoc
abstract mixin class $KeyframeConfigResponseCopyWith<$Res> {
  factory $KeyframeConfigResponseCopyWith(
    KeyframeConfigResponse value,
    $Res Function(KeyframeConfigResponse) _then,
  ) = _$KeyframeConfigResponseCopyWithImpl;
  @useResult
  $Res call({
    bool? earlyStop,
    double? framesPerSecond,
    KeyframeConfigResponseStrategy? strategy,
  });
}

/// @nodoc
class _$KeyframeConfigResponseCopyWithImpl<$Res> implements $KeyframeConfigResponseCopyWith<$Res> {
  _$KeyframeConfigResponseCopyWithImpl(this._self, this._then);

  final KeyframeConfigResponse _self;
  final $Res Function(KeyframeConfigResponse) _then;

  /// Create a copy of KeyframeConfigResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? earlyStop = freezed,
    Object? framesPerSecond = freezed,
    Object? strategy = freezed,
  }) {
    return _then(
      KeyframeConfigResponse(
        earlyStop: freezed == earlyStop
            ? _self.earlyStop
            : earlyStop // ignore: cast_nullable_to_non_nullable
                  as bool?,
        framesPerSecond: freezed == framesPerSecond
            ? _self.framesPerSecond
            : framesPerSecond // ignore: cast_nullable_to_non_nullable
                  as double?,
        strategy: freezed == strategy
            ? _self.strategy
            : strategy // ignore: cast_nullable_to_non_nullable
                  as KeyframeConfigResponseStrategy?,
      ),
    );
  }
}

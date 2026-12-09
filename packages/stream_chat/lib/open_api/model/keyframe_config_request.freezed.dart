// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'keyframe_config_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KeyframeConfigRequest {
  bool? get earlyStop;
  double? get framesPerSecond;
  KeyframeConfigRequestStrategy? get strategy;

  /// Create a copy of KeyframeConfigRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $KeyframeConfigRequestCopyWith<KeyframeConfigRequest> get copyWith =>
      _$KeyframeConfigRequestCopyWithImpl<KeyframeConfigRequest>(
        this as KeyframeConfigRequest,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is KeyframeConfigRequest &&
            (identical(other.earlyStop, earlyStop) || other.earlyStop == earlyStop) &&
            (identical(other.framesPerSecond, framesPerSecond) || other.framesPerSecond == framesPerSecond) &&
            (identical(other.strategy, strategy) || other.strategy == strategy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, earlyStop, framesPerSecond, strategy);

  @override
  String toString() {
    return 'KeyframeConfigRequest(earlyStop: $earlyStop, framesPerSecond: $framesPerSecond, strategy: $strategy)';
  }
}

/// @nodoc
abstract mixin class $KeyframeConfigRequestCopyWith<$Res> {
  factory $KeyframeConfigRequestCopyWith(
    KeyframeConfigRequest value,
    $Res Function(KeyframeConfigRequest) _then,
  ) = _$KeyframeConfigRequestCopyWithImpl;
  @useResult
  $Res call({
    bool? earlyStop,
    double? framesPerSecond,
    KeyframeConfigRequestStrategy? strategy,
  });
}

/// @nodoc
class _$KeyframeConfigRequestCopyWithImpl<$Res> implements $KeyframeConfigRequestCopyWith<$Res> {
  _$KeyframeConfigRequestCopyWithImpl(this._self, this._then);

  final KeyframeConfigRequest _self;
  final $Res Function(KeyframeConfigRequest) _then;

  /// Create a copy of KeyframeConfigRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? earlyStop = freezed,
    Object? framesPerSecond = freezed,
    Object? strategy = freezed,
  }) {
    return _then(
      KeyframeConfigRequest(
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
                  as KeyframeConfigRequestStrategy?,
      ),
    );
  }
}

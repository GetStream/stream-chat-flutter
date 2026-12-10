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

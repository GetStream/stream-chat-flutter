// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'keyframe_config_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KeyframeConfigResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as KeyframeConfigResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is KeyframeConfigResponse &&
            (identical(other.earlyStop, _this.earlyStop) || other.earlyStop == _this.earlyStop) &&
            (identical(other.framesPerSecond, _this.framesPerSecond) ||
                other.framesPerSecond == _this.framesPerSecond) &&
            (identical(other.strategy, _this.strategy) || other.strategy == _this.strategy));
  }

  @override
  int get hashCode {
    final _this = this as KeyframeConfigResponse;
    return Object.hash(
      runtimeType,
      _this.earlyStop,
      _this.framesPerSecond,
      _this.strategy,
    );
  }

  @override
  String toString() {
    final _this = this as KeyframeConfigResponse;
    return 'KeyframeConfigResponse(earlyStop: ${_this.earlyStop}, framesPerSecond: ${_this.framesPerSecond}, strategy: ${_this.strategy})';
  }
}

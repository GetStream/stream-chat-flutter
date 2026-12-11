// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flood_identical_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FloodIdenticalConfig {
  @override
  bool operator ==(Object other) {
    final _this = this as FloodIdenticalConfig;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FloodIdenticalConfig &&
            (identical(other.action, _this.action) || other.action == _this.action) &&
            (identical(other.enabled, _this.enabled) || other.enabled == _this.enabled) &&
            (identical(other.threshold, _this.threshold) || other.threshold == _this.threshold) &&
            (identical(other.timeWindow, _this.timeWindow) || other.timeWindow == _this.timeWindow));
  }

  @override
  int get hashCode {
    final _this = this as FloodIdenticalConfig;
    return Object.hash(
      runtimeType,
      _this.action,
      _this.enabled,
      _this.threshold,
      _this.timeWindow,
    );
  }

  @override
  String toString() {
    final _this = this as FloodIdenticalConfig;
    return 'FloodIdenticalConfig(action: ${_this.action}, enabled: ${_this.enabled}, threshold: ${_this.threshold}, timeWindow: ${_this.timeWindow})';
  }
}

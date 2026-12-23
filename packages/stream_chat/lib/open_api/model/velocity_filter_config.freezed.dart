// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'velocity_filter_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VelocityFilterConfig {
  @override
  bool operator ==(Object other) {
    final _this = this as VelocityFilterConfig;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VelocityFilterConfig &&
            (identical(other.advancedFilters, _this.advancedFilters) ||
                other.advancedFilters == _this.advancedFilters) &&
            (identical(other.async, _this.async) || other.async == _this.async) &&
            (identical(other.cascadingActions, _this.cascadingActions) ||
                other.cascadingActions == _this.cascadingActions) &&
            (identical(other.cidsPerUser, _this.cidsPerUser) || other.cidsPerUser == _this.cidsPerUser) &&
            (identical(other.enabled, _this.enabled) || other.enabled == _this.enabled) &&
            (identical(other.firstMessageOnly, _this.firstMessageOnly) ||
                other.firstMessageOnly == _this.firstMessageOnly) &&
            const DeepCollectionEquality().equals(other.rules, _this.rules));
  }

  @override
  int get hashCode {
    final _this = this as VelocityFilterConfig;
    return Object.hash(
      runtimeType,
      _this.advancedFilters,
      _this.async,
      _this.cascadingActions,
      _this.cidsPerUser,
      _this.enabled,
      _this.firstMessageOnly,
      const DeepCollectionEquality().hash(_this.rules),
    );
  }

  @override
  String toString() {
    final _this = this as VelocityFilterConfig;
    return 'VelocityFilterConfig(advancedFilters: ${_this.advancedFilters}, async: ${_this.async}, cascadingActions: ${_this.cascadingActions}, cidsPerUser: ${_this.cidsPerUser}, enabled: ${_this.enabled}, firstMessageOnly: ${_this.firstMessageOnly}, rules: ${_this.rules})';
  }
}

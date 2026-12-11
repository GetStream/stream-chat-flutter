// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'velocity_filter_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VelocityFilterConfig {
  bool get advancedFilters;
  bool? get async;
  bool get cascadingActions;
  int get cidsPerUser;
  bool get enabled;
  bool get firstMessageOnly;
  List<VelocityFilterConfigRule> get rules;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VelocityFilterConfig &&
            (identical(other.advancedFilters, advancedFilters) || other.advancedFilters == advancedFilters) &&
            (identical(other.async, async) || other.async == async) &&
            (identical(other.cascadingActions, cascadingActions) || other.cascadingActions == cascadingActions) &&
            (identical(other.cidsPerUser, cidsPerUser) || other.cidsPerUser == cidsPerUser) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.firstMessageOnly, firstMessageOnly) || other.firstMessageOnly == firstMessageOnly) &&
            const DeepCollectionEquality().equals(other.rules, rules));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    advancedFilters,
    async,
    cascadingActions,
    cidsPerUser,
    enabled,
    firstMessageOnly,
    const DeepCollectionEquality().hash(rules),
  );

  @override
  String toString() {
    return 'VelocityFilterConfig(advancedFilters: $advancedFilters, async: $async, cascadingActions: $cascadingActions, cidsPerUser: $cidsPerUser, enabled: $enabled, firstMessageOnly: $firstMessageOnly, rules: $rules)';
  }
}

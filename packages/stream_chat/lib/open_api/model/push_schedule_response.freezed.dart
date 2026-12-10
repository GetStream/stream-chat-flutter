// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_schedule_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PushScheduleResponse {
  List<QuietHoursRuleResponse> get quietHours;
  String get timezone;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PushScheduleResponse &&
            const DeepCollectionEquality().equals(
              other.quietHours,
              quietHours,
            ) &&
            (identical(other.timezone, timezone) || other.timezone == timezone));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(quietHours),
    timezone,
  );

  @override
  String toString() {
    return 'PushScheduleResponse(quietHours: $quietHours, timezone: $timezone)';
  }
}

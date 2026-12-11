// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_reminder_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateReminderRequest {
  DateTime? get expiresAt;
  DateTime? get remindAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateReminderRequest &&
            (identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt) &&
            (identical(other.remindAt, remindAt) || other.remindAt == remindAt));
  }

  @override
  int get hashCode => Object.hash(runtimeType, expiresAt, remindAt);

  @override
  String toString() {
    return 'UpdateReminderRequest(expiresAt: $expiresAt, remindAt: $remindAt)';
  }
}

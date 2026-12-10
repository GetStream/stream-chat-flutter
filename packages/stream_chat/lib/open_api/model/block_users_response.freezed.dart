// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'block_users_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BlockUsersResponse {
  String get blockedByUserId;
  String get blockedUserId;
  DateTime get createdAt;
  String get duration;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BlockUsersResponse &&
            (identical(other.blockedByUserId, blockedByUserId) || other.blockedByUserId == blockedByUserId) &&
            (identical(other.blockedUserId, blockedUserId) || other.blockedUserId == blockedUserId) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.duration, duration) || other.duration == duration));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    blockedByUserId,
    blockedUserId,
    createdAt,
    duration,
  );

  @override
  String toString() {
    return 'BlockUsersResponse(blockedByUserId: $blockedByUserId, blockedUserId: $blockedUserId, createdAt: $createdAt, duration: $duration)';
  }
}

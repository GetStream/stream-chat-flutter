// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'blocked_user_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BlockedUserResponse {
  UserResponse get blockedUser;
  String get blockedUserId;
  DateTime get createdAt;
  UserResponse get user;
  String get userId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BlockedUserResponse &&
            (identical(other.blockedUser, blockedUser) || other.blockedUser == blockedUser) &&
            (identical(other.blockedUserId, blockedUserId) || other.blockedUserId == blockedUserId) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    blockedUser,
    blockedUserId,
    createdAt,
    user,
    userId,
  );

  @override
  String toString() {
    return 'BlockedUserResponse(blockedUser: $blockedUser, blockedUserId: $blockedUserId, createdAt: $createdAt, user: $user, userId: $userId)';
  }
}

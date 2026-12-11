// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'blocked_user_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BlockedUserResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as BlockedUserResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BlockedUserResponse &&
            (identical(other.blockedUser, _this.blockedUser) || other.blockedUser == _this.blockedUser) &&
            (identical(other.blockedUserId, _this.blockedUserId) || other.blockedUserId == _this.blockedUserId) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as BlockedUserResponse;
    return Object.hash(
      runtimeType,
      _this.blockedUser,
      _this.blockedUserId,
      _this.createdAt,
      _this.user,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as BlockedUserResponse;
    return 'BlockedUserResponse(blockedUser: ${_this.blockedUser}, blockedUserId: ${_this.blockedUserId}, createdAt: ${_this.createdAt}, user: ${_this.user}, userId: ${_this.userId})';
  }
}

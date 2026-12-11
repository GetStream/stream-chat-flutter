// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_group_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserGroupMember {
  @override
  bool operator ==(Object other) {
    final _this = this as UserGroupMember;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserGroupMember &&
            (identical(other.appPk, _this.appPk) || other.appPk == _this.appPk) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.groupId, _this.groupId) || other.groupId == _this.groupId) &&
            (identical(other.isAdmin, _this.isAdmin) || other.isAdmin == _this.isAdmin) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as UserGroupMember;
    return Object.hash(
      runtimeType,
      _this.appPk,
      _this.createdAt,
      _this.groupId,
      _this.isAdmin,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as UserGroupMember;
    return 'UserGroupMember(appPk: ${_this.appPk}, createdAt: ${_this.createdAt}, groupId: ${_this.groupId}, isAdmin: ${_this.isAdmin}, userId: ${_this.userId})';
  }
}

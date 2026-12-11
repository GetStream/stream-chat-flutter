// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_user_group_members_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddUserGroupMembersRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as AddUserGroupMembersRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AddUserGroupMembersRequest &&
            (identical(other.asAdmin, _this.asAdmin) || other.asAdmin == _this.asAdmin) &&
            const DeepCollectionEquality().equals(
              other.memberIds,
              _this.memberIds,
            ) &&
            (identical(other.teamId, _this.teamId) || other.teamId == _this.teamId));
  }

  @override
  int get hashCode {
    final _this = this as AddUserGroupMembersRequest;
    return Object.hash(
      runtimeType,
      _this.asAdmin,
      const DeepCollectionEquality().hash(_this.memberIds),
      _this.teamId,
    );
  }

  @override
  String toString() {
    final _this = this as AddUserGroupMembersRequest;
    return 'AddUserGroupMembersRequest(asAdmin: ${_this.asAdmin}, memberIds: ${_this.memberIds}, teamId: ${_this.teamId})';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_group_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserGroupResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as UserGroupResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserGroupResponse &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy) &&
            (identical(other.description, _this.description) || other.description == _this.description) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.teamId, _this.teamId) || other.teamId == _this.teamId) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
  }

  @override
  int get hashCode {
    final _this = this as UserGroupResponse;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      _this.createdBy,
      _this.description,
      _this.id,
      const DeepCollectionEquality().hash(_this.members),
      _this.name,
      _this.teamId,
      _this.updatedAt,
    );
  }

  @override
  String toString() {
    final _this = this as UserGroupResponse;
    return 'UserGroupResponse(createdAt: ${_this.createdAt}, createdBy: ${_this.createdBy}, description: ${_this.description}, id: ${_this.id}, members: ${_this.members}, name: ${_this.name}, teamId: ${_this.teamId}, updatedAt: ${_this.updatedAt})';
  }
}

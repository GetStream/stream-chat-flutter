// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_user_group_members_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddUserGroupMembersRequest {
  bool? get asAdmin;
  List<String> get memberIds;
  String? get teamId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AddUserGroupMembersRequest &&
            (identical(other.asAdmin, asAdmin) || other.asAdmin == asAdmin) &&
            const DeepCollectionEquality().equals(other.memberIds, memberIds) &&
            (identical(other.teamId, teamId) || other.teamId == teamId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    asAdmin,
    const DeepCollectionEquality().hash(memberIds),
    teamId,
  );

  @override
  String toString() {
    return 'AddUserGroupMembersRequest(asAdmin: $asAdmin, memberIds: $memberIds, teamId: $teamId)';
  }
}

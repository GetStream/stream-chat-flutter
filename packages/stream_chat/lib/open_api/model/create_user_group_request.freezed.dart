// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_user_group_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateUserGroupRequest {
  String? get description;
  String? get id;
  List<String>? get memberIds;
  String get name;
  String? get teamId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateUserGroupRequest &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.memberIds, memberIds) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.teamId, teamId) || other.teamId == teamId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    description,
    id,
    const DeepCollectionEquality().hash(memberIds),
    name,
    teamId,
  );

  @override
  String toString() {
    return 'CreateUserGroupRequest(description: $description, id: $id, memberIds: $memberIds, name: $name, teamId: $teamId)';
  }
}

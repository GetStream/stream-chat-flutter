// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feeds_bookmark_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedsBookmarkResponse {
  String? get activityId;
  DateTime get createdAt;
  Map<String, Object?>? get custom;
  String get objectId;
  String get objectType;
  DateTime get updatedAt;
  UserResponse get user;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedsBookmarkResponse &&
            (identical(other.activityId, activityId) || other.activityId == activityId) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.objectId, objectId) || other.objectId == objectId) &&
            (identical(other.objectType, objectType) || other.objectType == objectType) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    activityId,
    createdAt,
    const DeepCollectionEquality().hash(custom),
    objectId,
    objectType,
    updatedAt,
    user,
  );

  @override
  String toString() {
    return 'FeedsBookmarkResponse(activityId: $activityId, createdAt: $createdAt, custom: $custom, objectId: $objectId, objectType: $objectType, updatedAt: $updatedAt, user: $user)';
  }
}

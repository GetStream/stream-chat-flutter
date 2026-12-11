// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feeds_reaction_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedsReactionResponse {
  String get activityId;
  String? get commentId;
  DateTime get createdAt;
  Map<String, Object?>? get custom;
  String get type;
  DateTime get updatedAt;
  UserResponse get user;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedsReactionResponse &&
            (identical(other.activityId, activityId) || other.activityId == activityId) &&
            (identical(other.commentId, commentId) || other.commentId == commentId) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    activityId,
    commentId,
    createdAt,
    const DeepCollectionEquality().hash(custom),
    type,
    updatedAt,
    user,
  );

  @override
  String toString() {
    return 'FeedsReactionResponse(activityId: $activityId, commentId: $commentId, createdAt: $createdAt, custom: $custom, type: $type, updatedAt: $updatedAt, user: $user)';
  }
}

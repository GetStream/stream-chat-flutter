// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enriched_reaction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EnrichedReaction {
  String get activityId;
  Map<String, int>? get childrenCounts;
  String? get createdAt;
  Map<String, Object?>? get data;
  String? get id;
  String get kind;
  Map<String, List<EnrichedReaction>>? get latestChildren;
  Map<String, List<EnrichedReaction>>? get ownChildren;
  String? get parent;
  List<String>? get targetFeeds;
  String? get updatedAt;
  Data? get user;
  String get userId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EnrichedReaction &&
            (identical(other.activityId, activityId) || other.activityId == activityId) &&
            const DeepCollectionEquality().equals(
              other.childrenCounts,
              childrenCounts,
            ) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.data, data) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            const DeepCollectionEquality().equals(
              other.latestChildren,
              latestChildren,
            ) &&
            const DeepCollectionEquality().equals(
              other.ownChildren,
              ownChildren,
            ) &&
            (identical(other.parent, parent) || other.parent == parent) &&
            const DeepCollectionEquality().equals(
              other.targetFeeds,
              targetFeeds,
            ) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    activityId,
    const DeepCollectionEquality().hash(childrenCounts),
    createdAt,
    const DeepCollectionEquality().hash(data),
    id,
    kind,
    const DeepCollectionEquality().hash(latestChildren),
    const DeepCollectionEquality().hash(ownChildren),
    parent,
    const DeepCollectionEquality().hash(targetFeeds),
    updatedAt,
    user,
    userId,
  );

  @override
  String toString() {
    return 'EnrichedReaction(activityId: $activityId, childrenCounts: $childrenCounts, createdAt: $createdAt, data: $data, id: $id, kind: $kind, latestChildren: $latestChildren, ownChildren: $ownChildren, parent: $parent, targetFeeds: $targetFeeds, updatedAt: $updatedAt, user: $user, userId: $userId)';
  }
}

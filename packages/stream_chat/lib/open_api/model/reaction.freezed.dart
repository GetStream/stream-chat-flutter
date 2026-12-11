// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reaction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Reaction {
  String get activityId;
  Map<String, Object?>? get childrenCounts;
  DateTime get createdAt;
  Map<String, Object?>? get data;
  DateTime? get deletedAt;
  String? get id;
  String get kind;
  Map<String, List<Reaction>>? get latestChildren;
  Map<String, Object?>? get moderation;
  Map<String, List<Reaction>>? get ownChildren;
  String? get parent;
  double? get score;
  List<String>? get targetFeeds;
  Map<String, Object?>? get targetFeedsExtraData;
  DateTime get updatedAt;
  User? get user;
  String get userId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Reaction &&
            (identical(other.activityId, activityId) || other.activityId == activityId) &&
            const DeepCollectionEquality().equals(
              other.childrenCounts,
              childrenCounts,
            ) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.data, data) &&
            (identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            const DeepCollectionEquality().equals(
              other.latestChildren,
              latestChildren,
            ) &&
            const DeepCollectionEquality().equals(
              other.moderation,
              moderation,
            ) &&
            const DeepCollectionEquality().equals(
              other.ownChildren,
              ownChildren,
            ) &&
            (identical(other.parent, parent) || other.parent == parent) &&
            (identical(other.score, score) || other.score == score) &&
            const DeepCollectionEquality().equals(
              other.targetFeeds,
              targetFeeds,
            ) &&
            const DeepCollectionEquality().equals(
              other.targetFeedsExtraData,
              targetFeedsExtraData,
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
    deletedAt,
    id,
    kind,
    const DeepCollectionEquality().hash(latestChildren),
    const DeepCollectionEquality().hash(moderation),
    const DeepCollectionEquality().hash(ownChildren),
    parent,
    score,
    const DeepCollectionEquality().hash(targetFeeds),
    const DeepCollectionEquality().hash(targetFeedsExtraData),
    updatedAt,
    user,
    userId,
  );

  @override
  String toString() {
    return 'Reaction(activityId: $activityId, childrenCounts: $childrenCounts, createdAt: $createdAt, data: $data, deletedAt: $deletedAt, id: $id, kind: $kind, latestChildren: $latestChildren, moderation: $moderation, ownChildren: $ownChildren, parent: $parent, score: $score, targetFeeds: $targetFeeds, targetFeedsExtraData: $targetFeedsExtraData, updatedAt: $updatedAt, user: $user, userId: $userId)';
  }
}

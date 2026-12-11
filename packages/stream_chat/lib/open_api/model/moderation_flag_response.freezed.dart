// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moderation_flag_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ModerationFlagResponse {
  DateTime? get contentPublishedAt;
  DateTime get createdAt;
  Map<String, Object?>? get custom;
  String? get entityCreatorId;
  String get entityId;
  String get entityType;
  String? get id;
  List<String>? get labels;
  ModerationPayloadResponse? get moderationPayload;
  String? get reason;
  List<Map<String, Object?>> get result;
  ReviewQueueItemResponse? get reviewQueueItem;
  String? get reviewQueueItemId;
  String get type;
  DateTime get updatedAt;
  UserResponse? get user;
  String get userId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ModerationFlagResponse &&
            (identical(other.contentPublishedAt, contentPublishedAt) ||
                other.contentPublishedAt == contentPublishedAt) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.entityCreatorId, entityCreatorId) || other.entityCreatorId == entityCreatorId) &&
            (identical(other.entityId, entityId) || other.entityId == entityId) &&
            (identical(other.entityType, entityType) || other.entityType == entityType) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.labels, labels) &&
            (identical(other.moderationPayload, moderationPayload) || other.moderationPayload == moderationPayload) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            const DeepCollectionEquality().equals(other.result, result) &&
            (identical(other.reviewQueueItem, reviewQueueItem) || other.reviewQueueItem == reviewQueueItem) &&
            (identical(other.reviewQueueItemId, reviewQueueItemId) || other.reviewQueueItemId == reviewQueueItemId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    contentPublishedAt,
    createdAt,
    const DeepCollectionEquality().hash(custom),
    entityCreatorId,
    entityId,
    entityType,
    id,
    const DeepCollectionEquality().hash(labels),
    moderationPayload,
    reason,
    const DeepCollectionEquality().hash(result),
    reviewQueueItem,
    reviewQueueItemId,
    type,
    updatedAt,
    user,
    userId,
  );

  @override
  String toString() {
    return 'ModerationFlagResponse(contentPublishedAt: $contentPublishedAt, createdAt: $createdAt, custom: $custom, entityCreatorId: $entityCreatorId, entityId: $entityId, entityType: $entityType, id: $id, labels: $labels, moderationPayload: $moderationPayload, reason: $reason, result: $result, reviewQueueItem: $reviewQueueItem, reviewQueueItemId: $reviewQueueItemId, type: $type, updatedAt: $updatedAt, user: $user, userId: $userId)';
  }
}

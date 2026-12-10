// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_log_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActionLogResponse {
  AgentRecommendationResponse? get agentRecommendation;
  List<String> get aiProviders;
  DateTime get createdAt;
  Map<String, Object?> get custom;
  String get id;
  String get reason;
  String get reporterType;
  ReviewQueueItemResponse? get reviewQueueItem;
  UserResponse? get targetUser;
  String get targetUserId;
  String get type;
  UserResponse? get user;
  String get userId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActionLogResponse &&
            (identical(other.agentRecommendation, agentRecommendation) ||
                other.agentRecommendation == agentRecommendation) &&
            const DeepCollectionEquality().equals(
              other.aiProviders,
              aiProviders,
            ) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.reporterType, reporterType) || other.reporterType == reporterType) &&
            (identical(other.reviewQueueItem, reviewQueueItem) || other.reviewQueueItem == reviewQueueItem) &&
            (identical(other.targetUser, targetUser) || other.targetUser == targetUser) &&
            (identical(other.targetUserId, targetUserId) || other.targetUserId == targetUserId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    agentRecommendation,
    const DeepCollectionEquality().hash(aiProviders),
    createdAt,
    const DeepCollectionEquality().hash(custom),
    id,
    reason,
    reporterType,
    reviewQueueItem,
    targetUser,
    targetUserId,
    type,
    user,
    userId,
  );

  @override
  String toString() {
    return 'ActionLogResponse(agentRecommendation: $agentRecommendation, aiProviders: $aiProviders, createdAt: $createdAt, custom: $custom, id: $id, reason: $reason, reporterType: $reporterType, reviewQueueItem: $reviewQueueItem, targetUser: $targetUser, targetUserId: $targetUserId, type: $type, user: $user, userId: $userId)';
  }
}

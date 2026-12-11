// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_log_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActionLogResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ActionLogResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActionLogResponse &&
            (identical(other.agentRecommendation, _this.agentRecommendation) ||
                other.agentRecommendation == _this.agentRecommendation) &&
            const DeepCollectionEquality().equals(
              other.aiProviders,
              _this.aiProviders,
            ) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.reason, _this.reason) || other.reason == _this.reason) &&
            (identical(other.reporterType, _this.reporterType) || other.reporterType == _this.reporterType) &&
            (identical(other.reviewQueueItem, _this.reviewQueueItem) ||
                other.reviewQueueItem == _this.reviewQueueItem) &&
            (identical(other.targetUser, _this.targetUser) || other.targetUser == _this.targetUser) &&
            (identical(other.targetUserId, _this.targetUserId) || other.targetUserId == _this.targetUserId) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as ActionLogResponse;
    return Object.hash(
      runtimeType,
      _this.agentRecommendation,
      const DeepCollectionEquality().hash(_this.aiProviders),
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.id,
      _this.reason,
      _this.reporterType,
      _this.reviewQueueItem,
      _this.targetUser,
      _this.targetUserId,
      _this.type,
      _this.user,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as ActionLogResponse;
    return 'ActionLogResponse(agentRecommendation: ${_this.agentRecommendation}, aiProviders: ${_this.aiProviders}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, id: ${_this.id}, reason: ${_this.reason}, reporterType: ${_this.reporterType}, reviewQueueItem: ${_this.reviewQueueItem}, targetUser: ${_this.targetUser}, targetUserId: ${_this.targetUserId}, type: ${_this.type}, user: ${_this.user}, userId: ${_this.userId})';
  }
}

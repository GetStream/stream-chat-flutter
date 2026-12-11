// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_queue_item_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReviewQueueItemResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ReviewQueueItemResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReviewQueueItemResponse &&
            const DeepCollectionEquality().equals(
              other.actions,
              _this.actions,
            ) &&
            (identical(other.activity, _this.activity) || other.activity == _this.activity) &&
            (identical(other.agentReview, _this.agentReview) || other.agentReview == _this.agentReview) &&
            (identical(other.aiTextSeverity, _this.aiTextSeverity) || other.aiTextSeverity == _this.aiTextSeverity) &&
            (identical(other.appeal, _this.appeal) || other.appeal == _this.appeal) &&
            (identical(other.assignedTo, _this.assignedTo) || other.assignedTo == _this.assignedTo) &&
            const DeepCollectionEquality().equals(other.bans, _this.bans) &&
            (identical(other.call, _this.call) || other.call == _this.call) &&
            (identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt) &&
            (identical(other.confidenceScore, _this.confidenceScore) ||
                other.confidenceScore == _this.confidenceScore) &&
            (identical(other.configKey, _this.configKey) || other.configKey == _this.configKey) &&
            (identical(other.countryCode, _this.countryCode) || other.countryCode == _this.countryCode) &&
            const DeepCollectionEquality().equals(
              other.countryCodes,
              _this.countryCodes,
            ) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.entityCreator, _this.entityCreator) || other.entityCreator == _this.entityCreator) &&
            (identical(other.entityCreatorId, _this.entityCreatorId) ||
                other.entityCreatorId == _this.entityCreatorId) &&
            (identical(other.entityId, _this.entityId) || other.entityId == _this.entityId) &&
            (identical(other.entityType, _this.entityType) || other.entityType == _this.entityType) &&
            (identical(other.escalated, _this.escalated) || other.escalated == _this.escalated) &&
            (identical(other.escalatedAt, _this.escalatedAt) || other.escalatedAt == _this.escalatedAt) &&
            (identical(other.escalatedBy, _this.escalatedBy) || other.escalatedBy == _this.escalatedBy) &&
            (identical(other.escalationMetadata, _this.escalationMetadata) ||
                other.escalationMetadata == _this.escalationMetadata) &&
            const DeepCollectionEquality().equals(
              other.falsePositiveFlags,
              _this.falsePositiveFlags,
            ) &&
            (identical(other.feedsV2Activity, _this.feedsV2Activity) ||
                other.feedsV2Activity == _this.feedsV2Activity) &&
            (identical(other.feedsV2Reaction, _this.feedsV2Reaction) ||
                other.feedsV2Reaction == _this.feedsV2Reaction) &&
            (identical(other.feedsV3Activity, _this.feedsV3Activity) ||
                other.feedsV3Activity == _this.feedsV3Activity) &&
            (identical(other.feedsV3Comment, _this.feedsV3Comment) || other.feedsV3Comment == _this.feedsV3Comment) &&
            const DeepCollectionEquality().equals(other.flags, _this.flags) &&
            (identical(other.flagsCount, _this.flagsCount) || other.flagsCount == _this.flagsCount) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            const DeepCollectionEquality().equals(
              other.languages,
              _this.languages,
            ) &&
            (identical(
                  other.latestModeratorAction,
                  _this.latestModeratorAction,
                ) ||
                other.latestModeratorAction == _this.latestModeratorAction) &&
            (identical(other.mediaDisplay, _this.mediaDisplay) || other.mediaDisplay == _this.mediaDisplay) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.moderationPayload, _this.moderationPayload) ||
                other.moderationPayload == _this.moderationPayload) &&
            (identical(other.poll, _this.poll) || other.poll == _this.poll) &&
            (identical(other.reaction, _this.reaction) || other.reaction == _this.reaction) &&
            (identical(other.recommendedAction, _this.recommendedAction) ||
                other.recommendedAction == _this.recommendedAction) &&
            (identical(other.reviewedAt, _this.reviewedAt) || other.reviewedAt == _this.reviewedAt) &&
            (identical(other.reviewedBy, _this.reviewedBy) || other.reviewedBy == _this.reviewedBy) &&
            (identical(other.severity, _this.severity) || other.severity == _this.severity) &&
            (identical(other.status, _this.status) || other.status == _this.status) &&
            const DeepCollectionEquality().equals(other.teams, _this.teams) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
  }

  @override
  int get hashCode {
    final _this = this as ReviewQueueItemResponse;
    return Object.hashAll([
      runtimeType,
      const DeepCollectionEquality().hash(_this.actions),
      _this.activity,
      _this.agentReview,
      _this.aiTextSeverity,
      _this.appeal,
      _this.assignedTo,
      const DeepCollectionEquality().hash(_this.bans),
      _this.call,
      _this.completedAt,
      _this.confidenceScore,
      _this.configKey,
      _this.countryCode,
      const DeepCollectionEquality().hash(_this.countryCodes),
      _this.createdAt,
      _this.entityCreator,
      _this.entityCreatorId,
      _this.entityId,
      _this.entityType,
      _this.escalated,
      _this.escalatedAt,
      _this.escalatedBy,
      _this.escalationMetadata,
      const DeepCollectionEquality().hash(_this.falsePositiveFlags),
      _this.feedsV2Activity,
      _this.feedsV2Reaction,
      _this.feedsV3Activity,
      _this.feedsV3Comment,
      const DeepCollectionEquality().hash(_this.flags),
      _this.flagsCount,
      _this.id,
      const DeepCollectionEquality().hash(_this.languages),
      _this.latestModeratorAction,
      _this.mediaDisplay,
      _this.message,
      _this.moderationPayload,
      _this.poll,
      _this.reaction,
      _this.recommendedAction,
      _this.reviewedAt,
      _this.reviewedBy,
      _this.severity,
      _this.status,
      const DeepCollectionEquality().hash(_this.teams),
      _this.updatedAt,
    ]);
  }

  @override
  String toString() {
    final _this = this as ReviewQueueItemResponse;
    return 'ReviewQueueItemResponse(actions: ${_this.actions}, activity: ${_this.activity}, agentReview: ${_this.agentReview}, aiTextSeverity: ${_this.aiTextSeverity}, appeal: ${_this.appeal}, assignedTo: ${_this.assignedTo}, bans: ${_this.bans}, call: ${_this.call}, completedAt: ${_this.completedAt}, confidenceScore: ${_this.confidenceScore}, configKey: ${_this.configKey}, countryCode: ${_this.countryCode}, countryCodes: ${_this.countryCodes}, createdAt: ${_this.createdAt}, entityCreator: ${_this.entityCreator}, entityCreatorId: ${_this.entityCreatorId}, entityId: ${_this.entityId}, entityType: ${_this.entityType}, escalated: ${_this.escalated}, escalatedAt: ${_this.escalatedAt}, escalatedBy: ${_this.escalatedBy}, escalationMetadata: ${_this.escalationMetadata}, falsePositiveFlags: ${_this.falsePositiveFlags}, feedsV2Activity: ${_this.feedsV2Activity}, feedsV2Reaction: ${_this.feedsV2Reaction}, feedsV3Activity: ${_this.feedsV3Activity}, feedsV3Comment: ${_this.feedsV3Comment}, flags: ${_this.flags}, flagsCount: ${_this.flagsCount}, id: ${_this.id}, languages: ${_this.languages}, latestModeratorAction: ${_this.latestModeratorAction}, mediaDisplay: ${_this.mediaDisplay}, message: ${_this.message}, moderationPayload: ${_this.moderationPayload}, poll: ${_this.poll}, reaction: ${_this.reaction}, recommendedAction: ${_this.recommendedAction}, reviewedAt: ${_this.reviewedAt}, reviewedBy: ${_this.reviewedBy}, severity: ${_this.severity}, status: ${_this.status}, teams: ${_this.teams}, updatedAt: ${_this.updatedAt})';
  }
}

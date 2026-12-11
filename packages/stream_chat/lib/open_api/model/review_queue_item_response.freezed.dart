// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_queue_item_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReviewQueueItemResponse {
  List<ActionLogResponse> get actions;
  EnrichedActivity? get activity;
  AgentReviewSummaryResponse? get agentReview;
  String get aiTextSeverity;
  AppealItemResponse? get appeal;
  UserResponse? get assignedTo;
  List<BanInfoResponse> get bans;
  ModerationCallResponse? get call;
  DateTime? get completedAt;
  double? get confidenceScore;
  String? get configKey;
  String? get countryCode;
  List<String>? get countryCodes;
  DateTime get createdAt;
  EntityCreatorResponse? get entityCreator;
  String? get entityCreatorId;
  String get entityId;
  String get entityType;
  bool get escalated;
  DateTime? get escalatedAt;
  String? get escalatedBy;
  EscalationMetadata? get escalationMetadata;
  List<String>? get falsePositiveFlags;
  EnrichedActivity? get feedsV2Activity;
  Reaction? get feedsV2Reaction;
  FeedsV3ActivityResponse? get feedsV3Activity;
  FeedsV3CommentResponse? get feedsV3Comment;
  List<ModerationFlagResponse> get flags;
  int get flagsCount;
  String get id;
  List<String> get languages;
  String get latestModeratorAction;
  MediaDisplayResponse get mediaDisplay;
  ChatMessageResponse? get message;
  ModerationPayloadResponse? get moderationPayload;
  PollResponseData? get poll;
  Reaction? get reaction;
  String get recommendedAction;
  DateTime? get reviewedAt;
  String get reviewedBy;
  int get severity;
  String get status;
  List<String>? get teams;
  DateTime get updatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReviewQueueItemResponse &&
            const DeepCollectionEquality().equals(other.actions, actions) &&
            (identical(other.activity, activity) || other.activity == activity) &&
            (identical(other.agentReview, agentReview) || other.agentReview == agentReview) &&
            (identical(other.aiTextSeverity, aiTextSeverity) || other.aiTextSeverity == aiTextSeverity) &&
            (identical(other.appeal, appeal) || other.appeal == appeal) &&
            (identical(other.assignedTo, assignedTo) || other.assignedTo == assignedTo) &&
            const DeepCollectionEquality().equals(other.bans, bans) &&
            (identical(other.call, call) || other.call == call) &&
            (identical(other.completedAt, completedAt) || other.completedAt == completedAt) &&
            (identical(other.confidenceScore, confidenceScore) || other.confidenceScore == confidenceScore) &&
            (identical(other.configKey, configKey) || other.configKey == configKey) &&
            (identical(other.countryCode, countryCode) || other.countryCode == countryCode) &&
            const DeepCollectionEquality().equals(
              other.countryCodes,
              countryCodes,
            ) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.entityCreator, entityCreator) || other.entityCreator == entityCreator) &&
            (identical(other.entityCreatorId, entityCreatorId) || other.entityCreatorId == entityCreatorId) &&
            (identical(other.entityId, entityId) || other.entityId == entityId) &&
            (identical(other.entityType, entityType) || other.entityType == entityType) &&
            (identical(other.escalated, escalated) || other.escalated == escalated) &&
            (identical(other.escalatedAt, escalatedAt) || other.escalatedAt == escalatedAt) &&
            (identical(other.escalatedBy, escalatedBy) || other.escalatedBy == escalatedBy) &&
            (identical(other.escalationMetadata, escalationMetadata) ||
                other.escalationMetadata == escalationMetadata) &&
            const DeepCollectionEquality().equals(
              other.falsePositiveFlags,
              falsePositiveFlags,
            ) &&
            (identical(other.feedsV2Activity, feedsV2Activity) || other.feedsV2Activity == feedsV2Activity) &&
            (identical(other.feedsV2Reaction, feedsV2Reaction) || other.feedsV2Reaction == feedsV2Reaction) &&
            (identical(other.feedsV3Activity, feedsV3Activity) || other.feedsV3Activity == feedsV3Activity) &&
            (identical(other.feedsV3Comment, feedsV3Comment) || other.feedsV3Comment == feedsV3Comment) &&
            const DeepCollectionEquality().equals(other.flags, flags) &&
            (identical(other.flagsCount, flagsCount) || other.flagsCount == flagsCount) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.languages, languages) &&
            (identical(other.latestModeratorAction, latestModeratorAction) ||
                other.latestModeratorAction == latestModeratorAction) &&
            (identical(other.mediaDisplay, mediaDisplay) || other.mediaDisplay == mediaDisplay) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.moderationPayload, moderationPayload) || other.moderationPayload == moderationPayload) &&
            (identical(other.poll, poll) || other.poll == poll) &&
            (identical(other.reaction, reaction) || other.reaction == reaction) &&
            (identical(other.recommendedAction, recommendedAction) || other.recommendedAction == recommendedAction) &&
            (identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt) &&
            (identical(other.reviewedBy, reviewedBy) || other.reviewedBy == reviewedBy) &&
            (identical(other.severity, severity) || other.severity == severity) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other.teams, teams) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    const DeepCollectionEquality().hash(actions),
    activity,
    agentReview,
    aiTextSeverity,
    appeal,
    assignedTo,
    const DeepCollectionEquality().hash(bans),
    call,
    completedAt,
    confidenceScore,
    configKey,
    countryCode,
    const DeepCollectionEquality().hash(countryCodes),
    createdAt,
    entityCreator,
    entityCreatorId,
    entityId,
    entityType,
    escalated,
    escalatedAt,
    escalatedBy,
    escalationMetadata,
    const DeepCollectionEquality().hash(falsePositiveFlags),
    feedsV2Activity,
    feedsV2Reaction,
    feedsV3Activity,
    feedsV3Comment,
    const DeepCollectionEquality().hash(flags),
    flagsCount,
    id,
    const DeepCollectionEquality().hash(languages),
    latestModeratorAction,
    mediaDisplay,
    message,
    moderationPayload,
    poll,
    reaction,
    recommendedAction,
    reviewedAt,
    reviewedBy,
    severity,
    status,
    const DeepCollectionEquality().hash(teams),
    updatedAt,
  ]);

  @override
  String toString() {
    return 'ReviewQueueItemResponse(actions: $actions, activity: $activity, agentReview: $agentReview, aiTextSeverity: $aiTextSeverity, appeal: $appeal, assignedTo: $assignedTo, bans: $bans, call: $call, completedAt: $completedAt, confidenceScore: $confidenceScore, configKey: $configKey, countryCode: $countryCode, countryCodes: $countryCodes, createdAt: $createdAt, entityCreator: $entityCreator, entityCreatorId: $entityCreatorId, entityId: $entityId, entityType: $entityType, escalated: $escalated, escalatedAt: $escalatedAt, escalatedBy: $escalatedBy, escalationMetadata: $escalationMetadata, falsePositiveFlags: $falsePositiveFlags, feedsV2Activity: $feedsV2Activity, feedsV2Reaction: $feedsV2Reaction, feedsV3Activity: $feedsV3Activity, feedsV3Comment: $feedsV3Comment, flags: $flags, flagsCount: $flagsCount, id: $id, languages: $languages, latestModeratorAction: $latestModeratorAction, mediaDisplay: $mediaDisplay, message: $message, moderationPayload: $moderationPayload, poll: $poll, reaction: $reaction, recommendedAction: $recommendedAction, reviewedAt: $reviewedAt, reviewedBy: $reviewedBy, severity: $severity, status: $status, teams: $teams, updatedAt: $updatedAt)';
  }
}

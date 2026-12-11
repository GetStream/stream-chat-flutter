// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appeal_item_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppealItemResponse {
  List<ActionLogResponse>? get actions;
  String? get aiTextSeverity;
  String get appealReason;
  String? get appealReasonLanguage;
  List<String>? get attachments;
  String? get channelCid;
  String? get configKey;
  DateTime get createdAt;
  String? get decisionReason;
  ModerationPayload? get entityContent;
  String get entityId;
  String get entityType;
  List<String>? get flagLabels;
  List<String>? get flagTypes;
  List<ModerationFlagResponse>? get flags;
  String get id;
  List<String>? get languages;
  ActionLogResponse? get moderationAction;
  ActionLogResponse? get originalModerationAction;
  String? get recommendedAction;
  String? get reviewQueueItemId;
  int? get severity;
  String get status;
  DateTime get updatedAt;
  UserResponse? get user;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppealItemResponse &&
            const DeepCollectionEquality().equals(other.actions, actions) &&
            (identical(other.aiTextSeverity, aiTextSeverity) || other.aiTextSeverity == aiTextSeverity) &&
            (identical(other.appealReason, appealReason) || other.appealReason == appealReason) &&
            (identical(other.appealReasonLanguage, appealReasonLanguage) ||
                other.appealReasonLanguage == appealReasonLanguage) &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            (identical(other.channelCid, channelCid) || other.channelCid == channelCid) &&
            (identical(other.configKey, configKey) || other.configKey == configKey) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.decisionReason, decisionReason) || other.decisionReason == decisionReason) &&
            (identical(other.entityContent, entityContent) || other.entityContent == entityContent) &&
            (identical(other.entityId, entityId) || other.entityId == entityId) &&
            (identical(other.entityType, entityType) || other.entityType == entityType) &&
            const DeepCollectionEquality().equals(
              other.flagLabels,
              flagLabels,
            ) &&
            const DeepCollectionEquality().equals(other.flagTypes, flagTypes) &&
            const DeepCollectionEquality().equals(other.flags, flags) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.languages, languages) &&
            (identical(other.moderationAction, moderationAction) || other.moderationAction == moderationAction) &&
            (identical(
                  other.originalModerationAction,
                  originalModerationAction,
                ) ||
                other.originalModerationAction == originalModerationAction) &&
            (identical(other.recommendedAction, recommendedAction) || other.recommendedAction == recommendedAction) &&
            (identical(other.reviewQueueItemId, reviewQueueItemId) || other.reviewQueueItemId == reviewQueueItemId) &&
            (identical(other.severity, severity) || other.severity == severity) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    const DeepCollectionEquality().hash(actions),
    aiTextSeverity,
    appealReason,
    appealReasonLanguage,
    const DeepCollectionEquality().hash(attachments),
    channelCid,
    configKey,
    createdAt,
    decisionReason,
    entityContent,
    entityId,
    entityType,
    const DeepCollectionEquality().hash(flagLabels),
    const DeepCollectionEquality().hash(flagTypes),
    const DeepCollectionEquality().hash(flags),
    id,
    const DeepCollectionEquality().hash(languages),
    moderationAction,
    originalModerationAction,
    recommendedAction,
    reviewQueueItemId,
    severity,
    status,
    updatedAt,
    user,
  ]);

  @override
  String toString() {
    return 'AppealItemResponse(actions: $actions, aiTextSeverity: $aiTextSeverity, appealReason: $appealReason, appealReasonLanguage: $appealReasonLanguage, attachments: $attachments, channelCid: $channelCid, configKey: $configKey, createdAt: $createdAt, decisionReason: $decisionReason, entityContent: $entityContent, entityId: $entityId, entityType: $entityType, flagLabels: $flagLabels, flagTypes: $flagTypes, flags: $flags, id: $id, languages: $languages, moderationAction: $moderationAction, originalModerationAction: $originalModerationAction, recommendedAction: $recommendedAction, reviewQueueItemId: $reviewQueueItemId, severity: $severity, status: $status, updatedAt: $updatedAt, user: $user)';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_moderation_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageModerationResult {
  String get action;
  ModerationResponse? get aiModerationResponse;
  String? get blockedWord;
  String? get blocklistName;
  DateTime get createdAt;
  String get messageId;
  String? get moderatedBy;
  Thresholds? get moderationThresholds;
  DateTime get updatedAt;
  bool get userBadKarma;
  double get userKarma;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageModerationResult &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.aiModerationResponse, aiModerationResponse) ||
                other.aiModerationResponse == aiModerationResponse) &&
            (identical(other.blockedWord, blockedWord) || other.blockedWord == blockedWord) &&
            (identical(other.blocklistName, blocklistName) || other.blocklistName == blocklistName) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.messageId, messageId) || other.messageId == messageId) &&
            (identical(other.moderatedBy, moderatedBy) || other.moderatedBy == moderatedBy) &&
            (identical(other.moderationThresholds, moderationThresholds) ||
                other.moderationThresholds == moderationThresholds) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.userBadKarma, userBadKarma) || other.userBadKarma == userBadKarma) &&
            (identical(other.userKarma, userKarma) || other.userKarma == userKarma));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    action,
    aiModerationResponse,
    blockedWord,
    blocklistName,
    createdAt,
    messageId,
    moderatedBy,
    moderationThresholds,
    updatedAt,
    userBadKarma,
    userKarma,
  );

  @override
  String toString() {
    return 'MessageModerationResult(action: $action, aiModerationResponse: $aiModerationResponse, blockedWord: $blockedWord, blocklistName: $blocklistName, createdAt: $createdAt, messageId: $messageId, moderatedBy: $moderatedBy, moderationThresholds: $moderationThresholds, updatedAt: $updatedAt, userBadKarma: $userBadKarma, userKarma: $userKarma)';
  }
}

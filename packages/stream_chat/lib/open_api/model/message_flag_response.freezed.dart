// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_flag_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageFlagResponse {
  DateTime? get approvedAt;
  DateTime get createdAt;
  bool get createdByAutomod;
  Map<String, Object?>? get custom;
  FlagDetailsResponse? get details;
  MessageResponse? get message;
  FlagFeedbackResponse? get moderationFeedback;
  MessageModerationResult? get moderationResult;
  String? get reason;
  DateTime? get rejectedAt;
  DateTime? get reviewedAt;
  UserResponse? get reviewedBy;
  DateTime get updatedAt;
  UserResponse? get user;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageFlagResponse &&
            (identical(other.approvedAt, approvedAt) || other.approvedAt == approvedAt) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.createdByAutomod, createdByAutomod) || other.createdByAutomod == createdByAutomod) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.details, details) || other.details == details) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.moderationFeedback, moderationFeedback) ||
                other.moderationFeedback == moderationFeedback) &&
            (identical(other.moderationResult, moderationResult) || other.moderationResult == moderationResult) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.rejectedAt, rejectedAt) || other.rejectedAt == rejectedAt) &&
            (identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt) &&
            (identical(other.reviewedBy, reviewedBy) || other.reviewedBy == reviewedBy) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    approvedAt,
    createdAt,
    createdByAutomod,
    const DeepCollectionEquality().hash(custom),
    details,
    message,
    moderationFeedback,
    moderationResult,
    reason,
    rejectedAt,
    reviewedAt,
    reviewedBy,
    updatedAt,
    user,
  );

  @override
  String toString() {
    return 'MessageFlagResponse(approvedAt: $approvedAt, createdAt: $createdAt, createdByAutomod: $createdByAutomod, custom: $custom, details: $details, message: $message, moderationFeedback: $moderationFeedback, moderationResult: $moderationResult, reason: $reason, rejectedAt: $rejectedAt, reviewedAt: $reviewedAt, reviewedBy: $reviewedBy, updatedAt: $updatedAt, user: $user)';
  }
}

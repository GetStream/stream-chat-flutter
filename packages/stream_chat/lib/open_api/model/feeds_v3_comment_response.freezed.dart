// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feeds_v3_comment_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedsV3CommentResponse {
  List<Attachment>? get attachments;
  int get bookmarkCount;
  double get confidenceScore;
  double? get controversyScore;
  DateTime get createdAt;
  Map<String, Object?>? get custom;
  DateTime? get deletedAt;
  int get downvoteCount;
  DateTime? get editedAt;
  bool get hidden;
  Map<String, String>? get i18n;
  String get id;
  List<FeedsReactionResponse>? get latestReactions;
  List<UserResponse> get mentionedUsers;
  ModerationV2Response? get moderation;
  String get objectId;
  String get objectType;
  List<FeedsReactionResponse> get ownReactions;
  String? get parentId;
  int get reactionCount;
  Map<String, FeedsReactionGroupResponse>? get reactionGroups;
  int get replyCount;
  int get score;
  CommentStatus get status;
  String? get text;
  DateTime get updatedAt;
  int get upvoteCount;
  UserResponse get user;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedsV3CommentResponse &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            (identical(other.bookmarkCount, bookmarkCount) || other.bookmarkCount == bookmarkCount) &&
            (identical(other.confidenceScore, confidenceScore) || other.confidenceScore == confidenceScore) &&
            (identical(other.controversyScore, controversyScore) || other.controversyScore == controversyScore) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt) &&
            (identical(other.downvoteCount, downvoteCount) || other.downvoteCount == downvoteCount) &&
            (identical(other.editedAt, editedAt) || other.editedAt == editedAt) &&
            (identical(other.hidden, hidden) || other.hidden == hidden) &&
            const DeepCollectionEquality().equals(other.i18n, i18n) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(
              other.latestReactions,
              latestReactions,
            ) &&
            const DeepCollectionEquality().equals(
              other.mentionedUsers,
              mentionedUsers,
            ) &&
            (identical(other.moderation, moderation) || other.moderation == moderation) &&
            (identical(other.objectId, objectId) || other.objectId == objectId) &&
            (identical(other.objectType, objectType) || other.objectType == objectType) &&
            const DeepCollectionEquality().equals(
              other.ownReactions,
              ownReactions,
            ) &&
            (identical(other.parentId, parentId) || other.parentId == parentId) &&
            (identical(other.reactionCount, reactionCount) || other.reactionCount == reactionCount) &&
            const DeepCollectionEquality().equals(
              other.reactionGroups,
              reactionGroups,
            ) &&
            (identical(other.replyCount, replyCount) || other.replyCount == replyCount) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.upvoteCount, upvoteCount) || other.upvoteCount == upvoteCount) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    const DeepCollectionEquality().hash(attachments),
    bookmarkCount,
    confidenceScore,
    controversyScore,
    createdAt,
    const DeepCollectionEquality().hash(custom),
    deletedAt,
    downvoteCount,
    editedAt,
    hidden,
    const DeepCollectionEquality().hash(i18n),
    id,
    const DeepCollectionEquality().hash(latestReactions),
    const DeepCollectionEquality().hash(mentionedUsers),
    moderation,
    objectId,
    objectType,
    const DeepCollectionEquality().hash(ownReactions),
    parentId,
    reactionCount,
    const DeepCollectionEquality().hash(reactionGroups),
    replyCount,
    score,
    status,
    text,
    updatedAt,
    upvoteCount,
    user,
  ]);

  @override
  String toString() {
    return 'FeedsV3CommentResponse(attachments: $attachments, bookmarkCount: $bookmarkCount, confidenceScore: $confidenceScore, controversyScore: $controversyScore, createdAt: $createdAt, custom: $custom, deletedAt: $deletedAt, downvoteCount: $downvoteCount, editedAt: $editedAt, hidden: $hidden, i18n: $i18n, id: $id, latestReactions: $latestReactions, mentionedUsers: $mentionedUsers, moderation: $moderation, objectId: $objectId, objectType: $objectType, ownReactions: $ownReactions, parentId: $parentId, reactionCount: $reactionCount, reactionGroups: $reactionGroups, replyCount: $replyCount, score: $score, status: $status, text: $text, updatedAt: $updatedAt, upvoteCount: $upvoteCount, user: $user)';
  }
}

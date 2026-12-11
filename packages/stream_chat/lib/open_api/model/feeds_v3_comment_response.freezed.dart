// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feeds_v3_comment_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedsV3CommentResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as FeedsV3CommentResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedsV3CommentResponse &&
            const DeepCollectionEquality().equals(
              other.attachments,
              _this.attachments,
            ) &&
            (identical(other.bookmarkCount, _this.bookmarkCount) || other.bookmarkCount == _this.bookmarkCount) &&
            (identical(other.confidenceScore, _this.confidenceScore) ||
                other.confidenceScore == _this.confidenceScore) &&
            (identical(other.controversyScore, _this.controversyScore) ||
                other.controversyScore == _this.controversyScore) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt) &&
            (identical(other.downvoteCount, _this.downvoteCount) || other.downvoteCount == _this.downvoteCount) &&
            (identical(other.editedAt, _this.editedAt) || other.editedAt == _this.editedAt) &&
            (identical(other.hidden, _this.hidden) || other.hidden == _this.hidden) &&
            const DeepCollectionEquality().equals(other.i18n, _this.i18n) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            const DeepCollectionEquality().equals(
              other.latestReactions,
              _this.latestReactions,
            ) &&
            const DeepCollectionEquality().equals(
              other.mentionedUsers,
              _this.mentionedUsers,
            ) &&
            (identical(other.moderation, _this.moderation) || other.moderation == _this.moderation) &&
            (identical(other.objectId, _this.objectId) || other.objectId == _this.objectId) &&
            (identical(other.objectType, _this.objectType) || other.objectType == _this.objectType) &&
            const DeepCollectionEquality().equals(
              other.ownReactions,
              _this.ownReactions,
            ) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.reactionCount, _this.reactionCount) || other.reactionCount == _this.reactionCount) &&
            const DeepCollectionEquality().equals(
              other.reactionGroups,
              _this.reactionGroups,
            ) &&
            (identical(other.replyCount, _this.replyCount) || other.replyCount == _this.replyCount) &&
            (identical(other.score, _this.score) || other.score == _this.score) &&
            (identical(other.status, _this.status) || other.status == _this.status) &&
            (identical(other.text, _this.text) || other.text == _this.text) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.upvoteCount, _this.upvoteCount) || other.upvoteCount == _this.upvoteCount) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as FeedsV3CommentResponse;
    return Object.hashAll([
      runtimeType,
      const DeepCollectionEquality().hash(_this.attachments),
      _this.bookmarkCount,
      _this.confidenceScore,
      _this.controversyScore,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.deletedAt,
      _this.downvoteCount,
      _this.editedAt,
      _this.hidden,
      const DeepCollectionEquality().hash(_this.i18n),
      _this.id,
      const DeepCollectionEquality().hash(_this.latestReactions),
      const DeepCollectionEquality().hash(_this.mentionedUsers),
      _this.moderation,
      _this.objectId,
      _this.objectType,
      const DeepCollectionEquality().hash(_this.ownReactions),
      _this.parentId,
      _this.reactionCount,
      const DeepCollectionEquality().hash(_this.reactionGroups),
      _this.replyCount,
      _this.score,
      _this.status,
      _this.text,
      _this.updatedAt,
      _this.upvoteCount,
      _this.user,
    ]);
  }

  @override
  String toString() {
    final _this = this as FeedsV3CommentResponse;
    return 'FeedsV3CommentResponse(attachments: ${_this.attachments}, bookmarkCount: ${_this.bookmarkCount}, confidenceScore: ${_this.confidenceScore}, controversyScore: ${_this.controversyScore}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, deletedAt: ${_this.deletedAt}, downvoteCount: ${_this.downvoteCount}, editedAt: ${_this.editedAt}, hidden: ${_this.hidden}, i18n: ${_this.i18n}, id: ${_this.id}, latestReactions: ${_this.latestReactions}, mentionedUsers: ${_this.mentionedUsers}, moderation: ${_this.moderation}, objectId: ${_this.objectId}, objectType: ${_this.objectType}, ownReactions: ${_this.ownReactions}, parentId: ${_this.parentId}, reactionCount: ${_this.reactionCount}, reactionGroups: ${_this.reactionGroups}, replyCount: ${_this.replyCount}, score: ${_this.score}, status: ${_this.status}, text: ${_this.text}, updatedAt: ${_this.updatedAt}, upvoteCount: ${_this.upvoteCount}, user: ${_this.user})';
  }
}

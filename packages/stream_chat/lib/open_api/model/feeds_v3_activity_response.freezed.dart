// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feeds_v3_activity_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedsV3ActivityResponse {
  List<Attachment> get attachments;
  int get bookmarkCount;
  Map<String, FeedsEnrichedCollectionResponse> get collections;
  int get commentCount;
  List<FeedsV3CommentResponse> get comments;
  DateTime get createdAt;
  FeedsFeedResponse? get currentFeed;
  Map<String, Object?> get custom;
  DateTime? get deletedAt;
  DateTime? get editedAt;
  DateTime? get expiresAt;
  List<String> get feeds;
  List<String> get filterTags;
  int? get friendReactionCount;
  List<FeedsReactionResponse>? get friendReactions;
  bool get hidden;
  Map<String, String>? get i18n;
  String get id;
  List<String> get interestTags;
  bool? get isRead;
  bool? get isSeen;
  bool? get isWatched;
  List<FeedsReactionResponse> get latestReactions;
  List<FeedsShareResponse>? get latestShares;
  FeedsActivityLocation? get location;
  List<UserResponse> get mentionedUsers;
  Map<String, int>? get metrics;
  ModerationV2Response? get moderation;
  String? get moderationAction;
  FeedsNotificationContext? get notificationContext;
  List<FeedsBookmarkResponse> get ownBookmarks;
  List<FeedsReactionResponse> get ownReactions;
  FeedsV3ActivityResponse? get parent;
  PollResponseData? get poll;
  int get popularity;
  bool get preview;
  int get reactionCount;
  Map<String, FeedsReactionGroupResponse> get reactionGroups;
  RestrictReplies get restrictReplies;
  double get score;
  Map<String, Object?>? get scoreVars;
  Map<String, Object?> get searchData;
  String? get selectorSource;
  int get shareCount;
  String? get text;
  String get type;
  DateTime get updatedAt;
  UserResponse get user;
  ActivityVisibility get visibility;
  String? get visibilityTag;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedsV3ActivityResponse &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            (identical(other.bookmarkCount, bookmarkCount) || other.bookmarkCount == bookmarkCount) &&
            const DeepCollectionEquality().equals(
              other.collections,
              collections,
            ) &&
            (identical(other.commentCount, commentCount) || other.commentCount == commentCount) &&
            const DeepCollectionEquality().equals(other.comments, comments) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.currentFeed, currentFeed) || other.currentFeed == currentFeed) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt) &&
            (identical(other.editedAt, editedAt) || other.editedAt == editedAt) &&
            (identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt) &&
            const DeepCollectionEquality().equals(other.feeds, feeds) &&
            const DeepCollectionEquality().equals(
              other.filterTags,
              filterTags,
            ) &&
            (identical(other.friendReactionCount, friendReactionCount) ||
                other.friendReactionCount == friendReactionCount) &&
            const DeepCollectionEquality().equals(
              other.friendReactions,
              friendReactions,
            ) &&
            (identical(other.hidden, hidden) || other.hidden == hidden) &&
            const DeepCollectionEquality().equals(other.i18n, i18n) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(
              other.interestTags,
              interestTags,
            ) &&
            (identical(other.isRead, isRead) || other.isRead == isRead) &&
            (identical(other.isSeen, isSeen) || other.isSeen == isSeen) &&
            (identical(other.isWatched, isWatched) || other.isWatched == isWatched) &&
            const DeepCollectionEquality().equals(
              other.latestReactions,
              latestReactions,
            ) &&
            const DeepCollectionEquality().equals(
              other.latestShares,
              latestShares,
            ) &&
            (identical(other.location, location) || other.location == location) &&
            const DeepCollectionEquality().equals(
              other.mentionedUsers,
              mentionedUsers,
            ) &&
            const DeepCollectionEquality().equals(other.metrics, metrics) &&
            (identical(other.moderation, moderation) || other.moderation == moderation) &&
            (identical(other.moderationAction, moderationAction) || other.moderationAction == moderationAction) &&
            (identical(other.notificationContext, notificationContext) ||
                other.notificationContext == notificationContext) &&
            const DeepCollectionEquality().equals(
              other.ownBookmarks,
              ownBookmarks,
            ) &&
            const DeepCollectionEquality().equals(
              other.ownReactions,
              ownReactions,
            ) &&
            (identical(other.parent, parent) || other.parent == parent) &&
            (identical(other.poll, poll) || other.poll == poll) &&
            (identical(other.popularity, popularity) || other.popularity == popularity) &&
            (identical(other.preview, preview) || other.preview == preview) &&
            (identical(other.reactionCount, reactionCount) || other.reactionCount == reactionCount) &&
            const DeepCollectionEquality().equals(
              other.reactionGroups,
              reactionGroups,
            ) &&
            (identical(other.restrictReplies, restrictReplies) || other.restrictReplies == restrictReplies) &&
            (identical(other.score, score) || other.score == score) &&
            const DeepCollectionEquality().equals(other.scoreVars, scoreVars) &&
            const DeepCollectionEquality().equals(
              other.searchData,
              searchData,
            ) &&
            (identical(other.selectorSource, selectorSource) || other.selectorSource == selectorSource) &&
            (identical(other.shareCount, shareCount) || other.shareCount == shareCount) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.visibility, visibility) || other.visibility == visibility) &&
            (identical(other.visibilityTag, visibilityTag) || other.visibilityTag == visibilityTag));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    const DeepCollectionEquality().hash(attachments),
    bookmarkCount,
    const DeepCollectionEquality().hash(collections),
    commentCount,
    const DeepCollectionEquality().hash(comments),
    createdAt,
    currentFeed,
    const DeepCollectionEquality().hash(custom),
    deletedAt,
    editedAt,
    expiresAt,
    const DeepCollectionEquality().hash(feeds),
    const DeepCollectionEquality().hash(filterTags),
    friendReactionCount,
    const DeepCollectionEquality().hash(friendReactions),
    hidden,
    const DeepCollectionEquality().hash(i18n),
    id,
    const DeepCollectionEquality().hash(interestTags),
    isRead,
    isSeen,
    isWatched,
    const DeepCollectionEquality().hash(latestReactions),
    const DeepCollectionEquality().hash(latestShares),
    location,
    const DeepCollectionEquality().hash(mentionedUsers),
    const DeepCollectionEquality().hash(metrics),
    moderation,
    moderationAction,
    notificationContext,
    const DeepCollectionEquality().hash(ownBookmarks),
    const DeepCollectionEquality().hash(ownReactions),
    parent,
    poll,
    popularity,
    preview,
    reactionCount,
    const DeepCollectionEquality().hash(reactionGroups),
    restrictReplies,
    score,
    const DeepCollectionEquality().hash(scoreVars),
    const DeepCollectionEquality().hash(searchData),
    selectorSource,
    shareCount,
    text,
    type,
    updatedAt,
    user,
    visibility,
    visibilityTag,
  ]);

  @override
  String toString() {
    return 'FeedsV3ActivityResponse(attachments: $attachments, bookmarkCount: $bookmarkCount, collections: $collections, commentCount: $commentCount, comments: $comments, createdAt: $createdAt, currentFeed: $currentFeed, custom: $custom, deletedAt: $deletedAt, editedAt: $editedAt, expiresAt: $expiresAt, feeds: $feeds, filterTags: $filterTags, friendReactionCount: $friendReactionCount, friendReactions: $friendReactions, hidden: $hidden, i18n: $i18n, id: $id, interestTags: $interestTags, isRead: $isRead, isSeen: $isSeen, isWatched: $isWatched, latestReactions: $latestReactions, latestShares: $latestShares, location: $location, mentionedUsers: $mentionedUsers, metrics: $metrics, moderation: $moderation, moderationAction: $moderationAction, notificationContext: $notificationContext, ownBookmarks: $ownBookmarks, ownReactions: $ownReactions, parent: $parent, poll: $poll, popularity: $popularity, preview: $preview, reactionCount: $reactionCount, reactionGroups: $reactionGroups, restrictReplies: $restrictReplies, score: $score, scoreVars: $scoreVars, searchData: $searchData, selectorSource: $selectorSource, shareCount: $shareCount, text: $text, type: $type, updatedAt: $updatedAt, user: $user, visibility: $visibility, visibilityTag: $visibilityTag)';
  }
}

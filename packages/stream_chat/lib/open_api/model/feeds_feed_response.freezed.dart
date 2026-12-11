// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feeds_feed_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedsFeedResponse {
  int get activityCount;
  DateTime get createdAt;
  UserResponse get createdBy;
  Map<String, Object?>? get custom;
  DateTime? get deletedAt;
  String get description;
  String get feed;
  List<String>? get filterTags;
  int get followerCount;
  int get followingCount;
  String get groupId;
  String get id;
  FeedsActivityLocation? get location;
  int get memberCount;
  String get name;
  int get pinCount;
  DateTime get updatedAt;
  FeedVisibility? get visibility;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedsFeedResponse &&
            (identical(other.activityCount, activityCount) || other.activityCount == activityCount) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.createdBy, createdBy) || other.createdBy == createdBy) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt) &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.feed, feed) || other.feed == feed) &&
            const DeepCollectionEquality().equals(
              other.filterTags,
              filterTags,
            ) &&
            (identical(other.followerCount, followerCount) || other.followerCount == followerCount) &&
            (identical(other.followingCount, followingCount) || other.followingCount == followingCount) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.location, location) || other.location == location) &&
            (identical(other.memberCount, memberCount) || other.memberCount == memberCount) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.pinCount, pinCount) || other.pinCount == pinCount) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.visibility, visibility) || other.visibility == visibility));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    activityCount,
    createdAt,
    createdBy,
    const DeepCollectionEquality().hash(custom),
    deletedAt,
    description,
    feed,
    const DeepCollectionEquality().hash(filterTags),
    followerCount,
    followingCount,
    groupId,
    id,
    location,
    memberCount,
    name,
    pinCount,
    updatedAt,
    visibility,
  );

  @override
  String toString() {
    return 'FeedsFeedResponse(activityCount: $activityCount, createdAt: $createdAt, createdBy: $createdBy, custom: $custom, deletedAt: $deletedAt, description: $description, feed: $feed, filterTags: $filterTags, followerCount: $followerCount, followingCount: $followingCount, groupId: $groupId, id: $id, location: $location, memberCount: $memberCount, name: $name, pinCount: $pinCount, updatedAt: $updatedAt, visibility: $visibility)';
  }
}

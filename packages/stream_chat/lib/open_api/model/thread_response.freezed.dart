// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'thread_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ThreadResponse {
  int get activeParticipantCount;
  ChannelResponse? get channel;
  String get channelCid;
  DateTime get createdAt;
  UserResponse? get createdBy;
  String get createdByUserId;
  Map<String, Object?> get custom;
  DateTime? get deletedAt;
  DateTime? get lastMessageAt;
  MessageResponse? get parentMessage;
  String get parentMessageId;
  int get participantCount;
  int get replyCount;
  List<ThreadParticipant>? get threadParticipants;
  String get title;
  DateTime get updatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ThreadResponse &&
            (identical(other.activeParticipantCount, activeParticipantCount) ||
                other.activeParticipantCount == activeParticipantCount) &&
            (identical(other.channel, channel) || other.channel == channel) &&
            (identical(other.channelCid, channelCid) || other.channelCid == channelCid) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.createdBy, createdBy) || other.createdBy == createdBy) &&
            (identical(other.createdByUserId, createdByUserId) || other.createdByUserId == createdByUserId) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt) &&
            (identical(other.lastMessageAt, lastMessageAt) || other.lastMessageAt == lastMessageAt) &&
            (identical(other.parentMessage, parentMessage) || other.parentMessage == parentMessage) &&
            (identical(other.parentMessageId, parentMessageId) || other.parentMessageId == parentMessageId) &&
            (identical(other.participantCount, participantCount) || other.participantCount == participantCount) &&
            (identical(other.replyCount, replyCount) || other.replyCount == replyCount) &&
            const DeepCollectionEquality().equals(
              other.threadParticipants,
              threadParticipants,
            ) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    activeParticipantCount,
    channel,
    channelCid,
    createdAt,
    createdBy,
    createdByUserId,
    const DeepCollectionEquality().hash(custom),
    deletedAt,
    lastMessageAt,
    parentMessage,
    parentMessageId,
    participantCount,
    replyCount,
    const DeepCollectionEquality().hash(threadParticipants),
    title,
    updatedAt,
  );

  @override
  String toString() {
    return 'ThreadResponse(activeParticipantCount: $activeParticipantCount, channel: $channel, channelCid: $channelCid, createdAt: $createdAt, createdBy: $createdBy, createdByUserId: $createdByUserId, custom: $custom, deletedAt: $deletedAt, lastMessageAt: $lastMessageAt, parentMessage: $parentMessage, parentMessageId: $parentMessageId, participantCount: $participantCount, replyCount: $replyCount, threadParticipants: $threadParticipants, title: $title, updatedAt: $updatedAt)';
  }
}

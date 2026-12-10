// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_read_response_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkReadResponseEvent {
  ChannelResponse? get channel;
  String get channelId;
  DateTime? get channelLastMessageAt;
  String get channelType;
  String get cid;
  DateTime get createdAt;
  String? get lastReadMessageId;
  String? get team;
  ThreadResponse? get thread;
  String get type;
  UserResponseCommonFields? get user;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkReadResponseEvent &&
            (identical(other.channel, channel) || other.channel == channel) &&
            (identical(other.channelId, channelId) || other.channelId == channelId) &&
            (identical(other.channelLastMessageAt, channelLastMessageAt) ||
                other.channelLastMessageAt == channelLastMessageAt) &&
            (identical(other.channelType, channelType) || other.channelType == channelType) &&
            (identical(other.cid, cid) || other.cid == cid) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.lastReadMessageId, lastReadMessageId) || other.lastReadMessageId == lastReadMessageId) &&
            (identical(other.team, team) || other.team == team) &&
            (identical(other.thread, thread) || other.thread == thread) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    channel,
    channelId,
    channelLastMessageAt,
    channelType,
    cid,
    createdAt,
    lastReadMessageId,
    team,
    thread,
    type,
    user,
  );

  @override
  String toString() {
    return 'MarkReadResponseEvent(channel: $channel, channelId: $channelId, channelLastMessageAt: $channelLastMessageAt, channelType: $channelType, cid: $cid, createdAt: $createdAt, lastReadMessageId: $lastReadMessageId, team: $team, thread: $thread, type: $type, user: $user)';
  }
}

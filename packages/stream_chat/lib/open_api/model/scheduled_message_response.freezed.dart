// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduled_message_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduledMessageResponse {
  ScheduledMessageChannelResponse? get channel;
  String get cid;
  DateTime get createdAt;
  ScheduledMessageFailureReason? get failureReason;
  String get id;
  ScheduledMessageContentResponse get message;
  DateTime get scheduledAt;
  ScheduledMessageStatus get status;
  DateTime get updatedAt;
  UserResponse get user;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledMessageResponse &&
            (identical(other.channel, channel) || other.channel == channel) &&
            (identical(other.cid, cid) || other.cid == cid) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.failureReason, failureReason) || other.failureReason == failureReason) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    channel,
    cid,
    createdAt,
    failureReason,
    id,
    message,
    scheduledAt,
    status,
    updatedAt,
    user,
  );

  @override
  String toString() {
    return 'ScheduledMessageResponse(channel: $channel, cid: $cid, createdAt: $createdAt, failureReason: $failureReason, id: $id, message: $message, scheduledAt: $scheduledAt, status: $status, updatedAt: $updatedAt, user: $user)';
  }
}

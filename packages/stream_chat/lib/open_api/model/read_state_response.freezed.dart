// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'read_state_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReadStateResponse {
  DateTime? get lastDeliveredAt;
  String? get lastDeliveredMessageId;
  DateTime get lastRead;
  String? get lastReadMessageId;
  bool? get softUnread;
  int get unreadMessages;
  UserResponse get user;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReadStateResponse &&
            (identical(other.lastDeliveredAt, lastDeliveredAt) || other.lastDeliveredAt == lastDeliveredAt) &&
            (identical(other.lastDeliveredMessageId, lastDeliveredMessageId) ||
                other.lastDeliveredMessageId == lastDeliveredMessageId) &&
            (identical(other.lastRead, lastRead) || other.lastRead == lastRead) &&
            (identical(other.lastReadMessageId, lastReadMessageId) || other.lastReadMessageId == lastReadMessageId) &&
            (identical(other.softUnread, softUnread) || other.softUnread == softUnread) &&
            (identical(other.unreadMessages, unreadMessages) || other.unreadMessages == unreadMessages) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    lastDeliveredAt,
    lastDeliveredMessageId,
    lastRead,
    lastReadMessageId,
    softUnread,
    unreadMessages,
    user,
  );

  @override
  String toString() {
    return 'ReadStateResponse(lastDeliveredAt: $lastDeliveredAt, lastDeliveredMessageId: $lastDeliveredMessageId, lastRead: $lastRead, lastReadMessageId: $lastReadMessageId, softUnread: $softUnread, unreadMessages: $unreadMessages, user: $user)';
  }
}

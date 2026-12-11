// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unread_counts_channel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnreadCountsChannel {
  String get channelId;
  bool get hasUnread;
  DateTime get lastRead;
  bool? get softUnread;
  int get unreadCount;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnreadCountsChannel &&
            (identical(other.channelId, channelId) || other.channelId == channelId) &&
            (identical(other.hasUnread, hasUnread) || other.hasUnread == hasUnread) &&
            (identical(other.lastRead, lastRead) || other.lastRead == lastRead) &&
            (identical(other.softUnread, softUnread) || other.softUnread == softUnread) &&
            (identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    channelId,
    hasUnread,
    lastRead,
    softUnread,
    unreadCount,
  );

  @override
  String toString() {
    return 'UnreadCountsChannel(channelId: $channelId, hasUnread: $hasUnread, lastRead: $lastRead, softUnread: $softUnread, unreadCount: $unreadCount)';
  }
}

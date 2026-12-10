// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unread_counts_thread.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnreadCountsThread {
  DateTime get lastRead;
  String get lastReadMessageId;
  String get parentMessageId;
  int get unreadCount;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnreadCountsThread &&
            (identical(other.lastRead, lastRead) || other.lastRead == lastRead) &&
            (identical(other.lastReadMessageId, lastReadMessageId) || other.lastReadMessageId == lastReadMessageId) &&
            (identical(other.parentMessageId, parentMessageId) || other.parentMessageId == parentMessageId) &&
            (identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    lastRead,
    lastReadMessageId,
    parentMessageId,
    unreadCount,
  );

  @override
  String toString() {
    return 'UnreadCountsThread(lastRead: $lastRead, lastReadMessageId: $lastReadMessageId, parentMessageId: $parentMessageId, unreadCount: $unreadCount)';
  }
}

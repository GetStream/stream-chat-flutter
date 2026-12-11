// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unread_counts_thread.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnreadCountsThread {
  @override
  bool operator ==(Object other) {
    final _this = this as UnreadCountsThread;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnreadCountsThread &&
            (identical(other.lastRead, _this.lastRead) || other.lastRead == _this.lastRead) &&
            (identical(other.lastReadMessageId, _this.lastReadMessageId) ||
                other.lastReadMessageId == _this.lastReadMessageId) &&
            (identical(other.parentMessageId, _this.parentMessageId) ||
                other.parentMessageId == _this.parentMessageId) &&
            (identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount));
  }

  @override
  int get hashCode {
    final _this = this as UnreadCountsThread;
    return Object.hash(
      runtimeType,
      _this.lastRead,
      _this.lastReadMessageId,
      _this.parentMessageId,
      _this.unreadCount,
    );
  }

  @override
  String toString() {
    final _this = this as UnreadCountsThread;
    return 'UnreadCountsThread(lastRead: ${_this.lastRead}, lastReadMessageId: ${_this.lastReadMessageId}, parentMessageId: ${_this.parentMessageId}, unreadCount: ${_this.unreadCount})';
  }
}

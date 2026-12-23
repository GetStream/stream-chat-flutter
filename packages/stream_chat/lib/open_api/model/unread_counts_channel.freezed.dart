// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unread_counts_channel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnreadCountsChannel {
  @override
  bool operator ==(Object other) {
    final _this = this as UnreadCountsChannel;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnreadCountsChannel &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.hasUnread, _this.hasUnread) || other.hasUnread == _this.hasUnread) &&
            (identical(other.lastRead, _this.lastRead) || other.lastRead == _this.lastRead) &&
            (identical(other.softUnread, _this.softUnread) || other.softUnread == _this.softUnread) &&
            (identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount));
  }

  @override
  int get hashCode {
    final _this = this as UnreadCountsChannel;
    return Object.hash(
      runtimeType,
      _this.channelId,
      _this.hasUnread,
      _this.lastRead,
      _this.softUnread,
      _this.unreadCount,
    );
  }

  @override
  String toString() {
    final _this = this as UnreadCountsChannel;
    return 'UnreadCountsChannel(channelId: ${_this.channelId}, hasUnread: ${_this.hasUnread}, lastRead: ${_this.lastRead}, softUnread: ${_this.softUnread}, unreadCount: ${_this.unreadCount})';
  }
}

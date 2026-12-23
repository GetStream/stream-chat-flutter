// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_read_response_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkReadResponseEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as MarkReadResponseEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkReadResponseEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(
                  other.channelLastMessageAt,
                  _this.channelLastMessageAt,
                ) ||
                other.channelLastMessageAt == _this.channelLastMessageAt) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.lastReadMessageId, _this.lastReadMessageId) ||
                other.lastReadMessageId == _this.lastReadMessageId) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.thread, _this.thread) || other.thread == _this.thread) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as MarkReadResponseEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      _this.channelId,
      _this.channelLastMessageAt,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      _this.lastReadMessageId,
      _this.team,
      _this.thread,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as MarkReadResponseEvent;
    return 'MarkReadResponseEvent(channel: ${_this.channel}, channelId: ${_this.channelId}, channelLastMessageAt: ${_this.channelLastMessageAt}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, lastReadMessageId: ${_this.lastReadMessageId}, team: ${_this.team}, thread: ${_this.thread}, type: ${_this.type}, user: ${_this.user})';
  }
}

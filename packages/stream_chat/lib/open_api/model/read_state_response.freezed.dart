// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'read_state_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReadStateResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ReadStateResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReadStateResponse &&
            (identical(other.lastDeliveredAt, _this.lastDeliveredAt) ||
                other.lastDeliveredAt == _this.lastDeliveredAt) &&
            (identical(
                  other.lastDeliveredMessageId,
                  _this.lastDeliveredMessageId,
                ) ||
                other.lastDeliveredMessageId == _this.lastDeliveredMessageId) &&
            (identical(other.lastRead, _this.lastRead) || other.lastRead == _this.lastRead) &&
            (identical(other.lastReadMessageId, _this.lastReadMessageId) ||
                other.lastReadMessageId == _this.lastReadMessageId) &&
            (identical(other.softUnread, _this.softUnread) || other.softUnread == _this.softUnread) &&
            (identical(other.unreadMessages, _this.unreadMessages) || other.unreadMessages == _this.unreadMessages) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ReadStateResponse;
    return Object.hash(
      runtimeType,
      _this.lastDeliveredAt,
      _this.lastDeliveredMessageId,
      _this.lastRead,
      _this.lastReadMessageId,
      _this.softUnread,
      _this.unreadMessages,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ReadStateResponse;
    return 'ReadStateResponse(lastDeliveredAt: ${_this.lastDeliveredAt}, lastDeliveredMessageId: ${_this.lastDeliveredMessageId}, lastRead: ${_this.lastRead}, lastReadMessageId: ${_this.lastReadMessageId}, softUnread: ${_this.softUnread}, unreadMessages: ${_this.unreadMessages}, user: ${_this.user})';
  }
}

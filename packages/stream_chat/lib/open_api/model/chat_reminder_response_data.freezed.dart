// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_reminder_response_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatReminderResponseData {
  @override
  bool operator ==(Object other) {
    final _this = this as ChatReminderResponseData;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatReminderResponseData &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.remindAt, _this.remindAt) || other.remindAt == _this.remindAt) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as ChatReminderResponseData;
    return Object.hash(
      runtimeType,
      _this.channelCid,
      _this.createdAt,
      _this.message,
      _this.messageId,
      _this.remindAt,
      _this.updatedAt,
      _this.user,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as ChatReminderResponseData;
    return 'ChatReminderResponseData(channelCid: ${_this.channelCid}, createdAt: ${_this.createdAt}, message: ${_this.message}, messageId: ${_this.messageId}, remindAt: ${_this.remindAt}, updatedAt: ${_this.updatedAt}, user: ${_this.user}, userId: ${_this.userId})';
  }
}

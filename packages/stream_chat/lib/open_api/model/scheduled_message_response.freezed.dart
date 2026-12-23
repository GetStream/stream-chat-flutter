// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduled_message_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduledMessageResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ScheduledMessageResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledMessageResponse &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.failureReason, _this.failureReason) || other.failureReason == _this.failureReason) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt) &&
            (identical(other.status, _this.status) || other.status == _this.status) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ScheduledMessageResponse;
    return Object.hash(
      runtimeType,
      _this.channel,
      _this.cid,
      _this.createdAt,
      _this.failureReason,
      _this.id,
      _this.message,
      _this.scheduledAt,
      _this.status,
      _this.updatedAt,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ScheduledMessageResponse;
    return 'ScheduledMessageResponse(channel: ${_this.channel}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, failureReason: ${_this.failureReason}, id: ${_this.id}, message: ${_this.message}, scheduledAt: ${_this.scheduledAt}, status: ${_this.status}, updatedAt: ${_this.updatedAt}, user: ${_this.user})';
  }
}

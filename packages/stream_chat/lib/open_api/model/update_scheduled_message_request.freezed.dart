// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_scheduled_message_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateScheduledMessageRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as UpdateScheduledMessageRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateScheduledMessageRequest &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt));
  }

  @override
  int get hashCode {
    final _this = this as UpdateScheduledMessageRequest;
    return Object.hash(runtimeType, _this.message, _this.scheduledAt);
  }

  @override
  String toString() {
    final _this = this as UpdateScheduledMessageRequest;
    return 'UpdateScheduledMessageRequest(message: ${_this.message}, scheduledAt: ${_this.scheduledAt})';
  }
}

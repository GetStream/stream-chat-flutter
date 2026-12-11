// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_scheduled_messages_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryScheduledMessagesResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as QueryScheduledMessagesResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryScheduledMessagesResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.next, _this.next) || other.next == _this.next) &&
            const DeepCollectionEquality().equals(
              other.scheduledMessages,
              _this.scheduledMessages,
            ));
  }

  @override
  int get hashCode {
    final _this = this as QueryScheduledMessagesResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      _this.next,
      const DeepCollectionEquality().hash(_this.scheduledMessages),
    );
  }

  @override
  String toString() {
    final _this = this as QueryScheduledMessagesResponse;
    return 'QueryScheduledMessagesResponse(duration: ${_this.duration}, next: ${_this.next}, scheduledMessages: ${_this.scheduledMessages})';
  }
}

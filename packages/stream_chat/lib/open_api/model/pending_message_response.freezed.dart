// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pending_message_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PendingMessageResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as PendingMessageResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PendingMessageResponse &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as PendingMessageResponse;
    return Object.hash(runtimeType, _this.channel, _this.message, _this.user);
  }

  @override
  String toString() {
    final _this = this as PendingMessageResponse;
    return 'PendingMessageResponse(channel: ${_this.channel}, message: ${_this.message}, user: ${_this.user})';
  }
}

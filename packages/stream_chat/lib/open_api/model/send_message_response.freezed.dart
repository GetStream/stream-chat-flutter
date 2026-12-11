// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_message_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SendMessageResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as SendMessageResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendMessageResponse &&
            (identical(other.channelContext, _this.channelContext) || other.channelContext == _this.channelContext) &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(
              other.mentionedMembers,
              _this.mentionedMembers,
            ) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.scheduledMessage, _this.scheduledMessage) ||
                other.scheduledMessage == _this.scheduledMessage));
  }

  @override
  int get hashCode {
    final _this = this as SendMessageResponse;
    return Object.hash(
      runtimeType,
      _this.channelContext,
      _this.duration,
      const DeepCollectionEquality().hash(_this.mentionedMembers),
      _this.message,
      _this.scheduledMessage,
    );
  }

  @override
  String toString() {
    final _this = this as SendMessageResponse;
    return 'SendMessageResponse(channelContext: ${_this.channelContext}, duration: ${_this.duration}, mentionedMembers: ${_this.mentionedMembers}, message: ${_this.message}, scheduledMessage: ${_this.scheduledMessage})';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_message_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SendMessageResponse {
  ChannelContextResponse? get channelContext;
  String get duration;
  Map<String, bool>? get mentionedMembers;
  MessageResponse get message;
  ScheduledMessageResponse? get scheduledMessage;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendMessageResponse &&
            (identical(other.channelContext, channelContext) || other.channelContext == channelContext) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            const DeepCollectionEquality().equals(
              other.mentionedMembers,
              mentionedMembers,
            ) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.scheduledMessage, scheduledMessage) || other.scheduledMessage == scheduledMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    channelContext,
    duration,
    const DeepCollectionEquality().hash(mentionedMembers),
    message,
    scheduledMessage,
  );

  @override
  String toString() {
    return 'SendMessageResponse(channelContext: $channelContext, duration: $duration, mentionedMembers: $mentionedMembers, message: $message, scheduledMessage: $scheduledMessage)';
  }
}

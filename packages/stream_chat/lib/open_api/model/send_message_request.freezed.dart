// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_message_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SendMessageRequest {
  bool? get includeChannelContext;
  bool? get includeMentionedMembers;
  bool? get keepChannelHidden;
  MessageRequest get message;
  DateTime? get scheduledAt;
  bool? get skipEnrichUrl;
  bool? get skipPush;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendMessageRequest &&
            (identical(other.includeChannelContext, includeChannelContext) ||
                other.includeChannelContext == includeChannelContext) &&
            (identical(
                  other.includeMentionedMembers,
                  includeMentionedMembers,
                ) ||
                other.includeMentionedMembers == includeMentionedMembers) &&
            (identical(other.keepChannelHidden, keepChannelHidden) || other.keepChannelHidden == keepChannelHidden) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt) &&
            (identical(other.skipEnrichUrl, skipEnrichUrl) || other.skipEnrichUrl == skipEnrichUrl) &&
            (identical(other.skipPush, skipPush) || other.skipPush == skipPush));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    includeChannelContext,
    includeMentionedMembers,
    keepChannelHidden,
    message,
    scheduledAt,
    skipEnrichUrl,
    skipPush,
  );

  @override
  String toString() {
    return 'SendMessageRequest(includeChannelContext: $includeChannelContext, includeMentionedMembers: $includeMentionedMembers, keepChannelHidden: $keepChannelHidden, message: $message, scheduledAt: $scheduledAt, skipEnrichUrl: $skipEnrichUrl, skipPush: $skipPush)';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_message_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SendMessageRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as SendMessageRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendMessageRequest &&
            (identical(
                  other.includeChannelContext,
                  _this.includeChannelContext,
                ) ||
                other.includeChannelContext == _this.includeChannelContext) &&
            (identical(
                  other.includeMentionedMembers,
                  _this.includeMentionedMembers,
                ) ||
                other.includeMentionedMembers == _this.includeMentionedMembers) &&
            (identical(other.keepChannelHidden, _this.keepChannelHidden) ||
                other.keepChannelHidden == _this.keepChannelHidden) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt) &&
            (identical(other.skipEnrichUrl, _this.skipEnrichUrl) || other.skipEnrichUrl == _this.skipEnrichUrl) &&
            (identical(other.skipPush, _this.skipPush) || other.skipPush == _this.skipPush));
  }

  @override
  int get hashCode {
    final _this = this as SendMessageRequest;
    return Object.hash(
      runtimeType,
      _this.includeChannelContext,
      _this.includeMentionedMembers,
      _this.keepChannelHidden,
      _this.message,
      _this.scheduledAt,
      _this.skipEnrichUrl,
      _this.skipPush,
    );
  }

  @override
  String toString() {
    final _this = this as SendMessageRequest;
    return 'SendMessageRequest(includeChannelContext: ${_this.includeChannelContext}, includeMentionedMembers: ${_this.includeMentionedMembers}, keepChannelHidden: ${_this.keepChannelHidden}, message: ${_this.message}, scheduledAt: ${_this.scheduledAt}, skipEnrichUrl: ${_this.skipEnrichUrl}, skipPush: ${_this.skipPush})';
  }
}

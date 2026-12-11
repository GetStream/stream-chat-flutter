// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unban_action_request_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnbanActionRequestPayload {
  @override
  bool operator ==(Object other) {
    final _this = this as UnbanActionRequestPayload;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnbanActionRequestPayload &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.decisionReason, _this.decisionReason) || other.decisionReason == _this.decisionReason) &&
            (identical(
                  other.removeFutureChannelsBan,
                  _this.removeFutureChannelsBan,
                ) ||
                other.removeFutureChannelsBan == _this.removeFutureChannelsBan) &&
            (identical(
                  other.restoreShadowedMessages,
                  _this.restoreShadowedMessages,
                ) ||
                other.restoreShadowedMessages == _this.restoreShadowedMessages) &&
            (identical(other.targetUserId, _this.targetUserId) || other.targetUserId == _this.targetUserId));
  }

  @override
  int get hashCode {
    final _this = this as UnbanActionRequestPayload;
    return Object.hash(
      runtimeType,
      _this.channelCid,
      _this.decisionReason,
      _this.removeFutureChannelsBan,
      _this.restoreShadowedMessages,
      _this.targetUserId,
    );
  }

  @override
  String toString() {
    final _this = this as UnbanActionRequestPayload;
    return 'UnbanActionRequestPayload(channelCid: ${_this.channelCid}, decisionReason: ${_this.decisionReason}, removeFutureChannelsBan: ${_this.removeFutureChannelsBan}, restoreShadowedMessages: ${_this.restoreShadowedMessages}, targetUserId: ${_this.targetUserId})';
  }
}

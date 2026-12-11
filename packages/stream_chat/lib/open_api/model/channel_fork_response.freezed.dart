// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_fork_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelForkResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelForkResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelForkResponse &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.copiedMessageCount, _this.copiedMessageCount) ||
                other.copiedMessageCount == _this.copiedMessageCount) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.failedReason, _this.failedReason) || other.failedReason == _this.failedReason) &&
            const DeepCollectionEquality().equals(
              other.messageIdMap,
              _this.messageIdMap,
            ) &&
            (identical(
                  other.oldestSourceMessageId,
                  _this.oldestSourceMessageId,
                ) ||
                other.oldestSourceMessageId == _this.oldestSourceMessageId) &&
            (identical(other.sourceChannelCid, _this.sourceChannelCid) ||
                other.sourceChannelCid == _this.sourceChannelCid) &&
            (identical(other.sourceMessageId, _this.sourceMessageId) ||
                other.sourceMessageId == _this.sourceMessageId) &&
            (identical(other.status, _this.status) || other.status == _this.status) &&
            (identical(other.taskId, _this.taskId) || other.taskId == _this.taskId) &&
            (identical(other.truncated, _this.truncated) || other.truncated == _this.truncated));
  }

  @override
  int get hashCode {
    final _this = this as ChannelForkResponse;
    return Object.hash(
      runtimeType,
      _this.channelCid,
      _this.copiedMessageCount,
      _this.createdAt,
      _this.failedReason,
      const DeepCollectionEquality().hash(_this.messageIdMap),
      _this.oldestSourceMessageId,
      _this.sourceChannelCid,
      _this.sourceMessageId,
      _this.status,
      _this.taskId,
      _this.truncated,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelForkResponse;
    return 'ChannelForkResponse(channelCid: ${_this.channelCid}, copiedMessageCount: ${_this.copiedMessageCount}, createdAt: ${_this.createdAt}, failedReason: ${_this.failedReason}, messageIdMap: ${_this.messageIdMap}, oldestSourceMessageId: ${_this.oldestSourceMessageId}, sourceChannelCid: ${_this.sourceChannelCid}, sourceMessageId: ${_this.sourceMessageId}, status: ${_this.status}, taskId: ${_this.taskId}, truncated: ${_this.truncated})';
  }
}

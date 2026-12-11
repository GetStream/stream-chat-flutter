// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_fork_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelForkResponse {
  String get channelCid;
  int get copiedMessageCount;
  DateTime get createdAt;
  String? get failedReason;
  Map<String, String> get messageIdMap;
  String? get oldestSourceMessageId;
  String get sourceChannelCid;
  String get sourceMessageId;
  String get status;
  String? get taskId;
  bool? get truncated;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelForkResponse &&
            (identical(other.channelCid, channelCid) || other.channelCid == channelCid) &&
            (identical(other.copiedMessageCount, copiedMessageCount) ||
                other.copiedMessageCount == copiedMessageCount) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.failedReason, failedReason) || other.failedReason == failedReason) &&
            const DeepCollectionEquality().equals(
              other.messageIdMap,
              messageIdMap,
            ) &&
            (identical(other.oldestSourceMessageId, oldestSourceMessageId) ||
                other.oldestSourceMessageId == oldestSourceMessageId) &&
            (identical(other.sourceChannelCid, sourceChannelCid) || other.sourceChannelCid == sourceChannelCid) &&
            (identical(other.sourceMessageId, sourceMessageId) || other.sourceMessageId == sourceMessageId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.taskId, taskId) || other.taskId == taskId) &&
            (identical(other.truncated, truncated) || other.truncated == truncated));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    channelCid,
    copiedMessageCount,
    createdAt,
    failedReason,
    const DeepCollectionEquality().hash(messageIdMap),
    oldestSourceMessageId,
    sourceChannelCid,
    sourceMessageId,
    status,
    taskId,
    truncated,
  );

  @override
  String toString() {
    return 'ChannelForkResponse(channelCid: $channelCid, copiedMessageCount: $copiedMessageCount, createdAt: $createdAt, failedReason: $failedReason, messageIdMap: $messageIdMap, oldestSourceMessageId: $oldestSourceMessageId, sourceChannelCid: $sourceChannelCid, sourceMessageId: $sourceMessageId, status: $status, taskId: $taskId, truncated: $truncated)';
  }
}

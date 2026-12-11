// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ban_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BanRequest {
  bool? get banFromFutureChannels;
  String? get channelCid;
  String? get channelType;
  DeleteMessages? get deleteMessages;
  bool? get deleteReactions;
  String? get feedFid;
  bool? get ipBan;
  String? get reason;
  bool? get shadow;
  String get targetUserId;
  int? get timeout;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BanRequest &&
            (identical(other.banFromFutureChannels, banFromFutureChannels) ||
                other.banFromFutureChannels == banFromFutureChannels) &&
            (identical(other.channelCid, channelCid) || other.channelCid == channelCid) &&
            (identical(other.channelType, channelType) || other.channelType == channelType) &&
            (identical(other.deleteMessages, deleteMessages) || other.deleteMessages == deleteMessages) &&
            (identical(other.deleteReactions, deleteReactions) || other.deleteReactions == deleteReactions) &&
            (identical(other.feedFid, feedFid) || other.feedFid == feedFid) &&
            (identical(other.ipBan, ipBan) || other.ipBan == ipBan) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.shadow, shadow) || other.shadow == shadow) &&
            (identical(other.targetUserId, targetUserId) || other.targetUserId == targetUserId) &&
            (identical(other.timeout, timeout) || other.timeout == timeout));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    banFromFutureChannels,
    channelCid,
    channelType,
    deleteMessages,
    deleteReactions,
    feedFid,
    ipBan,
    reason,
    shadow,
    targetUserId,
    timeout,
  );

  @override
  String toString() {
    return 'BanRequest(banFromFutureChannels: $banFromFutureChannels, channelCid: $channelCid, channelType: $channelType, deleteMessages: $deleteMessages, deleteReactions: $deleteReactions, feedFid: $feedFid, ipBan: $ipBan, reason: $reason, shadow: $shadow, targetUserId: $targetUserId, timeout: $timeout)';
  }
}

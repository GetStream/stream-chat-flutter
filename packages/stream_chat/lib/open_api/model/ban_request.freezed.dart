// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ban_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BanRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as BanRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BanRequest &&
            (identical(
                  other.banFromFutureChannels,
                  _this.banFromFutureChannels,
                ) ||
                other.banFromFutureChannels == _this.banFromFutureChannels) &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.deleteMessages, _this.deleteMessages) || other.deleteMessages == _this.deleteMessages) &&
            (identical(other.deleteReactions, _this.deleteReactions) ||
                other.deleteReactions == _this.deleteReactions) &&
            (identical(other.feedFid, _this.feedFid) || other.feedFid == _this.feedFid) &&
            (identical(other.ipBan, _this.ipBan) || other.ipBan == _this.ipBan) &&
            (identical(other.reason, _this.reason) || other.reason == _this.reason) &&
            (identical(other.shadow, _this.shadow) || other.shadow == _this.shadow) &&
            (identical(other.targetUserId, _this.targetUserId) || other.targetUserId == _this.targetUserId) &&
            (identical(other.timeout, _this.timeout) || other.timeout == _this.timeout));
  }

  @override
  int get hashCode {
    final _this = this as BanRequest;
    return Object.hash(
      runtimeType,
      _this.banFromFutureChannels,
      _this.channelCid,
      _this.channelType,
      _this.deleteMessages,
      _this.deleteReactions,
      _this.feedFid,
      _this.ipBan,
      _this.reason,
      _this.shadow,
      _this.targetUserId,
      _this.timeout,
    );
  }

  @override
  String toString() {
    final _this = this as BanRequest;
    return 'BanRequest(banFromFutureChannels: ${_this.banFromFutureChannels}, channelCid: ${_this.channelCid}, channelType: ${_this.channelType}, deleteMessages: ${_this.deleteMessages}, deleteReactions: ${_this.deleteReactions}, feedFid: ${_this.feedFid}, ipBan: ${_this.ipBan}, reason: ${_this.reason}, shadow: ${_this.shadow}, targetUserId: ${_this.targetUserId}, timeout: ${_this.timeout})';
  }
}

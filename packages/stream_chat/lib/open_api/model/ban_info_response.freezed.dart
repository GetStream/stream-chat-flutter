// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ban_info_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BanInfoResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as BanInfoResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BanInfoResponse &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy) &&
            (identical(other.expires, _this.expires) || other.expires == _this.expires) &&
            (identical(other.reason, _this.reason) || other.reason == _this.reason) &&
            (identical(other.shadow, _this.shadow) || other.shadow == _this.shadow) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as BanInfoResponse;
    return Object.hash(
      runtimeType,
      _this.channel,
      _this.channelCid,
      _this.createdAt,
      _this.createdBy,
      _this.expires,
      _this.reason,
      _this.shadow,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as BanInfoResponse;
    return 'BanInfoResponse(channel: ${_this.channel}, channelCid: ${_this.channelCid}, createdAt: ${_this.createdAt}, createdBy: ${_this.createdBy}, expires: ${_this.expires}, reason: ${_this.reason}, shadow: ${_this.shadow}, user: ${_this.user})';
  }
}

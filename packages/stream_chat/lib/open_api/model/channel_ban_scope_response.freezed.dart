// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_ban_scope_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelBanScopeResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelBanScopeResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelBanScopeResponse &&
            (identical(other.bannedBy, _this.bannedBy) || other.bannedBy == _this.bannedBy) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.expires, _this.expires) || other.expires == _this.expires) &&
            (identical(other.reason, _this.reason) || other.reason == _this.reason) &&
            (identical(other.shadow, _this.shadow) || other.shadow == _this.shadow));
  }

  @override
  int get hashCode {
    final _this = this as ChannelBanScopeResponse;
    return Object.hash(
      runtimeType,
      _this.bannedBy,
      _this.createdAt,
      _this.expires,
      _this.reason,
      _this.shadow,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelBanScopeResponse;
    return 'ChannelBanScopeResponse(bannedBy: ${_this.bannedBy}, createdAt: ${_this.createdAt}, expires: ${_this.expires}, reason: ${_this.reason}, shadow: ${_this.shadow})';
  }
}

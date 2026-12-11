// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_ban_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelBanResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelBanResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelBanResponse &&
            (identical(other.channelBan, _this.channelBan) || other.channelBan == _this.channelBan) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.futureChannelBan, _this.futureChannelBan) ||
                other.futureChannelBan == _this.futureChannelBan) &&
            const DeepCollectionEquality().equals(other.scopes, _this.scopes) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ChannelBanResponse;
    return Object.hash(
      runtimeType,
      _this.channelBan,
      _this.createdAt,
      _this.futureChannelBan,
      const DeepCollectionEquality().hash(_this.scopes),
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelBanResponse;
    return 'ChannelBanResponse(channelBan: ${_this.channelBan}, createdAt: ${_this.createdAt}, futureChannelBan: ${_this.futureChannelBan}, scopes: ${_this.scopes}, user: ${_this.user})';
  }
}

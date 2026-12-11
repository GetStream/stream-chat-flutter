// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_ban_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelBanResponse {
  ChannelBanScopeResponse? get channelBan;
  DateTime get createdAt;
  ChannelBanScopeResponse? get futureChannelBan;
  List<String> get scopes;
  UserResponse? get user;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelBanResponse &&
            (identical(other.channelBan, channelBan) || other.channelBan == channelBan) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.futureChannelBan, futureChannelBan) || other.futureChannelBan == futureChannelBan) &&
            const DeepCollectionEquality().equals(other.scopes, scopes) &&
            (identical(other.user, user) || other.user == user));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    channelBan,
    createdAt,
    futureChannelBan,
    const DeepCollectionEquality().hash(scopes),
    user,
  );

  @override
  String toString() {
    return 'ChannelBanResponse(channelBan: $channelBan, createdAt: $createdAt, futureChannelBan: $futureChannelBan, scopes: $scopes, user: $user)';
  }
}

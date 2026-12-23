// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_member_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelMemberResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelMemberResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelMemberResponse &&
            (identical(other.archivedAt, _this.archivedAt) || other.archivedAt == _this.archivedAt) &&
            (identical(other.banExpires, _this.banExpires) || other.banExpires == _this.banExpires) &&
            (identical(
                  other.banFromFutureChannels,
                  _this.banFromFutureChannels,
                ) ||
                other.banFromFutureChannels == _this.banFromFutureChannels) &&
            (identical(other.banned, _this.banned) || other.banned == _this.banned) &&
            (identical(other.channelRole, _this.channelRole) || other.channelRole == _this.channelRole) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt) &&
            const DeepCollectionEquality().equals(
              other.deletedMessages,
              _this.deletedMessages,
            ) &&
            (identical(
                  other.futureChannelBanExpires,
                  _this.futureChannelBanExpires,
                ) ||
                other.futureChannelBanExpires == _this.futureChannelBanExpires) &&
            (identical(other.inviteAcceptedAt, _this.inviteAcceptedAt) ||
                other.inviteAcceptedAt == _this.inviteAcceptedAt) &&
            (identical(other.inviteRejectedAt, _this.inviteRejectedAt) ||
                other.inviteRejectedAt == _this.inviteRejectedAt) &&
            (identical(other.invited, _this.invited) || other.invited == _this.invited) &&
            (identical(other.isModerator, _this.isModerator) || other.isModerator == _this.isModerator) &&
            (identical(other.notificationsMuted, _this.notificationsMuted) ||
                other.notificationsMuted == _this.notificationsMuted) &&
            (identical(other.pinnedAt, _this.pinnedAt) || other.pinnedAt == _this.pinnedAt) &&
            (identical(other.role, _this.role) || other.role == _this.role) &&
            (identical(other.shadowBanned, _this.shadowBanned) || other.shadowBanned == _this.shadowBanned) &&
            (identical(other.status, _this.status) || other.status == _this.status) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as ChannelMemberResponse;
    return Object.hashAll([
      runtimeType,
      _this.archivedAt,
      _this.banExpires,
      _this.banFromFutureChannels,
      _this.banned,
      _this.channelRole,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.deletedAt,
      const DeepCollectionEquality().hash(_this.deletedMessages),
      _this.futureChannelBanExpires,
      _this.inviteAcceptedAt,
      _this.inviteRejectedAt,
      _this.invited,
      _this.isModerator,
      _this.notificationsMuted,
      _this.pinnedAt,
      _this.role,
      _this.shadowBanned,
      _this.status,
      _this.updatedAt,
      _this.user,
      _this.userId,
    ]);
  }

  @override
  String toString() {
    final _this = this as ChannelMemberResponse;
    return 'ChannelMemberResponse(archivedAt: ${_this.archivedAt}, banExpires: ${_this.banExpires}, banFromFutureChannels: ${_this.banFromFutureChannels}, banned: ${_this.banned}, channelRole: ${_this.channelRole}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, deletedAt: ${_this.deletedAt}, deletedMessages: ${_this.deletedMessages}, futureChannelBanExpires: ${_this.futureChannelBanExpires}, inviteAcceptedAt: ${_this.inviteAcceptedAt}, inviteRejectedAt: ${_this.inviteRejectedAt}, invited: ${_this.invited}, isModerator: ${_this.isModerator}, notificationsMuted: ${_this.notificationsMuted}, pinnedAt: ${_this.pinnedAt}, role: ${_this.role}, shadowBanned: ${_this.shadowBanned}, status: ${_this.status}, updatedAt: ${_this.updatedAt}, user: ${_this.user}, userId: ${_this.userId})';
  }
}

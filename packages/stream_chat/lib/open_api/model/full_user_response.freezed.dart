// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'full_user_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FullUserResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as FullUserResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FullUserResponse &&
            (identical(other.avgResponseTime, _this.avgResponseTime) ||
                other.avgResponseTime == _this.avgResponseTime) &&
            (identical(other.banExpires, _this.banExpires) || other.banExpires == _this.banExpires) &&
            (identical(other.banned, _this.banned) || other.banned == _this.banned) &&
            const DeepCollectionEquality().equals(
              other.blockedUserIds,
              _this.blockedUserIds,
            ) &&
            const DeepCollectionEquality().equals(
              other.channelMutes,
              _this.channelMutes,
            ) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.deactivatedAt, _this.deactivatedAt) || other.deactivatedAt == _this.deactivatedAt) &&
            (identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt) &&
            const DeepCollectionEquality().equals(
              other.devices,
              _this.devices,
            ) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.image, _this.image) || other.image == _this.image) &&
            (identical(other.invisible, _this.invisible) || other.invisible == _this.invisible) &&
            (identical(other.language, _this.language) || other.language == _this.language) &&
            (identical(other.lastActive, _this.lastActive) || other.lastActive == _this.lastActive) &&
            const DeepCollectionEquality().equals(
              other.latestHiddenChannels,
              _this.latestHiddenChannels,
            ) &&
            const DeepCollectionEquality().equals(other.mutes, _this.mutes) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.online, _this.online) || other.online == _this.online) &&
            (identical(other.privacySettings, _this.privacySettings) ||
                other.privacySettings == _this.privacySettings) &&
            (identical(other.role, _this.role) || other.role == _this.role) &&
            (identical(other.shadowBanned, _this.shadowBanned) || other.shadowBanned == _this.shadowBanned) &&
            const DeepCollectionEquality().equals(other.teams, _this.teams) &&
            const DeepCollectionEquality().equals(
              other.teamsRole,
              _this.teamsRole,
            ) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels) &&
            (identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount) &&
            (identical(other.unreadThreads, _this.unreadThreads) || other.unreadThreads == _this.unreadThreads) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
  }

  @override
  int get hashCode {
    final _this = this as FullUserResponse;
    return Object.hashAll([
      runtimeType,
      _this.avgResponseTime,
      _this.banExpires,
      _this.banned,
      const DeepCollectionEquality().hash(_this.blockedUserIds),
      const DeepCollectionEquality().hash(_this.channelMutes),
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.deactivatedAt,
      _this.deletedAt,
      const DeepCollectionEquality().hash(_this.devices),
      _this.id,
      _this.image,
      _this.invisible,
      _this.language,
      _this.lastActive,
      const DeepCollectionEquality().hash(_this.latestHiddenChannels),
      const DeepCollectionEquality().hash(_this.mutes),
      _this.name,
      _this.online,
      _this.privacySettings,
      _this.role,
      _this.shadowBanned,
      const DeepCollectionEquality().hash(_this.teams),
      const DeepCollectionEquality().hash(_this.teamsRole),
      _this.totalUnreadCount,
      _this.unreadChannels,
      _this.unreadCount,
      _this.unreadThreads,
      _this.updatedAt,
    ]);
  }

  @override
  String toString() {
    final _this = this as FullUserResponse;
    return 'FullUserResponse(avgResponseTime: ${_this.avgResponseTime}, banExpires: ${_this.banExpires}, banned: ${_this.banned}, blockedUserIds: ${_this.blockedUserIds}, channelMutes: ${_this.channelMutes}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, deactivatedAt: ${_this.deactivatedAt}, deletedAt: ${_this.deletedAt}, devices: ${_this.devices}, id: ${_this.id}, image: ${_this.image}, invisible: ${_this.invisible}, language: ${_this.language}, lastActive: ${_this.lastActive}, latestHiddenChannels: ${_this.latestHiddenChannels}, mutes: ${_this.mutes}, name: ${_this.name}, online: ${_this.online}, privacySettings: ${_this.privacySettings}, role: ${_this.role}, shadowBanned: ${_this.shadowBanned}, teams: ${_this.teams}, teamsRole: ${_this.teamsRole}, totalUnreadCount: ${_this.totalUnreadCount}, unreadChannels: ${_this.unreadChannels}, unreadCount: ${_this.unreadCount}, unreadThreads: ${_this.unreadThreads}, updatedAt: ${_this.updatedAt})';
  }
}

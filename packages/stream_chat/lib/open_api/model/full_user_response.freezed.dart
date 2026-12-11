// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'full_user_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FullUserResponse {
  int? get avgResponseTime;
  DateTime? get banExpires;
  bool get banned;
  List<String> get blockedUserIds;
  List<ChannelMute> get channelMutes;
  DateTime get createdAt;
  Map<String, Object?> get custom;
  DateTime? get deactivatedAt;
  DateTime? get deletedAt;
  List<DeviceResponse> get devices;
  String get id;
  String? get image;
  bool get invisible;
  String get language;
  DateTime? get lastActive;
  List<String>? get latestHiddenChannels;
  List<UserMuteResponse> get mutes;
  String? get name;
  bool get online;
  PrivacySettingsResponse? get privacySettings;
  String get role;
  bool get shadowBanned;
  List<String> get teams;
  Map<String, String>? get teamsRole;
  int get totalUnreadCount;
  int get unreadChannels;
  int get unreadCount;
  int get unreadThreads;
  DateTime get updatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FullUserResponse &&
            (identical(other.avgResponseTime, avgResponseTime) || other.avgResponseTime == avgResponseTime) &&
            (identical(other.banExpires, banExpires) || other.banExpires == banExpires) &&
            (identical(other.banned, banned) || other.banned == banned) &&
            const DeepCollectionEquality().equals(
              other.blockedUserIds,
              blockedUserIds,
            ) &&
            const DeepCollectionEquality().equals(
              other.channelMutes,
              channelMutes,
            ) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.deactivatedAt, deactivatedAt) || other.deactivatedAt == deactivatedAt) &&
            (identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt) &&
            const DeepCollectionEquality().equals(other.devices, devices) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.invisible, invisible) || other.invisible == invisible) &&
            (identical(other.language, language) || other.language == language) &&
            (identical(other.lastActive, lastActive) || other.lastActive == lastActive) &&
            const DeepCollectionEquality().equals(
              other.latestHiddenChannels,
              latestHiddenChannels,
            ) &&
            const DeepCollectionEquality().equals(other.mutes, mutes) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.online, online) || other.online == online) &&
            (identical(other.privacySettings, privacySettings) || other.privacySettings == privacySettings) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.shadowBanned, shadowBanned) || other.shadowBanned == shadowBanned) &&
            const DeepCollectionEquality().equals(other.teams, teams) &&
            const DeepCollectionEquality().equals(other.teamsRole, teamsRole) &&
            (identical(other.totalUnreadCount, totalUnreadCount) || other.totalUnreadCount == totalUnreadCount) &&
            (identical(other.unreadChannels, unreadChannels) || other.unreadChannels == unreadChannels) &&
            (identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount) &&
            (identical(other.unreadThreads, unreadThreads) || other.unreadThreads == unreadThreads) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    avgResponseTime,
    banExpires,
    banned,
    const DeepCollectionEquality().hash(blockedUserIds),
    const DeepCollectionEquality().hash(channelMutes),
    createdAt,
    const DeepCollectionEquality().hash(custom),
    deactivatedAt,
    deletedAt,
    const DeepCollectionEquality().hash(devices),
    id,
    image,
    invisible,
    language,
    lastActive,
    const DeepCollectionEquality().hash(latestHiddenChannels),
    const DeepCollectionEquality().hash(mutes),
    name,
    online,
    privacySettings,
    role,
    shadowBanned,
    const DeepCollectionEquality().hash(teams),
    const DeepCollectionEquality().hash(teamsRole),
    totalUnreadCount,
    unreadChannels,
    unreadCount,
    unreadThreads,
    updatedAt,
  ]);

  @override
  String toString() {
    return 'FullUserResponse(avgResponseTime: $avgResponseTime, banExpires: $banExpires, banned: $banned, blockedUserIds: $blockedUserIds, channelMutes: $channelMutes, createdAt: $createdAt, custom: $custom, deactivatedAt: $deactivatedAt, deletedAt: $deletedAt, devices: $devices, id: $id, image: $image, invisible: $invisible, language: $language, lastActive: $lastActive, latestHiddenChannels: $latestHiddenChannels, mutes: $mutes, name: $name, online: $online, privacySettings: $privacySettings, role: $role, shadowBanned: $shadowBanned, teams: $teams, teamsRole: $teamsRole, totalUnreadCount: $totalUnreadCount, unreadChannels: $unreadChannels, unreadCount: $unreadCount, unreadThreads: $unreadThreads, updatedAt: $updatedAt)';
  }
}

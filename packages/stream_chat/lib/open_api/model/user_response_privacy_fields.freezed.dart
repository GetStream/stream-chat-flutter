// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_response_privacy_fields.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserResponsePrivacyFields {
  int? get avgResponseTime;
  bool get banned;
  List<String> get blockedUserIds;
  DateTime get createdAt;
  Map<String, Object?> get custom;
  DateTime? get deactivatedAt;
  DateTime? get deletedAt;
  String get id;
  String? get image;
  bool? get invisible;
  String get language;
  DateTime? get lastActive;
  String? get name;
  bool get online;
  PrivacySettingsResponse? get privacySettings;
  String get role;
  List<String> get teams;
  Map<String, String>? get teamsRole;
  DateTime get updatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserResponsePrivacyFields &&
            (identical(other.avgResponseTime, avgResponseTime) || other.avgResponseTime == avgResponseTime) &&
            (identical(other.banned, banned) || other.banned == banned) &&
            const DeepCollectionEquality().equals(
              other.blockedUserIds,
              blockedUserIds,
            ) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.deactivatedAt, deactivatedAt) || other.deactivatedAt == deactivatedAt) &&
            (identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.invisible, invisible) || other.invisible == invisible) &&
            (identical(other.language, language) || other.language == language) &&
            (identical(other.lastActive, lastActive) || other.lastActive == lastActive) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.online, online) || other.online == online) &&
            (identical(other.privacySettings, privacySettings) || other.privacySettings == privacySettings) &&
            (identical(other.role, role) || other.role == role) &&
            const DeepCollectionEquality().equals(other.teams, teams) &&
            const DeepCollectionEquality().equals(other.teamsRole, teamsRole) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    avgResponseTime,
    banned,
    const DeepCollectionEquality().hash(blockedUserIds),
    createdAt,
    const DeepCollectionEquality().hash(custom),
    deactivatedAt,
    deletedAt,
    id,
    image,
    invisible,
    language,
    lastActive,
    name,
    online,
    privacySettings,
    role,
    const DeepCollectionEquality().hash(teams),
    const DeepCollectionEquality().hash(teamsRole),
    updatedAt,
  ]);

  @override
  String toString() {
    return 'UserResponsePrivacyFields(avgResponseTime: $avgResponseTime, banned: $banned, blockedUserIds: $blockedUserIds, createdAt: $createdAt, custom: $custom, deactivatedAt: $deactivatedAt, deletedAt: $deletedAt, id: $id, image: $image, invisible: $invisible, language: $language, lastActive: $lastActive, name: $name, online: $online, privacySettings: $privacySettings, role: $role, teams: $teams, teamsRole: $teamsRole, updatedAt: $updatedAt)';
  }
}

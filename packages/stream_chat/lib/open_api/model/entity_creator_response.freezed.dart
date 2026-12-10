// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'entity_creator_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EntityCreatorResponse {
  int? get avgResponseTime;
  int get banCount;
  bool get banned;
  List<String> get blockedUserIds;
  DateTime get createdAt;
  Map<String, Object?> get custom;
  DateTime? get deactivatedAt;
  DateTime? get deletedAt;
  int get deletedContentCount;
  int get flaggedCount;
  String get id;
  String? get image;
  String get language;
  DateTime? get lastActive;
  String? get name;
  bool get online;
  String get role;
  List<String> get teams;
  Map<String, String>? get teamsRole;
  DateTime get updatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EntityCreatorResponse &&
            (identical(other.avgResponseTime, avgResponseTime) || other.avgResponseTime == avgResponseTime) &&
            (identical(other.banCount, banCount) || other.banCount == banCount) &&
            (identical(other.banned, banned) || other.banned == banned) &&
            const DeepCollectionEquality().equals(
              other.blockedUserIds,
              blockedUserIds,
            ) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.deactivatedAt, deactivatedAt) || other.deactivatedAt == deactivatedAt) &&
            (identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt) &&
            (identical(other.deletedContentCount, deletedContentCount) ||
                other.deletedContentCount == deletedContentCount) &&
            (identical(other.flaggedCount, flaggedCount) || other.flaggedCount == flaggedCount) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.language, language) || other.language == language) &&
            (identical(other.lastActive, lastActive) || other.lastActive == lastActive) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.online, online) || other.online == online) &&
            (identical(other.role, role) || other.role == role) &&
            const DeepCollectionEquality().equals(other.teams, teams) &&
            const DeepCollectionEquality().equals(other.teamsRole, teamsRole) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    avgResponseTime,
    banCount,
    banned,
    const DeepCollectionEquality().hash(blockedUserIds),
    createdAt,
    const DeepCollectionEquality().hash(custom),
    deactivatedAt,
    deletedAt,
    deletedContentCount,
    flaggedCount,
    id,
    image,
    language,
    lastActive,
    name,
    online,
    role,
    const DeepCollectionEquality().hash(teams),
    const DeepCollectionEquality().hash(teamsRole),
    updatedAt,
  ]);

  @override
  String toString() {
    return 'EntityCreatorResponse(avgResponseTime: $avgResponseTime, banCount: $banCount, banned: $banned, blockedUserIds: $blockedUserIds, createdAt: $createdAt, custom: $custom, deactivatedAt: $deactivatedAt, deletedAt: $deletedAt, deletedContentCount: $deletedContentCount, flaggedCount: $flaggedCount, id: $id, image: $image, language: $language, lastActive: $lastActive, name: $name, online: $online, role: $role, teams: $teams, teamsRole: $teamsRole, updatedAt: $updatedAt)';
  }
}

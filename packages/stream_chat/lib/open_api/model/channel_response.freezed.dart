// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelResponse {
  int? get activeMemberCount;
  bool? get autoTranslationEnabled;
  String? get autoTranslationLanguage;
  bool? get blocked;
  String get cid;
  ChannelConfigWithInfo? get config;
  int? get cooldown;
  DateTime get createdAt;
  UserResponse? get createdBy;
  Map<String, Object?> get custom;
  DateTime? get deletedAt;
  bool get disabled;
  List<String>? get filterTags;
  ChannelForkSummary? get fork;
  bool get frozen;
  bool? get hidden;
  DateTime? get hideMessagesBefore;
  String get id;
  DateTime? get lastMessageAt;
  int? get memberCount;
  List<ChannelMemberResponse>? get members;
  int? get messageCount;
  DateTime? get muteExpiresAt;
  bool? get muted;
  List<ChannelOwnCapability>? get ownCapabilities;
  String? get team;
  DateTime? get truncatedAt;
  UserResponse? get truncatedBy;
  String get type;
  DateTime get updatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelResponse &&
            (identical(other.activeMemberCount, activeMemberCount) || other.activeMemberCount == activeMemberCount) &&
            (identical(other.autoTranslationEnabled, autoTranslationEnabled) ||
                other.autoTranslationEnabled == autoTranslationEnabled) &&
            (identical(
                  other.autoTranslationLanguage,
                  autoTranslationLanguage,
                ) ||
                other.autoTranslationLanguage == autoTranslationLanguage) &&
            (identical(other.blocked, blocked) || other.blocked == blocked) &&
            (identical(other.cid, cid) || other.cid == cid) &&
            (identical(other.config, config) || other.config == config) &&
            (identical(other.cooldown, cooldown) || other.cooldown == cooldown) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.createdBy, createdBy) || other.createdBy == createdBy) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt) &&
            (identical(other.disabled, disabled) || other.disabled == disabled) &&
            const DeepCollectionEquality().equals(
              other.filterTags,
              filterTags,
            ) &&
            (identical(other.fork, fork) || other.fork == fork) &&
            (identical(other.frozen, frozen) || other.frozen == frozen) &&
            (identical(other.hidden, hidden) || other.hidden == hidden) &&
            (identical(other.hideMessagesBefore, hideMessagesBefore) ||
                other.hideMessagesBefore == hideMessagesBefore) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.lastMessageAt, lastMessageAt) || other.lastMessageAt == lastMessageAt) &&
            (identical(other.memberCount, memberCount) || other.memberCount == memberCount) &&
            const DeepCollectionEquality().equals(other.members, members) &&
            (identical(other.messageCount, messageCount) || other.messageCount == messageCount) &&
            (identical(other.muteExpiresAt, muteExpiresAt) || other.muteExpiresAt == muteExpiresAt) &&
            (identical(other.muted, muted) || other.muted == muted) &&
            const DeepCollectionEquality().equals(
              other.ownCapabilities,
              ownCapabilities,
            ) &&
            (identical(other.team, team) || other.team == team) &&
            (identical(other.truncatedAt, truncatedAt) || other.truncatedAt == truncatedAt) &&
            (identical(other.truncatedBy, truncatedBy) || other.truncatedBy == truncatedBy) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    activeMemberCount,
    autoTranslationEnabled,
    autoTranslationLanguage,
    blocked,
    cid,
    config,
    cooldown,
    createdAt,
    createdBy,
    const DeepCollectionEquality().hash(custom),
    deletedAt,
    disabled,
    const DeepCollectionEquality().hash(filterTags),
    fork,
    frozen,
    hidden,
    hideMessagesBefore,
    id,
    lastMessageAt,
    memberCount,
    const DeepCollectionEquality().hash(members),
    messageCount,
    muteExpiresAt,
    muted,
    const DeepCollectionEquality().hash(ownCapabilities),
    team,
    truncatedAt,
    truncatedBy,
    type,
    updatedAt,
  ]);

  @override
  String toString() {
    return 'ChannelResponse(activeMemberCount: $activeMemberCount, autoTranslationEnabled: $autoTranslationEnabled, autoTranslationLanguage: $autoTranslationLanguage, blocked: $blocked, cid: $cid, config: $config, cooldown: $cooldown, createdAt: $createdAt, createdBy: $createdBy, custom: $custom, deletedAt: $deletedAt, disabled: $disabled, filterTags: $filterTags, fork: $fork, frozen: $frozen, hidden: $hidden, hideMessagesBefore: $hideMessagesBefore, id: $id, lastMessageAt: $lastMessageAt, memberCount: $memberCount, members: $members, messageCount: $messageCount, muteExpiresAt: $muteExpiresAt, muted: $muted, ownCapabilities: $ownCapabilities, team: $team, truncatedAt: $truncatedAt, truncatedBy: $truncatedBy, type: $type, updatedAt: $updatedAt)';
  }
}

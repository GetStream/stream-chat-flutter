// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_member_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelMemberResponse {
  DateTime? get archivedAt;
  DateTime? get banExpires;
  bool? get banFromFutureChannels;
  bool get banned;
  String get channelRole;
  DateTime get createdAt;
  Map<String, Object?> get custom;
  DateTime? get deletedAt;
  List<String>? get deletedMessages;
  DateTime? get futureChannelBanExpires;
  DateTime? get inviteAcceptedAt;
  DateTime? get inviteRejectedAt;
  bool? get invited;
  bool? get isModerator;
  bool get notificationsMuted;
  DateTime? get pinnedAt;
  String? get role;
  bool get shadowBanned;
  String? get status;
  DateTime get updatedAt;
  UserResponse? get user;
  String get userId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelMemberResponse &&
            (identical(other.archivedAt, archivedAt) || other.archivedAt == archivedAt) &&
            (identical(other.banExpires, banExpires) || other.banExpires == banExpires) &&
            (identical(other.banFromFutureChannels, banFromFutureChannels) ||
                other.banFromFutureChannels == banFromFutureChannels) &&
            (identical(other.banned, banned) || other.banned == banned) &&
            (identical(other.channelRole, channelRole) || other.channelRole == channelRole) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt) &&
            const DeepCollectionEquality().equals(
              other.deletedMessages,
              deletedMessages,
            ) &&
            (identical(
                  other.futureChannelBanExpires,
                  futureChannelBanExpires,
                ) ||
                other.futureChannelBanExpires == futureChannelBanExpires) &&
            (identical(other.inviteAcceptedAt, inviteAcceptedAt) || other.inviteAcceptedAt == inviteAcceptedAt) &&
            (identical(other.inviteRejectedAt, inviteRejectedAt) || other.inviteRejectedAt == inviteRejectedAt) &&
            (identical(other.invited, invited) || other.invited == invited) &&
            (identical(other.isModerator, isModerator) || other.isModerator == isModerator) &&
            (identical(other.notificationsMuted, notificationsMuted) ||
                other.notificationsMuted == notificationsMuted) &&
            (identical(other.pinnedAt, pinnedAt) || other.pinnedAt == pinnedAt) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.shadowBanned, shadowBanned) || other.shadowBanned == shadowBanned) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    archivedAt,
    banExpires,
    banFromFutureChannels,
    banned,
    channelRole,
    createdAt,
    const DeepCollectionEquality().hash(custom),
    deletedAt,
    const DeepCollectionEquality().hash(deletedMessages),
    futureChannelBanExpires,
    inviteAcceptedAt,
    inviteRejectedAt,
    invited,
    isModerator,
    notificationsMuted,
    pinnedAt,
    role,
    shadowBanned,
    status,
    updatedAt,
    user,
    userId,
  ]);

  @override
  String toString() {
    return 'ChannelMemberResponse(archivedAt: $archivedAt, banExpires: $banExpires, banFromFutureChannels: $banFromFutureChannels, banned: $banned, channelRole: $channelRole, createdAt: $createdAt, custom: $custom, deletedAt: $deletedAt, deletedMessages: $deletedMessages, futureChannelBanExpires: $futureChannelBanExpires, inviteAcceptedAt: $inviteAcceptedAt, inviteRejectedAt: $inviteRejectedAt, invited: $invited, isModerator: $isModerator, notificationsMuted: $notificationsMuted, pinnedAt: $pinnedAt, role: $role, shadowBanned: $shadowBanned, status: $status, updatedAt: $updatedAt, user: $user, userId: $userId)';
  }
}

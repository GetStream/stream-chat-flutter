// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Member {
  /// Create a copy of Member
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MemberCopyWith<Member> get copyWith => _$MemberCopyWithImpl<Member>(this as Member, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Member;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Member &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.inviteAcceptedAt, _this.inviteAcceptedAt) ||
                other.inviteAcceptedAt == _this.inviteAcceptedAt) &&
            (identical(other.inviteRejectedAt, _this.inviteRejectedAt) ||
                other.inviteRejectedAt == _this.inviteRejectedAt) &&
            (identical(other.invited, _this.invited) || other.invited == _this.invited) &&
            (identical(other.channelRole, _this.channelRole) || other.channelRole == _this.channelRole) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId) &&
            (identical(other.isModerator, _this.isModerator) || other.isModerator == _this.isModerator) &&
            (identical(other.banned, _this.banned) || other.banned == _this.banned) &&
            (identical(other.banExpires, _this.banExpires) || other.banExpires == _this.banExpires) &&
            (identical(other.shadowBanned, _this.shadowBanned) || other.shadowBanned == _this.shadowBanned) &&
            (identical(other.pinnedAt, _this.pinnedAt) || other.pinnedAt == _this.pinnedAt) &&
            (identical(other.archivedAt, _this.archivedAt) || other.archivedAt == _this.archivedAt) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            const DeepCollectionEquality().equals(
              other.deletedMessages,
              _this.deletedMessages,
            ) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.notificationsMuted, _this.notificationsMuted) ||
                other.notificationsMuted == _this.notificationsMuted) &&
            (identical(other.status, _this.status) || other.status == _this.status) &&
            (identical(
                  other.banFromFutureChannels,
                  _this.banFromFutureChannels,
                ) ||
                other.banFromFutureChannels == _this.banFromFutureChannels) &&
            (identical(
                  other.futureChannelBanExpires,
                  _this.futureChannelBanExpires,
                ) ||
                other.futureChannelBanExpires == _this.futureChannelBanExpires) &&
            (identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt));
  }

  @override
  int get hashCode {
    final _this = this as Member;
    return Object.hashAll([
      runtimeType,
      _this.user,
      _this.inviteAcceptedAt,
      _this.inviteRejectedAt,
      _this.invited,
      _this.channelRole,
      _this.userId,
      _this.isModerator,
      _this.banned,
      _this.banExpires,
      _this.shadowBanned,
      _this.pinnedAt,
      _this.archivedAt,
      _this.createdAt,
      _this.updatedAt,
      const DeepCollectionEquality().hash(_this.deletedMessages),
      const DeepCollectionEquality().hash(_this.custom),
      _this.notificationsMuted,
      _this.status,
      _this.banFromFutureChannels,
      _this.futureChannelBanExpires,
      _this.deletedAt,
    ]);
  }

  @override
  String toString() {
    final _this = this as Member;
    return 'Member(user: ${_this.user}, inviteAcceptedAt: ${_this.inviteAcceptedAt}, inviteRejectedAt: ${_this.inviteRejectedAt}, invited: ${_this.invited}, channelRole: ${_this.channelRole}, userId: ${_this.userId}, isModerator: ${_this.isModerator}, banned: ${_this.banned}, banExpires: ${_this.banExpires}, shadowBanned: ${_this.shadowBanned}, pinnedAt: ${_this.pinnedAt}, archivedAt: ${_this.archivedAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, deletedMessages: ${_this.deletedMessages}, custom: ${_this.custom}, notificationsMuted: ${_this.notificationsMuted}, status: ${_this.status}, banFromFutureChannels: ${_this.banFromFutureChannels}, futureChannelBanExpires: ${_this.futureChannelBanExpires}, deletedAt: ${_this.deletedAt})';
  }
}

/// @nodoc
abstract mixin class $MemberCopyWith<$Res> {
  factory $MemberCopyWith(Member value, $Res Function(Member) _then) = _$MemberCopyWithImpl;
  @useResult
  $Res call({
    User? user,
    DateTime? inviteAcceptedAt,
    DateTime? inviteRejectedAt,
    bool invited,
    String? channelRole,
    String? userId,
    bool isModerator,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool banned,
    DateTime? banExpires,
    bool shadowBanned,
    DateTime? pinnedAt,
    DateTime? archivedAt,
    List<String> deletedMessages,
    Map<String, Object?> custom,
    bool? notificationsMuted,
    String? status,
    bool? banFromFutureChannels,
    DateTime? futureChannelBanExpires,
    DateTime? deletedAt,
  });
}

/// @nodoc
class _$MemberCopyWithImpl<$Res> implements $MemberCopyWith<$Res> {
  _$MemberCopyWithImpl(this._self, this._then);

  final Member _self;
  final $Res Function(Member) _then;

  /// Create a copy of Member
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = freezed,
    Object? inviteAcceptedAt = freezed,
    Object? inviteRejectedAt = freezed,
    Object? invited = null,
    Object? channelRole = freezed,
    Object? userId = freezed,
    Object? isModerator = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? banned = null,
    Object? banExpires = freezed,
    Object? shadowBanned = null,
    Object? pinnedAt = freezed,
    Object? archivedAt = freezed,
    Object? deletedMessages = null,
    Object? custom = null,
    Object? notificationsMuted = freezed,
    Object? status = freezed,
    Object? banFromFutureChannels = freezed,
    Object? futureChannelBanExpires = freezed,
    Object? deletedAt = freezed,
  }) {
    return _then(
      Member(
        user: freezed == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User?,
        inviteAcceptedAt: freezed == inviteAcceptedAt
            ? _self.inviteAcceptedAt
            : inviteAcceptedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        inviteRejectedAt: freezed == inviteRejectedAt
            ? _self.inviteRejectedAt
            : inviteRejectedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        invited: null == invited
            ? _self.invited
            : invited // ignore: cast_nullable_to_non_nullable
                  as bool,
        channelRole: freezed == channelRole
            ? _self.channelRole
            : channelRole // ignore: cast_nullable_to_non_nullable
                  as String?,
        userId: freezed == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        isModerator: null == isModerator
            ? _self.isModerator
            : isModerator // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _self.updatedAt!
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        banned: null == banned
            ? _self.banned
            : banned // ignore: cast_nullable_to_non_nullable
                  as bool,
        banExpires: freezed == banExpires
            ? _self.banExpires
            : banExpires // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        shadowBanned: null == shadowBanned
            ? _self.shadowBanned
            : shadowBanned // ignore: cast_nullable_to_non_nullable
                  as bool,
        pinnedAt: freezed == pinnedAt
            ? _self.pinnedAt
            : pinnedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        archivedAt: freezed == archivedAt
            ? _self.archivedAt
            : archivedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        deletedMessages: null == deletedMessages
            ? _self.deletedMessages
            : deletedMessages // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        notificationsMuted: freezed == notificationsMuted
            ? _self.notificationsMuted
            : notificationsMuted // ignore: cast_nullable_to_non_nullable
                  as bool?,
        status: freezed == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        banFromFutureChannels: freezed == banFromFutureChannels
            ? _self.banFromFutureChannels
            : banFromFutureChannels // ignore: cast_nullable_to_non_nullable
                  as bool?,
        futureChannelBanExpires: freezed == futureChannelBanExpires
            ? _self.futureChannelBanExpires
            : futureChannelBanExpires // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        deletedAt: freezed == deletedAt
            ? _self.deletedAt
            : deletedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

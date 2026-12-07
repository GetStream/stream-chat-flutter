// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'banned_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BannedUser {
  User get user;
  User? get bannedBy;
  ChannelModel? get channel;
  DateTime get createdAt;
  DateTime? get expires;
  bool get shadow;
  String? get reason;

  /// Create a copy of BannedUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BannedUserCopyWith<BannedUser> get copyWith => _$BannedUserCopyWithImpl<BannedUser>(this as BannedUser, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BannedUser &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.bannedBy, bannedBy) || other.bannedBy == bannedBy) &&
            (identical(other.channel, channel) || other.channel == channel) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.expires, expires) || other.expires == expires) &&
            (identical(other.shadow, shadow) || other.shadow == shadow) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    user,
    bannedBy,
    channel,
    createdAt,
    expires,
    shadow,
    reason,
  );

  @override
  String toString() {
    return 'BannedUser(user: $user, bannedBy: $bannedBy, channel: $channel, createdAt: $createdAt, expires: $expires, shadow: $shadow, reason: $reason)';
  }
}

/// @nodoc
abstract mixin class $BannedUserCopyWith<$Res> {
  factory $BannedUserCopyWith(
    BannedUser value,
    $Res Function(BannedUser) _then,
  ) = _$BannedUserCopyWithImpl;
  @useResult
  $Res call({
    User user,
    User? bannedBy,
    ChannelModel? channel,
    DateTime createdAt,
    DateTime? expires,
    bool shadow,
    String? reason,
  });
}

/// @nodoc
class _$BannedUserCopyWithImpl<$Res> implements $BannedUserCopyWith<$Res> {
  _$BannedUserCopyWithImpl(this._self, this._then);

  final BannedUser _self;
  final $Res Function(BannedUser) _then;

  /// Create a copy of BannedUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? bannedBy = freezed,
    Object? channel = freezed,
    Object? createdAt = null,
    Object? expires = freezed,
    Object? shadow = null,
    Object? reason = freezed,
  }) {
    return _then(
      BannedUser(
        user: null == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User,
        bannedBy: freezed == bannedBy
            ? _self.bannedBy
            : bannedBy // ignore: cast_nullable_to_non_nullable
                  as User?,
        channel: freezed == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel?,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        expires: freezed == expires
            ? _self.expires
            : expires // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        shadow: null == shadow
            ? _self.shadow
            : shadow // ignore: cast_nullable_to_non_nullable
                  as bool,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

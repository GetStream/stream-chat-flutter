// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'banned_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BannedUser {
  /// Create a copy of BannedUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BannedUserCopyWith<BannedUser> get copyWith => _$BannedUserCopyWithImpl<BannedUser>(this as BannedUser, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as BannedUser;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BannedUser &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.bannedBy, _this.bannedBy) || other.bannedBy == _this.bannedBy) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.expires, _this.expires) || other.expires == _this.expires) &&
            (identical(other.shadow, _this.shadow) || other.shadow == _this.shadow) &&
            (identical(other.reason, _this.reason) || other.reason == _this.reason));
  }

  @override
  int get hashCode {
    final _this = this as BannedUser;
    return Object.hash(
      runtimeType,
      _this.user,
      _this.bannedBy,
      _this.channel,
      _this.createdAt,
      _this.expires,
      _this.shadow,
      _this.reason,
    );
  }

  @override
  String toString() {
    final _this = this as BannedUser;
    return 'BannedUser(user: ${_this.user}, bannedBy: ${_this.bannedBy}, channel: ${_this.channel}, createdAt: ${_this.createdAt}, expires: ${_this.expires}, shadow: ${_this.shadow}, reason: ${_this.reason})';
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

  $ChannelModelCopyWith<$Res>? get channel;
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

  /// Create a copy of BannedUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res>? get channel {
    if (_self.channel == null) {
      return null;
    }

    return $ChannelModelCopyWith<$Res>(_self.channel!, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }
}

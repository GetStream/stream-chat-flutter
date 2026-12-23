// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_events.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationAddedToChannelEvent {
  /// Create a copy of NotificationAddedToChannelEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationAddedToChannelEventCopyWith<NotificationAddedToChannelEvent> get copyWith =>
      _$NotificationAddedToChannelEventCopyWithImpl<NotificationAddedToChannelEvent>(
        this as NotificationAddedToChannelEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationAddedToChannelEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationAddedToChannelEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.member, _this.member) || other.member == _this.member) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as NotificationAddedToChannelEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.channelId,
      _this.channelType,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channel,
      _this.member,
      _this.totalUnreadCount,
      _this.unreadChannels,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationAddedToChannelEvent;
    return 'NotificationAddedToChannelEvent(cid: ${_this.cid}, channelId: ${_this.channelId}, channelType: ${_this.channelType}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channel: ${_this.channel}, member: ${_this.member}, totalUnreadCount: ${_this.totalUnreadCount}, unreadChannels: ${_this.unreadChannels}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $NotificationAddedToChannelEventCopyWith<$Res> {
  factory $NotificationAddedToChannelEventCopyWith(
    NotificationAddedToChannelEvent value,
    $Res Function(NotificationAddedToChannelEvent) _then,
  ) = _$NotificationAddedToChannelEventCopyWithImpl;
  @useResult
  $Res call({
    String? cid,
    String? channelId,
    String? channelType,
    int? channelMemberCount,
    int? channelMessageCount,
    ChannelModel channel,
    Member member,
    int? totalUnreadCount,
    int? unreadChannels,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });

  $ChannelModelCopyWith<$Res> get channel;
  $MemberCopyWith<$Res> get member;
}

/// @nodoc
class _$NotificationAddedToChannelEventCopyWithImpl<$Res> implements $NotificationAddedToChannelEventCopyWith<$Res> {
  _$NotificationAddedToChannelEventCopyWithImpl(this._self, this._then);

  final NotificationAddedToChannelEvent _self;
  final $Res Function(NotificationAddedToChannelEvent) _then;

  /// Create a copy of NotificationAddedToChannelEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cid = freezed,
    Object? channelId = freezed,
    Object? channelType = freezed,
    Object? channelMemberCount = freezed,
    Object? channelMessageCount = freezed,
    Object? channel = null,
    Object? member = null,
    Object? totalUnreadCount = freezed,
    Object? unreadChannels = freezed,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      NotificationAddedToChannelEvent(
        cid: freezed == cid
            ? _self.cid
            : cid // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelId: freezed == channelId
            ? _self.channelId
            : channelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelType: freezed == channelType
            ? _self.channelType
            : channelType // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelMemberCount: freezed == channelMemberCount
            ? _self.channelMemberCount
            : channelMemberCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channelMessageCount: freezed == channelMessageCount
            ? _self.channelMessageCount
            : channelMessageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channel: null == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel,
        member: null == member
            ? _self.member
            : member // ignore: cast_nullable_to_non_nullable
                  as Member,
        totalUnreadCount: freezed == totalUnreadCount
            ? _self.totalUnreadCount
            : totalUnreadCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        unreadChannels: freezed == unreadChannels
            ? _self.unreadChannels
            : unreadChannels // ignore: cast_nullable_to_non_nullable
                  as int?,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        isLocal: null == isLocal
            ? _self.isLocal
            : isLocal // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of NotificationAddedToChannelEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res> get channel {
    return $ChannelModelCopyWith<$Res>(_self.channel, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }

  /// Create a copy of NotificationAddedToChannelEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MemberCopyWith<$Res> get member {
    return $MemberCopyWith<$Res>(_self.member, (value) {
      return _then(_self.copyWith(member: value));
    });
  }
}

/// @nodoc
mixin _$NotificationRemovedFromChannelEvent {
  /// Create a copy of NotificationRemovedFromChannelEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationRemovedFromChannelEventCopyWith<NotificationRemovedFromChannelEvent> get copyWith =>
      _$NotificationRemovedFromChannelEventCopyWithImpl<NotificationRemovedFromChannelEvent>(
        this as NotificationRemovedFromChannelEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationRemovedFromChannelEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationRemovedFromChannelEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.member, _this.member) || other.member == _this.member) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as NotificationRemovedFromChannelEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.channelId,
      _this.channelType,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channel,
      _this.member,
      _this.user,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationRemovedFromChannelEvent;
    return 'NotificationRemovedFromChannelEvent(cid: ${_this.cid}, channelId: ${_this.channelId}, channelType: ${_this.channelType}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channel: ${_this.channel}, member: ${_this.member}, user: ${_this.user}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $NotificationRemovedFromChannelEventCopyWith<$Res> {
  factory $NotificationRemovedFromChannelEventCopyWith(
    NotificationRemovedFromChannelEvent value,
    $Res Function(NotificationRemovedFromChannelEvent) _then,
  ) = _$NotificationRemovedFromChannelEventCopyWithImpl;
  @useResult
  $Res call({
    String? cid,
    String? channelId,
    String? channelType,
    int? channelMemberCount,
    int? channelMessageCount,
    ChannelModel channel,
    Member member,
    User? user,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });

  $ChannelModelCopyWith<$Res> get channel;
  $MemberCopyWith<$Res> get member;
}

/// @nodoc
class _$NotificationRemovedFromChannelEventCopyWithImpl<$Res>
    implements $NotificationRemovedFromChannelEventCopyWith<$Res> {
  _$NotificationRemovedFromChannelEventCopyWithImpl(this._self, this._then);

  final NotificationRemovedFromChannelEvent _self;
  final $Res Function(NotificationRemovedFromChannelEvent) _then;

  /// Create a copy of NotificationRemovedFromChannelEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cid = freezed,
    Object? channelId = freezed,
    Object? channelType = freezed,
    Object? channelMemberCount = freezed,
    Object? channelMessageCount = freezed,
    Object? channel = null,
    Object? member = null,
    Object? user = freezed,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      NotificationRemovedFromChannelEvent(
        cid: freezed == cid
            ? _self.cid
            : cid // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelId: freezed == channelId
            ? _self.channelId
            : channelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelType: freezed == channelType
            ? _self.channelType
            : channelType // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelMemberCount: freezed == channelMemberCount
            ? _self.channelMemberCount
            : channelMemberCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channelMessageCount: freezed == channelMessageCount
            ? _self.channelMessageCount
            : channelMessageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channel: null == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel,
        member: null == member
            ? _self.member
            : member // ignore: cast_nullable_to_non_nullable
                  as Member,
        user: freezed == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User?,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        isLocal: null == isLocal
            ? _self.isLocal
            : isLocal // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of NotificationRemovedFromChannelEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res> get channel {
    return $ChannelModelCopyWith<$Res>(_self.channel, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }

  /// Create a copy of NotificationRemovedFromChannelEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MemberCopyWith<$Res> get member {
    return $MemberCopyWith<$Res>(_self.member, (value) {
      return _then(_self.copyWith(member: value));
    });
  }
}

/// @nodoc
mixin _$NotificationInvitedEvent {
  /// Create a copy of NotificationInvitedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationInvitedEventCopyWith<NotificationInvitedEvent> get copyWith =>
      _$NotificationInvitedEventCopyWithImpl<NotificationInvitedEvent>(
        this as NotificationInvitedEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationInvitedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationInvitedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.member, _this.member) || other.member == _this.member) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as NotificationInvitedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.channelId,
      _this.channelType,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channel,
      _this.member,
      _this.user,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationInvitedEvent;
    return 'NotificationInvitedEvent(cid: ${_this.cid}, channelId: ${_this.channelId}, channelType: ${_this.channelType}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channel: ${_this.channel}, member: ${_this.member}, user: ${_this.user}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $NotificationInvitedEventCopyWith<$Res> {
  factory $NotificationInvitedEventCopyWith(
    NotificationInvitedEvent value,
    $Res Function(NotificationInvitedEvent) _then,
  ) = _$NotificationInvitedEventCopyWithImpl;
  @useResult
  $Res call({
    String? cid,
    String? channelId,
    String? channelType,
    int? channelMemberCount,
    int? channelMessageCount,
    ChannelModel channel,
    Member member,
    User? user,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });

  $ChannelModelCopyWith<$Res> get channel;
  $MemberCopyWith<$Res> get member;
}

/// @nodoc
class _$NotificationInvitedEventCopyWithImpl<$Res> implements $NotificationInvitedEventCopyWith<$Res> {
  _$NotificationInvitedEventCopyWithImpl(this._self, this._then);

  final NotificationInvitedEvent _self;
  final $Res Function(NotificationInvitedEvent) _then;

  /// Create a copy of NotificationInvitedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cid = freezed,
    Object? channelId = freezed,
    Object? channelType = freezed,
    Object? channelMemberCount = freezed,
    Object? channelMessageCount = freezed,
    Object? channel = null,
    Object? member = null,
    Object? user = freezed,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      NotificationInvitedEvent(
        cid: freezed == cid
            ? _self.cid
            : cid // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelId: freezed == channelId
            ? _self.channelId
            : channelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelType: freezed == channelType
            ? _self.channelType
            : channelType // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelMemberCount: freezed == channelMemberCount
            ? _self.channelMemberCount
            : channelMemberCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channelMessageCount: freezed == channelMessageCount
            ? _self.channelMessageCount
            : channelMessageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channel: null == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel,
        member: null == member
            ? _self.member
            : member // ignore: cast_nullable_to_non_nullable
                  as Member,
        user: freezed == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User?,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        isLocal: null == isLocal
            ? _self.isLocal
            : isLocal // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of NotificationInvitedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res> get channel {
    return $ChannelModelCopyWith<$Res>(_self.channel, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }

  /// Create a copy of NotificationInvitedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MemberCopyWith<$Res> get member {
    return $MemberCopyWith<$Res>(_self.member, (value) {
      return _then(_self.copyWith(member: value));
    });
  }
}

/// @nodoc
mixin _$NotificationInviteAcceptedEvent {
  /// Create a copy of NotificationInviteAcceptedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationInviteAcceptedEventCopyWith<NotificationInviteAcceptedEvent> get copyWith =>
      _$NotificationInviteAcceptedEventCopyWithImpl<NotificationInviteAcceptedEvent>(
        this as NotificationInviteAcceptedEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationInviteAcceptedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationInviteAcceptedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.member, _this.member) || other.member == _this.member) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as NotificationInviteAcceptedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.channelId,
      _this.channelType,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channel,
      _this.member,
      _this.user,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationInviteAcceptedEvent;
    return 'NotificationInviteAcceptedEvent(cid: ${_this.cid}, channelId: ${_this.channelId}, channelType: ${_this.channelType}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channel: ${_this.channel}, member: ${_this.member}, user: ${_this.user}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $NotificationInviteAcceptedEventCopyWith<$Res> {
  factory $NotificationInviteAcceptedEventCopyWith(
    NotificationInviteAcceptedEvent value,
    $Res Function(NotificationInviteAcceptedEvent) _then,
  ) = _$NotificationInviteAcceptedEventCopyWithImpl;
  @useResult
  $Res call({
    String? cid,
    String? channelId,
    String? channelType,
    int? channelMemberCount,
    int? channelMessageCount,
    ChannelModel channel,
    Member member,
    User? user,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });

  $ChannelModelCopyWith<$Res> get channel;
  $MemberCopyWith<$Res> get member;
}

/// @nodoc
class _$NotificationInviteAcceptedEventCopyWithImpl<$Res> implements $NotificationInviteAcceptedEventCopyWith<$Res> {
  _$NotificationInviteAcceptedEventCopyWithImpl(this._self, this._then);

  final NotificationInviteAcceptedEvent _self;
  final $Res Function(NotificationInviteAcceptedEvent) _then;

  /// Create a copy of NotificationInviteAcceptedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cid = freezed,
    Object? channelId = freezed,
    Object? channelType = freezed,
    Object? channelMemberCount = freezed,
    Object? channelMessageCount = freezed,
    Object? channel = null,
    Object? member = null,
    Object? user = freezed,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      NotificationInviteAcceptedEvent(
        cid: freezed == cid
            ? _self.cid
            : cid // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelId: freezed == channelId
            ? _self.channelId
            : channelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelType: freezed == channelType
            ? _self.channelType
            : channelType // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelMemberCount: freezed == channelMemberCount
            ? _self.channelMemberCount
            : channelMemberCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channelMessageCount: freezed == channelMessageCount
            ? _self.channelMessageCount
            : channelMessageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channel: null == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel,
        member: null == member
            ? _self.member
            : member // ignore: cast_nullable_to_non_nullable
                  as Member,
        user: freezed == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User?,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        isLocal: null == isLocal
            ? _self.isLocal
            : isLocal // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of NotificationInviteAcceptedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res> get channel {
    return $ChannelModelCopyWith<$Res>(_self.channel, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }

  /// Create a copy of NotificationInviteAcceptedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MemberCopyWith<$Res> get member {
    return $MemberCopyWith<$Res>(_self.member, (value) {
      return _then(_self.copyWith(member: value));
    });
  }
}

/// @nodoc
mixin _$NotificationChannelDeletedEvent {
  /// Create a copy of NotificationChannelDeletedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationChannelDeletedEventCopyWith<NotificationChannelDeletedEvent> get copyWith =>
      _$NotificationChannelDeletedEventCopyWithImpl<NotificationChannelDeletedEvent>(
        this as NotificationChannelDeletedEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationChannelDeletedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationChannelDeletedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as NotificationChannelDeletedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.channelId,
      _this.channelType,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channel,
      _this.totalUnreadCount,
      _this.unreadChannels,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationChannelDeletedEvent;
    return 'NotificationChannelDeletedEvent(cid: ${_this.cid}, channelId: ${_this.channelId}, channelType: ${_this.channelType}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channel: ${_this.channel}, totalUnreadCount: ${_this.totalUnreadCount}, unreadChannels: ${_this.unreadChannels}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $NotificationChannelDeletedEventCopyWith<$Res> {
  factory $NotificationChannelDeletedEventCopyWith(
    NotificationChannelDeletedEvent value,
    $Res Function(NotificationChannelDeletedEvent) _then,
  ) = _$NotificationChannelDeletedEventCopyWithImpl;
  @useResult
  $Res call({
    String? cid,
    String? channelId,
    String? channelType,
    int? channelMemberCount,
    int? channelMessageCount,
    ChannelModel channel,
    int? totalUnreadCount,
    int? unreadChannels,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });

  $ChannelModelCopyWith<$Res> get channel;
}

/// @nodoc
class _$NotificationChannelDeletedEventCopyWithImpl<$Res> implements $NotificationChannelDeletedEventCopyWith<$Res> {
  _$NotificationChannelDeletedEventCopyWithImpl(this._self, this._then);

  final NotificationChannelDeletedEvent _self;
  final $Res Function(NotificationChannelDeletedEvent) _then;

  /// Create a copy of NotificationChannelDeletedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cid = freezed,
    Object? channelId = freezed,
    Object? channelType = freezed,
    Object? channelMemberCount = freezed,
    Object? channelMessageCount = freezed,
    Object? channel = null,
    Object? totalUnreadCount = freezed,
    Object? unreadChannels = freezed,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      NotificationChannelDeletedEvent(
        cid: freezed == cid
            ? _self.cid
            : cid // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelId: freezed == channelId
            ? _self.channelId
            : channelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelType: freezed == channelType
            ? _self.channelType
            : channelType // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelMemberCount: freezed == channelMemberCount
            ? _self.channelMemberCount
            : channelMemberCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channelMessageCount: freezed == channelMessageCount
            ? _self.channelMessageCount
            : channelMessageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channel: null == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel,
        totalUnreadCount: freezed == totalUnreadCount
            ? _self.totalUnreadCount
            : totalUnreadCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        unreadChannels: freezed == unreadChannels
            ? _self.unreadChannels
            : unreadChannels // ignore: cast_nullable_to_non_nullable
                  as int?,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        isLocal: null == isLocal
            ? _self.isLocal
            : isLocal // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of NotificationChannelDeletedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res> get channel {
    return $ChannelModelCopyWith<$Res>(_self.channel, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }
}

/// @nodoc
mixin _$NotificationChannelTruncatedEvent {
  /// Create a copy of NotificationChannelTruncatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationChannelTruncatedEventCopyWith<NotificationChannelTruncatedEvent> get copyWith =>
      _$NotificationChannelTruncatedEventCopyWithImpl<NotificationChannelTruncatedEvent>(
        this as NotificationChannelTruncatedEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationChannelTruncatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationChannelTruncatedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as NotificationChannelTruncatedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.channelId,
      _this.channelType,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channel,
      _this.message,
      _this.totalUnreadCount,
      _this.unreadChannels,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationChannelTruncatedEvent;
    return 'NotificationChannelTruncatedEvent(cid: ${_this.cid}, channelId: ${_this.channelId}, channelType: ${_this.channelType}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channel: ${_this.channel}, message: ${_this.message}, totalUnreadCount: ${_this.totalUnreadCount}, unreadChannels: ${_this.unreadChannels}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $NotificationChannelTruncatedEventCopyWith<$Res> {
  factory $NotificationChannelTruncatedEventCopyWith(
    NotificationChannelTruncatedEvent value,
    $Res Function(NotificationChannelTruncatedEvent) _then,
  ) = _$NotificationChannelTruncatedEventCopyWithImpl;
  @useResult
  $Res call({
    String? cid,
    String? channelId,
    String? channelType,
    int? channelMemberCount,
    int? channelMessageCount,
    ChannelModel channel,
    Message? message,
    int? totalUnreadCount,
    int? unreadChannels,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });

  $ChannelModelCopyWith<$Res> get channel;
}

/// @nodoc
class _$NotificationChannelTruncatedEventCopyWithImpl<$Res>
    implements $NotificationChannelTruncatedEventCopyWith<$Res> {
  _$NotificationChannelTruncatedEventCopyWithImpl(this._self, this._then);

  final NotificationChannelTruncatedEvent _self;
  final $Res Function(NotificationChannelTruncatedEvent) _then;

  /// Create a copy of NotificationChannelTruncatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cid = freezed,
    Object? channelId = freezed,
    Object? channelType = freezed,
    Object? channelMemberCount = freezed,
    Object? channelMessageCount = freezed,
    Object? channel = null,
    Object? message = freezed,
    Object? totalUnreadCount = freezed,
    Object? unreadChannels = freezed,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      NotificationChannelTruncatedEvent(
        cid: freezed == cid
            ? _self.cid
            : cid // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelId: freezed == channelId
            ? _self.channelId
            : channelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelType: freezed == channelType
            ? _self.channelType
            : channelType // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelMemberCount: freezed == channelMemberCount
            ? _self.channelMemberCount
            : channelMemberCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channelMessageCount: freezed == channelMessageCount
            ? _self.channelMessageCount
            : channelMessageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channel: null == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel,
        message: freezed == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message?,
        totalUnreadCount: freezed == totalUnreadCount
            ? _self.totalUnreadCount
            : totalUnreadCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        unreadChannels: freezed == unreadChannels
            ? _self.unreadChannels
            : unreadChannels // ignore: cast_nullable_to_non_nullable
                  as int?,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        isLocal: null == isLocal
            ? _self.isLocal
            : isLocal // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of NotificationChannelTruncatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res> get channel {
    return $ChannelModelCopyWith<$Res>(_self.channel, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }
}

/// @nodoc
mixin _$NotificationMutesUpdatedEvent {
  /// Create a copy of NotificationMutesUpdatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationMutesUpdatedEventCopyWith<NotificationMutesUpdatedEvent> get copyWith =>
      _$NotificationMutesUpdatedEventCopyWithImpl<NotificationMutesUpdatedEvent>(
        this as NotificationMutesUpdatedEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationMutesUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationMutesUpdatedEvent &&
            (identical(other.me, _this.me) || other.me == _this.me) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as NotificationMutesUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.me,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationMutesUpdatedEvent;
    return 'NotificationMutesUpdatedEvent(me: ${_this.me}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $NotificationMutesUpdatedEventCopyWith<$Res> {
  factory $NotificationMutesUpdatedEventCopyWith(
    NotificationMutesUpdatedEvent value,
    $Res Function(NotificationMutesUpdatedEvent) _then,
  ) = _$NotificationMutesUpdatedEventCopyWithImpl;
  @useResult
  $Res call({
    OwnUser me,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });
}

/// @nodoc
class _$NotificationMutesUpdatedEventCopyWithImpl<$Res> implements $NotificationMutesUpdatedEventCopyWith<$Res> {
  _$NotificationMutesUpdatedEventCopyWithImpl(this._self, this._then);

  final NotificationMutesUpdatedEvent _self;
  final $Res Function(NotificationMutesUpdatedEvent) _then;

  /// Create a copy of NotificationMutesUpdatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? me = null,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      NotificationMutesUpdatedEvent(
        me: null == me
            ? _self.me
            : me // ignore: cast_nullable_to_non_nullable
                  as OwnUser,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        isLocal: null == isLocal
            ? _self.isLocal
            : isLocal // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
mixin _$NotificationChannelMutesUpdatedEvent {
  /// Create a copy of NotificationChannelMutesUpdatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationChannelMutesUpdatedEventCopyWith<NotificationChannelMutesUpdatedEvent> get copyWith =>
      _$NotificationChannelMutesUpdatedEventCopyWithImpl<NotificationChannelMutesUpdatedEvent>(
        this as NotificationChannelMutesUpdatedEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationChannelMutesUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationChannelMutesUpdatedEvent &&
            (identical(other.me, _this.me) || other.me == _this.me) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as NotificationChannelMutesUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.me,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationChannelMutesUpdatedEvent;
    return 'NotificationChannelMutesUpdatedEvent(me: ${_this.me}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $NotificationChannelMutesUpdatedEventCopyWith<$Res> {
  factory $NotificationChannelMutesUpdatedEventCopyWith(
    NotificationChannelMutesUpdatedEvent value,
    $Res Function(NotificationChannelMutesUpdatedEvent) _then,
  ) = _$NotificationChannelMutesUpdatedEventCopyWithImpl;
  @useResult
  $Res call({
    OwnUser me,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });
}

/// @nodoc
class _$NotificationChannelMutesUpdatedEventCopyWithImpl<$Res>
    implements $NotificationChannelMutesUpdatedEventCopyWith<$Res> {
  _$NotificationChannelMutesUpdatedEventCopyWithImpl(this._self, this._then);

  final NotificationChannelMutesUpdatedEvent _self;
  final $Res Function(NotificationChannelMutesUpdatedEvent) _then;

  /// Create a copy of NotificationChannelMutesUpdatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? me = null,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      NotificationChannelMutesUpdatedEvent(
        me: null == me
            ? _self.me
            : me // ignore: cast_nullable_to_non_nullable
                  as OwnUser,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        isLocal: null == isLocal
            ? _self.isLocal
            : isLocal // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
mixin _$NotificationMarkReadEvent {
  /// Create a copy of NotificationMarkReadEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationMarkReadEventCopyWith<NotificationMarkReadEvent> get copyWith =>
      _$NotificationMarkReadEventCopyWithImpl<NotificationMarkReadEvent>(
        this as NotificationMarkReadEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationMarkReadEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationMarkReadEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.lastReadMessageId, _this.lastReadMessageId) ||
                other.lastReadMessageId == _this.lastReadMessageId) &&
            (identical(other.thread, _this.thread) || other.thread == _this.thread) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels) &&
            (identical(
                  other.unreadThreadMessages,
                  _this.unreadThreadMessages,
                ) ||
                other.unreadThreadMessages == _this.unreadThreadMessages) &&
            (identical(other.unreadThreads, _this.unreadThreads) || other.unreadThreads == _this.unreadThreads) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as NotificationMarkReadEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.channelId,
      _this.channelType,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channel,
      _this.user,
      _this.lastReadMessageId,
      _this.thread,
      _this.totalUnreadCount,
      _this.unreadChannels,
      _this.unreadThreadMessages,
      _this.unreadThreads,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationMarkReadEvent;
    return 'NotificationMarkReadEvent(cid: ${_this.cid}, channelId: ${_this.channelId}, channelType: ${_this.channelType}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channel: ${_this.channel}, user: ${_this.user}, lastReadMessageId: ${_this.lastReadMessageId}, thread: ${_this.thread}, totalUnreadCount: ${_this.totalUnreadCount}, unreadChannels: ${_this.unreadChannels}, unreadThreadMessages: ${_this.unreadThreadMessages}, unreadThreads: ${_this.unreadThreads}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $NotificationMarkReadEventCopyWith<$Res> {
  factory $NotificationMarkReadEventCopyWith(
    NotificationMarkReadEvent value,
    $Res Function(NotificationMarkReadEvent) _then,
  ) = _$NotificationMarkReadEventCopyWithImpl;
  @useResult
  $Res call({
    String? cid,
    String? channelId,
    String? channelType,
    int? channelMemberCount,
    int? channelMessageCount,
    ChannelModel? channel,
    User? user,
    String? lastReadMessageId,
    Thread? thread,
    int totalUnreadCount,
    int unreadChannels,
    int? unreadThreadMessages,
    int? unreadThreads,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });

  $ChannelModelCopyWith<$Res>? get channel;
  $ThreadCopyWith<$Res>? get thread;
}

/// @nodoc
class _$NotificationMarkReadEventCopyWithImpl<$Res> implements $NotificationMarkReadEventCopyWith<$Res> {
  _$NotificationMarkReadEventCopyWithImpl(this._self, this._then);

  final NotificationMarkReadEvent _self;
  final $Res Function(NotificationMarkReadEvent) _then;

  /// Create a copy of NotificationMarkReadEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cid = freezed,
    Object? channelId = freezed,
    Object? channelType = freezed,
    Object? channelMemberCount = freezed,
    Object? channelMessageCount = freezed,
    Object? channel = freezed,
    Object? user = freezed,
    Object? lastReadMessageId = freezed,
    Object? thread = freezed,
    Object? totalUnreadCount = null,
    Object? unreadChannels = null,
    Object? unreadThreadMessages = freezed,
    Object? unreadThreads = freezed,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      NotificationMarkReadEvent(
        cid: freezed == cid
            ? _self.cid
            : cid // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelId: freezed == channelId
            ? _self.channelId
            : channelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelType: freezed == channelType
            ? _self.channelType
            : channelType // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelMemberCount: freezed == channelMemberCount
            ? _self.channelMemberCount
            : channelMemberCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channelMessageCount: freezed == channelMessageCount
            ? _self.channelMessageCount
            : channelMessageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channel: freezed == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel?,
        user: freezed == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User?,
        lastReadMessageId: freezed == lastReadMessageId
            ? _self.lastReadMessageId
            : lastReadMessageId // ignore: cast_nullable_to_non_nullable
                  as String?,
        thread: freezed == thread
            ? _self.thread
            : thread // ignore: cast_nullable_to_non_nullable
                  as Thread?,
        totalUnreadCount: null == totalUnreadCount
            ? _self.totalUnreadCount
            : totalUnreadCount // ignore: cast_nullable_to_non_nullable
                  as int,
        unreadChannels: null == unreadChannels
            ? _self.unreadChannels
            : unreadChannels // ignore: cast_nullable_to_non_nullable
                  as int,
        unreadThreadMessages: freezed == unreadThreadMessages
            ? _self.unreadThreadMessages
            : unreadThreadMessages // ignore: cast_nullable_to_non_nullable
                  as int?,
        unreadThreads: freezed == unreadThreads
            ? _self.unreadThreads
            : unreadThreads // ignore: cast_nullable_to_non_nullable
                  as int?,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        isLocal: null == isLocal
            ? _self.isLocal
            : isLocal // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of NotificationMarkReadEvent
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

  /// Create a copy of NotificationMarkReadEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ThreadCopyWith<$Res>? get thread {
    if (_self.thread == null) {
      return null;
    }

    return $ThreadCopyWith<$Res>(_self.thread!, (value) {
      return _then(_self.copyWith(thread: value));
    });
  }
}

/// @nodoc
mixin _$NotificationMarkUnreadEvent {
  /// Create a copy of NotificationMarkUnreadEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationMarkUnreadEventCopyWith<NotificationMarkUnreadEvent> get copyWith =>
      _$NotificationMarkUnreadEventCopyWithImpl<NotificationMarkUnreadEvent>(
        this as NotificationMarkUnreadEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationMarkUnreadEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationMarkUnreadEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.threadId, _this.threadId) || other.threadId == _this.threadId) &&
            (identical(other.lastReadAt, _this.lastReadAt) || other.lastReadAt == _this.lastReadAt) &&
            (identical(other.lastReadMessageId, _this.lastReadMessageId) ||
                other.lastReadMessageId == _this.lastReadMessageId) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels) &&
            (identical(other.unreadMessages, _this.unreadMessages) || other.unreadMessages == _this.unreadMessages) &&
            (identical(
                  other.unreadThreadMessages,
                  _this.unreadThreadMessages,
                ) ||
                other.unreadThreadMessages == _this.unreadThreadMessages) &&
            (identical(other.unreadThreads, _this.unreadThreads) || other.unreadThreads == _this.unreadThreads) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as NotificationMarkUnreadEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.channelId,
      _this.channelType,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channel,
      _this.user,
      _this.threadId,
      _this.lastReadAt,
      _this.lastReadMessageId,
      _this.totalUnreadCount,
      _this.unreadChannels,
      _this.unreadMessages,
      _this.unreadThreadMessages,
      _this.unreadThreads,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationMarkUnreadEvent;
    return 'NotificationMarkUnreadEvent(cid: ${_this.cid}, channelId: ${_this.channelId}, channelType: ${_this.channelType}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channel: ${_this.channel}, user: ${_this.user}, threadId: ${_this.threadId}, lastReadAt: ${_this.lastReadAt}, lastReadMessageId: ${_this.lastReadMessageId}, totalUnreadCount: ${_this.totalUnreadCount}, unreadChannels: ${_this.unreadChannels}, unreadMessages: ${_this.unreadMessages}, unreadThreadMessages: ${_this.unreadThreadMessages}, unreadThreads: ${_this.unreadThreads}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $NotificationMarkUnreadEventCopyWith<$Res> {
  factory $NotificationMarkUnreadEventCopyWith(
    NotificationMarkUnreadEvent value,
    $Res Function(NotificationMarkUnreadEvent) _then,
  ) = _$NotificationMarkUnreadEventCopyWithImpl;
  @useResult
  $Res call({
    String? cid,
    String? channelId,
    String? channelType,
    int? channelMemberCount,
    int? channelMessageCount,
    ChannelModel? channel,
    User? user,
    String? threadId,
    DateTime? lastReadAt,
    String? lastReadMessageId,
    int? totalUnreadCount,
    int? unreadChannels,
    int? unreadMessages,
    int? unreadThreadMessages,
    int? unreadThreads,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });

  $ChannelModelCopyWith<$Res>? get channel;
}

/// @nodoc
class _$NotificationMarkUnreadEventCopyWithImpl<$Res> implements $NotificationMarkUnreadEventCopyWith<$Res> {
  _$NotificationMarkUnreadEventCopyWithImpl(this._self, this._then);

  final NotificationMarkUnreadEvent _self;
  final $Res Function(NotificationMarkUnreadEvent) _then;

  /// Create a copy of NotificationMarkUnreadEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cid = freezed,
    Object? channelId = freezed,
    Object? channelType = freezed,
    Object? channelMemberCount = freezed,
    Object? channelMessageCount = freezed,
    Object? channel = freezed,
    Object? user = freezed,
    Object? threadId = freezed,
    Object? lastReadAt = freezed,
    Object? lastReadMessageId = freezed,
    Object? totalUnreadCount = freezed,
    Object? unreadChannels = freezed,
    Object? unreadMessages = freezed,
    Object? unreadThreadMessages = freezed,
    Object? unreadThreads = freezed,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      NotificationMarkUnreadEvent(
        cid: freezed == cid
            ? _self.cid
            : cid // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelId: freezed == channelId
            ? _self.channelId
            : channelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelType: freezed == channelType
            ? _self.channelType
            : channelType // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelMemberCount: freezed == channelMemberCount
            ? _self.channelMemberCount
            : channelMemberCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channelMessageCount: freezed == channelMessageCount
            ? _self.channelMessageCount
            : channelMessageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channel: freezed == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel?,
        user: freezed == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User?,
        threadId: freezed == threadId
            ? _self.threadId
            : threadId // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastReadAt: freezed == lastReadAt
            ? _self.lastReadAt
            : lastReadAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        lastReadMessageId: freezed == lastReadMessageId
            ? _self.lastReadMessageId
            : lastReadMessageId // ignore: cast_nullable_to_non_nullable
                  as String?,
        totalUnreadCount: freezed == totalUnreadCount
            ? _self.totalUnreadCount
            : totalUnreadCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        unreadChannels: freezed == unreadChannels
            ? _self.unreadChannels
            : unreadChannels // ignore: cast_nullable_to_non_nullable
                  as int?,
        unreadMessages: freezed == unreadMessages
            ? _self.unreadMessages
            : unreadMessages // ignore: cast_nullable_to_non_nullable
                  as int?,
        unreadThreadMessages: freezed == unreadThreadMessages
            ? _self.unreadThreadMessages
            : unreadThreadMessages // ignore: cast_nullable_to_non_nullable
                  as int?,
        unreadThreads: freezed == unreadThreads
            ? _self.unreadThreads
            : unreadThreads // ignore: cast_nullable_to_non_nullable
                  as int?,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        isLocal: null == isLocal
            ? _self.isLocal
            : isLocal // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of NotificationMarkUnreadEvent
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

/// @nodoc
mixin _$NotificationMessageNewEvent {
  /// Create a copy of NotificationMessageNewEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationMessageNewEventCopyWith<NotificationMessageNewEvent> get copyWith =>
      _$NotificationMessageNewEventCopyWithImpl<NotificationMessageNewEvent>(
        this as NotificationMessageNewEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationMessageNewEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationMessageNewEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.watcherCount, _this.watcherCount) || other.watcherCount == _this.watcherCount) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as NotificationMessageNewEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.channelId,
      _this.channelType,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channel,
      _this.message,
      _this.watcherCount,
      _this.totalUnreadCount,
      _this.unreadChannels,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationMessageNewEvent;
    return 'NotificationMessageNewEvent(cid: ${_this.cid}, channelId: ${_this.channelId}, channelType: ${_this.channelType}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channel: ${_this.channel}, message: ${_this.message}, watcherCount: ${_this.watcherCount}, totalUnreadCount: ${_this.totalUnreadCount}, unreadChannels: ${_this.unreadChannels}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $NotificationMessageNewEventCopyWith<$Res> {
  factory $NotificationMessageNewEventCopyWith(
    NotificationMessageNewEvent value,
    $Res Function(NotificationMessageNewEvent) _then,
  ) = _$NotificationMessageNewEventCopyWithImpl;
  @useResult
  $Res call({
    String? cid,
    String? channelId,
    String? channelType,
    int? channelMemberCount,
    int? channelMessageCount,
    ChannelModel channel,
    Message message,
    int watcherCount,
    int? totalUnreadCount,
    int? unreadChannels,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });

  $ChannelModelCopyWith<$Res> get channel;
}

/// @nodoc
class _$NotificationMessageNewEventCopyWithImpl<$Res> implements $NotificationMessageNewEventCopyWith<$Res> {
  _$NotificationMessageNewEventCopyWithImpl(this._self, this._then);

  final NotificationMessageNewEvent _self;
  final $Res Function(NotificationMessageNewEvent) _then;

  /// Create a copy of NotificationMessageNewEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cid = freezed,
    Object? channelId = freezed,
    Object? channelType = freezed,
    Object? channelMemberCount = freezed,
    Object? channelMessageCount = freezed,
    Object? channel = null,
    Object? message = null,
    Object? watcherCount = null,
    Object? totalUnreadCount = freezed,
    Object? unreadChannels = freezed,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      NotificationMessageNewEvent(
        cid: freezed == cid
            ? _self.cid
            : cid // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelId: freezed == channelId
            ? _self.channelId
            : channelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelType: freezed == channelType
            ? _self.channelType
            : channelType // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelMemberCount: freezed == channelMemberCount
            ? _self.channelMemberCount
            : channelMemberCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channelMessageCount: freezed == channelMessageCount
            ? _self.channelMessageCount
            : channelMessageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channel: null == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel,
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message,
        watcherCount: null == watcherCount
            ? _self.watcherCount
            : watcherCount // ignore: cast_nullable_to_non_nullable
                  as int,
        totalUnreadCount: freezed == totalUnreadCount
            ? _self.totalUnreadCount
            : totalUnreadCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        unreadChannels: freezed == unreadChannels
            ? _self.unreadChannels
            : unreadChannels // ignore: cast_nullable_to_non_nullable
                  as int?,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        isLocal: null == isLocal
            ? _self.isLocal
            : isLocal // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of NotificationMessageNewEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res> get channel {
    return $ChannelModelCopyWith<$Res>(_self.channel, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }
}

/// @nodoc
mixin _$NotificationThreadMessageNewEvent {
  /// Create a copy of NotificationThreadMessageNewEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationThreadMessageNewEventCopyWith<NotificationThreadMessageNewEvent> get copyWith =>
      _$NotificationThreadMessageNewEventCopyWithImpl<NotificationThreadMessageNewEvent>(
        this as NotificationThreadMessageNewEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationThreadMessageNewEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationThreadMessageNewEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.watcherCount, _this.watcherCount) || other.watcherCount == _this.watcherCount) &&
            (identical(
                  other.unreadThreadMessages,
                  _this.unreadThreadMessages,
                ) ||
                other.unreadThreadMessages == _this.unreadThreadMessages) &&
            (identical(other.unreadThreads, _this.unreadThreads) || other.unreadThreads == _this.unreadThreads) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as NotificationThreadMessageNewEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.channelId,
      _this.channelType,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channel,
      _this.message,
      _this.watcherCount,
      _this.unreadThreadMessages,
      _this.unreadThreads,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationThreadMessageNewEvent;
    return 'NotificationThreadMessageNewEvent(cid: ${_this.cid}, channelId: ${_this.channelId}, channelType: ${_this.channelType}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channel: ${_this.channel}, message: ${_this.message}, watcherCount: ${_this.watcherCount}, unreadThreadMessages: ${_this.unreadThreadMessages}, unreadThreads: ${_this.unreadThreads}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $NotificationThreadMessageNewEventCopyWith<$Res> {
  factory $NotificationThreadMessageNewEventCopyWith(
    NotificationThreadMessageNewEvent value,
    $Res Function(NotificationThreadMessageNewEvent) _then,
  ) = _$NotificationThreadMessageNewEventCopyWithImpl;
  @useResult
  $Res call({
    String? cid,
    String? channelId,
    String? channelType,
    int? channelMemberCount,
    int? channelMessageCount,
    ChannelModel channel,
    Message message,
    int watcherCount,
    int? unreadThreadMessages,
    int? unreadThreads,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });

  $ChannelModelCopyWith<$Res> get channel;
}

/// @nodoc
class _$NotificationThreadMessageNewEventCopyWithImpl<$Res>
    implements $NotificationThreadMessageNewEventCopyWith<$Res> {
  _$NotificationThreadMessageNewEventCopyWithImpl(this._self, this._then);

  final NotificationThreadMessageNewEvent _self;
  final $Res Function(NotificationThreadMessageNewEvent) _then;

  /// Create a copy of NotificationThreadMessageNewEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cid = freezed,
    Object? channelId = freezed,
    Object? channelType = freezed,
    Object? channelMemberCount = freezed,
    Object? channelMessageCount = freezed,
    Object? channel = null,
    Object? message = null,
    Object? watcherCount = null,
    Object? unreadThreadMessages = freezed,
    Object? unreadThreads = freezed,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      NotificationThreadMessageNewEvent(
        cid: freezed == cid
            ? _self.cid
            : cid // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelId: freezed == channelId
            ? _self.channelId
            : channelId // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelType: freezed == channelType
            ? _self.channelType
            : channelType // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelMemberCount: freezed == channelMemberCount
            ? _self.channelMemberCount
            : channelMemberCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channelMessageCount: freezed == channelMessageCount
            ? _self.channelMessageCount
            : channelMessageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channel: null == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel,
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message,
        watcherCount: null == watcherCount
            ? _self.watcherCount
            : watcherCount // ignore: cast_nullable_to_non_nullable
                  as int,
        unreadThreadMessages: freezed == unreadThreadMessages
            ? _self.unreadThreadMessages
            : unreadThreadMessages // ignore: cast_nullable_to_non_nullable
                  as int?,
        unreadThreads: freezed == unreadThreads
            ? _self.unreadThreads
            : unreadThreads // ignore: cast_nullable_to_non_nullable
                  as int?,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        isLocal: null == isLocal
            ? _self.isLocal
            : isLocal // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of NotificationThreadMessageNewEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res> get channel {
    return $ChannelModelCopyWith<$Res>(_self.channel, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }
}

/// @nodoc
mixin _$NotificationReminderDueEvent {
  /// Create a copy of NotificationReminderDueEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NotificationReminderDueEventCopyWith<NotificationReminderDueEvent> get copyWith =>
      _$NotificationReminderDueEventCopyWithImpl<NotificationReminderDueEvent>(
        this as NotificationReminderDueEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as NotificationReminderDueEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationReminderDueEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.reminder, _this.reminder) || other.reminder == _this.reminder) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as NotificationReminderDueEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.messageId,
      _this.parentId,
      _this.reminder,
      _this.userId,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationReminderDueEvent;
    return 'NotificationReminderDueEvent(cid: ${_this.cid}, messageId: ${_this.messageId}, parentId: ${_this.parentId}, reminder: ${_this.reminder}, userId: ${_this.userId}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $NotificationReminderDueEventCopyWith<$Res> {
  factory $NotificationReminderDueEventCopyWith(
    NotificationReminderDueEvent value,
    $Res Function(NotificationReminderDueEvent) _then,
  ) = _$NotificationReminderDueEventCopyWithImpl;
  @useResult
  $Res call({
    String cid,
    String messageId,
    String? parentId,
    MessageReminder reminder,
    String userId,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });

  $MessageReminderCopyWith<$Res> get reminder;
}

/// @nodoc
class _$NotificationReminderDueEventCopyWithImpl<$Res> implements $NotificationReminderDueEventCopyWith<$Res> {
  _$NotificationReminderDueEventCopyWithImpl(this._self, this._then);

  final NotificationReminderDueEvent _self;
  final $Res Function(NotificationReminderDueEvent) _then;

  /// Create a copy of NotificationReminderDueEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cid = null,
    Object? messageId = null,
    Object? parentId = freezed,
    Object? reminder = null,
    Object? userId = null,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      NotificationReminderDueEvent(
        cid: null == cid
            ? _self.cid
            : cid // ignore: cast_nullable_to_non_nullable
                  as String,
        messageId: null == messageId
            ? _self.messageId
            : messageId // ignore: cast_nullable_to_non_nullable
                  as String,
        parentId: freezed == parentId
            ? _self.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        reminder: null == reminder
            ? _self.reminder
            : reminder // ignore: cast_nullable_to_non_nullable
                  as MessageReminder,
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        isLocal: null == isLocal
            ? _self.isLocal
            : isLocal // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of NotificationReminderDueEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageReminderCopyWith<$Res> get reminder {
    return $MessageReminderCopyWith<$Res>(_self.reminder, (value) {
      return _then(_self.copyWith(reminder: value));
    });
  }
}

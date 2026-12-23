// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_events.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MemberAddedEvent {
  /// Create a copy of MemberAddedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MemberAddedEventCopyWith<MemberAddedEvent> get copyWith => _$MemberAddedEventCopyWithImpl<MemberAddedEvent>(
    this as MemberAddedEvent,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as MemberAddedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MemberAddedEvent &&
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
    final _this = this as MemberAddedEvent;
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
    final _this = this as MemberAddedEvent;
    return 'MemberAddedEvent(cid: ${_this.cid}, channelId: ${_this.channelId}, channelType: ${_this.channelType}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channel: ${_this.channel}, member: ${_this.member}, user: ${_this.user}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $MemberAddedEventCopyWith<$Res> {
  factory $MemberAddedEventCopyWith(
    MemberAddedEvent value,
    $Res Function(MemberAddedEvent) _then,
  ) = _$MemberAddedEventCopyWithImpl;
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
class _$MemberAddedEventCopyWithImpl<$Res> implements $MemberAddedEventCopyWith<$Res> {
  _$MemberAddedEventCopyWithImpl(this._self, this._then);

  final MemberAddedEvent _self;
  final $Res Function(MemberAddedEvent) _then;

  /// Create a copy of MemberAddedEvent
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
      MemberAddedEvent(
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

  /// Create a copy of MemberAddedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res> get channel {
    return $ChannelModelCopyWith<$Res>(_self.channel, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }

  /// Create a copy of MemberAddedEvent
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
mixin _$MemberRemovedEvent {
  /// Create a copy of MemberRemovedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MemberRemovedEventCopyWith<MemberRemovedEvent> get copyWith => _$MemberRemovedEventCopyWithImpl<MemberRemovedEvent>(
    this as MemberRemovedEvent,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as MemberRemovedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MemberRemovedEvent &&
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
    final _this = this as MemberRemovedEvent;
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
    final _this = this as MemberRemovedEvent;
    return 'MemberRemovedEvent(cid: ${_this.cid}, channelId: ${_this.channelId}, channelType: ${_this.channelType}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channel: ${_this.channel}, member: ${_this.member}, user: ${_this.user}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $MemberRemovedEventCopyWith<$Res> {
  factory $MemberRemovedEventCopyWith(
    MemberRemovedEvent value,
    $Res Function(MemberRemovedEvent) _then,
  ) = _$MemberRemovedEventCopyWithImpl;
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
class _$MemberRemovedEventCopyWithImpl<$Res> implements $MemberRemovedEventCopyWith<$Res> {
  _$MemberRemovedEventCopyWithImpl(this._self, this._then);

  final MemberRemovedEvent _self;
  final $Res Function(MemberRemovedEvent) _then;

  /// Create a copy of MemberRemovedEvent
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
      MemberRemovedEvent(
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

  /// Create a copy of MemberRemovedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res> get channel {
    return $ChannelModelCopyWith<$Res>(_self.channel, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }

  /// Create a copy of MemberRemovedEvent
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
mixin _$MemberUpdatedEvent {
  /// Create a copy of MemberUpdatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MemberUpdatedEventCopyWith<MemberUpdatedEvent> get copyWith => _$MemberUpdatedEventCopyWithImpl<MemberUpdatedEvent>(
    this as MemberUpdatedEvent,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as MemberUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MemberUpdatedEvent &&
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
    final _this = this as MemberUpdatedEvent;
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
    final _this = this as MemberUpdatedEvent;
    return 'MemberUpdatedEvent(cid: ${_this.cid}, channelId: ${_this.channelId}, channelType: ${_this.channelType}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channel: ${_this.channel}, member: ${_this.member}, user: ${_this.user}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $MemberUpdatedEventCopyWith<$Res> {
  factory $MemberUpdatedEventCopyWith(
    MemberUpdatedEvent value,
    $Res Function(MemberUpdatedEvent) _then,
  ) = _$MemberUpdatedEventCopyWithImpl;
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
class _$MemberUpdatedEventCopyWithImpl<$Res> implements $MemberUpdatedEventCopyWith<$Res> {
  _$MemberUpdatedEventCopyWithImpl(this._self, this._then);

  final MemberUpdatedEvent _self;
  final $Res Function(MemberUpdatedEvent) _then;

  /// Create a copy of MemberUpdatedEvent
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
      MemberUpdatedEvent(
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

  /// Create a copy of MemberUpdatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res> get channel {
    return $ChannelModelCopyWith<$Res>(_self.channel, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }

  /// Create a copy of MemberUpdatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MemberCopyWith<$Res> get member {
    return $MemberCopyWith<$Res>(_self.member, (value) {
      return _then(_self.copyWith(member: value));
    });
  }
}

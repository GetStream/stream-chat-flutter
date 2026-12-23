// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelState {
  /// Create a copy of ChannelState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChannelStateCopyWith<ChannelState> get copyWith => _$ChannelStateCopyWithImpl<ChannelState>(
    this as ChannelState,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as ChannelState;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelState &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.messages,
              _this.messages,
            ) &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ) &&
            const DeepCollectionEquality().equals(
              other.pinnedMessages,
              _this.pinnedMessages,
            ) &&
            (identical(other.watcherCount, _this.watcherCount) || other.watcherCount == _this.watcherCount) &&
            const DeepCollectionEquality().equals(
              other.watchers,
              _this.watchers,
            ) &&
            const DeepCollectionEquality().equals(other.read, _this.read) &&
            (identical(other.membership, _this.membership) || other.membership == _this.membership) &&
            (identical(other.draft, _this.draft) || other.draft == _this.draft) &&
            const DeepCollectionEquality().equals(
              other.pendingMessages,
              _this.pendingMessages,
            ) &&
            (identical(other.pushPreferences, _this.pushPreferences) ||
                other.pushPreferences == _this.pushPreferences) &&
            const DeepCollectionEquality().equals(
              other.activeLiveLocations,
              _this.activeLiveLocations,
            ) &&
            const DeepCollectionEquality().equals(
              other.scheduledMessages,
              _this.scheduledMessages,
            ));
  }

  @override
  int get hashCode {
    final _this = this as ChannelState;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.messages),
      const DeepCollectionEquality().hash(_this.members),
      const DeepCollectionEquality().hash(_this.pinnedMessages),
      _this.watcherCount,
      const DeepCollectionEquality().hash(_this.watchers),
      const DeepCollectionEquality().hash(_this.read),
      _this.membership,
      _this.draft,
      const DeepCollectionEquality().hash(_this.pendingMessages),
      _this.pushPreferences,
      const DeepCollectionEquality().hash(_this.activeLiveLocations),
      const DeepCollectionEquality().hash(_this.scheduledMessages),
    );
  }

  @override
  String toString() {
    final _this = this as ChannelState;
    return 'ChannelState(channel: ${_this.channel}, messages: ${_this.messages}, members: ${_this.members}, pinnedMessages: ${_this.pinnedMessages}, watcherCount: ${_this.watcherCount}, watchers: ${_this.watchers}, read: ${_this.read}, membership: ${_this.membership}, draft: ${_this.draft}, pendingMessages: ${_this.pendingMessages}, pushPreferences: ${_this.pushPreferences}, activeLiveLocations: ${_this.activeLiveLocations}, scheduledMessages: ${_this.scheduledMessages})';
  }
}

/// @nodoc
abstract mixin class $ChannelStateCopyWith<$Res> {
  factory $ChannelStateCopyWith(
    ChannelState value,
    $Res Function(ChannelState) _then,
  ) = _$ChannelStateCopyWithImpl;
  @useResult
  $Res call({
    ChannelModel? channel,
    List<Message>? messages,
    List<Member>? members,
    List<Message>? pinnedMessages,
    int? watcherCount,
    List<User>? watchers,
    List<Read>? read,
    Member? membership,
    Draft? draft,
    List<Message>? pendingMessages,
    ChannelPushPreference? pushPreferences,
    List<Location>? activeLiveLocations,
    List<ScheduledMessage>? scheduledMessages,
  });

  $ChannelModelCopyWith<$Res>? get channel;
  $MemberCopyWith<$Res>? get membership;
  $DraftCopyWith<$Res>? get draft;
}

/// @nodoc
class _$ChannelStateCopyWithImpl<$Res> implements $ChannelStateCopyWith<$Res> {
  _$ChannelStateCopyWithImpl(this._self, this._then);

  final ChannelState _self;
  final $Res Function(ChannelState) _then;

  /// Create a copy of ChannelState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? channel = freezed,
    Object? messages = freezed,
    Object? members = freezed,
    Object? pinnedMessages = freezed,
    Object? watcherCount = freezed,
    Object? watchers = freezed,
    Object? read = freezed,
    Object? membership = freezed,
    Object? draft = freezed,
    Object? pendingMessages = freezed,
    Object? pushPreferences = freezed,
    Object? activeLiveLocations = freezed,
    Object? scheduledMessages = freezed,
  }) {
    return _then(
      ChannelState(
        channel: freezed == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel?,
        messages: freezed == messages
            ? _self.messages
            : messages // ignore: cast_nullable_to_non_nullable
                  as List<Message>?,
        members: freezed == members
            ? _self.members
            : members // ignore: cast_nullable_to_non_nullable
                  as List<Member>?,
        pinnedMessages: freezed == pinnedMessages
            ? _self.pinnedMessages
            : pinnedMessages // ignore: cast_nullable_to_non_nullable
                  as List<Message>?,
        watcherCount: freezed == watcherCount
            ? _self.watcherCount
            : watcherCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        watchers: freezed == watchers
            ? _self.watchers
            : watchers // ignore: cast_nullable_to_non_nullable
                  as List<User>?,
        read: freezed == read
            ? _self.read
            : read // ignore: cast_nullable_to_non_nullable
                  as List<Read>?,
        membership: freezed == membership
            ? _self.membership
            : membership // ignore: cast_nullable_to_non_nullable
                  as Member?,
        draft: freezed == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as Draft?,
        pendingMessages: freezed == pendingMessages
            ? _self.pendingMessages
            : pendingMessages // ignore: cast_nullable_to_non_nullable
                  as List<Message>?,
        pushPreferences: freezed == pushPreferences
            ? _self.pushPreferences
            : pushPreferences // ignore: cast_nullable_to_non_nullable
                  as ChannelPushPreference?,
        activeLiveLocations: freezed == activeLiveLocations
            ? _self.activeLiveLocations
            : activeLiveLocations // ignore: cast_nullable_to_non_nullable
                  as List<Location>?,
        scheduledMessages: freezed == scheduledMessages
            ? _self.scheduledMessages
            : scheduledMessages // ignore: cast_nullable_to_non_nullable
                  as List<ScheduledMessage>?,
      ),
    );
  }

  /// Create a copy of ChannelState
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

  /// Create a copy of ChannelState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MemberCopyWith<$Res>? get membership {
    if (_self.membership == null) {
      return null;
    }

    return $MemberCopyWith<$Res>(_self.membership!, (value) {
      return _then(_self.copyWith(membership: value));
    });
  }

  /// Create a copy of ChannelState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DraftCopyWith<$Res>? get draft {
    if (_self.draft == null) {
      return null;
    }

    return $DraftCopyWith<$Res>(_self.draft!, (value) {
      return _then(_self.copyWith(draft: value));
    });
  }
}

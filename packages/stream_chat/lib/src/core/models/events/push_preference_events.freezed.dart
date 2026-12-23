// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_preference_events.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PushPreferenceUpdatedEvent {
  /// Create a copy of PushPreferenceUpdatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PushPreferenceUpdatedEventCopyWith<PushPreferenceUpdatedEvent> get copyWith =>
      _$PushPreferenceUpdatedEventCopyWithImpl<PushPreferenceUpdatedEvent>(
        this as PushPreferenceUpdatedEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as PushPreferenceUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PushPreferenceUpdatedEvent &&
            (identical(other.pushPreference, _this.pushPreference) || other.pushPreference == _this.pushPreference) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as PushPreferenceUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.pushPreference,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as PushPreferenceUpdatedEvent;
    return 'PushPreferenceUpdatedEvent(pushPreference: ${_this.pushPreference}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $PushPreferenceUpdatedEventCopyWith<$Res> {
  factory $PushPreferenceUpdatedEventCopyWith(
    PushPreferenceUpdatedEvent value,
    $Res Function(PushPreferenceUpdatedEvent) _then,
  ) = _$PushPreferenceUpdatedEventCopyWithImpl;
  @useResult
  $Res call({
    PushPreference pushPreference,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });
}

/// @nodoc
class _$PushPreferenceUpdatedEventCopyWithImpl<$Res> implements $PushPreferenceUpdatedEventCopyWith<$Res> {
  _$PushPreferenceUpdatedEventCopyWithImpl(this._self, this._then);

  final PushPreferenceUpdatedEvent _self;
  final $Res Function(PushPreferenceUpdatedEvent) _then;

  /// Create a copy of PushPreferenceUpdatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pushPreference = null,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      PushPreferenceUpdatedEvent(
        pushPreference: null == pushPreference
            ? _self.pushPreference
            : pushPreference // ignore: cast_nullable_to_non_nullable
                  as PushPreference,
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
mixin _$ChannelPushPreferenceUpdatedEvent {
  /// Create a copy of ChannelPushPreferenceUpdatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChannelPushPreferenceUpdatedEventCopyWith<ChannelPushPreferenceUpdatedEvent> get copyWith =>
      _$ChannelPushPreferenceUpdatedEventCopyWithImpl<ChannelPushPreferenceUpdatedEvent>(
        this as ChannelPushPreferenceUpdatedEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ChannelPushPreferenceUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelPushPreferenceUpdatedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(
                  other.channelPushPreference,
                  _this.channelPushPreference,
                ) ||
                other.channelPushPreference == _this.channelPushPreference) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as ChannelPushPreferenceUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.channelPushPreference,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelPushPreferenceUpdatedEvent;
    return 'ChannelPushPreferenceUpdatedEvent(cid: ${_this.cid}, channelPushPreference: ${_this.channelPushPreference}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $ChannelPushPreferenceUpdatedEventCopyWith<$Res> {
  factory $ChannelPushPreferenceUpdatedEventCopyWith(
    ChannelPushPreferenceUpdatedEvent value,
    $Res Function(ChannelPushPreferenceUpdatedEvent) _then,
  ) = _$ChannelPushPreferenceUpdatedEventCopyWithImpl;
  @useResult
  $Res call({
    String? cid,
    ChannelPushPreference channelPushPreference,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });
}

/// @nodoc
class _$ChannelPushPreferenceUpdatedEventCopyWithImpl<$Res>
    implements $ChannelPushPreferenceUpdatedEventCopyWith<$Res> {
  _$ChannelPushPreferenceUpdatedEventCopyWithImpl(this._self, this._then);

  final ChannelPushPreferenceUpdatedEvent _self;
  final $Res Function(ChannelPushPreferenceUpdatedEvent) _then;

  /// Create a copy of ChannelPushPreferenceUpdatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cid = freezed,
    Object? channelPushPreference = null,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      ChannelPushPreferenceUpdatedEvent(
        cid: freezed == cid
            ? _self.cid
            : cid // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelPushPreference: null == channelPushPreference
            ? _self.channelPushPreference
            : channelPushPreference // ignore: cast_nullable_to_non_nullable
                  as ChannelPushPreference,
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

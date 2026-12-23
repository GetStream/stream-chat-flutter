// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'connection_events.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HealthCheckEvent {
  /// Create a copy of HealthCheckEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HealthCheckEventCopyWith<HealthCheckEvent> get copyWith => _$HealthCheckEventCopyWithImpl<HealthCheckEvent>(
    this as HealthCheckEvent,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as HealthCheckEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HealthCheckEvent &&
            (identical(other.connectionId, _this.connectionId) || other.connectionId == _this.connectionId) &&
            (identical(other.me, _this.me) || other.me == _this.me) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as HealthCheckEvent;
    return Object.hash(
      runtimeType,
      _this.connectionId,
      _this.me,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as HealthCheckEvent;
    return 'HealthCheckEvent(connectionId: ${_this.connectionId}, me: ${_this.me}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $HealthCheckEventCopyWith<$Res> {
  factory $HealthCheckEventCopyWith(
    HealthCheckEvent value,
    $Res Function(HealthCheckEvent) _then,
  ) = _$HealthCheckEventCopyWithImpl;
  @useResult
  $Res call({
    String connectionId,
    OwnUser me,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });
}

/// @nodoc
class _$HealthCheckEventCopyWithImpl<$Res> implements $HealthCheckEventCopyWith<$Res> {
  _$HealthCheckEventCopyWithImpl(this._self, this._then);

  final HealthCheckEvent _self;
  final $Res Function(HealthCheckEvent) _then;

  /// Create a copy of HealthCheckEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? connectionId = null,
    Object? me = null,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      HealthCheckEvent(
        connectionId: null == connectionId
            ? _self.connectionId
            : connectionId // ignore: cast_nullable_to_non_nullable
                  as String,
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
mixin _$ConnectionErrorEvent {
  /// Create a copy of ConnectionErrorEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ConnectionErrorEventCopyWith<ConnectionErrorEvent> get copyWith =>
      _$ConnectionErrorEventCopyWithImpl<ConnectionErrorEvent>(
        this as ConnectionErrorEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ConnectionErrorEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConnectionErrorEvent &&
            (identical(other.error, _this.error) || other.error == _this.error) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as ConnectionErrorEvent;
    return Object.hash(
      runtimeType,
      _this.error,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as ConnectionErrorEvent;
    return 'ConnectionErrorEvent(error: ${_this.error}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $ConnectionErrorEventCopyWith<$Res> {
  factory $ConnectionErrorEventCopyWith(
    ConnectionErrorEvent value,
    $Res Function(ConnectionErrorEvent) _then,
  ) = _$ConnectionErrorEventCopyWithImpl;
  @useResult
  $Res call({
    StreamApiError error,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });
}

/// @nodoc
class _$ConnectionErrorEventCopyWithImpl<$Res> implements $ConnectionErrorEventCopyWith<$Res> {
  _$ConnectionErrorEventCopyWithImpl(this._self, this._then);

  final ConnectionErrorEvent _self;
  final $Res Function(ConnectionErrorEvent) _then;

  /// Create a copy of ConnectionErrorEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = null,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      ConnectionErrorEvent(
        error: null == error
            ? _self.error
            : error // ignore: cast_nullable_to_non_nullable
                  as StreamApiError,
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
mixin _$ConnectionChangedEvent {
  /// Create a copy of ConnectionChangedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ConnectionChangedEventCopyWith<ConnectionChangedEvent> get copyWith =>
      _$ConnectionChangedEventCopyWithImpl<ConnectionChangedEvent>(
        this as ConnectionChangedEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ConnectionChangedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConnectionChangedEvent &&
            (identical(other.online, _this.online) || other.online == _this.online) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as ConnectionChangedEvent;
    return Object.hash(
      runtimeType,
      _this.online,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as ConnectionChangedEvent;
    return 'ConnectionChangedEvent(online: ${_this.online}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $ConnectionChangedEventCopyWith<$Res> {
  factory $ConnectionChangedEventCopyWith(
    ConnectionChangedEvent value,
    $Res Function(ConnectionChangedEvent) _then,
  ) = _$ConnectionChangedEventCopyWithImpl;
  @useResult
  $Res call({
    bool online,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });
}

/// @nodoc
class _$ConnectionChangedEventCopyWithImpl<$Res> implements $ConnectionChangedEventCopyWith<$Res> {
  _$ConnectionChangedEventCopyWithImpl(this._self, this._then);

  final ConnectionChangedEvent _self;
  final $Res Function(ConnectionChangedEvent) _then;

  /// Create a copy of ConnectionChangedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? online = null,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      ConnectionChangedEvent(
        online: null == online
            ? _self.online
            : online // ignore: cast_nullable_to_non_nullable
                  as bool,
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
mixin _$ConnectionRecoveredEvent {
  /// Create a copy of ConnectionRecoveredEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ConnectionRecoveredEventCopyWith<ConnectionRecoveredEvent> get copyWith =>
      _$ConnectionRecoveredEventCopyWithImpl<ConnectionRecoveredEvent>(
        this as ConnectionRecoveredEvent,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ConnectionRecoveredEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConnectionRecoveredEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as ConnectionRecoveredEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as ConnectionRecoveredEvent;
    return 'ConnectionRecoveredEvent(createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $ConnectionRecoveredEventCopyWith<$Res> {
  factory $ConnectionRecoveredEventCopyWith(
    ConnectionRecoveredEvent value,
    $Res Function(ConnectionRecoveredEvent) _then,
  ) = _$ConnectionRecoveredEventCopyWithImpl;
  @useResult
  $Res call({DateTime? createdAt, Map<String, Object?> custom, bool isLocal});
}

/// @nodoc
class _$ConnectionRecoveredEventCopyWithImpl<$Res> implements $ConnectionRecoveredEventCopyWith<$Res> {
  _$ConnectionRecoveredEventCopyWithImpl(this._self, this._then);

  final ConnectionRecoveredEvent _self;
  final $Res Function(ConnectionRecoveredEvent) _then;

  /// Create a copy of ConnectionRecoveredEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      ConnectionRecoveredEvent(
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

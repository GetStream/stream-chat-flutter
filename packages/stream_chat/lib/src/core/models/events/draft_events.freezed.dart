// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'draft_events.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DraftUpdatedEvent {
  /// Create a copy of DraftUpdatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DraftUpdatedEventCopyWith<DraftUpdatedEvent> get copyWith => _$DraftUpdatedEventCopyWithImpl<DraftUpdatedEvent>(
    this as DraftUpdatedEvent,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as DraftUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DraftUpdatedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.draft, _this.draft) || other.draft == _this.draft) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as DraftUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.draft,
      _this.parentId,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as DraftUpdatedEvent;
    return 'DraftUpdatedEvent(cid: ${_this.cid}, draft: ${_this.draft}, parentId: ${_this.parentId}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $DraftUpdatedEventCopyWith<$Res> {
  factory $DraftUpdatedEventCopyWith(
    DraftUpdatedEvent value,
    $Res Function(DraftUpdatedEvent) _then,
  ) = _$DraftUpdatedEventCopyWithImpl;
  @useResult
  $Res call({
    String? cid,
    Draft? draft,
    String? parentId,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });

  $DraftCopyWith<$Res>? get draft;
}

/// @nodoc
class _$DraftUpdatedEventCopyWithImpl<$Res> implements $DraftUpdatedEventCopyWith<$Res> {
  _$DraftUpdatedEventCopyWithImpl(this._self, this._then);

  final DraftUpdatedEvent _self;
  final $Res Function(DraftUpdatedEvent) _then;

  /// Create a copy of DraftUpdatedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cid = freezed,
    Object? draft = freezed,
    Object? parentId = freezed,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      DraftUpdatedEvent(
        cid: freezed == cid
            ? _self.cid
            : cid // ignore: cast_nullable_to_non_nullable
                  as String?,
        draft: freezed == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as Draft?,
        parentId: freezed == parentId
            ? _self.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String?,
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

  /// Create a copy of DraftUpdatedEvent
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

/// @nodoc
mixin _$DraftDeletedEvent {
  /// Create a copy of DraftDeletedEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DraftDeletedEventCopyWith<DraftDeletedEvent> get copyWith => _$DraftDeletedEventCopyWithImpl<DraftDeletedEvent>(
    this as DraftDeletedEvent,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as DraftDeletedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DraftDeletedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.draft, _this.draft) || other.draft == _this.draft) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.isLocal, _this.isLocal) || other.isLocal == _this.isLocal));
  }

  @override
  int get hashCode {
    final _this = this as DraftDeletedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.draft,
      _this.parentId,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.isLocal,
    );
  }

  @override
  String toString() {
    final _this = this as DraftDeletedEvent;
    return 'DraftDeletedEvent(cid: ${_this.cid}, draft: ${_this.draft}, parentId: ${_this.parentId}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, isLocal: ${_this.isLocal})';
  }
}

/// @nodoc
abstract mixin class $DraftDeletedEventCopyWith<$Res> {
  factory $DraftDeletedEventCopyWith(
    DraftDeletedEvent value,
    $Res Function(DraftDeletedEvent) _then,
  ) = _$DraftDeletedEventCopyWithImpl;
  @useResult
  $Res call({
    String? cid,
    Draft? draft,
    String? parentId,
    DateTime? createdAt,
    Map<String, Object?> custom,
    bool isLocal,
  });

  $DraftCopyWith<$Res>? get draft;
}

/// @nodoc
class _$DraftDeletedEventCopyWithImpl<$Res> implements $DraftDeletedEventCopyWith<$Res> {
  _$DraftDeletedEventCopyWithImpl(this._self, this._then);

  final DraftDeletedEvent _self;
  final $Res Function(DraftDeletedEvent) _then;

  /// Create a copy of DraftDeletedEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cid = freezed,
    Object? draft = freezed,
    Object? parentId = freezed,
    Object? createdAt = freezed,
    Object? custom = null,
    Object? isLocal = null,
  }) {
    return _then(
      DraftDeletedEvent(
        cid: freezed == cid
            ? _self.cid
            : cid // ignore: cast_nullable_to_non_nullable
                  as String?,
        draft: freezed == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as Draft?,
        parentId: freezed == parentId
            ? _self.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String?,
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

  /// Create a copy of DraftDeletedEvent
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

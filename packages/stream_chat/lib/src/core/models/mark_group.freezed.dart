// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkGroup {
  /// Create a copy of MarkGroup
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MarkGroupCopyWith<MarkGroup> get copyWith => _$MarkGroupCopyWithImpl<MarkGroup>(this as MarkGroup, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as MarkGroup;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkGroup &&
            (identical(other.count, _this.count) || other.count == _this.count) &&
            const DeepCollectionEquality().equals(
              other.latestBy,
              _this.latestBy,
            ));
  }

  @override
  int get hashCode {
    final _this = this as MarkGroup;
    return Object.hash(
      runtimeType,
      _this.count,
      const DeepCollectionEquality().hash(_this.latestBy),
    );
  }

  @override
  String toString() {
    final _this = this as MarkGroup;
    return 'MarkGroup(count: ${_this.count}, latestBy: ${_this.latestBy})';
  }
}

/// @nodoc
abstract mixin class $MarkGroupCopyWith<$Res> {
  factory $MarkGroupCopyWith(MarkGroup value, $Res Function(MarkGroup) _then) = _$MarkGroupCopyWithImpl;
  @useResult
  $Res call({int count, List<MessageMarker> latestBy});
}

/// @nodoc
class _$MarkGroupCopyWithImpl<$Res> implements $MarkGroupCopyWith<$Res> {
  _$MarkGroupCopyWithImpl(this._self, this._then);

  final MarkGroup _self;
  final $Res Function(MarkGroup) _then;

  /// Create a copy of MarkGroup
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = null, Object? latestBy = null}) {
    return _then(
      MarkGroup(
        count: null == count
            ? _self.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        latestBy: null == latestBy
            ? _self.latestBy
            : latestBy // ignore: cast_nullable_to_non_nullable
                  as List<MessageMarker>,
      ),
    );
  }
}

/// @nodoc
mixin _$MessageMarker {
  /// Create a copy of MessageMarker
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageMarkerCopyWith<MessageMarker> get copyWith => _$MessageMarkerCopyWithImpl<MessageMarker>(
    this as MessageMarker,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as MessageMarker;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageMarker &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
  }

  @override
  int get hashCode {
    final _this = this as MessageMarker;
    return Object.hash(runtimeType, _this.userId, _this.createdAt);
  }

  @override
  String toString() {
    final _this = this as MessageMarker;
    return 'MessageMarker(userId: ${_this.userId}, createdAt: ${_this.createdAt})';
  }
}

/// @nodoc
abstract mixin class $MessageMarkerCopyWith<$Res> {
  factory $MessageMarkerCopyWith(
    MessageMarker value,
    $Res Function(MessageMarker) _then,
  ) = _$MessageMarkerCopyWithImpl;
  @useResult
  $Res call({String userId, DateTime createdAt});
}

/// @nodoc
class _$MessageMarkerCopyWithImpl<$Res> implements $MessageMarkerCopyWith<$Res> {
  _$MessageMarkerCopyWithImpl(this._self, this._then);

  final MessageMarker _self;
  final $Res Function(MessageMarker) _then;

  /// Create a copy of MessageMarker
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userId = null, Object? createdAt = null}) {
    return _then(
      MessageMarker(
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

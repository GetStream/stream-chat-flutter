// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_group.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkGroup {
  int get count;
  List<MessageMarker> get latestBy;

  /// Create a copy of MarkGroup
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MarkGroupCopyWith<MarkGroup> get copyWith => _$MarkGroupCopyWithImpl<MarkGroup>(this as MarkGroup, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkGroup &&
            (identical(other.count, count) || other.count == count) &&
            const DeepCollectionEquality().equals(other.latestBy, latestBy));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    count,
    const DeepCollectionEquality().hash(latestBy),
  );

  @override
  String toString() {
    return 'MarkGroup(count: $count, latestBy: $latestBy)';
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
  String get userId;
  DateTime get createdAt;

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
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageMarker &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId, createdAt);

  @override
  String toString() {
    return 'MessageMarker(userId: $userId, createdAt: $createdAt)';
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

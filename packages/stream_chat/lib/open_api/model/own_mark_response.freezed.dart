// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'own_mark_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OwnMarkResponse {
  DateTime get createdAt;
  String get type;

  /// Create a copy of OwnMarkResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OwnMarkResponseCopyWith<OwnMarkResponse> get copyWith => _$OwnMarkResponseCopyWithImpl<OwnMarkResponse>(
    this as OwnMarkResponse,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OwnMarkResponse &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, createdAt, type);

  @override
  String toString() {
    return 'OwnMarkResponse(createdAt: $createdAt, type: $type)';
  }
}

/// @nodoc
abstract mixin class $OwnMarkResponseCopyWith<$Res> {
  factory $OwnMarkResponseCopyWith(
    OwnMarkResponse value,
    $Res Function(OwnMarkResponse) _then,
  ) = _$OwnMarkResponseCopyWithImpl;
  @useResult
  $Res call({DateTime createdAt, String type});
}

/// @nodoc
class _$OwnMarkResponseCopyWithImpl<$Res> implements $OwnMarkResponseCopyWith<$Res> {
  _$OwnMarkResponseCopyWithImpl(this._self, this._then);

  final OwnMarkResponse _self;
  final $Res Function(OwnMarkResponse) _then;

  /// Create a copy of OwnMarkResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? createdAt = null, Object? type = null}) {
    return _then(
      OwnMarkResponse(
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'own_mark.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OwnMark {
  /// Create a copy of OwnMark
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OwnMarkCopyWith<OwnMark> get copyWith => _$OwnMarkCopyWithImpl<OwnMark>(this as OwnMark, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as OwnMark;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OwnMark &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
  }

  @override
  int get hashCode {
    final _this = this as OwnMark;
    return Object.hash(runtimeType, _this.type, _this.createdAt);
  }

  @override
  String toString() {
    final _this = this as OwnMark;
    return 'OwnMark(type: ${_this.type}, createdAt: ${_this.createdAt})';
  }
}

/// @nodoc
abstract mixin class $OwnMarkCopyWith<$Res> {
  factory $OwnMarkCopyWith(OwnMark value, $Res Function(OwnMark) _then) = _$OwnMarkCopyWithImpl;
  @useResult
  $Res call({MessageMarkType type, DateTime createdAt});
}

/// @nodoc
class _$OwnMarkCopyWithImpl<$Res> implements $OwnMarkCopyWith<$Res> {
  _$OwnMarkCopyWithImpl(this._self, this._then);

  final OwnMark _self;
  final $Res Function(OwnMark) _then;

  /// Create a copy of OwnMark
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = null, Object? createdAt = null}) {
    return _then(
      OwnMark(
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as MessageMarkType,
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

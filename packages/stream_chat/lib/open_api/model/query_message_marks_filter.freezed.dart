// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_message_marks_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryMessageMarksFilter {
  String? get type;

  /// Create a copy of QueryMessageMarksFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QueryMessageMarksFilterCopyWith<QueryMessageMarksFilter> get copyWith =>
      _$QueryMessageMarksFilterCopyWithImpl<QueryMessageMarksFilter>(
        this as QueryMessageMarksFilter,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryMessageMarksFilter &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, type);

  @override
  String toString() {
    return 'QueryMessageMarksFilter(type: $type)';
  }
}

/// @nodoc
abstract mixin class $QueryMessageMarksFilterCopyWith<$Res> {
  factory $QueryMessageMarksFilterCopyWith(
    QueryMessageMarksFilter value,
    $Res Function(QueryMessageMarksFilter) _then,
  ) = _$QueryMessageMarksFilterCopyWithImpl;
  @useResult
  $Res call({String? type});
}

/// @nodoc
class _$QueryMessageMarksFilterCopyWithImpl<$Res> implements $QueryMessageMarksFilterCopyWith<$Res> {
  _$QueryMessageMarksFilterCopyWithImpl(this._self, this._then);

  final QueryMessageMarksFilter _self;
  final $Res Function(QueryMessageMarksFilter) _then;

  /// Create a copy of QueryMessageMarksFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = freezed}) {
    return _then(
      QueryMessageMarksFilter(
        type: freezed == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

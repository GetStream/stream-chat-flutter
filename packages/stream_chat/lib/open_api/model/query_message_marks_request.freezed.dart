// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_message_marks_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryMessageMarksRequest {
  QueryMessageMarksFilter? get filter;
  int? get limit;
  String? get next;

  /// Create a copy of QueryMessageMarksRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QueryMessageMarksRequestCopyWith<QueryMessageMarksRequest> get copyWith =>
      _$QueryMessageMarksRequestCopyWithImpl<QueryMessageMarksRequest>(
        this as QueryMessageMarksRequest,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryMessageMarksRequest &&
            (identical(other.filter, filter) || other.filter == filter) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.next, next) || other.next == next));
  }

  @override
  int get hashCode => Object.hash(runtimeType, filter, limit, next);

  @override
  String toString() {
    return 'QueryMessageMarksRequest(filter: $filter, limit: $limit, next: $next)';
  }
}

/// @nodoc
abstract mixin class $QueryMessageMarksRequestCopyWith<$Res> {
  factory $QueryMessageMarksRequestCopyWith(
    QueryMessageMarksRequest value,
    $Res Function(QueryMessageMarksRequest) _then,
  ) = _$QueryMessageMarksRequestCopyWithImpl;
  @useResult
  $Res call({QueryMessageMarksFilter? filter, int? limit, String? next});
}

/// @nodoc
class _$QueryMessageMarksRequestCopyWithImpl<$Res> implements $QueryMessageMarksRequestCopyWith<$Res> {
  _$QueryMessageMarksRequestCopyWithImpl(this._self, this._then);

  final QueryMessageMarksRequest _self;
  final $Res Function(QueryMessageMarksRequest) _then;

  /// Create a copy of QueryMessageMarksRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? filter = freezed,
    Object? limit = freezed,
    Object? next = freezed,
  }) {
    return _then(
      QueryMessageMarksRequest(
        filter: freezed == filter
            ? _self.filter
            : filter // ignore: cast_nullable_to_non_nullable
                  as QueryMessageMarksFilter?,
        limit: freezed == limit
            ? _self.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as int?,
        next: freezed == next
            ? _self.next
            : next // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

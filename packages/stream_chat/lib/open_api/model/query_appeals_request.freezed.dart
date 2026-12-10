// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_appeals_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryAppealsRequest {
  Map<String, Object?>? get filter;
  bool? get includeCount;
  int? get limit;
  String? get next;
  String? get prev;
  List<SortParamRequest>? get sort;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryAppealsRequest &&
            const DeepCollectionEquality().equals(other.filter, filter) &&
            (identical(other.includeCount, includeCount) || other.includeCount == includeCount) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.prev, prev) || other.prev == prev) &&
            const DeepCollectionEquality().equals(other.sort, sort));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(filter),
    includeCount,
    limit,
    next,
    prev,
    const DeepCollectionEquality().hash(sort),
  );

  @override
  String toString() {
    return 'QueryAppealsRequest(filter: $filter, includeCount: $includeCount, limit: $limit, next: $next, prev: $prev, sort: $sort)';
  }
}

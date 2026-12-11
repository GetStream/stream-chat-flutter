// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_threads_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryThreadsRequest {
  Map<String, Object?>? get filter;
  int? get limit;
  int? get memberLimit;
  String? get next;
  int? get participantLimit;
  String? get prev;
  int? get replyLimit;
  List<SortParamRequest>? get sort;
  bool? get watch;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryThreadsRequest &&
            const DeepCollectionEquality().equals(other.filter, filter) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.memberLimit, memberLimit) || other.memberLimit == memberLimit) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.participantLimit, participantLimit) || other.participantLimit == participantLimit) &&
            (identical(other.prev, prev) || other.prev == prev) &&
            (identical(other.replyLimit, replyLimit) || other.replyLimit == replyLimit) &&
            const DeepCollectionEquality().equals(other.sort, sort) &&
            (identical(other.watch, watch) || other.watch == watch));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(filter),
    limit,
    memberLimit,
    next,
    participantLimit,
    prev,
    replyLimit,
    const DeepCollectionEquality().hash(sort),
    watch,
  );

  @override
  String toString() {
    return 'QueryThreadsRequest(filter: $filter, limit: $limit, memberLimit: $memberLimit, next: $next, participantLimit: $participantLimit, prev: $prev, replyLimit: $replyLimit, sort: $sort, watch: $watch)';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_review_queue_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryReviewQueueRequest {
  bool? get excludeDefaultActionConfig;
  Map<String, Object?>? get filter;
  int? get limit;
  int? get lockCount;
  int? get lockDuration;
  bool? get lockItems;
  String? get next;
  String? get prev;
  List<SortParamRequest>? get sort;
  bool? get statsOnly;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryReviewQueueRequest &&
            (identical(
                  other.excludeDefaultActionConfig,
                  excludeDefaultActionConfig,
                ) ||
                other.excludeDefaultActionConfig == excludeDefaultActionConfig) &&
            const DeepCollectionEquality().equals(other.filter, filter) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.lockCount, lockCount) || other.lockCount == lockCount) &&
            (identical(other.lockDuration, lockDuration) || other.lockDuration == lockDuration) &&
            (identical(other.lockItems, lockItems) || other.lockItems == lockItems) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.prev, prev) || other.prev == prev) &&
            const DeepCollectionEquality().equals(other.sort, sort) &&
            (identical(other.statsOnly, statsOnly) || other.statsOnly == statsOnly));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    excludeDefaultActionConfig,
    const DeepCollectionEquality().hash(filter),
    limit,
    lockCount,
    lockDuration,
    lockItems,
    next,
    prev,
    const DeepCollectionEquality().hash(sort),
    statsOnly,
  );

  @override
  String toString() {
    return 'QueryReviewQueueRequest(excludeDefaultActionConfig: $excludeDefaultActionConfig, filter: $filter, limit: $limit, lockCount: $lockCount, lockDuration: $lockDuration, lockItems: $lockItems, next: $next, prev: $prev, sort: $sort, statsOnly: $statsOnly)';
  }
}

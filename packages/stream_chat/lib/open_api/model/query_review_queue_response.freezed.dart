// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_review_queue_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryReviewQueueResponse {
  Map<String, List<ModerationActionConfigResponse>> get actionConfig;
  Map<String, List<ModerationActionConfigResponse>>? get defaultActionConfig;
  String get duration;
  FilterConfigResponse? get filterConfig;
  List<ReviewQueueItemResponse> get items;
  String? get next;
  String? get prev;
  Map<String, Object?> get stats;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryReviewQueueResponse &&
            const DeepCollectionEquality().equals(
              other.actionConfig,
              actionConfig,
            ) &&
            const DeepCollectionEquality().equals(
              other.defaultActionConfig,
              defaultActionConfig,
            ) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.filterConfig, filterConfig) || other.filterConfig == filterConfig) &&
            const DeepCollectionEquality().equals(other.items, items) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.prev, prev) || other.prev == prev) &&
            const DeepCollectionEquality().equals(other.stats, stats));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(actionConfig),
    const DeepCollectionEquality().hash(defaultActionConfig),
    duration,
    filterConfig,
    const DeepCollectionEquality().hash(items),
    next,
    prev,
    const DeepCollectionEquality().hash(stats),
  );

  @override
  String toString() {
    return 'QueryReviewQueueResponse(actionConfig: $actionConfig, defaultActionConfig: $defaultActionConfig, duration: $duration, filterConfig: $filterConfig, items: $items, next: $next, prev: $prev, stats: $stats)';
  }
}

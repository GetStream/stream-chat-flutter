// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'count_review_queue_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CountReviewQueueResponse {
  bool get capped;
  DateTime? get computedAt;
  String get duration;
  bool get pending;
  int get total;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CountReviewQueueResponse &&
            (identical(other.capped, capped) || other.capped == capped) &&
            (identical(other.computedAt, computedAt) || other.computedAt == computedAt) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.pending, pending) || other.pending == pending) &&
            (identical(other.total, total) || other.total == total));
  }

  @override
  int get hashCode => Object.hash(runtimeType, capped, computedAt, duration, pending, total);

  @override
  String toString() {
    return 'CountReviewQueueResponse(capped: $capped, computedAt: $computedAt, duration: $duration, pending: $pending, total: $total)';
  }
}

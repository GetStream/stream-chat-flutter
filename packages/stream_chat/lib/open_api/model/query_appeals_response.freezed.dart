// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_appeals_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryAppealsResponse {
  bool? get capped;
  String get duration;
  List<AppealItemResponse> get items;
  String? get next;
  String? get prev;
  int? get total;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryAppealsResponse &&
            (identical(other.capped, capped) || other.capped == capped) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            const DeepCollectionEquality().equals(other.items, items) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.prev, prev) || other.prev == prev) &&
            (identical(other.total, total) || other.total == total));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    capped,
    duration,
    const DeepCollectionEquality().hash(items),
    next,
    prev,
    total,
  );

  @override
  String toString() {
    return 'QueryAppealsResponse(capped: $capped, duration: $duration, items: $items, next: $next, prev: $prev, total: $total)';
  }
}

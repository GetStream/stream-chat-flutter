// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_scheduled_messages_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryScheduledMessagesRequest {
  ScheduledMessagesFilter? get filter;
  int? get limit;
  String? get next;
  List<SortParamRequest>? get sort;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryScheduledMessagesRequest &&
            (identical(other.filter, filter) || other.filter == filter) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.next, next) || other.next == next) &&
            const DeepCollectionEquality().equals(other.sort, sort));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    filter,
    limit,
    next,
    const DeepCollectionEquality().hash(sort),
  );

  @override
  String toString() {
    return 'QueryScheduledMessagesRequest(filter: $filter, limit: $limit, next: $next, sort: $sort)';
  }
}

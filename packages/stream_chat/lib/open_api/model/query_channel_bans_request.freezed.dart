// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_channel_bans_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryChannelBansRequest {
  bool? get excludeExpiredBans;
  Map<String, Object?>? get filterConditions;
  bool? get includeTotal;
  int? get limit;
  String? get next;
  String? get prev;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryChannelBansRequest &&
            (identical(other.excludeExpiredBans, excludeExpiredBans) ||
                other.excludeExpiredBans == excludeExpiredBans) &&
            const DeepCollectionEquality().equals(
              other.filterConditions,
              filterConditions,
            ) &&
            (identical(other.includeTotal, includeTotal) || other.includeTotal == includeTotal) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.prev, prev) || other.prev == prev));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    excludeExpiredBans,
    const DeepCollectionEquality().hash(filterConditions),
    includeTotal,
    limit,
    next,
    prev,
  );

  @override
  String toString() {
    return 'QueryChannelBansRequest(excludeExpiredBans: $excludeExpiredBans, filterConditions: $filterConditions, includeTotal: $includeTotal, limit: $limit, next: $next, prev: $prev)';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_channel_bans_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryChannelBansResponse {
  List<ChannelBanResponse> get bans;
  String get duration;
  String? get next;
  String? get prev;
  int? get total;
  ChannelBansScopeTotals? get totalByScope;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryChannelBansResponse &&
            const DeepCollectionEquality().equals(other.bans, bans) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.prev, prev) || other.prev == prev) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.totalByScope, totalByScope) || other.totalByScope == totalByScope));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(bans),
    duration,
    next,
    prev,
    total,
    totalByScope,
  );

  @override
  String toString() {
    return 'QueryChannelBansResponse(bans: $bans, duration: $duration, next: $next, prev: $prev, total: $total, totalByScope: $totalByScope)';
  }
}

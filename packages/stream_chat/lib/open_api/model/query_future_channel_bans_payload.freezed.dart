// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_future_channel_bans_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryFutureChannelBansPayload {
  @override
  bool operator ==(Object other) {
    final _this = this as QueryFutureChannelBansPayload;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryFutureChannelBansPayload &&
            (identical(other.createdAtAfter, _this.createdAtAfter) || other.createdAtAfter == _this.createdAtAfter) &&
            (identical(
                  other.createdAtAfterOrEqual,
                  _this.createdAtAfterOrEqual,
                ) ||
                other.createdAtAfterOrEqual == _this.createdAtAfterOrEqual) &&
            (identical(other.createdAtBefore, _this.createdAtBefore) ||
                other.createdAtBefore == _this.createdAtBefore) &&
            (identical(
                  other.createdAtBeforeOrEqual,
                  _this.createdAtBeforeOrEqual,
                ) ||
                other.createdAtBeforeOrEqual == _this.createdAtBeforeOrEqual) &&
            (identical(other.excludeExpiredBans, _this.excludeExpiredBans) ||
                other.excludeExpiredBans == _this.excludeExpiredBans) &&
            (identical(other.includeTotal, _this.includeTotal) || other.includeTotal == _this.includeTotal) &&
            (identical(other.limit, _this.limit) || other.limit == _this.limit) &&
            (identical(other.offset, _this.offset) || other.offset == _this.offset) &&
            (identical(other.targetUserId, _this.targetUserId) || other.targetUserId == _this.targetUserId));
  }

  @override
  int get hashCode {
    final _this = this as QueryFutureChannelBansPayload;
    return Object.hash(
      runtimeType,
      _this.createdAtAfter,
      _this.createdAtAfterOrEqual,
      _this.createdAtBefore,
      _this.createdAtBeforeOrEqual,
      _this.excludeExpiredBans,
      _this.includeTotal,
      _this.limit,
      _this.offset,
      _this.targetUserId,
    );
  }

  @override
  String toString() {
    final _this = this as QueryFutureChannelBansPayload;
    return 'QueryFutureChannelBansPayload(createdAtAfter: ${_this.createdAtAfter}, createdAtAfterOrEqual: ${_this.createdAtAfterOrEqual}, createdAtBefore: ${_this.createdAtBefore}, createdAtBeforeOrEqual: ${_this.createdAtBeforeOrEqual}, excludeExpiredBans: ${_this.excludeExpiredBans}, includeTotal: ${_this.includeTotal}, limit: ${_this.limit}, offset: ${_this.offset}, targetUserId: ${_this.targetUserId})';
  }
}

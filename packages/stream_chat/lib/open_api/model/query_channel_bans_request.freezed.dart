// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_channel_bans_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryChannelBansRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as QueryChannelBansRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryChannelBansRequest &&
            (identical(other.excludeExpiredBans, _this.excludeExpiredBans) ||
                other.excludeExpiredBans == _this.excludeExpiredBans) &&
            const DeepCollectionEquality().equals(
              other.filterConditions,
              _this.filterConditions,
            ) &&
            (identical(other.includeTotal, _this.includeTotal) || other.includeTotal == _this.includeTotal) &&
            (identical(other.limit, _this.limit) || other.limit == _this.limit) &&
            (identical(other.next, _this.next) || other.next == _this.next) &&
            (identical(other.prev, _this.prev) || other.prev == _this.prev));
  }

  @override
  int get hashCode {
    final _this = this as QueryChannelBansRequest;
    return Object.hash(
      runtimeType,
      _this.excludeExpiredBans,
      const DeepCollectionEquality().hash(_this.filterConditions),
      _this.includeTotal,
      _this.limit,
      _this.next,
      _this.prev,
    );
  }

  @override
  String toString() {
    final _this = this as QueryChannelBansRequest;
    return 'QueryChannelBansRequest(excludeExpiredBans: ${_this.excludeExpiredBans}, filterConditions: ${_this.filterConditions}, includeTotal: ${_this.includeTotal}, limit: ${_this.limit}, next: ${_this.next}, prev: ${_this.prev})';
  }
}

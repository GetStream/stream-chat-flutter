// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wrapped_unread_counts_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WrappedUnreadCountsResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as WrappedUnreadCountsResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WrappedUnreadCountsResponse &&
            const DeepCollectionEquality().equals(
              other.channelType,
              _this.channelType,
            ) &&
            const DeepCollectionEquality().equals(
              other.channels,
              _this.channels,
            ) &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(
              other.threads,
              _this.threads,
            ) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            const DeepCollectionEquality().equals(
              other.totalUnreadCountByTeam,
              _this.totalUnreadCountByTeam,
            ) &&
            (identical(
                  other.totalUnreadThreadsCount,
                  _this.totalUnreadThreadsCount,
                ) ||
                other.totalUnreadThreadsCount == _this.totalUnreadThreadsCount));
  }

  @override
  int get hashCode {
    final _this = this as WrappedUnreadCountsResponse;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.channelType),
      const DeepCollectionEquality().hash(_this.channels),
      _this.duration,
      const DeepCollectionEquality().hash(_this.threads),
      _this.totalUnreadCount,
      const DeepCollectionEquality().hash(_this.totalUnreadCountByTeam),
      _this.totalUnreadThreadsCount,
    );
  }

  @override
  String toString() {
    final _this = this as WrappedUnreadCountsResponse;
    return 'WrappedUnreadCountsResponse(channelType: ${_this.channelType}, channels: ${_this.channels}, duration: ${_this.duration}, threads: ${_this.threads}, totalUnreadCount: ${_this.totalUnreadCount}, totalUnreadCountByTeam: ${_this.totalUnreadCountByTeam}, totalUnreadThreadsCount: ${_this.totalUnreadThreadsCount})';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wrapped_unread_counts_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WrappedUnreadCountsResponse {
  List<UnreadCountsChannelType> get channelType;
  List<UnreadCountsChannel> get channels;
  String get duration;
  List<UnreadCountsThread> get threads;
  int get totalUnreadCount;
  Map<String, int>? get totalUnreadCountByTeam;
  int get totalUnreadThreadsCount;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WrappedUnreadCountsResponse &&
            const DeepCollectionEquality().equals(
              other.channelType,
              channelType,
            ) &&
            const DeepCollectionEquality().equals(other.channels, channels) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            const DeepCollectionEquality().equals(other.threads, threads) &&
            (identical(other.totalUnreadCount, totalUnreadCount) || other.totalUnreadCount == totalUnreadCount) &&
            const DeepCollectionEquality().equals(
              other.totalUnreadCountByTeam,
              totalUnreadCountByTeam,
            ) &&
            (identical(
                  other.totalUnreadThreadsCount,
                  totalUnreadThreadsCount,
                ) ||
                other.totalUnreadThreadsCount == totalUnreadThreadsCount));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(channelType),
    const DeepCollectionEquality().hash(channels),
    duration,
    const DeepCollectionEquality().hash(threads),
    totalUnreadCount,
    const DeepCollectionEquality().hash(totalUnreadCountByTeam),
    totalUnreadThreadsCount,
  );

  @override
  String toString() {
    return 'WrappedUnreadCountsResponse(channelType: $channelType, channels: $channels, duration: $duration, threads: $threads, totalUnreadCount: $totalUnreadCount, totalUnreadCountByTeam: $totalUnreadCountByTeam, totalUnreadThreadsCount: $totalUnreadThreadsCount)';
  }
}

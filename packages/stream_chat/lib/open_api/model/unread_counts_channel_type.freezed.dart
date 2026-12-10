// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unread_counts_channel_type.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnreadCountsChannelType {
  int get channelCount;
  String get channelType;
  int get unreadCount;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnreadCountsChannelType &&
            (identical(other.channelCount, channelCount) || other.channelCount == channelCount) &&
            (identical(other.channelType, channelType) || other.channelType == channelType) &&
            (identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, channelCount, channelType, unreadCount);

  @override
  String toString() {
    return 'UnreadCountsChannelType(channelCount: $channelCount, channelType: $channelType, unreadCount: $unreadCount)';
  }
}

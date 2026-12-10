// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grouped_channels_bucket.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GroupedChannelsBucket {
  List<ChannelStateResponseFields> get channels;
  String? get next;
  String? get prev;
  int? get unreadChannels;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GroupedChannelsBucket &&
            const DeepCollectionEquality().equals(other.channels, channels) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.prev, prev) || other.prev == prev) &&
            (identical(other.unreadChannels, unreadChannels) || other.unreadChannels == unreadChannels));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(channels),
    next,
    prev,
    unreadChannels,
  );

  @override
  String toString() {
    return 'GroupedChannelsBucket(channels: $channels, next: $next, prev: $prev, unreadChannels: $unreadChannels)';
  }
}

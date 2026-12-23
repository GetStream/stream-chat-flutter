// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grouped_channels_bucket.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GroupedChannelsBucket {
  @override
  bool operator ==(Object other) {
    final _this = this as GroupedChannelsBucket;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GroupedChannelsBucket &&
            const DeepCollectionEquality().equals(
              other.channels,
              _this.channels,
            ) &&
            (identical(other.next, _this.next) || other.next == _this.next) &&
            (identical(other.prev, _this.prev) || other.prev == _this.prev) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels));
  }

  @override
  int get hashCode {
    final _this = this as GroupedChannelsBucket;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.channels),
      _this.next,
      _this.prev,
      _this.unreadChannels,
    );
  }

  @override
  String toString() {
    final _this = this as GroupedChannelsBucket;
    return 'GroupedChannelsBucket(channels: ${_this.channels}, next: ${_this.next}, prev: ${_this.prev}, unreadChannels: ${_this.unreadChannels})';
  }
}

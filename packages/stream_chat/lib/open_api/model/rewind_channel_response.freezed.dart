// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rewind_channel_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RewindChannelResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as RewindChannelResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RewindChannelResponse &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.rewind, _this.rewind) || other.rewind == _this.rewind));
  }

  @override
  int get hashCode {
    final _this = this as RewindChannelResponse;
    return Object.hash(
      runtimeType,
      _this.channel,
      _this.duration,
      _this.rewind,
    );
  }

  @override
  String toString() {
    final _this = this as RewindChannelResponse;
    return 'RewindChannelResponse(channel: ${_this.channel}, duration: ${_this.duration}, rewind: ${_this.rewind})';
  }
}

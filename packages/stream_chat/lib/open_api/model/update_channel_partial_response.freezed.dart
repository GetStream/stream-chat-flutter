// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_channel_partial_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateChannelPartialResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as UpdateChannelPartialResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateChannelPartialResponse &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ));
  }

  @override
  int get hashCode {
    final _this = this as UpdateChannelPartialResponse;
    return Object.hash(
      runtimeType,
      _this.channel,
      _this.duration,
      const DeepCollectionEquality().hash(_this.members),
    );
  }

  @override
  String toString() {
    final _this = this as UpdateChannelPartialResponse;
    return 'UpdateChannelPartialResponse(channel: ${_this.channel}, duration: ${_this.duration}, members: ${_this.members})';
  }
}

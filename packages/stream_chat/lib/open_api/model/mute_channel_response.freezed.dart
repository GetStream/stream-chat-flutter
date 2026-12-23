// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mute_channel_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MuteChannelResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as MuteChannelResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MuteChannelResponse &&
            (identical(other.channelMute, _this.channelMute) || other.channelMute == _this.channelMute) &&
            const DeepCollectionEquality().equals(
              other.channelMutes,
              _this.channelMutes,
            ) &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.ownUser, _this.ownUser) || other.ownUser == _this.ownUser));
  }

  @override
  int get hashCode {
    final _this = this as MuteChannelResponse;
    return Object.hash(
      runtimeType,
      _this.channelMute,
      const DeepCollectionEquality().hash(_this.channelMutes),
      _this.duration,
      _this.ownUser,
    );
  }

  @override
  String toString() {
    final _this = this as MuteChannelResponse;
    return 'MuteChannelResponse(channelMute: ${_this.channelMute}, channelMutes: ${_this.channelMutes}, duration: ${_this.duration}, ownUser: ${_this.ownUser})';
  }
}

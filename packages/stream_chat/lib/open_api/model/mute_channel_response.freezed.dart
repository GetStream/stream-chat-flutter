// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mute_channel_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MuteChannelResponse {
  ChannelMute? get channelMute;
  List<ChannelMute>? get channelMutes;
  String get duration;
  OwnUserResponse? get ownUser;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MuteChannelResponse &&
            (identical(other.channelMute, channelMute) || other.channelMute == channelMute) &&
            const DeepCollectionEquality().equals(
              other.channelMutes,
              channelMutes,
            ) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.ownUser, ownUser) || other.ownUser == ownUser));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    channelMute,
    const DeepCollectionEquality().hash(channelMutes),
    duration,
    ownUser,
  );

  @override
  String toString() {
    return 'MuteChannelResponse(channelMute: $channelMute, channelMutes: $channelMutes, duration: $duration, ownUser: $ownUser)';
  }
}

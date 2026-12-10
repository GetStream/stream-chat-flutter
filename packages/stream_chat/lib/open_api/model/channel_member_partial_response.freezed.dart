// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_member_partial_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelMemberPartialResponse {
  String get channelRole;
  Map<String, Object?>? get custom;
  bool get notificationsMuted;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelMemberPartialResponse &&
            (identical(other.channelRole, channelRole) || other.channelRole == channelRole) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.notificationsMuted, notificationsMuted) ||
                other.notificationsMuted == notificationsMuted));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    channelRole,
    const DeepCollectionEquality().hash(custom),
    notificationsMuted,
  );

  @override
  String toString() {
    return 'ChannelMemberPartialResponse(channelRole: $channelRole, custom: $custom, notificationsMuted: $notificationsMuted)';
  }
}

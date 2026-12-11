// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unmute_channel_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnmuteChannelRequest {
  List<String>? get channelCids;
  int? get expiration;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnmuteChannelRequest &&
            const DeepCollectionEquality().equals(
              other.channelCids,
              channelCids,
            ) &&
            (identical(other.expiration, expiration) || other.expiration == expiration));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(channelCids),
    expiration,
  );

  @override
  String toString() {
    return 'UnmuteChannelRequest(channelCids: $channelCids, expiration: $expiration)';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'unmute_channel_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UnmuteChannelRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as UnmuteChannelRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UnmuteChannelRequest &&
            const DeepCollectionEquality().equals(
              other.channelCids,
              _this.channelCids,
            ) &&
            (identical(other.expiration, _this.expiration) || other.expiration == _this.expiration));
  }

  @override
  int get hashCode {
    final _this = this as UnmuteChannelRequest;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.channelCids),
      _this.expiration,
    );
  }

  @override
  String toString() {
    final _this = this as UnmuteChannelRequest;
    return 'UnmuteChannelRequest(channelCids: ${_this.channelCids}, expiration: ${_this.expiration})';
  }
}

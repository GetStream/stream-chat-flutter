// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shared_location_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SharedLocationResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as SharedLocationResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SharedLocationResponse &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.createdByDeviceId, _this.createdByDeviceId) ||
                other.createdByDeviceId == _this.createdByDeviceId) &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.endAt, _this.endAt) || other.endAt == _this.endAt) &&
            (identical(other.latitude, _this.latitude) || other.latitude == _this.latitude) &&
            (identical(other.longitude, _this.longitude) || other.longitude == _this.longitude) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as SharedLocationResponse;
    return Object.hash(
      runtimeType,
      _this.channel,
      _this.channelCid,
      _this.createdAt,
      _this.createdByDeviceId,
      _this.duration,
      _this.endAt,
      _this.latitude,
      _this.longitude,
      _this.message,
      _this.messageId,
      _this.updatedAt,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as SharedLocationResponse;
    return 'SharedLocationResponse(channel: ${_this.channel}, channelCid: ${_this.channelCid}, createdAt: ${_this.createdAt}, createdByDeviceId: ${_this.createdByDeviceId}, duration: ${_this.duration}, endAt: ${_this.endAt}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, message: ${_this.message}, messageId: ${_this.messageId}, updatedAt: ${_this.updatedAt}, userId: ${_this.userId})';
  }
}

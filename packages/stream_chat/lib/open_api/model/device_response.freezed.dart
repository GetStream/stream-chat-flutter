// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeviceResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as DeviceResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeviceResponse &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.disabled, _this.disabled) || other.disabled == _this.disabled) &&
            (identical(other.disabledReason, _this.disabledReason) || other.disabledReason == _this.disabledReason) &&
            (identical(other.hardwareId, _this.hardwareId) || other.hardwareId == _this.hardwareId) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.pushProvider, _this.pushProvider) || other.pushProvider == _this.pushProvider) &&
            (identical(other.pushProviderName, _this.pushProviderName) ||
                other.pushProviderName == _this.pushProviderName) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId) &&
            (identical(other.voip, _this.voip) || other.voip == _this.voip));
  }

  @override
  int get hashCode {
    final _this = this as DeviceResponse;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      _this.disabled,
      _this.disabledReason,
      _this.hardwareId,
      _this.id,
      _this.pushProvider,
      _this.pushProviderName,
      _this.userId,
      _this.voip,
    );
  }

  @override
  String toString() {
    final _this = this as DeviceResponse;
    return 'DeviceResponse(createdAt: ${_this.createdAt}, disabled: ${_this.disabled}, disabledReason: ${_this.disabledReason}, hardwareId: ${_this.hardwareId}, id: ${_this.id}, pushProvider: ${_this.pushProvider}, pushProviderName: ${_this.pushProviderName}, userId: ${_this.userId}, voip: ${_this.voip})';
  }
}

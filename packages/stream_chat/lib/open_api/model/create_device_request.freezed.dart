// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_device_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateDeviceRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as CreateDeviceRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateDeviceRequest &&
            (identical(other.hardwareId, _this.hardwareId) || other.hardwareId == _this.hardwareId) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.pushProvider, _this.pushProvider) || other.pushProvider == _this.pushProvider) &&
            (identical(other.pushProviderName, _this.pushProviderName) ||
                other.pushProviderName == _this.pushProviderName) &&
            (identical(other.voipToken, _this.voipToken) || other.voipToken == _this.voipToken));
  }

  @override
  int get hashCode {
    final _this = this as CreateDeviceRequest;
    return Object.hash(
      runtimeType,
      _this.hardwareId,
      _this.id,
      _this.pushProvider,
      _this.pushProviderName,
      _this.voipToken,
    );
  }

  @override
  String toString() {
    final _this = this as CreateDeviceRequest;
    return 'CreateDeviceRequest(hardwareId: ${_this.hardwareId}, id: ${_this.id}, pushProvider: ${_this.pushProvider}, pushProviderName: ${_this.pushProviderName}, voipToken: ${_this.voipToken})';
  }
}

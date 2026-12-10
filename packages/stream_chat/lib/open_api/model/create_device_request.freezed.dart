// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_device_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateDeviceRequest {
  String? get hardwareId;
  String get id;
  PushProviderName get pushProvider;
  String? get pushProviderName;
  bool? get voipToken;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateDeviceRequest &&
            (identical(other.hardwareId, hardwareId) || other.hardwareId == hardwareId) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.pushProvider, pushProvider) || other.pushProvider == pushProvider) &&
            (identical(other.pushProviderName, pushProviderName) || other.pushProviderName == pushProviderName) &&
            (identical(other.voipToken, voipToken) || other.voipToken == voipToken));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    hardwareId,
    id,
    pushProvider,
    pushProviderName,
    voipToken,
  );

  @override
  String toString() {
    return 'CreateDeviceRequest(hardwareId: $hardwareId, id: $id, pushProvider: $pushProvider, pushProviderName: $pushProviderName, voipToken: $voipToken)';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeviceResponse {
  DateTime get createdAt;
  bool? get disabled;
  String? get disabledReason;
  String? get hardwareId;
  String get id;
  PushProviderName get pushProvider;
  String? get pushProviderName;
  String get userId;
  bool? get voip;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeviceResponse &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.disabled, disabled) || other.disabled == disabled) &&
            (identical(other.disabledReason, disabledReason) || other.disabledReason == disabledReason) &&
            (identical(other.hardwareId, hardwareId) || other.hardwareId == hardwareId) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.pushProvider, pushProvider) || other.pushProvider == pushProvider) &&
            (identical(other.pushProviderName, pushProviderName) || other.pushProviderName == pushProviderName) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.voip, voip) || other.voip == voip));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    createdAt,
    disabled,
    disabledReason,
    hardwareId,
    id,
    pushProvider,
    pushProviderName,
    userId,
    voip,
  );

  @override
  String toString() {
    return 'DeviceResponse(createdAt: $createdAt, disabled: $disabled, disabledReason: $disabledReason, hardwareId: $hardwareId, id: $id, pushProvider: $pushProvider, pushProviderName: $pushProviderName, userId: $userId, voip: $voip)';
  }
}

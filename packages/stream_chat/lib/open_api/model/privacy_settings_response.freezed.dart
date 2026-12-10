// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'privacy_settings_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PrivacySettingsResponse {
  DeliveryReceiptsResponse? get deliveryReceipts;
  ReadReceiptsResponse? get readReceipts;
  TypingIndicatorsResponse? get typingIndicators;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PrivacySettingsResponse &&
            (identical(other.deliveryReceipts, deliveryReceipts) || other.deliveryReceipts == deliveryReceipts) &&
            (identical(other.readReceipts, readReceipts) || other.readReceipts == readReceipts) &&
            (identical(other.typingIndicators, typingIndicators) || other.typingIndicators == typingIndicators));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    deliveryReceipts,
    readReceipts,
    typingIndicators,
  );

  @override
  String toString() {
    return 'PrivacySettingsResponse(deliveryReceipts: $deliveryReceipts, readReceipts: $readReceipts, typingIndicators: $typingIndicators)';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'privacy_settings_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PrivacySettingsResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as PrivacySettingsResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PrivacySettingsResponse &&
            (identical(other.deliveryReceipts, _this.deliveryReceipts) ||
                other.deliveryReceipts == _this.deliveryReceipts) &&
            (identical(other.readReceipts, _this.readReceipts) || other.readReceipts == _this.readReceipts) &&
            (identical(other.typingIndicators, _this.typingIndicators) ||
                other.typingIndicators == _this.typingIndicators));
  }

  @override
  int get hashCode {
    final _this = this as PrivacySettingsResponse;
    return Object.hash(
      runtimeType,
      _this.deliveryReceipts,
      _this.readReceipts,
      _this.typingIndicators,
    );
  }

  @override
  String toString() {
    final _this = this as PrivacySettingsResponse;
    return 'PrivacySettingsResponse(deliveryReceipts: ${_this.deliveryReceipts}, readReceipts: ${_this.readReceipts}, typingIndicators: ${_this.typingIndicators})';
  }
}

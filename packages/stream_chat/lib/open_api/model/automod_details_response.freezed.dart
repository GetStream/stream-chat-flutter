// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'automod_details_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AutomodDetailsResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as AutomodDetailsResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AutomodDetailsResponse &&
            (identical(other.action, _this.action) || other.action == _this.action) &&
            const DeepCollectionEquality().equals(
              other.imageLabels,
              _this.imageLabels,
            ) &&
            (identical(other.messageDetails, _this.messageDetails) || other.messageDetails == _this.messageDetails) &&
            (identical(other.originalMessageType, _this.originalMessageType) ||
                other.originalMessageType == _this.originalMessageType) &&
            (identical(other.result, _this.result) || other.result == _this.result));
  }

  @override
  int get hashCode {
    final _this = this as AutomodDetailsResponse;
    return Object.hash(
      runtimeType,
      _this.action,
      const DeepCollectionEquality().hash(_this.imageLabels),
      _this.messageDetails,
      _this.originalMessageType,
      _this.result,
    );
  }

  @override
  String toString() {
    final _this = this as AutomodDetailsResponse;
    return 'AutomodDetailsResponse(action: ${_this.action}, imageLabels: ${_this.imageLabels}, messageDetails: ${_this.messageDetails}, originalMessageType: ${_this.originalMessageType}, result: ${_this.result})';
  }
}

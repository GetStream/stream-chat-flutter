// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'automod_details_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AutomodDetailsResponse {
  String? get action;
  List<String>? get imageLabels;
  FlagMessageDetailsResponse? get messageDetails;
  String? get originalMessageType;
  MessageModerationResult? get result;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AutomodDetailsResponse &&
            (identical(other.action, action) || other.action == action) &&
            const DeepCollectionEquality().equals(
              other.imageLabels,
              imageLabels,
            ) &&
            (identical(other.messageDetails, messageDetails) || other.messageDetails == messageDetails) &&
            (identical(other.originalMessageType, originalMessageType) ||
                other.originalMessageType == originalMessageType) &&
            (identical(other.result, result) || other.result == result));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    action,
    const DeepCollectionEquality().hash(imageLabels),
    messageDetails,
    originalMessageType,
    result,
  );

  @override
  String toString() {
    return 'AutomodDetailsResponse(action: $action, imageLabels: $imageLabels, messageDetails: $messageDetails, originalMessageType: $originalMessageType, result: $result)';
  }
}

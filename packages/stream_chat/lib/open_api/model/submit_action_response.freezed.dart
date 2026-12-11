// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_action_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmitActionResponse {
  AppealItemResponse? get appealItem;
  String? get autoRestoreWarning;
  String get duration;
  ReviewQueueItemResponse? get item;
  String? get itemId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitActionResponse &&
            (identical(other.appealItem, appealItem) || other.appealItem == appealItem) &&
            (identical(other.autoRestoreWarning, autoRestoreWarning) ||
                other.autoRestoreWarning == autoRestoreWarning) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.item, item) || other.item == item) &&
            (identical(other.itemId, itemId) || other.itemId == itemId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    appealItem,
    autoRestoreWarning,
    duration,
    item,
    itemId,
  );

  @override
  String toString() {
    return 'SubmitActionResponse(appealItem: $appealItem, autoRestoreWarning: $autoRestoreWarning, duration: $duration, item: $item, itemId: $itemId)';
  }
}

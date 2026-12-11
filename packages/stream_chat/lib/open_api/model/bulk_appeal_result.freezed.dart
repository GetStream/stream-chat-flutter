// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bulk_appeal_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BulkAppealResult {
  String get appealId;
  AppealItemResponse? get appealItem;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BulkAppealResult &&
            (identical(other.appealId, appealId) || other.appealId == appealId) &&
            (identical(other.appealItem, appealItem) || other.appealItem == appealItem));
  }

  @override
  int get hashCode => Object.hash(runtimeType, appealId, appealItem);

  @override
  String toString() {
    return 'BulkAppealResult(appealId: $appealId, appealItem: $appealItem)';
  }
}

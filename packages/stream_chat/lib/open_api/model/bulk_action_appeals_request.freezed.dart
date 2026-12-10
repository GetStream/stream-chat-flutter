// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bulk_action_appeals_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BulkActionAppealsRequest {
  BulkActionAppealsRequestActionType get actionType;
  List<String> get appealIds;
  MarkReviewedRequestPayload? get markReviewed;
  RejectAppealRequestPayload? get rejectAppeal;
  RestoreActionRequestPayload? get restore;
  UnbanActionRequestPayload? get unban;
  UnblockActionRequestPayload? get unblock;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BulkActionAppealsRequest &&
            (identical(other.actionType, actionType) || other.actionType == actionType) &&
            const DeepCollectionEquality().equals(other.appealIds, appealIds) &&
            (identical(other.markReviewed, markReviewed) || other.markReviewed == markReviewed) &&
            (identical(other.rejectAppeal, rejectAppeal) || other.rejectAppeal == rejectAppeal) &&
            (identical(other.restore, restore) || other.restore == restore) &&
            (identical(other.unban, unban) || other.unban == unban) &&
            (identical(other.unblock, unblock) || other.unblock == unblock));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    actionType,
    const DeepCollectionEquality().hash(appealIds),
    markReviewed,
    rejectAppeal,
    restore,
    unban,
    unblock,
  );

  @override
  String toString() {
    return 'BulkActionAppealsRequest(actionType: $actionType, appealIds: $appealIds, markReviewed: $markReviewed, rejectAppeal: $rejectAppeal, restore: $restore, unban: $unban, unblock: $unblock)';
  }
}

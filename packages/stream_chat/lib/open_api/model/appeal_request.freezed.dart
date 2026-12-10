// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appeal_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppealRequest {
  String get appealReason;
  List<String>? get attachments;
  String? get channelCid;
  String get entityId;
  String get entityType;
  String? get reviewQueueItemId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppealRequest &&
            (identical(other.appealReason, appealReason) || other.appealReason == appealReason) &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            (identical(other.channelCid, channelCid) || other.channelCid == channelCid) &&
            (identical(other.entityId, entityId) || other.entityId == entityId) &&
            (identical(other.entityType, entityType) || other.entityType == entityType) &&
            (identical(other.reviewQueueItemId, reviewQueueItemId) || other.reviewQueueItemId == reviewQueueItemId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    appealReason,
    const DeepCollectionEquality().hash(attachments),
    channelCid,
    entityId,
    entityType,
    reviewQueueItemId,
  );

  @override
  String toString() {
    return 'AppealRequest(appealReason: $appealReason, attachments: $attachments, channelCid: $channelCid, entityId: $entityId, entityType: $entityType, reviewQueueItemId: $reviewQueueItemId)';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'appeal_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppealRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as AppealRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppealRequest &&
            (identical(other.appealReason, _this.appealReason) || other.appealReason == _this.appealReason) &&
            const DeepCollectionEquality().equals(
              other.attachments,
              _this.attachments,
            ) &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.entityId, _this.entityId) || other.entityId == _this.entityId) &&
            (identical(other.entityType, _this.entityType) || other.entityType == _this.entityType) &&
            (identical(other.reviewQueueItemId, _this.reviewQueueItemId) ||
                other.reviewQueueItemId == _this.reviewQueueItemId));
  }

  @override
  int get hashCode {
    final _this = this as AppealRequest;
    return Object.hash(
      runtimeType,
      _this.appealReason,
      const DeepCollectionEquality().hash(_this.attachments),
      _this.channelCid,
      _this.entityId,
      _this.entityType,
      _this.reviewQueueItemId,
    );
  }

  @override
  String toString() {
    final _this = this as AppealRequest;
    return 'AppealRequest(appealReason: ${_this.appealReason}, attachments: ${_this.attachments}, channelCid: ${_this.channelCid}, entityId: ${_this.entityId}, entityType: ${_this.entityType}, reviewQueueItemId: ${_this.reviewQueueItemId})';
  }
}

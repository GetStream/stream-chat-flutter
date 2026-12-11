// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delete_user_request_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeleteUserRequestPayload {
  bool? get deleteConversationChannels;
  bool? get deleteFeedsContent;
  String? get entityId;
  String? get entityType;
  bool? get hardDelete;
  bool? get markMessagesDeleted;
  String? get reason;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteUserRequestPayload &&
            (identical(
                  other.deleteConversationChannels,
                  deleteConversationChannels,
                ) ||
                other.deleteConversationChannels == deleteConversationChannels) &&
            (identical(other.deleteFeedsContent, deleteFeedsContent) ||
                other.deleteFeedsContent == deleteFeedsContent) &&
            (identical(other.entityId, entityId) || other.entityId == entityId) &&
            (identical(other.entityType, entityType) || other.entityType == entityType) &&
            (identical(other.hardDelete, hardDelete) || other.hardDelete == hardDelete) &&
            (identical(other.markMessagesDeleted, markMessagesDeleted) ||
                other.markMessagesDeleted == markMessagesDeleted) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    deleteConversationChannels,
    deleteFeedsContent,
    entityId,
    entityType,
    hardDelete,
    markMessagesDeleted,
    reason,
  );

  @override
  String toString() {
    return 'DeleteUserRequestPayload(deleteConversationChannels: $deleteConversationChannels, deleteFeedsContent: $deleteFeedsContent, entityId: $entityId, entityType: $entityType, hardDelete: $hardDelete, markMessagesDeleted: $markMessagesDeleted, reason: $reason)';
  }
}

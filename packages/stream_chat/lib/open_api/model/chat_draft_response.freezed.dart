// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_draft_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatDraftResponse {
  String get channelCid;
  DateTime get createdAt;
  ChatDraftPayloadResponse get message;
  String? get parentId;
  ChatMessageResponse? get parentMessage;
  ChatMessageResponse? get quotedMessage;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatDraftResponse &&
            (identical(other.channelCid, channelCid) || other.channelCid == channelCid) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.parentId, parentId) || other.parentId == parentId) &&
            (identical(other.parentMessage, parentMessage) || other.parentMessage == parentMessage) &&
            (identical(other.quotedMessage, quotedMessage) || other.quotedMessage == quotedMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    channelCid,
    createdAt,
    message,
    parentId,
    parentMessage,
    quotedMessage,
  );

  @override
  String toString() {
    return 'ChatDraftResponse(channelCid: $channelCid, createdAt: $createdAt, message: $message, parentId: $parentId, parentMessage: $parentMessage, quotedMessage: $quotedMessage)';
  }
}

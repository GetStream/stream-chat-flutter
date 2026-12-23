// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'thread_state_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ThreadStateResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ThreadStateResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ThreadStateResponse &&
            (identical(
                  other.activeParticipantCount,
                  _this.activeParticipantCount,
                ) ||
                other.activeParticipantCount == _this.activeParticipantCount) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy) &&
            (identical(other.createdByUserId, _this.createdByUserId) ||
                other.createdByUserId == _this.createdByUserId) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt) &&
            (identical(other.draft, _this.draft) || other.draft == _this.draft) &&
            (identical(other.lastMessageAt, _this.lastMessageAt) || other.lastMessageAt == _this.lastMessageAt) &&
            const DeepCollectionEquality().equals(
              other.latestReplies,
              _this.latestReplies,
            ) &&
            (identical(other.parentMessage, _this.parentMessage) || other.parentMessage == _this.parentMessage) &&
            (identical(other.parentMessageId, _this.parentMessageId) ||
                other.parentMessageId == _this.parentMessageId) &&
            (identical(other.participantCount, _this.participantCount) ||
                other.participantCount == _this.participantCount) &&
            const DeepCollectionEquality().equals(other.read, _this.read) &&
            (identical(other.replyCount, _this.replyCount) || other.replyCount == _this.replyCount) &&
            const DeepCollectionEquality().equals(
              other.threadParticipants,
              _this.threadParticipants,
            ) &&
            (identical(other.title, _this.title) || other.title == _this.title) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
  }

  @override
  int get hashCode {
    final _this = this as ThreadStateResponse;
    return Object.hashAll([
      runtimeType,
      _this.activeParticipantCount,
      _this.channel,
      _this.channelCid,
      _this.createdAt,
      _this.createdBy,
      _this.createdByUserId,
      const DeepCollectionEquality().hash(_this.custom),
      _this.deletedAt,
      _this.draft,
      _this.lastMessageAt,
      const DeepCollectionEquality().hash(_this.latestReplies),
      _this.parentMessage,
      _this.parentMessageId,
      _this.participantCount,
      const DeepCollectionEquality().hash(_this.read),
      _this.replyCount,
      const DeepCollectionEquality().hash(_this.threadParticipants),
      _this.title,
      _this.updatedAt,
    ]);
  }

  @override
  String toString() {
    final _this = this as ThreadStateResponse;
    return 'ThreadStateResponse(activeParticipantCount: ${_this.activeParticipantCount}, channel: ${_this.channel}, channelCid: ${_this.channelCid}, createdAt: ${_this.createdAt}, createdBy: ${_this.createdBy}, createdByUserId: ${_this.createdByUserId}, custom: ${_this.custom}, deletedAt: ${_this.deletedAt}, draft: ${_this.draft}, lastMessageAt: ${_this.lastMessageAt}, latestReplies: ${_this.latestReplies}, parentMessage: ${_this.parentMessage}, parentMessageId: ${_this.parentMessageId}, participantCount: ${_this.participantCount}, read: ${_this.read}, replyCount: ${_this.replyCount}, threadParticipants: ${_this.threadParticipants}, title: ${_this.title}, updatedAt: ${_this.updatedAt})';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moderation_call_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ModerationCallResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ModerationCallResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ModerationCallResponse &&
            (identical(other.backstage, _this.backstage) || other.backstage == _this.backstage) &&
            const DeepCollectionEquality().equals(
              other.blockedUserIds,
              _this.blockedUserIds,
            ) &&
            (identical(other.captioning, _this.captioning) || other.captioning == _this.captioning) &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy) &&
            (identical(other.currentSessionId, _this.currentSessionId) ||
                other.currentSessionId == _this.currentSessionId) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.endedAt, _this.endedAt) || other.endedAt == _this.endedAt) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(
                  other.joinAheadTimeSeconds,
                  _this.joinAheadTimeSeconds,
                ) ||
                other.joinAheadTimeSeconds == _this.joinAheadTimeSeconds) &&
            (identical(other.recording, _this.recording) || other.recording == _this.recording) &&
            (identical(other.routingNumber, _this.routingNumber) || other.routingNumber == _this.routingNumber) &&
            (identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.transcribing, _this.transcribing) || other.transcribing == _this.transcribing) &&
            (identical(other.translating, _this.translating) || other.translating == _this.translating) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
  }

  @override
  int get hashCode {
    final _this = this as ModerationCallResponse;
    return Object.hashAll([
      runtimeType,
      _this.backstage,
      const DeepCollectionEquality().hash(_this.blockedUserIds),
      _this.captioning,
      _this.channelCid,
      _this.cid,
      _this.createdAt,
      _this.createdBy,
      _this.currentSessionId,
      const DeepCollectionEquality().hash(_this.custom),
      _this.endedAt,
      _this.id,
      _this.joinAheadTimeSeconds,
      _this.recording,
      _this.routingNumber,
      _this.startsAt,
      _this.team,
      _this.transcribing,
      _this.translating,
      _this.type,
      _this.updatedAt,
    ]);
  }

  @override
  String toString() {
    final _this = this as ModerationCallResponse;
    return 'ModerationCallResponse(backstage: ${_this.backstage}, blockedUserIds: ${_this.blockedUserIds}, captioning: ${_this.captioning}, channelCid: ${_this.channelCid}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, createdBy: ${_this.createdBy}, currentSessionId: ${_this.currentSessionId}, custom: ${_this.custom}, endedAt: ${_this.endedAt}, id: ${_this.id}, joinAheadTimeSeconds: ${_this.joinAheadTimeSeconds}, recording: ${_this.recording}, routingNumber: ${_this.routingNumber}, startsAt: ${_this.startsAt}, team: ${_this.team}, transcribing: ${_this.transcribing}, translating: ${_this.translating}, type: ${_this.type}, updatedAt: ${_this.updatedAt})';
  }
}

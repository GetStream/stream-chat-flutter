// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moderation_call_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ModerationCallResponse {
  bool get backstage;
  List<String> get blockedUserIds;
  bool get captioning;
  String? get channelCid;
  String get cid;
  DateTime get createdAt;
  UserResponse? get createdBy;
  String get currentSessionId;
  Map<String, Object?> get custom;
  DateTime? get endedAt;
  String get id;
  int? get joinAheadTimeSeconds;
  bool get recording;
  String? get routingNumber;
  DateTime? get startsAt;
  String? get team;
  bool get transcribing;
  bool get translating;
  String get type;
  DateTime get updatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ModerationCallResponse &&
            (identical(other.backstage, backstage) || other.backstage == backstage) &&
            const DeepCollectionEquality().equals(
              other.blockedUserIds,
              blockedUserIds,
            ) &&
            (identical(other.captioning, captioning) || other.captioning == captioning) &&
            (identical(other.channelCid, channelCid) || other.channelCid == channelCid) &&
            (identical(other.cid, cid) || other.cid == cid) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.createdBy, createdBy) || other.createdBy == createdBy) &&
            (identical(other.currentSessionId, currentSessionId) || other.currentSessionId == currentSessionId) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.endedAt, endedAt) || other.endedAt == endedAt) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.joinAheadTimeSeconds, joinAheadTimeSeconds) ||
                other.joinAheadTimeSeconds == joinAheadTimeSeconds) &&
            (identical(other.recording, recording) || other.recording == recording) &&
            (identical(other.routingNumber, routingNumber) || other.routingNumber == routingNumber) &&
            (identical(other.startsAt, startsAt) || other.startsAt == startsAt) &&
            (identical(other.team, team) || other.team == team) &&
            (identical(other.transcribing, transcribing) || other.transcribing == transcribing) &&
            (identical(other.translating, translating) || other.translating == translating) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    backstage,
    const DeepCollectionEquality().hash(blockedUserIds),
    captioning,
    channelCid,
    cid,
    createdAt,
    createdBy,
    currentSessionId,
    const DeepCollectionEquality().hash(custom),
    endedAt,
    id,
    joinAheadTimeSeconds,
    recording,
    routingNumber,
    startsAt,
    team,
    transcribing,
    translating,
    type,
    updatedAt,
  ]);

  @override
  String toString() {
    return 'ModerationCallResponse(backstage: $backstage, blockedUserIds: $blockedUserIds, captioning: $captioning, channelCid: $channelCid, cid: $cid, createdAt: $createdAt, createdBy: $createdBy, currentSessionId: $currentSessionId, custom: $custom, endedAt: $endedAt, id: $id, joinAheadTimeSeconds: $joinAheadTimeSeconds, recording: $recording, routingNumber: $routingNumber, startsAt: $startsAt, team: $team, transcribing: $transcribing, translating: $translating, type: $type, updatedAt: $updatedAt)';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_metadata.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelMetadata {
  String get cid;
  Map<String, Object?> get custom;
  String get id;
  DateTime? get lastMessageAt;
  int? get memberCount;
  int? get messageCount;
  PushLevel? get pushLevel;
  String? get team;
  String get type;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelMetadata &&
            (identical(other.cid, cid) || other.cid == cid) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.lastMessageAt, lastMessageAt) || other.lastMessageAt == lastMessageAt) &&
            (identical(other.memberCount, memberCount) || other.memberCount == memberCount) &&
            (identical(other.messageCount, messageCount) || other.messageCount == messageCount) &&
            (identical(other.pushLevel, pushLevel) || other.pushLevel == pushLevel) &&
            (identical(other.team, team) || other.team == team) &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    cid,
    const DeepCollectionEquality().hash(custom),
    id,
    lastMessageAt,
    memberCount,
    messageCount,
    pushLevel,
    team,
    type,
  );

  @override
  String toString() {
    return 'ChannelMetadata(cid: $cid, custom: $custom, id: $id, lastMessageAt: $lastMessageAt, memberCount: $memberCount, messageCount: $messageCount, pushLevel: $pushLevel, team: $team, type: $type)';
  }
}

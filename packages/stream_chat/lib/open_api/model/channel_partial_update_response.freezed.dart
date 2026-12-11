// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_partial_update_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelPartialUpdateResponse {
  String get cid;
  DateTime get createdAt;
  Map<String, Object?> get custom;
  bool get disabled;
  bool get frozen;
  String get id;
  DateTime? get lastMessageAt;
  String? get team;
  String get type;
  DateTime get updatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelPartialUpdateResponse &&
            (identical(other.cid, cid) || other.cid == cid) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.disabled, disabled) || other.disabled == disabled) &&
            (identical(other.frozen, frozen) || other.frozen == frozen) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.lastMessageAt, lastMessageAt) || other.lastMessageAt == lastMessageAt) &&
            (identical(other.team, team) || other.team == team) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    cid,
    createdAt,
    const DeepCollectionEquality().hash(custom),
    disabled,
    frozen,
    id,
    lastMessageAt,
    team,
    type,
    updatedAt,
  );

  @override
  String toString() {
    return 'ChannelPartialUpdateResponse(cid: $cid, createdAt: $createdAt, custom: $custom, disabled: $disabled, frozen: $frozen, id: $id, lastMessageAt: $lastMessageAt, team: $team, type: $type, updatedAt: $updatedAt)';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_partial_update_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelPartialUpdateResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelPartialUpdateResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelPartialUpdateResponse &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.disabled, _this.disabled) || other.disabled == _this.disabled) &&
            (identical(other.frozen, _this.frozen) || other.frozen == _this.frozen) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.lastMessageAt, _this.lastMessageAt) || other.lastMessageAt == _this.lastMessageAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
  }

  @override
  int get hashCode {
    final _this = this as ChannelPartialUpdateResponse;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.disabled,
      _this.frozen,
      _this.id,
      _this.lastMessageAt,
      _this.team,
      _this.type,
      _this.updatedAt,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelPartialUpdateResponse;
    return 'ChannelPartialUpdateResponse(cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, disabled: ${_this.disabled}, frozen: ${_this.frozen}, id: ${_this.id}, lastMessageAt: ${_this.lastMessageAt}, team: ${_this.team}, type: ${_this.type}, updatedAt: ${_this.updatedAt})';
  }
}

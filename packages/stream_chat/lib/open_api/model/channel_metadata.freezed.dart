// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_metadata.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelMetadata {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelMetadata;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelMetadata &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.lastMessageAt, _this.lastMessageAt) || other.lastMessageAt == _this.lastMessageAt) &&
            (identical(other.memberCount, _this.memberCount) || other.memberCount == _this.memberCount) &&
            (identical(other.messageCount, _this.messageCount) || other.messageCount == _this.messageCount) &&
            (identical(other.pushLevel, _this.pushLevel) || other.pushLevel == _this.pushLevel) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as ChannelMetadata;
    return Object.hash(
      runtimeType,
      _this.cid,
      const DeepCollectionEquality().hash(_this.custom),
      _this.id,
      _this.lastMessageAt,
      _this.memberCount,
      _this.messageCount,
      _this.pushLevel,
      _this.team,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelMetadata;
    return 'ChannelMetadata(cid: ${_this.cid}, custom: ${_this.custom}, id: ${_this.id}, lastMessageAt: ${_this.lastMessageAt}, memberCount: ${_this.memberCount}, messageCount: ${_this.messageCount}, pushLevel: ${_this.pushLevel}, team: ${_this.team}, type: ${_this.type})';
  }
}

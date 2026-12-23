// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduled_message_channel_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduledMessageChannelResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ScheduledMessageChannelResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledMessageChannelResponse &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.image, _this.image) || other.image == _this.image) &&
            (identical(other.memberCount, _this.memberCount) || other.memberCount == _this.memberCount) &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as ScheduledMessageChannelResponse;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.id,
      _this.image,
      _this.memberCount,
      const DeepCollectionEquality().hash(_this.members),
      _this.name,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as ScheduledMessageChannelResponse;
    return 'ScheduledMessageChannelResponse(cid: ${_this.cid}, id: ${_this.id}, image: ${_this.image}, memberCount: ${_this.memberCount}, members: ${_this.members}, name: ${_this.name}, type: ${_this.type})';
  }
}

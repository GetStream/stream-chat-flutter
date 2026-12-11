// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduled_message_channel_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduledMessageChannelResponse {
  String get cid;
  String get id;
  String? get image;
  int get memberCount;
  List<ChannelMemberResponse> get members;
  String? get name;
  String get type;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledMessageChannelResponse &&
            (identical(other.cid, cid) || other.cid == cid) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.memberCount, memberCount) || other.memberCount == memberCount) &&
            const DeepCollectionEquality().equals(other.members, members) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    cid,
    id,
    image,
    memberCount,
    const DeepCollectionEquality().hash(members),
    name,
    type,
  );

  @override
  String toString() {
    return 'ScheduledMessageChannelResponse(cid: $cid, id: $id, image: $image, memberCount: $memberCount, members: $members, name: $name, type: $type)';
  }
}

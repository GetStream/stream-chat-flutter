// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_context_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelContextResponse {
  String get cid;
  UserResponse? get createdBy;
  String get id;
  String get type;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelContextResponse &&
            (identical(other.cid, cid) || other.cid == cid) &&
            (identical(other.createdBy, createdBy) || other.createdBy == createdBy) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, cid, createdBy, id, type);

  @override
  String toString() {
    return 'ChannelContextResponse(cid: $cid, createdBy: $createdBy, id: $id, type: $type)';
  }
}

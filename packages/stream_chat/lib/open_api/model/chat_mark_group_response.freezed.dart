// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_mark_group_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatMarkGroupResponse {
  int get count;
  List<ChatMessageMarkerResponse> get latestBy;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatMarkGroupResponse &&
            (identical(other.count, count) || other.count == count) &&
            const DeepCollectionEquality().equals(other.latestBy, latestBy));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    count,
    const DeepCollectionEquality().hash(latestBy),
  );

  @override
  String toString() {
    return 'ChatMarkGroupResponse(count: $count, latestBy: $latestBy)';
  }
}

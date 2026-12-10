// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_rewind_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelRewindResponse {
  DateTime get createdAt;
  int get hiddenCountAtRewind;
  String get id;
  bool get inclusive;
  String get messageId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelRewindResponse &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.hiddenCountAtRewind, hiddenCountAtRewind) ||
                other.hiddenCountAtRewind == hiddenCountAtRewind) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.inclusive, inclusive) || other.inclusive == inclusive) &&
            (identical(other.messageId, messageId) || other.messageId == messageId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    createdAt,
    hiddenCountAtRewind,
    id,
    inclusive,
    messageId,
  );

  @override
  String toString() {
    return 'ChannelRewindResponse(createdAt: $createdAt, hiddenCountAtRewind: $hiddenCountAtRewind, id: $id, inclusive: $inclusive, messageId: $messageId)';
  }
}

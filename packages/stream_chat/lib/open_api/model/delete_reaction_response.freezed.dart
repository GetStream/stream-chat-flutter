// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delete_reaction_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeleteReactionResponse {
  String get duration;
  MessageResponse get message;
  ReactionResponse get reaction;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteReactionResponse &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.reaction, reaction) || other.reaction == reaction));
  }

  @override
  int get hashCode => Object.hash(runtimeType, duration, message, reaction);

  @override
  String toString() {
    return 'DeleteReactionResponse(duration: $duration, message: $message, reaction: $reaction)';
  }
}

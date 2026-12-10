// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_read_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkReadRequest {
  String? get messageId;
  String? get threadId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkReadRequest &&
            (identical(other.messageId, messageId) || other.messageId == messageId) &&
            (identical(other.threadId, threadId) || other.threadId == threadId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, messageId, threadId);

  @override
  String toString() {
    return 'MarkReadRequest(messageId: $messageId, threadId: $threadId)';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'truncate_channel_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TruncateChannelRequest {
  bool? get hardDelete;
  List<String>? get memberIds;
  MessageRequest? get message;
  bool? get skipPush;
  DateTime? get truncatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TruncateChannelRequest &&
            (identical(other.hardDelete, hardDelete) || other.hardDelete == hardDelete) &&
            const DeepCollectionEquality().equals(other.memberIds, memberIds) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.skipPush, skipPush) || other.skipPush == skipPush) &&
            (identical(other.truncatedAt, truncatedAt) || other.truncatedAt == truncatedAt));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    hardDelete,
    const DeepCollectionEquality().hash(memberIds),
    message,
    skipPush,
    truncatedAt,
  );

  @override
  String toString() {
    return 'TruncateChannelRequest(hardDelete: $hardDelete, memberIds: $memberIds, message: $message, skipPush: $skipPush, truncatedAt: $truncatedAt)';
  }
}

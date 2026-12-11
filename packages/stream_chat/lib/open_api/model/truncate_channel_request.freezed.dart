// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'truncate_channel_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TruncateChannelRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as TruncateChannelRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TruncateChannelRequest &&
            (identical(other.hardDelete, _this.hardDelete) || other.hardDelete == _this.hardDelete) &&
            const DeepCollectionEquality().equals(
              other.memberIds,
              _this.memberIds,
            ) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.skipPush, _this.skipPush) || other.skipPush == _this.skipPush) &&
            (identical(other.truncatedAt, _this.truncatedAt) || other.truncatedAt == _this.truncatedAt));
  }

  @override
  int get hashCode {
    final _this = this as TruncateChannelRequest;
    return Object.hash(
      runtimeType,
      _this.hardDelete,
      const DeepCollectionEquality().hash(_this.memberIds),
      _this.message,
      _this.skipPush,
      _this.truncatedAt,
    );
  }

  @override
  String toString() {
    final _this = this as TruncateChannelRequest;
    return 'TruncateChannelRequest(hardDelete: ${_this.hardDelete}, memberIds: ${_this.memberIds}, message: ${_this.message}, skipPush: ${_this.skipPush}, truncatedAt: ${_this.truncatedAt})';
  }
}

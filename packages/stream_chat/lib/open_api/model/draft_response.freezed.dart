// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'draft_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DraftResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as DraftResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DraftResponse &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.parentMessage, _this.parentMessage) || other.parentMessage == _this.parentMessage) &&
            (identical(other.quotedMessage, _this.quotedMessage) || other.quotedMessage == _this.quotedMessage));
  }

  @override
  int get hashCode {
    final _this = this as DraftResponse;
    return Object.hash(
      runtimeType,
      _this.channel,
      _this.channelCid,
      _this.createdAt,
      _this.message,
      _this.parentId,
      _this.parentMessage,
      _this.quotedMessage,
    );
  }

  @override
  String toString() {
    final _this = this as DraftResponse;
    return 'DraftResponse(channel: ${_this.channel}, channelCid: ${_this.channelCid}, createdAt: ${_this.createdAt}, message: ${_this.message}, parentId: ${_this.parentId}, parentMessage: ${_this.parentMessage}, quotedMessage: ${_this.quotedMessage})';
  }
}

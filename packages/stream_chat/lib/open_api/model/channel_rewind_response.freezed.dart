// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_rewind_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelRewindResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelRewindResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelRewindResponse &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.hiddenCountAtRewind, _this.hiddenCountAtRewind) ||
                other.hiddenCountAtRewind == _this.hiddenCountAtRewind) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.inclusive, _this.inclusive) || other.inclusive == _this.inclusive) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId));
  }

  @override
  int get hashCode {
    final _this = this as ChannelRewindResponse;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      _this.hiddenCountAtRewind,
      _this.id,
      _this.inclusive,
      _this.messageId,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelRewindResponse;
    return 'ChannelRewindResponse(createdAt: ${_this.createdAt}, hiddenCountAtRewind: ${_this.hiddenCountAtRewind}, id: ${_this.id}, inclusive: ${_this.inclusive}, messageId: ${_this.messageId})';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_unread_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkUnreadRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as MarkUnreadRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkUnreadRequest &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.messageTimestamp, _this.messageTimestamp) ||
                other.messageTimestamp == _this.messageTimestamp) &&
            (identical(other.threadId, _this.threadId) || other.threadId == _this.threadId));
  }

  @override
  int get hashCode {
    final _this = this as MarkUnreadRequest;
    return Object.hash(
      runtimeType,
      _this.messageId,
      _this.messageTimestamp,
      _this.threadId,
    );
  }

  @override
  String toString() {
    final _this = this as MarkUnreadRequest;
    return 'MarkUnreadRequest(messageId: ${_this.messageId}, messageTimestamp: ${_this.messageTimestamp}, threadId: ${_this.threadId})';
  }
}

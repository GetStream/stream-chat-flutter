// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feeds_notification_comment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedsNotificationComment {
  @override
  bool operator ==(Object other) {
    final _this = this as FeedsNotificationComment;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedsNotificationComment &&
            const DeepCollectionEquality().equals(
              other.attachments,
              _this.attachments,
            ) &&
            (identical(other.comment, _this.comment) || other.comment == _this.comment) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as FeedsNotificationComment;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.attachments),
      _this.comment,
      _this.id,
      _this.parentId,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as FeedsNotificationComment;
    return 'FeedsNotificationComment(attachments: ${_this.attachments}, comment: ${_this.comment}, id: ${_this.id}, parentId: ${_this.parentId}, userId: ${_this.userId})';
  }
}

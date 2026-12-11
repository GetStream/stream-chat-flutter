// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feeds_notification_target.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedsNotificationTarget {
  @override
  bool operator ==(Object other) {
    final _this = this as FeedsNotificationTarget;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedsNotificationTarget &&
            const DeepCollectionEquality().equals(
              other.attachments,
              _this.attachments,
            ) &&
            (identical(other.comment, _this.comment) || other.comment == _this.comment) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.parentActivity, _this.parentActivity) || other.parentActivity == _this.parentActivity) &&
            (identical(other.text, _this.text) || other.text == _this.text) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as FeedsNotificationTarget;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.attachments),
      _this.comment,
      const DeepCollectionEquality().hash(_this.custom),
      _this.id,
      _this.name,
      _this.parentActivity,
      _this.text,
      _this.type,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as FeedsNotificationTarget;
    return 'FeedsNotificationTarget(attachments: ${_this.attachments}, comment: ${_this.comment}, custom: ${_this.custom}, id: ${_this.id}, name: ${_this.name}, parentActivity: ${_this.parentActivity}, text: ${_this.text}, type: ${_this.type}, userId: ${_this.userId})';
  }
}

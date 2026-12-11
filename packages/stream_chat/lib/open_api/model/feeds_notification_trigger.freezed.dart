// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feeds_notification_trigger.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedsNotificationTrigger {
  @override
  bool operator ==(Object other) {
    final _this = this as FeedsNotificationTrigger;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedsNotificationTrigger &&
            (identical(other.comment, _this.comment) || other.comment == _this.comment) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.text, _this.text) || other.text == _this.text) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as FeedsNotificationTrigger;
    return Object.hash(
      runtimeType,
      _this.comment,
      const DeepCollectionEquality().hash(_this.custom),
      _this.text,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as FeedsNotificationTrigger;
    return 'FeedsNotificationTrigger(comment: ${_this.comment}, custom: ${_this.custom}, text: ${_this.text}, type: ${_this.type})';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_update.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageUpdate {
  MessageChangeSet? get changeSet;
  String? get oldText;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageUpdate &&
            (identical(other.changeSet, changeSet) || other.changeSet == changeSet) &&
            (identical(other.oldText, oldText) || other.oldText == oldText));
  }

  @override
  int get hashCode => Object.hash(runtimeType, changeSet, oldText);

  @override
  String toString() {
    return 'MessageUpdate(changeSet: $changeSet, oldText: $oldText)';
  }
}

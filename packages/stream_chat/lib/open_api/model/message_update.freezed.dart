// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_update.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageUpdate {
  @override
  bool operator ==(Object other) {
    final _this = this as MessageUpdate;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageUpdate &&
            (identical(other.changeSet, _this.changeSet) || other.changeSet == _this.changeSet) &&
            (identical(other.oldText, _this.oldText) || other.oldText == _this.oldText));
  }

  @override
  int get hashCode {
    final _this = this as MessageUpdate;
    return Object.hash(runtimeType, _this.changeSet, _this.oldText);
  }

  @override
  String toString() {
    final _this = this as MessageUpdate;
    return 'MessageUpdate(changeSet: ${_this.changeSet}, oldText: ${_this.oldText})';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'field.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Field {
  @override
  bool operator ==(Object other) {
    final _this = this as Field;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Field &&
            (identical(other.short, _this.short) || other.short == _this.short) &&
            (identical(other.title, _this.title) || other.title == _this.title) &&
            (identical(other.value, _this.value) || other.value == _this.value));
  }

  @override
  int get hashCode {
    final _this = this as Field;
    return Object.hash(runtimeType, _this.short, _this.title, _this.value);
  }

  @override
  String toString() {
    final _this = this as Field;
    return 'Field(short: ${_this.short}, title: ${_this.title}, value: ${_this.value})';
  }
}

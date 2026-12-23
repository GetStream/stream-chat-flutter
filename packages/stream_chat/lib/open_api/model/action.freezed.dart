// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Action {
  @override
  bool operator ==(Object other) {
    final _this = this as Action;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Action &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.style, _this.style) || other.style == _this.style) &&
            (identical(other.text, _this.text) || other.text == _this.text) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.value, _this.value) || other.value == _this.value));
  }

  @override
  int get hashCode {
    final _this = this as Action;
    return Object.hash(
      runtimeType,
      _this.name,
      _this.style,
      _this.text,
      _this.type,
      _this.value,
    );
  }

  @override
  String toString() {
    final _this = this as Action;
    return 'Action(name: ${_this.name}, style: ${_this.style}, text: ${_this.text}, type: ${_this.type}, value: ${_this.value})';
  }
}

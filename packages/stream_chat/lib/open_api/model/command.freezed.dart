// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'command.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Command {
  @override
  bool operator ==(Object other) {
    final _this = this as Command;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Command &&
            (identical(other.args, _this.args) || other.args == _this.args) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.description, _this.description) || other.description == _this.description) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.set, _this.set) || other.set == _this.set) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
  }

  @override
  int get hashCode {
    final _this = this as Command;
    return Object.hash(
      runtimeType,
      _this.args,
      _this.createdAt,
      _this.description,
      _this.name,
      _this.set,
      _this.updatedAt,
    );
  }

  @override
  String toString() {
    final _this = this as Command;
    return 'Command(args: ${_this.args}, createdAt: ${_this.createdAt}, description: ${_this.description}, name: ${_this.name}, set: ${_this.set}, updatedAt: ${_this.updatedAt})';
  }
}

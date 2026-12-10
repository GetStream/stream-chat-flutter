// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'command.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Command {
  String get args;
  DateTime? get createdAt;
  String get description;
  String get name;
  String get set;
  DateTime? get updatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Command &&
            (identical(other.args, args) || other.args == args) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.set, set) || other.set == set) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    args,
    createdAt,
    description,
    name,
    set,
    updatedAt,
  );

  @override
  String toString() {
    return 'Command(args: $args, createdAt: $createdAt, description: $description, name: $name, set: $set, updatedAt: $updatedAt)';
  }
}

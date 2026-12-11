// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'role.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Role {
  DateTime get createdAt;
  bool get custom;
  String get name;
  List<String> get scopes;
  DateTime get updatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Role &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.custom, custom) || other.custom == custom) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other.scopes, scopes) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    createdAt,
    custom,
    name,
    const DeepCollectionEquality().hash(scopes),
    updatedAt,
  );

  @override
  String toString() {
    return 'Role(createdAt: $createdAt, custom: $custom, name: $name, scopes: $scopes, updatedAt: $updatedAt)';
  }
}

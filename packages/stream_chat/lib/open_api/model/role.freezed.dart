// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'role.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Role {
  @override
  bool operator ==(Object other) {
    final _this = this as Role;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Role &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.custom, _this.custom) || other.custom == _this.custom) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            const DeepCollectionEquality().equals(other.scopes, _this.scopes) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
  }

  @override
  int get hashCode {
    final _this = this as Role;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      _this.custom,
      _this.name,
      const DeepCollectionEquality().hash(_this.scopes),
      _this.updatedAt,
    );
  }

  @override
  String toString() {
    final _this = this as Role;
    return 'Role(createdAt: ${_this.createdAt}, custom: ${_this.custom}, name: ${_this.name}, scopes: ${_this.scopes}, updatedAt: ${_this.updatedAt})';
  }
}

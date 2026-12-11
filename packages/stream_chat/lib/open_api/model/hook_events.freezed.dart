// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hook_events.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HookEvents {
  @override
  bool operator ==(Object other) {
    final _this = this as HookEvents;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HookEvents &&
            (identical(other.description, _this.description) || other.description == _this.description) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            const DeepCollectionEquality().equals(
              other.products,
              _this.products,
            ));
  }

  @override
  int get hashCode {
    final _this = this as HookEvents;
    return Object.hash(
      runtimeType,
      _this.description,
      _this.name,
      const DeepCollectionEquality().hash(_this.products),
    );
  }

  @override
  String toString() {
    final _this = this as HookEvents;
    return 'HookEvents(description: ${_this.description}, name: ${_this.name}, products: ${_this.products})';
  }
}

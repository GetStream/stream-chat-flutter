// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content_custom_property_parameters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ContentCustomPropertyParameters {
  Object? get expectedValue;
  String? get operator;
  String? get propertyKey;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ContentCustomPropertyParameters &&
            const DeepCollectionEquality().equals(
              other.expectedValue,
              expectedValue,
            ) &&
            (identical(other.operator, operator) || other.operator == operator) &&
            (identical(other.propertyKey, propertyKey) || other.propertyKey == propertyKey));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(expectedValue),
    operator,
    propertyKey,
  );

  @override
  String toString() {
    return 'ContentCustomPropertyParameters(expectedValue: $expectedValue, operator: $operator, propertyKey: $propertyKey)';
  }
}

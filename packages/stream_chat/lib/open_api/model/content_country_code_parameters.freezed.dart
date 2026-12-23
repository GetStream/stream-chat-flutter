// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content_country_code_parameters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ContentCountryCodeParameters {
  @override
  bool operator ==(Object other) {
    final _this = this as ContentCountryCodeParameters;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ContentCountryCodeParameters &&
            const DeepCollectionEquality().equals(
              other.countryCodes,
              _this.countryCodes,
            ) &&
            (identical(other.operator, _this.operator) || other.operator == _this.operator));
  }

  @override
  int get hashCode {
    final _this = this as ContentCountryCodeParameters;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.countryCodes),
      _this.operator,
    );
  }

  @override
  String toString() {
    final _this = this as ContentCountryCodeParameters;
    return 'ContentCountryCodeParameters(countryCodes: ${_this.countryCodes}, operator: ${_this.operator})';
  }
}

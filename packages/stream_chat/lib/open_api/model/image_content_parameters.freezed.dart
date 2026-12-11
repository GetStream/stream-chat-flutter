// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_content_parameters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImageContentParameters {
  @override
  bool operator ==(Object other) {
    final _this = this as ImageContentParameters;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ImageContentParameters &&
            const DeepCollectionEquality().equals(
              other.harmLabels,
              _this.harmLabels,
            ) &&
            (identical(other.labelOperator, _this.labelOperator) || other.labelOperator == _this.labelOperator) &&
            (identical(other.minConfidence, _this.minConfidence) || other.minConfidence == _this.minConfidence));
  }

  @override
  int get hashCode {
    final _this = this as ImageContentParameters;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.harmLabels),
      _this.labelOperator,
      _this.minConfidence,
    );
  }

  @override
  String toString() {
    final _this = this as ImageContentParameters;
    return 'ImageContentParameters(harmLabels: ${_this.harmLabels}, labelOperator: ${_this.labelOperator}, minConfidence: ${_this.minConfidence})';
  }
}

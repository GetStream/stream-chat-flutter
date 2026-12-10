// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ocr_content_parameters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OCRContentParameters {
  List<String>? get harmLabels;
  String? get labelOperator;
  List<String>? get severities;
  String? get severity;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OCRContentParameters &&
            const DeepCollectionEquality().equals(
              other.harmLabels,
              harmLabels,
            ) &&
            (identical(other.labelOperator, labelOperator) || other.labelOperator == labelOperator) &&
            const DeepCollectionEquality().equals(
              other.severities,
              severities,
            ) &&
            (identical(other.severity, severity) || other.severity == severity));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(harmLabels),
    labelOperator,
    const DeepCollectionEquality().hash(severities),
    severity,
  );

  @override
  String toString() {
    return 'OCRContentParameters(harmLabels: $harmLabels, labelOperator: $labelOperator, severities: $severities, severity: $severity)';
  }
}

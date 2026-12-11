// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_content_parameters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TextContentParameters {
  List<String>? get blocklistMatch;
  bool? get containsUrl;
  List<String>? get harmLabels;
  String? get labelOperator;
  Map<String, String>? get llmHarmLabels;
  List<String>? get severities;
  String? get severity;
  int? get textLength;
  String? get textLengthOperator;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TextContentParameters &&
            const DeepCollectionEquality().equals(
              other.blocklistMatch,
              blocklistMatch,
            ) &&
            (identical(other.containsUrl, containsUrl) || other.containsUrl == containsUrl) &&
            const DeepCollectionEquality().equals(
              other.harmLabels,
              harmLabels,
            ) &&
            (identical(other.labelOperator, labelOperator) || other.labelOperator == labelOperator) &&
            const DeepCollectionEquality().equals(
              other.llmHarmLabels,
              llmHarmLabels,
            ) &&
            const DeepCollectionEquality().equals(
              other.severities,
              severities,
            ) &&
            (identical(other.severity, severity) || other.severity == severity) &&
            (identical(other.textLength, textLength) || other.textLength == textLength) &&
            (identical(other.textLengthOperator, textLengthOperator) ||
                other.textLengthOperator == textLengthOperator));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(blocklistMatch),
    containsUrl,
    const DeepCollectionEquality().hash(harmLabels),
    labelOperator,
    const DeepCollectionEquality().hash(llmHarmLabels),
    const DeepCollectionEquality().hash(severities),
    severity,
    textLength,
    textLengthOperator,
  );

  @override
  String toString() {
    return 'TextContentParameters(blocklistMatch: $blocklistMatch, containsUrl: $containsUrl, harmLabels: $harmLabels, labelOperator: $labelOperator, llmHarmLabels: $llmHarmLabels, severities: $severities, severity: $severity, textLength: $textLength, textLengthOperator: $textLengthOperator)';
  }
}

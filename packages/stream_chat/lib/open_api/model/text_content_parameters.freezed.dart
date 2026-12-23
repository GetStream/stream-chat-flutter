// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_content_parameters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TextContentParameters {
  @override
  bool operator ==(Object other) {
    final _this = this as TextContentParameters;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TextContentParameters &&
            const DeepCollectionEquality().equals(
              other.blocklistMatch,
              _this.blocklistMatch,
            ) &&
            (identical(other.containsUrl, _this.containsUrl) || other.containsUrl == _this.containsUrl) &&
            const DeepCollectionEquality().equals(
              other.harmLabels,
              _this.harmLabels,
            ) &&
            (identical(other.labelOperator, _this.labelOperator) || other.labelOperator == _this.labelOperator) &&
            const DeepCollectionEquality().equals(
              other.llmHarmLabels,
              _this.llmHarmLabels,
            ) &&
            const DeepCollectionEquality().equals(
              other.severities,
              _this.severities,
            ) &&
            (identical(other.severity, _this.severity) || other.severity == _this.severity) &&
            (identical(other.textLength, _this.textLength) || other.textLength == _this.textLength) &&
            (identical(other.textLengthOperator, _this.textLengthOperator) ||
                other.textLengthOperator == _this.textLengthOperator));
  }

  @override
  int get hashCode {
    final _this = this as TextContentParameters;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.blocklistMatch),
      _this.containsUrl,
      const DeepCollectionEquality().hash(_this.harmLabels),
      _this.labelOperator,
      const DeepCollectionEquality().hash(_this.llmHarmLabels),
      const DeepCollectionEquality().hash(_this.severities),
      _this.severity,
      _this.textLength,
      _this.textLengthOperator,
    );
  }

  @override
  String toString() {
    final _this = this as TextContentParameters;
    return 'TextContentParameters(blocklistMatch: ${_this.blocklistMatch}, containsUrl: ${_this.containsUrl}, harmLabels: ${_this.harmLabels}, labelOperator: ${_this.labelOperator}, llmHarmLabels: ${_this.llmHarmLabels}, severities: ${_this.severities}, severity: ${_this.severity}, textLength: ${_this.textLength}, textLengthOperator: ${_this.textLengthOperator})';
  }
}

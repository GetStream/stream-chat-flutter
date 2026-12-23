// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'closed_caption_rule_parameters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClosedCaptionRuleParameters {
  @override
  bool operator ==(Object other) {
    final _this = this as ClosedCaptionRuleParameters;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClosedCaptionRuleParameters &&
            const DeepCollectionEquality().equals(
              other.harmLabels,
              _this.harmLabels,
            ) &&
            const DeepCollectionEquality().equals(
              other.llmHarmLabels,
              _this.llmHarmLabels,
            ) &&
            const DeepCollectionEquality().equals(
              other.severities,
              _this.severities,
            ) &&
            (identical(other.severity, _this.severity) || other.severity == _this.severity) &&
            (identical(other.threshold, _this.threshold) || other.threshold == _this.threshold) &&
            (identical(other.timeWindow, _this.timeWindow) || other.timeWindow == _this.timeWindow));
  }

  @override
  int get hashCode {
    final _this = this as ClosedCaptionRuleParameters;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.harmLabels),
      const DeepCollectionEquality().hash(_this.llmHarmLabels),
      const DeepCollectionEquality().hash(_this.severities),
      _this.severity,
      _this.threshold,
      _this.timeWindow,
    );
  }

  @override
  String toString() {
    final _this = this as ClosedCaptionRuleParameters;
    return 'ClosedCaptionRuleParameters(harmLabels: ${_this.harmLabels}, llmHarmLabels: ${_this.llmHarmLabels}, severities: ${_this.severities}, severity: ${_this.severity}, threshold: ${_this.threshold}, timeWindow: ${_this.timeWindow})';
  }
}

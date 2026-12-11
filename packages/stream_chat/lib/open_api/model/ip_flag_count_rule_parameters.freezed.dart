// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ip_flag_count_rule_parameters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$IPFlagCountRuleParameters {
  List<String>? get harmLabels;
  List<String>? get severities;
  String? get severity;
  int? get threshold;
  String? get timeWindow;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is IPFlagCountRuleParameters &&
            const DeepCollectionEquality().equals(
              other.harmLabels,
              harmLabels,
            ) &&
            const DeepCollectionEquality().equals(
              other.severities,
              severities,
            ) &&
            (identical(other.severity, severity) || other.severity == severity) &&
            (identical(other.threshold, threshold) || other.threshold == threshold) &&
            (identical(other.timeWindow, timeWindow) || other.timeWindow == timeWindow));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(harmLabels),
    const DeepCollectionEquality().hash(severities),
    severity,
    threshold,
    timeWindow,
  );

  @override
  String toString() {
    return 'IPFlagCountRuleParameters(harmLabels: $harmLabels, severities: $severities, severity: $severity, threshold: $threshold, timeWindow: $timeWindow)';
  }
}

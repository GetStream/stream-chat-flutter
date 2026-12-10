// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'text_rule_parameters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TextRuleParameters {
  List<String>? get blocklistMatch;
  bool? get containsUrl;
  List<String>? get harmLabels;
  Map<String, String>? get llmHarmLabels;
  double? get semanticFilterMinThreshold;
  List<String>? get semanticFilterNames;
  List<String>? get severities;
  String? get severity;
  int? get threshold;
  String? get timeWindow;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TextRuleParameters &&
            const DeepCollectionEquality().equals(
              other.blocklistMatch,
              blocklistMatch,
            ) &&
            (identical(other.containsUrl, containsUrl) || other.containsUrl == containsUrl) &&
            const DeepCollectionEquality().equals(
              other.harmLabels,
              harmLabels,
            ) &&
            const DeepCollectionEquality().equals(
              other.llmHarmLabels,
              llmHarmLabels,
            ) &&
            (identical(
                  other.semanticFilterMinThreshold,
                  semanticFilterMinThreshold,
                ) ||
                other.semanticFilterMinThreshold == semanticFilterMinThreshold) &&
            const DeepCollectionEquality().equals(
              other.semanticFilterNames,
              semanticFilterNames,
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
    const DeepCollectionEquality().hash(blocklistMatch),
    containsUrl,
    const DeepCollectionEquality().hash(harmLabels),
    const DeepCollectionEquality().hash(llmHarmLabels),
    semanticFilterMinThreshold,
    const DeepCollectionEquality().hash(semanticFilterNames),
    const DeepCollectionEquality().hash(severities),
    severity,
    threshold,
    timeWindow,
  );

  @override
  String toString() {
    return 'TextRuleParameters(blocklistMatch: $blocklistMatch, containsUrl: $containsUrl, harmLabels: $harmLabels, llmHarmLabels: $llmHarmLabels, semanticFilterMinThreshold: $semanticFilterMinThreshold, semanticFilterNames: $semanticFilterNames, severities: $severities, severity: $severity, threshold: $threshold, timeWindow: $timeWindow)';
  }
}

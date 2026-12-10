// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'llm_rule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LLMRule {
  LLMRuleAction get action;
  String get description;
  String get label;
  List<BodyguardSeverityRule> get severityRules;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LLMRule &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.label, label) || other.label == label) &&
            const DeepCollectionEquality().equals(
              other.severityRules,
              severityRules,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    action,
    description,
    label,
    const DeepCollectionEquality().hash(severityRules),
  );

  @override
  String toString() {
    return 'LLMRule(action: $action, description: $description, label: $label, severityRules: $severityRules)';
  }
}

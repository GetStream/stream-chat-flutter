// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rule_builder_rule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RuleBuilderRule {
  RuleBuilderAction? get action;
  List<CallRuleActionSequence>? get actionSequences;
  List<RuleBuilderCondition>? get conditions;
  String? get cooldownPeriod;
  List<RuleBuilderConditionGroup>? get groups;
  String? get id;
  String? get logic;
  String get ruleType;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RuleBuilderRule &&
            (identical(other.action, action) || other.action == action) &&
            const DeepCollectionEquality().equals(
              other.actionSequences,
              actionSequences,
            ) &&
            const DeepCollectionEquality().equals(
              other.conditions,
              conditions,
            ) &&
            (identical(other.cooldownPeriod, cooldownPeriod) || other.cooldownPeriod == cooldownPeriod) &&
            const DeepCollectionEquality().equals(other.groups, groups) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.logic, logic) || other.logic == logic) &&
            (identical(other.ruleType, ruleType) || other.ruleType == ruleType));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    action,
    const DeepCollectionEquality().hash(actionSequences),
    const DeepCollectionEquality().hash(conditions),
    cooldownPeriod,
    const DeepCollectionEquality().hash(groups),
    id,
    logic,
    ruleType,
  );

  @override
  String toString() {
    return 'RuleBuilderRule(action: $action, actionSequences: $actionSequences, conditions: $conditions, cooldownPeriod: $cooldownPeriod, groups: $groups, id: $id, logic: $logic, ruleType: $ruleType)';
  }
}

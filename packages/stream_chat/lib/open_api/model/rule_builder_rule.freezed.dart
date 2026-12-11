// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rule_builder_rule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RuleBuilderRule {
  @override
  bool operator ==(Object other) {
    final _this = this as RuleBuilderRule;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RuleBuilderRule &&
            (identical(other.action, _this.action) || other.action == _this.action) &&
            const DeepCollectionEquality().equals(
              other.actionSequences,
              _this.actionSequences,
            ) &&
            const DeepCollectionEquality().equals(
              other.conditions,
              _this.conditions,
            ) &&
            (identical(other.cooldownPeriod, _this.cooldownPeriod) || other.cooldownPeriod == _this.cooldownPeriod) &&
            const DeepCollectionEquality().equals(other.groups, _this.groups) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.logic, _this.logic) || other.logic == _this.logic) &&
            (identical(other.ruleType, _this.ruleType) || other.ruleType == _this.ruleType));
  }

  @override
  int get hashCode {
    final _this = this as RuleBuilderRule;
    return Object.hash(
      runtimeType,
      _this.action,
      const DeepCollectionEquality().hash(_this.actionSequences),
      const DeepCollectionEquality().hash(_this.conditions),
      _this.cooldownPeriod,
      const DeepCollectionEquality().hash(_this.groups),
      _this.id,
      _this.logic,
      _this.ruleType,
    );
  }

  @override
  String toString() {
    final _this = this as RuleBuilderRule;
    return 'RuleBuilderRule(action: ${_this.action}, actionSequences: ${_this.actionSequences}, conditions: ${_this.conditions}, cooldownPeriod: ${_this.cooldownPeriod}, groups: ${_this.groups}, id: ${_this.id}, logic: ${_this.logic}, ruleType: ${_this.ruleType})';
  }
}

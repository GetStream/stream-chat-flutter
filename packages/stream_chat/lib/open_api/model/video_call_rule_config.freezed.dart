// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_call_rule_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoCallRuleConfig {
  bool get flagAllLabels;
  List<String> get flaggedLabels;
  List<HarmConfig> get rules;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VideoCallRuleConfig &&
            (identical(other.flagAllLabels, flagAllLabels) || other.flagAllLabels == flagAllLabels) &&
            const DeepCollectionEquality().equals(
              other.flaggedLabels,
              flaggedLabels,
            ) &&
            const DeepCollectionEquality().equals(other.rules, rules));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    flagAllLabels,
    const DeepCollectionEquality().hash(flaggedLabels),
    const DeepCollectionEquality().hash(rules),
  );

  @override
  String toString() {
    return 'VideoCallRuleConfig(flagAllLabels: $flagAllLabels, flaggedLabels: $flaggedLabels, rules: $rules)';
  }
}

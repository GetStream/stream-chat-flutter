// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'harm_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HarmConfig {
  List<ActionSequence> get actionSequences;
  int get cooldownPeriod;
  List<String> get harmTypes;
  int get severity;
  int get threshold;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HarmConfig &&
            const DeepCollectionEquality().equals(
              other.actionSequences,
              actionSequences,
            ) &&
            (identical(other.cooldownPeriod, cooldownPeriod) || other.cooldownPeriod == cooldownPeriod) &&
            const DeepCollectionEquality().equals(other.harmTypes, harmTypes) &&
            (identical(other.severity, severity) || other.severity == severity) &&
            (identical(other.threshold, threshold) || other.threshold == threshold));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(actionSequences),
    cooldownPeriod,
    const DeepCollectionEquality().hash(harmTypes),
    severity,
    threshold,
  );

  @override
  String toString() {
    return 'HarmConfig(actionSequences: $actionSequences, cooldownPeriod: $cooldownPeriod, harmTypes: $harmTypes, severity: $severity, threshold: $threshold)';
  }
}

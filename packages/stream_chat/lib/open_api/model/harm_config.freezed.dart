// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'harm_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HarmConfig {
  @override
  bool operator ==(Object other) {
    final _this = this as HarmConfig;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HarmConfig &&
            const DeepCollectionEquality().equals(
              other.actionSequences,
              _this.actionSequences,
            ) &&
            (identical(other.cooldownPeriod, _this.cooldownPeriod) || other.cooldownPeriod == _this.cooldownPeriod) &&
            const DeepCollectionEquality().equals(
              other.harmTypes,
              _this.harmTypes,
            ) &&
            (identical(other.severity, _this.severity) || other.severity == _this.severity) &&
            (identical(other.threshold, _this.threshold) || other.threshold == _this.threshold));
  }

  @override
  int get hashCode {
    final _this = this as HarmConfig;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.actionSequences),
      _this.cooldownPeriod,
      const DeepCollectionEquality().hash(_this.harmTypes),
      _this.severity,
      _this.threshold,
    );
  }

  @override
  String toString() {
    final _this = this as HarmConfig;
    return 'HarmConfig(actionSequences: ${_this.actionSequences}, cooldownPeriod: ${_this.cooldownPeriod}, harmTypes: ${_this.harmTypes}, severity: ${_this.severity}, threshold: ${_this.threshold})';
  }
}

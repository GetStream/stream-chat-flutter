// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_text_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AITextConfig {
  bool? get async;
  bool get enabled;
  String get profile;
  List<BodyguardRule> get rules;
  List<BodyguardSeverityRule> get severityRules;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AITextConfig &&
            (identical(other.async, async) || other.async == async) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.profile, profile) || other.profile == profile) &&
            const DeepCollectionEquality().equals(other.rules, rules) &&
            const DeepCollectionEquality().equals(
              other.severityRules,
              severityRules,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    async,
    enabled,
    profile,
    const DeepCollectionEquality().hash(rules),
    const DeepCollectionEquality().hash(severityRules),
  );

  @override
  String toString() {
    return 'AITextConfig(async: $async, enabled: $enabled, profile: $profile, rules: $rules, severityRules: $severityRules)';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_image_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AIImageConfig {
  bool? get async;
  bool get enabled;
  List<OCRRule> get ocrRules;
  List<BodyguardRule>? get ocrSeverityRules;
  List<AWSRekognitionRule> get rules;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AIImageConfig &&
            (identical(other.async, async) || other.async == async) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            const DeepCollectionEquality().equals(other.ocrRules, ocrRules) &&
            const DeepCollectionEquality().equals(
              other.ocrSeverityRules,
              ocrSeverityRules,
            ) &&
            const DeepCollectionEquality().equals(other.rules, rules));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    async,
    enabled,
    const DeepCollectionEquality().hash(ocrRules),
    const DeepCollectionEquality().hash(ocrSeverityRules),
    const DeepCollectionEquality().hash(rules),
  );

  @override
  String toString() {
    return 'AIImageConfig(async: $async, enabled: $enabled, ocrRules: $ocrRules, ocrSeverityRules: $ocrSeverityRules, rules: $rules)';
  }
}

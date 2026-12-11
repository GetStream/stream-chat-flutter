// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'llm_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LLMConfig {
  @override
  bool operator ==(Object other) {
    final _this = this as LLMConfig;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LLMConfig &&
            (identical(other.appContext, _this.appContext) || other.appContext == _this.appContext) &&
            (identical(other.async, _this.async) || other.async == _this.async) &&
            const DeepCollectionEquality().equals(
              other.contextCustomKeys,
              _this.contextCustomKeys,
            ) &&
            (identical(
                  other.customKeysContextDescription,
                  _this.customKeysContextDescription,
                ) ||
                other.customKeysContextDescription == _this.customKeysContextDescription) &&
            (identical(other.enabled, _this.enabled) || other.enabled == _this.enabled) &&
            const DeepCollectionEquality().equals(other.rules, _this.rules) &&
            const DeepCollectionEquality().equals(
              other.severityDescriptions,
              _this.severityDescriptions,
            ));
  }

  @override
  int get hashCode {
    final _this = this as LLMConfig;
    return Object.hash(
      runtimeType,
      _this.appContext,
      _this.async,
      const DeepCollectionEquality().hash(_this.contextCustomKeys),
      _this.customKeysContextDescription,
      _this.enabled,
      const DeepCollectionEquality().hash(_this.rules),
      const DeepCollectionEquality().hash(_this.severityDescriptions),
    );
  }

  @override
  String toString() {
    final _this = this as LLMConfig;
    return 'LLMConfig(appContext: ${_this.appContext}, async: ${_this.async}, contextCustomKeys: ${_this.contextCustomKeys}, customKeysContextDescription: ${_this.customKeysContextDescription}, enabled: ${_this.enabled}, rules: ${_this.rules}, severityDescriptions: ${_this.severityDescriptions})';
  }
}

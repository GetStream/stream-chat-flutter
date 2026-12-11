// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'automod_platform_circumvention_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AutomodPlatformCircumventionConfig {
  @override
  bool operator ==(Object other) {
    final _this = this as AutomodPlatformCircumventionConfig;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AutomodPlatformCircumventionConfig &&
            (identical(other.async, _this.async) || other.async == _this.async) &&
            (identical(other.enabled, _this.enabled) || other.enabled == _this.enabled) &&
            const DeepCollectionEquality().equals(other.rules, _this.rules));
  }

  @override
  int get hashCode {
    final _this = this as AutomodPlatformCircumventionConfig;
    return Object.hash(
      runtimeType,
      _this.async,
      _this.enabled,
      const DeepCollectionEquality().hash(_this.rules),
    );
  }

  @override
  String toString() {
    final _this = this as AutomodPlatformCircumventionConfig;
    return 'AutomodPlatformCircumventionConfig(async: ${_this.async}, enabled: ${_this.enabled}, rules: ${_this.rules})';
  }
}

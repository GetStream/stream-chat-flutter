// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'block_list_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BlockListConfig {
  @override
  bool operator ==(Object other) {
    final _this = this as BlockListConfig;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BlockListConfig &&
            (identical(other.async, _this.async) || other.async == _this.async) &&
            (identical(other.enabled, _this.enabled) || other.enabled == _this.enabled) &&
            (identical(other.explicitUrlsOnly, _this.explicitUrlsOnly) ||
                other.explicitUrlsOnly == _this.explicitUrlsOnly) &&
            (identical(other.matchSubstring, _this.matchSubstring) || other.matchSubstring == _this.matchSubstring) &&
            const DeepCollectionEquality().equals(other.rules, _this.rules));
  }

  @override
  int get hashCode {
    final _this = this as BlockListConfig;
    return Object.hash(
      runtimeType,
      _this.async,
      _this.enabled,
      _this.explicitUrlsOnly,
      _this.matchSubstring,
      const DeepCollectionEquality().hash(_this.rules),
    );
  }

  @override
  String toString() {
    final _this = this as BlockListConfig;
    return 'BlockListConfig(async: ${_this.async}, enabled: ${_this.enabled}, explicitUrlsOnly: ${_this.explicitUrlsOnly}, matchSubstring: ${_this.matchSubstring}, rules: ${_this.rules})';
  }
}

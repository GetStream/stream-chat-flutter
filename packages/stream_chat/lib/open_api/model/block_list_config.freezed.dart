// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'block_list_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BlockListConfig {
  bool? get async;
  bool get enabled;
  bool? get explicitUrlsOnly;
  bool? get matchSubstring;
  List<BlockListRule> get rules;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BlockListConfig &&
            (identical(other.async, async) || other.async == async) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.explicitUrlsOnly, explicitUrlsOnly) || other.explicitUrlsOnly == explicitUrlsOnly) &&
            (identical(other.matchSubstring, matchSubstring) || other.matchSubstring == matchSubstring) &&
            const DeepCollectionEquality().equals(other.rules, rules));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    async,
    enabled,
    explicitUrlsOnly,
    matchSubstring,
    const DeepCollectionEquality().hash(rules),
  );

  @override
  String toString() {
    return 'BlockListConfig(async: $async, enabled: $enabled, explicitUrlsOnly: $explicitUrlsOnly, matchSubstring: $matchSubstring, rules: $rules)';
  }
}

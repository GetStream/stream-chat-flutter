// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_call_rule_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoCallRuleConfig {
  @override
  bool operator ==(Object other) {
    final _this = this as VideoCallRuleConfig;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VideoCallRuleConfig &&
            (identical(other.flagAllLabels, _this.flagAllLabels) || other.flagAllLabels == _this.flagAllLabels) &&
            const DeepCollectionEquality().equals(
              other.flaggedLabels,
              _this.flaggedLabels,
            ) &&
            const DeepCollectionEquality().equals(other.rules, _this.rules));
  }

  @override
  int get hashCode {
    final _this = this as VideoCallRuleConfig;
    return Object.hash(
      runtimeType,
      _this.flagAllLabels,
      const DeepCollectionEquality().hash(_this.flaggedLabels),
      const DeepCollectionEquality().hash(_this.rules),
    );
  }

  @override
  String toString() {
    final _this = this as VideoCallRuleConfig;
    return 'VideoCallRuleConfig(flagAllLabels: ${_this.flagAllLabels}, flaggedLabels: ${_this.flaggedLabels}, rules: ${_this.rules})';
  }
}

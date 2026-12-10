// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rule_builder_action.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RuleBuilderAction {
  BanOptions? get banOptions;
  CallActionOptions? get callOptions;
  FlagUserOptions? get flagUserOptions;
  String? get reason;
  bool? get skipInbox;
  RuleBuilderActionType? get type;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RuleBuilderAction &&
            (identical(other.banOptions, banOptions) || other.banOptions == banOptions) &&
            (identical(other.callOptions, callOptions) || other.callOptions == callOptions) &&
            (identical(other.flagUserOptions, flagUserOptions) || other.flagUserOptions == flagUserOptions) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.skipInbox, skipInbox) || other.skipInbox == skipInbox) &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    banOptions,
    callOptions,
    flagUserOptions,
    reason,
    skipInbox,
    type,
  );

  @override
  String toString() {
    return 'RuleBuilderAction(banOptions: $banOptions, callOptions: $callOptions, flagUserOptions: $flagUserOptions, reason: $reason, skipInbox: $skipInbox, type: $type)';
  }
}

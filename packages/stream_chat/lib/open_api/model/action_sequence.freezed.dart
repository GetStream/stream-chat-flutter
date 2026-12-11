// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'action_sequence.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActionSequence {
  String get action;
  bool get blur;
  int get cooldownPeriod;
  int get threshold;
  int get timeWindow;
  bool get warning;
  String get warningText;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActionSequence &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.blur, blur) || other.blur == blur) &&
            (identical(other.cooldownPeriod, cooldownPeriod) || other.cooldownPeriod == cooldownPeriod) &&
            (identical(other.threshold, threshold) || other.threshold == threshold) &&
            (identical(other.timeWindow, timeWindow) || other.timeWindow == timeWindow) &&
            (identical(other.warning, warning) || other.warning == warning) &&
            (identical(other.warningText, warningText) || other.warningText == warningText));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    action,
    blur,
    cooldownPeriod,
    threshold,
    timeWindow,
    warning,
    warningText,
  );

  @override
  String toString() {
    return 'ActionSequence(action: $action, blur: $blur, cooldownPeriod: $cooldownPeriod, threshold: $threshold, timeWindow: $timeWindow, warning: $warning, warningText: $warningText)';
  }
}

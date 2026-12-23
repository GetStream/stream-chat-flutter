// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_identical_content_count_parameters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserIdenticalContentCountParameters {
  @override
  bool operator ==(Object other) {
    final _this = this as UserIdenticalContentCountParameters;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserIdenticalContentCountParameters &&
            (identical(other.threshold, _this.threshold) || other.threshold == _this.threshold) &&
            (identical(other.timeWindow, _this.timeWindow) || other.timeWindow == _this.timeWindow));
  }

  @override
  int get hashCode {
    final _this = this as UserIdenticalContentCountParameters;
    return Object.hash(runtimeType, _this.threshold, _this.timeWindow);
  }

  @override
  String toString() {
    final _this = this as UserIdenticalContentCountParameters;
    return 'UserIdenticalContentCountParameters(threshold: ${_this.threshold}, timeWindow: ${_this.timeWindow})';
  }
}

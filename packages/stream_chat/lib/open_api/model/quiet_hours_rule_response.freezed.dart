// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiet_hours_rule_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QuietHoursRuleResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as QuietHoursRuleResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QuietHoursRuleResponse &&
            const DeepCollectionEquality().equals(other.days, _this.days) &&
            (identical(other.end, _this.end) || other.end == _this.end) &&
            (identical(other.start, _this.start) || other.start == _this.start));
  }

  @override
  int get hashCode {
    final _this = this as QuietHoursRuleResponse;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.days),
      _this.end,
      _this.start,
    );
  }

  @override
  String toString() {
    final _this = this as QuietHoursRuleResponse;
    return 'QuietHoursRuleResponse(days: ${_this.days}, end: ${_this.end}, start: ${_this.start})';
  }
}

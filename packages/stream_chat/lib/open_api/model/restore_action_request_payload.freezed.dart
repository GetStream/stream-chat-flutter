// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'restore_action_request_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RestoreActionRequestPayload {
  @override
  bool operator ==(Object other) {
    final _this = this as RestoreActionRequestPayload;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RestoreActionRequestPayload &&
            (identical(other.decisionReason, _this.decisionReason) || other.decisionReason == _this.decisionReason) &&
            (identical(other.reason, _this.reason) || other.reason == _this.reason));
  }

  @override
  int get hashCode {
    final _this = this as RestoreActionRequestPayload;
    return Object.hash(runtimeType, _this.decisionReason, _this.reason);
  }

  @override
  String toString() {
    final _this = this as RestoreActionRequestPayload;
    return 'RestoreActionRequestPayload(decisionReason: ${_this.decisionReason}, reason: ${_this.reason})';
  }
}

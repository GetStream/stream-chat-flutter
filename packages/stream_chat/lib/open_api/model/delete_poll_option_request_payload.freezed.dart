// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delete_poll_option_request_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeletePollOptionRequestPayload {
  @override
  bool operator ==(Object other) {
    final _this = this as DeletePollOptionRequestPayload;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeletePollOptionRequestPayload &&
            (identical(other.optionId, _this.optionId) || other.optionId == _this.optionId) &&
            (identical(other.reason, _this.reason) || other.reason == _this.reason));
  }

  @override
  int get hashCode {
    final _this = this as DeletePollOptionRequestPayload;
    return Object.hash(runtimeType, _this.optionId, _this.reason);
  }

  @override
  String toString() {
    final _this = this as DeletePollOptionRequestPayload;
    return 'DeletePollOptionRequestPayload(optionId: ${_this.optionId}, reason: ${_this.reason})';
  }
}

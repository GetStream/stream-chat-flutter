// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'queue_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueueResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as QueueResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueueResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.queue, _this.queue) || other.queue == _this.queue));
  }

  @override
  int get hashCode {
    final _this = this as QueueResponse;
    return Object.hash(runtimeType, _this.duration, _this.queue);
  }

  @override
  String toString() {
    final _this = this as QueueResponse;
    return 'QueueResponse(duration: ${_this.duration}, queue: ${_this.queue})';
  }
}

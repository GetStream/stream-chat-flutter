// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_message_marks_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryMessageMarksRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as QueryMessageMarksRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryMessageMarksRequest &&
            (identical(other.filter, _this.filter) || other.filter == _this.filter) &&
            (identical(other.limit, _this.limit) || other.limit == _this.limit) &&
            (identical(other.next, _this.next) || other.next == _this.next));
  }

  @override
  int get hashCode {
    final _this = this as QueryMessageMarksRequest;
    return Object.hash(runtimeType, _this.filter, _this.limit, _this.next);
  }

  @override
  String toString() {
    final _this = this as QueryMessageMarksRequest;
    return 'QueryMessageMarksRequest(filter: ${_this.filter}, limit: ${_this.limit}, next: ${_this.next})';
  }
}

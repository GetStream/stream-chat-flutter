// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sort_param_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SortParamRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as SortParamRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SortParamRequest &&
            (identical(other.direction, _this.direction) || other.direction == _this.direction) &&
            (identical(other.field, _this.field) || other.field == _this.field) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as SortParamRequest;
    return Object.hash(runtimeType, _this.direction, _this.field, _this.type);
  }

  @override
  String toString() {
    final _this = this as SortParamRequest;
    return 'SortParamRequest(direction: ${_this.direction}, field: ${_this.field}, type: ${_this.type})';
  }
}

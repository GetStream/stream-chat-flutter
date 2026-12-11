// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_user_partial_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateUserPartialRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as UpdateUserPartialRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateUserPartialRequest &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            const DeepCollectionEquality().equals(other.set, _this.set) &&
            const DeepCollectionEquality().equals(other.unset, _this.unset));
  }

  @override
  int get hashCode {
    final _this = this as UpdateUserPartialRequest;
    return Object.hash(
      runtimeType,
      _this.id,
      const DeepCollectionEquality().hash(_this.set),
      const DeepCollectionEquality().hash(_this.unset),
    );
  }

  @override
  String toString() {
    final _this = this as UpdateUserPartialRequest;
    return 'UpdateUserPartialRequest(id: ${_this.id}, set: ${_this.set}, unset: ${_this.unset})';
  }
}

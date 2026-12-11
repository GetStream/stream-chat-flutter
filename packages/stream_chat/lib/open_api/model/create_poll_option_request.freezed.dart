// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_poll_option_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreatePollOptionRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as CreatePollOptionRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreatePollOptionRequest &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.text, _this.text) || other.text == _this.text));
  }

  @override
  int get hashCode {
    final _this = this as CreatePollOptionRequest;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.custom),
      _this.text,
    );
  }

  @override
  String toString() {
    final _this = this as CreatePollOptionRequest;
    return 'CreatePollOptionRequest(custom: ${_this.custom}, text: ${_this.text})';
  }
}

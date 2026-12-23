// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_message_partial_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateMessagePartialRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as UpdateMessagePartialRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateMessagePartialRequest &&
            const DeepCollectionEquality().equals(other.set, _this.set) &&
            (identical(other.skipEnrichUrl, _this.skipEnrichUrl) || other.skipEnrichUrl == _this.skipEnrichUrl) &&
            (identical(other.skipPush, _this.skipPush) || other.skipPush == _this.skipPush) &&
            const DeepCollectionEquality().equals(other.unset, _this.unset));
  }

  @override
  int get hashCode {
    final _this = this as UpdateMessagePartialRequest;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.set),
      _this.skipEnrichUrl,
      _this.skipPush,
      const DeepCollectionEquality().hash(_this.unset),
    );
  }

  @override
  String toString() {
    final _this = this as UpdateMessagePartialRequest;
    return 'UpdateMessagePartialRequest(set: ${_this.set}, skipEnrichUrl: ${_this.skipEnrichUrl}, skipPush: ${_this.skipPush}, unset: ${_this.unset})';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_reaction_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SendReactionRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as SendReactionRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendReactionRequest &&
            (identical(other.enforceUnique, _this.enforceUnique) || other.enforceUnique == _this.enforceUnique) &&
            (identical(other.reaction, _this.reaction) || other.reaction == _this.reaction) &&
            (identical(other.skipPush, _this.skipPush) || other.skipPush == _this.skipPush));
  }

  @override
  int get hashCode {
    final _this = this as SendReactionRequest;
    return Object.hash(
      runtimeType,
      _this.enforceUnique,
      _this.reaction,
      _this.skipPush,
    );
  }

  @override
  String toString() {
    final _this = this as SendReactionRequest;
    return 'SendReactionRequest(enforceUnique: ${_this.enforceUnique}, reaction: ${_this.reaction}, skipPush: ${_this.skipPush})';
  }
}

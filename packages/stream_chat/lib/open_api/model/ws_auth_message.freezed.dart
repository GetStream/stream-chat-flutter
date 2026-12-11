// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ws_auth_message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WSAuthMessage {
  @override
  bool operator ==(Object other) {
    final _this = this as WSAuthMessage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WSAuthMessage &&
            (identical(other.eventProtocol, _this.eventProtocol) || other.eventProtocol == _this.eventProtocol) &&
            const DeepCollectionEquality().equals(
              other.memberCustomInclude,
              _this.memberCustomInclude,
            ) &&
            const DeepCollectionEquality().equals(
              other.products,
              _this.products,
            ) &&
            (identical(other.token, _this.token) || other.token == _this.token));
  }

  @override
  int get hashCode {
    final _this = this as WSAuthMessage;
    return Object.hash(
      runtimeType,
      _this.eventProtocol,
      const DeepCollectionEquality().hash(_this.memberCustomInclude),
      const DeepCollectionEquality().hash(_this.products),
      _this.token,
    );
  }

  @override
  String toString() {
    final _this = this as WSAuthMessage;
    return 'WSAuthMessage(eventProtocol: ${_this.eventProtocol}, memberCustomInclude: ${_this.memberCustomInclude}, products: ${_this.products}, token: ${_this.token})';
  }
}

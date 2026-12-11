// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ws_auth_message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WSAuthMessage {
  int? get eventProtocol;
  List<String>? get memberCustomInclude;
  List<WSAuthMessageProducts>? get products;
  String get token;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WSAuthMessage &&
            (identical(other.eventProtocol, eventProtocol) || other.eventProtocol == eventProtocol) &&
            const DeepCollectionEquality().equals(
              other.memberCustomInclude,
              memberCustomInclude,
            ) &&
            const DeepCollectionEquality().equals(other.products, products) &&
            (identical(other.token, token) || other.token == token));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    eventProtocol,
    const DeepCollectionEquality().hash(memberCustomInclude),
    const DeepCollectionEquality().hash(products),
    token,
  );

  @override
  String toString() {
    return 'WSAuthMessage(eventProtocol: $eventProtocol, memberCustomInclude: $memberCustomInclude, products: $products, token: $token)';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delivered_message_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeliveredMessagePayload {
  @override
  bool operator ==(Object other) {
    final _this = this as DeliveredMessagePayload;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeliveredMessagePayload &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.id, _this.id) || other.id == _this.id));
  }

  @override
  int get hashCode {
    final _this = this as DeliveredMessagePayload;
    return Object.hash(runtimeType, _this.cid, _this.id);
  }

  @override
  String toString() {
    final _this = this as DeliveredMessagePayload;
    return 'DeliveredMessagePayload(cid: ${_this.cid}, id: ${_this.id})';
  }
}

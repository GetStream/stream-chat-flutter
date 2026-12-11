// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_channels_read_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkChannelsReadRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as MarkChannelsReadRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkChannelsReadRequest &&
            const DeepCollectionEquality().equals(
              other.filterConditions,
              _this.filterConditions,
            ) &&
            const DeepCollectionEquality().equals(
              other.readByChannel,
              _this.readByChannel,
            ));
  }

  @override
  int get hashCode {
    final _this = this as MarkChannelsReadRequest;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.filterConditions),
      const DeepCollectionEquality().hash(_this.readByChannel),
    );
  }

  @override
  String toString() {
    final _this = this as MarkChannelsReadRequest;
    return 'MarkChannelsReadRequest(filterConditions: ${_this.filterConditions}, readByChannel: ${_this.readByChannel})';
  }
}

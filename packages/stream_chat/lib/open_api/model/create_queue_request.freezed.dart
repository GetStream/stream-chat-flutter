// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_queue_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateQueueRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as CreateQueueRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateQueueRequest &&
            (identical(other.description, _this.description) || other.description == _this.description) &&
            const DeepCollectionEquality().equals(
              other.filters,
              _this.filters,
            ) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            const DeepCollectionEquality().equals(other.sort, _this.sort) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as CreateQueueRequest;
    return Object.hash(
      runtimeType,
      _this.description,
      const DeepCollectionEquality().hash(_this.filters),
      _this.name,
      const DeepCollectionEquality().hash(_this.sort),
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as CreateQueueRequest;
    return 'CreateQueueRequest(description: ${_this.description}, filters: ${_this.filters}, name: ${_this.name}, sort: ${_this.sort}, type: ${_this.type})';
  }
}

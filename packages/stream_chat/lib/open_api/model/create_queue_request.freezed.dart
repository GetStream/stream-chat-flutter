// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_queue_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateQueueRequest {
  String? get description;
  Map<String, Object?>? get filters;
  String get name;
  List<Map<String, Object?>>? get sort;
  CreateQueueRequestType get type;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateQueueRequest &&
            (identical(other.description, description) || other.description == description) &&
            const DeepCollectionEquality().equals(other.filters, filters) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other.sort, sort) &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    description,
    const DeepCollectionEquality().hash(filters),
    name,
    const DeepCollectionEquality().hash(sort),
    type,
  );

  @override
  String toString() {
    return 'CreateQueueRequest(description: $description, filters: $filters, name: $name, sort: $sort, type: $type)';
  }
}

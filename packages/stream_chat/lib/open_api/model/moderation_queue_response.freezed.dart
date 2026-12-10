// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moderation_queue_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ModerationQueueResponse {
  DateTime get createdAt;
  String get createdBy;
  String get description;
  Map<String, Object?> get filters;
  String get id;
  int get itemCount;
  bool get itemCountCapped;
  bool get itemCountPending;
  String get name;
  List<Map<String, Object?>> get sort;
  String get type;
  DateTime get updatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ModerationQueueResponse &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.createdBy, createdBy) || other.createdBy == createdBy) &&
            (identical(other.description, description) || other.description == description) &&
            const DeepCollectionEquality().equals(other.filters, filters) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemCount, itemCount) || other.itemCount == itemCount) &&
            (identical(other.itemCountCapped, itemCountCapped) || other.itemCountCapped == itemCountCapped) &&
            (identical(other.itemCountPending, itemCountPending) || other.itemCountPending == itemCountPending) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other.sort, sort) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    createdAt,
    createdBy,
    description,
    const DeepCollectionEquality().hash(filters),
    id,
    itemCount,
    itemCountCapped,
    itemCountPending,
    name,
    const DeepCollectionEquality().hash(sort),
    type,
    updatedAt,
  );

  @override
  String toString() {
    return 'ModerationQueueResponse(createdAt: $createdAt, createdBy: $createdBy, description: $description, filters: $filters, id: $id, itemCount: $itemCount, itemCountCapped: $itemCountCapped, itemCountPending: $itemCountPending, name: $name, sort: $sort, type: $type, updatedAt: $updatedAt)';
  }
}

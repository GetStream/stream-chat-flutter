// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feeds_enriched_collection_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedsEnrichedCollectionResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as FeedsEnrichedCollectionResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedsEnrichedCollectionResponse &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.status, _this.status) || other.status == _this.status) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as FeedsEnrichedCollectionResponse;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.id,
      _this.name,
      _this.status,
      _this.updatedAt,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as FeedsEnrichedCollectionResponse;
    return 'FeedsEnrichedCollectionResponse(createdAt: ${_this.createdAt}, custom: ${_this.custom}, id: ${_this.id}, name: ${_this.name}, status: ${_this.status}, updatedAt: ${_this.updatedAt}, userId: ${_this.userId})';
  }
}

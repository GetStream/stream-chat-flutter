// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feeds_bookmark_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedsBookmarkResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as FeedsBookmarkResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedsBookmarkResponse &&
            (identical(other.activityId, _this.activityId) || other.activityId == _this.activityId) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.objectId, _this.objectId) || other.objectId == _this.objectId) &&
            (identical(other.objectType, _this.objectType) || other.objectType == _this.objectType) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as FeedsBookmarkResponse;
    return Object.hash(
      runtimeType,
      _this.activityId,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.objectId,
      _this.objectType,
      _this.updatedAt,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as FeedsBookmarkResponse;
    return 'FeedsBookmarkResponse(activityId: ${_this.activityId}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, objectId: ${_this.objectId}, objectType: ${_this.objectType}, updatedAt: ${_this.updatedAt}, user: ${_this.user})';
  }
}

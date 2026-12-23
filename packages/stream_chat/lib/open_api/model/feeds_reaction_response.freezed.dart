// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feeds_reaction_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedsReactionResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as FeedsReactionResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeedsReactionResponse &&
            (identical(other.activityId, _this.activityId) || other.activityId == _this.activityId) &&
            (identical(other.commentId, _this.commentId) || other.commentId == _this.commentId) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as FeedsReactionResponse;
    return Object.hash(
      runtimeType,
      _this.activityId,
      _this.commentId,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.type,
      _this.updatedAt,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as FeedsReactionResponse;
    return 'FeedsReactionResponse(activityId: ${_this.activityId}, commentId: ${_this.commentId}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, type: ${_this.type}, updatedAt: ${_this.updatedAt}, user: ${_this.user})';
  }
}

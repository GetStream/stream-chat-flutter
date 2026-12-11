// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flag_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FlagRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as FlagRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FlagRequest &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.entityCreatorId, _this.entityCreatorId) ||
                other.entityCreatorId == _this.entityCreatorId) &&
            (identical(other.entityId, _this.entityId) || other.entityId == _this.entityId) &&
            (identical(other.entityType, _this.entityType) || other.entityType == _this.entityType) &&
            (identical(other.moderationPayload, _this.moderationPayload) ||
                other.moderationPayload == _this.moderationPayload) &&
            (identical(other.reason, _this.reason) || other.reason == _this.reason));
  }

  @override
  int get hashCode {
    final _this = this as FlagRequest;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.custom),
      _this.entityCreatorId,
      _this.entityId,
      _this.entityType,
      _this.moderationPayload,
      _this.reason,
    );
  }

  @override
  String toString() {
    final _this = this as FlagRequest;
    return 'FlagRequest(custom: ${_this.custom}, entityCreatorId: ${_this.entityCreatorId}, entityId: ${_this.entityId}, entityType: ${_this.entityType}, moderationPayload: ${_this.moderationPayload}, reason: ${_this.reason})';
  }
}

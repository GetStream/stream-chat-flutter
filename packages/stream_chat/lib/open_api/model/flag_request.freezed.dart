// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flag_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FlagRequest {
  Map<String, Object?>? get custom;
  String? get entityCreatorId;
  String get entityId;
  String get entityType;
  ModerationPayload? get moderationPayload;
  String? get reason;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FlagRequest &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.entityCreatorId, entityCreatorId) || other.entityCreatorId == entityCreatorId) &&
            (identical(other.entityId, entityId) || other.entityId == entityId) &&
            (identical(other.entityType, entityType) || other.entityType == entityType) &&
            (identical(other.moderationPayload, moderationPayload) || other.moderationPayload == moderationPayload) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(custom),
    entityCreatorId,
    entityId,
    entityType,
    moderationPayload,
    reason,
  );

  @override
  String toString() {
    return 'FlagRequest(custom: $custom, entityCreatorId: $entityCreatorId, entityId: $entityId, entityType: $entityType, moderationPayload: $moderationPayload, reason: $reason)';
  }
}

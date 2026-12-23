// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moderation_action_config_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ModerationActionConfigResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ModerationActionConfigResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ModerationActionConfigResponse &&
            (identical(other.action, _this.action) || other.action == _this.action) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.description, _this.description) || other.description == _this.description) &&
            (identical(other.entityType, _this.entityType) || other.entityType == _this.entityType) &&
            (identical(other.icon, _this.icon) || other.icon == _this.icon) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.order, _this.order) || other.order == _this.order) &&
            (identical(other.queueType, _this.queueType) || other.queueType == _this.queueType));
  }

  @override
  int get hashCode {
    final _this = this as ModerationActionConfigResponse;
    return Object.hash(
      runtimeType,
      _this.action,
      const DeepCollectionEquality().hash(_this.custom),
      _this.description,
      _this.entityType,
      _this.icon,
      _this.id,
      _this.order,
      _this.queueType,
    );
  }

  @override
  String toString() {
    final _this = this as ModerationActionConfigResponse;
    return 'ModerationActionConfigResponse(action: ${_this.action}, custom: ${_this.custom}, description: ${_this.description}, entityType: ${_this.entityType}, icon: ${_this.icon}, id: ${_this.id}, order: ${_this.order}, queueType: ${_this.queueType})';
  }
}

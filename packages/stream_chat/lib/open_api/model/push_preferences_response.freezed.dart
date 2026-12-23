// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_preferences_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PushPreferencesResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as PushPreferencesResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PushPreferencesResponse &&
            (identical(other.chatLevel, _this.chatLevel) || other.chatLevel == _this.chatLevel) &&
            (identical(other.chatPreferences, _this.chatPreferences) ||
                other.chatPreferences == _this.chatPreferences) &&
            (identical(other.disabledUntil, _this.disabledUntil) || other.disabledUntil == _this.disabledUntil) &&
            (identical(other.schedule, _this.schedule) || other.schedule == _this.schedule));
  }

  @override
  int get hashCode {
    final _this = this as PushPreferencesResponse;
    return Object.hash(
      runtimeType,
      _this.chatLevel,
      _this.chatPreferences,
      _this.disabledUntil,
      _this.schedule,
    );
  }

  @override
  String toString() {
    final _this = this as PushPreferencesResponse;
    return 'PushPreferencesResponse(chatLevel: ${_this.chatLevel}, chatPreferences: ${_this.chatPreferences}, disabledUntil: ${_this.disabledUntil}, schedule: ${_this.schedule})';
  }
}

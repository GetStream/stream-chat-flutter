// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_preference_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PushPreferenceInput {
  @override
  bool operator ==(Object other) {
    final _this = this as PushPreferenceInput;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PushPreferenceInput &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.chatLevel, _this.chatLevel) || other.chatLevel == _this.chatLevel) &&
            (identical(other.chatPreferences, _this.chatPreferences) ||
                other.chatPreferences == _this.chatPreferences) &&
            (identical(other.disabledUntil, _this.disabledUntil) || other.disabledUntil == _this.disabledUntil) &&
            (identical(other.removeDisable, _this.removeDisable) || other.removeDisable == _this.removeDisable) &&
            (identical(other.removeSchedule, _this.removeSchedule) || other.removeSchedule == _this.removeSchedule) &&
            (identical(other.schedule, _this.schedule) || other.schedule == _this.schedule) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as PushPreferenceInput;
    return Object.hash(
      runtimeType,
      _this.channelCid,
      _this.chatLevel,
      _this.chatPreferences,
      _this.disabledUntil,
      _this.removeDisable,
      _this.removeSchedule,
      _this.schedule,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as PushPreferenceInput;
    return 'PushPreferenceInput(channelCid: ${_this.channelCid}, chatLevel: ${_this.chatLevel}, chatPreferences: ${_this.chatPreferences}, disabledUntil: ${_this.disabledUntil}, removeDisable: ${_this.removeDisable}, removeSchedule: ${_this.removeSchedule}, schedule: ${_this.schedule}, userId: ${_this.userId})';
  }
}

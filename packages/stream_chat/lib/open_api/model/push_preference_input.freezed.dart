// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'push_preference_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PushPreferenceInput {
  String? get channelCid;
  PushPreferenceInputChatLevel? get chatLevel;
  ChatPreferencesInput? get chatPreferences;
  DateTime? get disabledUntil;
  bool? get removeDisable;
  bool? get removeSchedule;
  PushScheduleInput? get schedule;
  String? get userId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PushPreferenceInput &&
            (identical(other.channelCid, channelCid) || other.channelCid == channelCid) &&
            (identical(other.chatLevel, chatLevel) || other.chatLevel == chatLevel) &&
            (identical(other.chatPreferences, chatPreferences) || other.chatPreferences == chatPreferences) &&
            (identical(other.disabledUntil, disabledUntil) || other.disabledUntil == disabledUntil) &&
            (identical(other.removeDisable, removeDisable) || other.removeDisable == removeDisable) &&
            (identical(other.removeSchedule, removeSchedule) || other.removeSchedule == removeSchedule) &&
            (identical(other.schedule, schedule) || other.schedule == schedule) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    channelCid,
    chatLevel,
    chatPreferences,
    disabledUntil,
    removeDisable,
    removeSchedule,
    schedule,
    userId,
  );

  @override
  String toString() {
    return 'PushPreferenceInput(channelCid: $channelCid, chatLevel: $chatLevel, chatPreferences: $chatPreferences, disabledUntil: $disabledUntil, removeDisable: $removeDisable, removeSchedule: $removeSchedule, schedule: $schedule, userId: $userId)';
  }
}

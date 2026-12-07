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
  ChatLevel? get chatLevel;
  ChatPreferences? get chatPreferences;
  DateTime? get disabledUntil;
  bool? get removeDisable;
  PushSchedule? get schedule;
  bool? get removeSchedule;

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
            (identical(other.schedule, schedule) || other.schedule == schedule) &&
            (identical(other.removeSchedule, removeSchedule) || other.removeSchedule == removeSchedule));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    channelCid,
    chatLevel,
    chatPreferences,
    disabledUntil,
    removeDisable,
    schedule,
    removeSchedule,
  );

  @override
  String toString() {
    return 'PushPreferenceInput(channelCid: $channelCid, chatLevel: $chatLevel, chatPreferences: $chatPreferences, disabledUntil: $disabledUntil, removeDisable: $removeDisable, schedule: $schedule, removeSchedule: $removeSchedule)';
  }
}

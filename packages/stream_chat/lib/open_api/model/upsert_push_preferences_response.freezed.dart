// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upsert_push_preferences_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpsertPushPreferencesResponse {
  String get duration;
  Map<String, Map<String, ChannelPushPreferencesResponse>> get userChannelPreferences;
  Map<String, PushPreferencesResponse> get userPreferences;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpsertPushPreferencesResponse &&
            (identical(other.duration, duration) || other.duration == duration) &&
            const DeepCollectionEquality().equals(
              other.userChannelPreferences,
              userChannelPreferences,
            ) &&
            const DeepCollectionEquality().equals(
              other.userPreferences,
              userPreferences,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    duration,
    const DeepCollectionEquality().hash(userChannelPreferences),
    const DeepCollectionEquality().hash(userPreferences),
  );

  @override
  String toString() {
    return 'UpsertPushPreferencesResponse(duration: $duration, userChannelPreferences: $userChannelPreferences, userPreferences: $userPreferences)';
  }
}

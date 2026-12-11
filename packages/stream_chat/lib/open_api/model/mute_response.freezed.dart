// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mute_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MuteResponse {
  String get duration;
  List<UserMuteResponse>? get mutes;
  List<String>? get nonExistingUsers;
  OwnUserResponse? get ownUser;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MuteResponse &&
            (identical(other.duration, duration) || other.duration == duration) &&
            const DeepCollectionEquality().equals(other.mutes, mutes) &&
            const DeepCollectionEquality().equals(
              other.nonExistingUsers,
              nonExistingUsers,
            ) &&
            (identical(other.ownUser, ownUser) || other.ownUser == ownUser));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    duration,
    const DeepCollectionEquality().hash(mutes),
    const DeepCollectionEquality().hash(nonExistingUsers),
    ownUser,
  );

  @override
  String toString() {
    return 'MuteResponse(duration: $duration, mutes: $mutes, nonExistingUsers: $nonExistingUsers, ownUser: $ownUser)';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_all_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchAllResponse {
  SearchAllChannelsSection? get channels;
  String get duration;
  SearchAllMessagesSection? get messages;
  SearchAllUsersSection? get users;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchAllResponse &&
            (identical(other.channels, channels) || other.channels == channels) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.messages, messages) || other.messages == messages) &&
            (identical(other.users, users) || other.users == users));
  }

  @override
  int get hashCode => Object.hash(runtimeType, channels, duration, messages, users);

  @override
  String toString() {
    return 'SearchAllResponse(channels: $channels, duration: $duration, messages: $messages, users: $users)';
  }
}

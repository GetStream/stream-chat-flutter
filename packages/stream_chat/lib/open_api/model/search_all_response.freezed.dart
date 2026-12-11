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

  /// Create a copy of SearchAllResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchAllResponseCopyWith<SearchAllResponse> get copyWith => _$SearchAllResponseCopyWithImpl<SearchAllResponse>(
    this as SearchAllResponse,
    _$identity,
  );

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

/// @nodoc
abstract mixin class $SearchAllResponseCopyWith<$Res> {
  factory $SearchAllResponseCopyWith(
    SearchAllResponse value,
    $Res Function(SearchAllResponse) _then,
  ) = _$SearchAllResponseCopyWithImpl;
  @useResult
  $Res call({
    SearchAllChannelsSection? channels,
    String duration,
    SearchAllMessagesSection? messages,
    SearchAllUsersSection? users,
  });
}

/// @nodoc
class _$SearchAllResponseCopyWithImpl<$Res> implements $SearchAllResponseCopyWith<$Res> {
  _$SearchAllResponseCopyWithImpl(this._self, this._then);

  final SearchAllResponse _self;
  final $Res Function(SearchAllResponse) _then;

  /// Create a copy of SearchAllResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? channels = freezed,
    Object? duration = null,
    Object? messages = freezed,
    Object? users = freezed,
  }) {
    return _then(
      SearchAllResponse(
        channels: freezed == channels
            ? _self.channels
            : channels // ignore: cast_nullable_to_non_nullable
                  as SearchAllChannelsSection?,
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        messages: freezed == messages
            ? _self.messages
            : messages // ignore: cast_nullable_to_non_nullable
                  as SearchAllMessagesSection?,
        users: freezed == users
            ? _self.users
            : users // ignore: cast_nullable_to_non_nullable
                  as SearchAllUsersSection?,
      ),
    );
  }
}

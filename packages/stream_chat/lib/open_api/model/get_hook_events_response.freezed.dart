// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_hook_events_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetHookEventsResponse {
  String get duration;
  List<HookEvents> get events;

  /// Create a copy of GetHookEventsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetHookEventsResponseCopyWith<GetHookEventsResponse> get copyWith =>
      _$GetHookEventsResponseCopyWithImpl<GetHookEventsResponse>(
        this as GetHookEventsResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetHookEventsResponse &&
            (identical(other.duration, duration) || other.duration == duration) &&
            const DeepCollectionEquality().equals(other.events, events));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    duration,
    const DeepCollectionEquality().hash(events),
  );

  @override
  String toString() {
    return 'GetHookEventsResponse(duration: $duration, events: $events)';
  }
}

/// @nodoc
abstract mixin class $GetHookEventsResponseCopyWith<$Res> {
  factory $GetHookEventsResponseCopyWith(
    GetHookEventsResponse value,
    $Res Function(GetHookEventsResponse) _then,
  ) = _$GetHookEventsResponseCopyWithImpl;
  @useResult
  $Res call({String duration, List<HookEvents> events});
}

/// @nodoc
class _$GetHookEventsResponseCopyWithImpl<$Res> implements $GetHookEventsResponseCopyWith<$Res> {
  _$GetHookEventsResponseCopyWithImpl(this._self, this._then);

  final GetHookEventsResponse _self;
  final $Res Function(GetHookEventsResponse) _then;

  /// Create a copy of GetHookEventsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? events = null}) {
    return _then(
      GetHookEventsResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        events: null == events
            ? _self.events
            : events // ignore: cast_nullable_to_non_nullable
                  as List<HookEvents>,
      ),
    );
  }
}

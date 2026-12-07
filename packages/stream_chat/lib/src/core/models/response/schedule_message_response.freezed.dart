// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'schedule_message_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduleMessageResponse {
  String get duration;
  Message get message;
  ScheduledMessage? get scheduledMessage;

  /// Create a copy of ScheduleMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ScheduleMessageResponseCopyWith<ScheduleMessageResponse> get copyWith =>
      _$ScheduleMessageResponseCopyWithImpl<ScheduleMessageResponse>(this as ScheduleMessageResponse, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduleMessageResponse &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.scheduledMessage, scheduledMessage) || other.scheduledMessage == scheduledMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, duration, message, scheduledMessage);

  @override
  String toString() {
    return 'ScheduleMessageResponse(duration: $duration, message: $message, scheduledMessage: $scheduledMessage)';
  }
}

/// @nodoc
abstract mixin class $ScheduleMessageResponseCopyWith<$Res> {
  factory $ScheduleMessageResponseCopyWith(
    ScheduleMessageResponse value,
    $Res Function(ScheduleMessageResponse) _then,
  ) = _$ScheduleMessageResponseCopyWithImpl;
  @useResult
  $Res call({String duration, Message message, ScheduledMessage? scheduledMessage});
}

/// @nodoc
class _$ScheduleMessageResponseCopyWithImpl<$Res> implements $ScheduleMessageResponseCopyWith<$Res> {
  _$ScheduleMessageResponseCopyWithImpl(this._self, this._then);

  final ScheduleMessageResponse _self;
  final $Res Function(ScheduleMessageResponse) _then;

  /// Create a copy of ScheduleMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? message = null, Object? scheduledMessage = freezed}) {
    return _then(
      ScheduleMessageResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message,
        scheduledMessage: freezed == scheduledMessage
            ? _self.scheduledMessage
            : scheduledMessage // ignore: cast_nullable_to_non_nullable
                  as ScheduledMessage?,
      ),
    );
  }
}

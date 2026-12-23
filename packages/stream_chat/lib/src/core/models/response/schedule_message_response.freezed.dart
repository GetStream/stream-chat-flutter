// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'schedule_message_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduleMessageResponse {
  /// Create a copy of ScheduleMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ScheduleMessageResponseCopyWith<ScheduleMessageResponse> get copyWith =>
      _$ScheduleMessageResponseCopyWithImpl<ScheduleMessageResponse>(
        this as ScheduleMessageResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ScheduleMessageResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduleMessageResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.scheduledMessage, _this.scheduledMessage) ||
                other.scheduledMessage == _this.scheduledMessage));
  }

  @override
  int get hashCode {
    final _this = this as ScheduleMessageResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      _this.message,
      _this.scheduledMessage,
    );
  }

  @override
  String toString() {
    final _this = this as ScheduleMessageResponse;
    return 'ScheduleMessageResponse(duration: ${_this.duration}, message: ${_this.message}, scheduledMessage: ${_this.scheduledMessage})';
  }
}

/// @nodoc
abstract mixin class $ScheduleMessageResponseCopyWith<$Res> {
  factory $ScheduleMessageResponseCopyWith(
    ScheduleMessageResponse value,
    $Res Function(ScheduleMessageResponse) _then,
  ) = _$ScheduleMessageResponseCopyWithImpl;
  @useResult
  $Res call({
    String duration,
    Message message,
    ScheduledMessage? scheduledMessage,
  });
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
  $Res call({
    Object? duration = null,
    Object? message = null,
    Object? scheduledMessage = freezed,
  }) {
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

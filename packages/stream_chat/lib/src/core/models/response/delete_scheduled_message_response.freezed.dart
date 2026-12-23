// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delete_scheduled_message_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeleteScheduledMessageResponse {
  /// Create a copy of DeleteScheduledMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteScheduledMessageResponseCopyWith<DeleteScheduledMessageResponse> get copyWith =>
      _$DeleteScheduledMessageResponseCopyWithImpl<DeleteScheduledMessageResponse>(
        this as DeleteScheduledMessageResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as DeleteScheduledMessageResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteScheduledMessageResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.scheduledMessage, _this.scheduledMessage) ||
                other.scheduledMessage == _this.scheduledMessage));
  }

  @override
  int get hashCode {
    final _this = this as DeleteScheduledMessageResponse;
    return Object.hash(runtimeType, _this.duration, _this.scheduledMessage);
  }

  @override
  String toString() {
    final _this = this as DeleteScheduledMessageResponse;
    return 'DeleteScheduledMessageResponse(duration: ${_this.duration}, scheduledMessage: ${_this.scheduledMessage})';
  }
}

/// @nodoc
abstract mixin class $DeleteScheduledMessageResponseCopyWith<$Res> {
  factory $DeleteScheduledMessageResponseCopyWith(
    DeleteScheduledMessageResponse value,
    $Res Function(DeleteScheduledMessageResponse) _then,
  ) = _$DeleteScheduledMessageResponseCopyWithImpl;
  @useResult
  $Res call({String duration, ScheduledMessage scheduledMessage});
}

/// @nodoc
class _$DeleteScheduledMessageResponseCopyWithImpl<$Res> implements $DeleteScheduledMessageResponseCopyWith<$Res> {
  _$DeleteScheduledMessageResponseCopyWithImpl(this._self, this._then);

  final DeleteScheduledMessageResponse _self;
  final $Res Function(DeleteScheduledMessageResponse) _then;

  /// Create a copy of DeleteScheduledMessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? scheduledMessage = null}) {
    return _then(
      DeleteScheduledMessageResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduledMessage: null == scheduledMessage
            ? _self.scheduledMessage
            : scheduledMessage // ignore: cast_nullable_to_non_nullable
                  as ScheduledMessage,
      ),
    );
  }
}

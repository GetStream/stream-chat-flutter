// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_reminder_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateReminderResponse {
  /// Create a copy of UpdateReminderResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateReminderResponseCopyWith<UpdateReminderResponse> get copyWith =>
      _$UpdateReminderResponseCopyWithImpl<UpdateReminderResponse>(
        this as UpdateReminderResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as UpdateReminderResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateReminderResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.reminder, _this.reminder) || other.reminder == _this.reminder));
  }

  @override
  int get hashCode {
    final _this = this as UpdateReminderResponse;
    return Object.hash(runtimeType, _this.duration, _this.reminder);
  }

  @override
  String toString() {
    final _this = this as UpdateReminderResponse;
    return 'UpdateReminderResponse(duration: ${_this.duration}, reminder: ${_this.reminder})';
  }
}

/// @nodoc
abstract mixin class $UpdateReminderResponseCopyWith<$Res> {
  factory $UpdateReminderResponseCopyWith(
    UpdateReminderResponse value,
    $Res Function(UpdateReminderResponse) _then,
  ) = _$UpdateReminderResponseCopyWithImpl;
  @useResult
  $Res call({String duration, MessageReminder reminder});

  $MessageReminderCopyWith<$Res> get reminder;
}

/// @nodoc
class _$UpdateReminderResponseCopyWithImpl<$Res> implements $UpdateReminderResponseCopyWith<$Res> {
  _$UpdateReminderResponseCopyWithImpl(this._self, this._then);

  final UpdateReminderResponse _self;
  final $Res Function(UpdateReminderResponse) _then;

  /// Create a copy of UpdateReminderResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? reminder = null}) {
    return _then(
      UpdateReminderResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        reminder: null == reminder
            ? _self.reminder
            : reminder // ignore: cast_nullable_to_non_nullable
                  as MessageReminder,
      ),
    );
  }

  /// Create a copy of UpdateReminderResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageReminderCopyWith<$Res> get reminder {
    return $MessageReminderCopyWith<$Res>(_self.reminder, (value) {
      return _then(_self.copyWith(reminder: value));
    });
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_composer_send_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SendSucceeded {
  /// Create a copy of SendSucceeded
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendSucceededCopyWith<SendSucceeded> get copyWith => _$SendSucceededCopyWithImpl<SendSucceeded>(
    this as SendSucceeded,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as SendSucceeded;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendSucceeded &&
            (identical(other.message, _this.message) || other.message == _this.message));
  }

  @override
  int get hashCode {
    final _this = this as SendSucceeded;
    return Object.hash(runtimeType, _this.message);
  }

  @override
  String toString() {
    final _this = this as SendSucceeded;
    return 'SendSucceeded(message: ${_this.message})';
  }
}

/// @nodoc
abstract mixin class $SendSucceededCopyWith<$Res> {
  factory $SendSucceededCopyWith(
    SendSucceeded value,
    $Res Function(SendSucceeded) _then,
  ) = _$SendSucceededCopyWithImpl;
  @useResult
  $Res call({Message message});
}

/// @nodoc
class _$SendSucceededCopyWithImpl<$Res> implements $SendSucceededCopyWith<$Res> {
  _$SendSucceededCopyWithImpl(this._self, this._then);

  final SendSucceeded _self;
  final $Res Function(SendSucceeded) _then;

  /// Create a copy of SendSucceeded
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null}) {
    return _then(
      SendSucceeded(
        null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message,
      ),
    );
  }
}

/// @nodoc
mixin _$SendScheduled {
  /// Create a copy of SendScheduled
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendScheduledCopyWith<SendScheduled> get copyWith => _$SendScheduledCopyWithImpl<SendScheduled>(
    this as SendScheduled,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as SendScheduled;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendScheduled &&
            (identical(other.scheduledMessage, _this.scheduledMessage) ||
                other.scheduledMessage == _this.scheduledMessage));
  }

  @override
  int get hashCode {
    final _this = this as SendScheduled;
    return Object.hash(runtimeType, _this.scheduledMessage);
  }

  @override
  String toString() {
    final _this = this as SendScheduled;
    return 'SendScheduled(scheduledMessage: ${_this.scheduledMessage})';
  }
}

/// @nodoc
abstract mixin class $SendScheduledCopyWith<$Res> {
  factory $SendScheduledCopyWith(
    SendScheduled value,
    $Res Function(SendScheduled) _then,
  ) = _$SendScheduledCopyWithImpl;
  @useResult
  $Res call({ScheduledMessage scheduledMessage});
}

/// @nodoc
class _$SendScheduledCopyWithImpl<$Res> implements $SendScheduledCopyWith<$Res> {
  _$SendScheduledCopyWithImpl(this._self, this._then);

  final SendScheduled _self;
  final $Res Function(SendScheduled) _then;

  /// Create a copy of SendScheduled
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? scheduledMessage = null}) {
    return _then(
      SendScheduled(
        null == scheduledMessage
            ? _self.scheduledMessage
            : scheduledMessage // ignore: cast_nullable_to_non_nullable
                  as ScheduledMessage,
      ),
    );
  }
}

/// @nodoc
mixin _$SendBlocked {
  /// Create a copy of SendBlocked
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendBlockedCopyWith<SendBlocked> get copyWith =>
      _$SendBlockedCopyWithImpl<SendBlocked>(this as SendBlocked, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as SendBlocked;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendBlocked &&
            (identical(other.reason, _this.reason) || other.reason == _this.reason));
  }

  @override
  int get hashCode {
    final _this = this as SendBlocked;
    return Object.hash(runtimeType, _this.reason);
  }

  @override
  String toString() {
    final _this = this as SendBlocked;
    return 'SendBlocked(reason: ${_this.reason})';
  }
}

/// @nodoc
abstract mixin class $SendBlockedCopyWith<$Res> {
  factory $SendBlockedCopyWith(
    SendBlocked value,
    $Res Function(SendBlocked) _then,
  ) = _$SendBlockedCopyWithImpl;
  @useResult
  $Res call({SendBlockedReason reason});
}

/// @nodoc
class _$SendBlockedCopyWithImpl<$Res> implements $SendBlockedCopyWith<$Res> {
  _$SendBlockedCopyWithImpl(this._self, this._then);

  final SendBlocked _self;
  final $Res Function(SendBlocked) _then;

  /// Create a copy of SendBlocked
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? reason = null}) {
    return _then(
      SendBlocked(
        null == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as SendBlockedReason,
      ),
    );
  }
}

/// @nodoc
mixin _$SendFailed {
  /// Create a copy of SendFailed
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendFailedCopyWith<SendFailed> get copyWith => _$SendFailedCopyWithImpl<SendFailed>(this as SendFailed, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as SendFailed;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendFailed &&
            (identical(other.error, _this.error) || other.error == _this.error) &&
            (identical(other.stackTrace, _this.stackTrace) || other.stackTrace == _this.stackTrace));
  }

  @override
  int get hashCode {
    final _this = this as SendFailed;
    return Object.hash(runtimeType, _this.error, _this.stackTrace);
  }

  @override
  String toString() {
    final _this = this as SendFailed;
    return 'SendFailed(error: ${_this.error}, stackTrace: ${_this.stackTrace})';
  }
}

/// @nodoc
abstract mixin class $SendFailedCopyWith<$Res> {
  factory $SendFailedCopyWith(
    SendFailed value,
    $Res Function(SendFailed) _then,
  ) = _$SendFailedCopyWithImpl;
  @useResult
  $Res call({StreamException error, StackTrace? stackTrace});
}

/// @nodoc
class _$SendFailedCopyWithImpl<$Res> implements $SendFailedCopyWith<$Res> {
  _$SendFailedCopyWithImpl(this._self, this._then);

  final SendFailed _self;
  final $Res Function(SendFailed) _then;

  /// Create a copy of SendFailed
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? error = null, Object? stackTrace = freezed}) {
    return _then(
      SendFailed(
        null == error
            ? _self.error
            : error // ignore: cast_nullable_to_non_nullable
                  as StreamException,
        freezed == stackTrace
            ? _self.stackTrace
            : stackTrace // ignore: cast_nullable_to_non_nullable
                  as StackTrace?,
      ),
    );
  }
}

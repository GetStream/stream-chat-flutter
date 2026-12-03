// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_composer_send_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageComposerSendResult {
  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is MessageComposerSendResult);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MessageComposerSendResult()';
  }
}

/// @nodoc
class $MessageComposerSendResultCopyWith<$Res> {
  $MessageComposerSendResultCopyWith(
    MessageComposerSendResult _,
    $Res Function(MessageComposerSendResult) __,
  );
}

/// @nodoc

class SendSucceeded implements MessageComposerSendResult {
  const SendSucceeded(this.message);

  final Message message;

  /// Create a copy of MessageComposerSendResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendSucceededCopyWith<SendSucceeded> get copyWith => _$SendSucceededCopyWithImpl<SendSucceeded>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendSucceeded &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'MessageComposerSendResult.succeeded(message: $message)';
  }
}

/// @nodoc
abstract mixin class $SendSucceededCopyWith<$Res> implements $MessageComposerSendResultCopyWith<$Res> {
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

  /// Create a copy of MessageComposerSendResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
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

class SendScheduled implements MessageComposerSendResult {
  const SendScheduled(this.scheduledMessage);

  final ScheduledMessage scheduledMessage;

  /// Create a copy of MessageComposerSendResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendScheduledCopyWith<SendScheduled> get copyWith => _$SendScheduledCopyWithImpl<SendScheduled>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendScheduled &&
            (identical(other.scheduledMessage, scheduledMessage) || other.scheduledMessage == scheduledMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, scheduledMessage);

  @override
  String toString() {
    return 'MessageComposerSendResult.scheduled(scheduledMessage: $scheduledMessage)';
  }
}

/// @nodoc
abstract mixin class $SendScheduledCopyWith<$Res> implements $MessageComposerSendResultCopyWith<$Res> {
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

  /// Create a copy of MessageComposerSendResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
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

class SendBlocked implements MessageComposerSendResult {
  const SendBlocked(this.reason);

  final SendBlockedReason reason;

  /// Create a copy of MessageComposerSendResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendBlockedCopyWith<SendBlocked> get copyWith => _$SendBlockedCopyWithImpl<SendBlocked>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendBlocked &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(runtimeType, reason);

  @override
  String toString() {
    return 'MessageComposerSendResult.blocked(reason: $reason)';
  }
}

/// @nodoc
abstract mixin class $SendBlockedCopyWith<$Res> implements $MessageComposerSendResultCopyWith<$Res> {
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

  /// Create a copy of MessageComposerSendResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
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

class SendCanceled implements MessageComposerSendResult {
  const SendCanceled();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is SendCanceled);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MessageComposerSendResult.canceled()';
  }
}

/// @nodoc
class $SendCanceledCopyWith<$Res> implements $MessageComposerSendResultCopyWith<$Res> {
  $SendCanceledCopyWith(SendCanceled _, $Res Function(SendCanceled) __);
}

/// @nodoc
class _$SendCanceledCopyWithImpl<$Res> implements $SendCanceledCopyWith<$Res> {
  _$SendCanceledCopyWithImpl(this._self, this._then);

  final SendCanceled _self;
  final $Res Function(SendCanceled) _then;
}

/// @nodoc

class SendFailed implements MessageComposerSendResult {
  const SendFailed(this.error, this.stackTrace);

  final Object error;
  final StackTrace stackTrace;

  /// Create a copy of MessageComposerSendResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendFailedCopyWith<SendFailed> get copyWith => _$SendFailedCopyWithImpl<SendFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendFailed &&
            const DeepCollectionEquality().equals(other.error, error) &&
            (identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(error),
    stackTrace,
  );

  @override
  String toString() {
    return 'MessageComposerSendResult.failed(error: $error, stackTrace: $stackTrace)';
  }
}

/// @nodoc
abstract mixin class $SendFailedCopyWith<$Res> implements $MessageComposerSendResultCopyWith<$Res> {
  factory $SendFailedCopyWith(
    SendFailed value,
    $Res Function(SendFailed) _then,
  ) = _$SendFailedCopyWithImpl;
  @useResult
  $Res call({Object error, StackTrace stackTrace});
}

/// @nodoc
class _$SendFailedCopyWithImpl<$Res> implements $SendFailedCopyWith<$Res> {
  _$SendFailedCopyWithImpl(this._self, this._then);

  final SendFailed _self;
  final $Res Function(SendFailed) _then;

  /// Create a copy of MessageComposerSendResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? error = null, Object? stackTrace = null}) {
    return _then(
      SendFailed(
        null == error ? _self.error : error,
        null == stackTrace
            ? _self.stackTrace
            : stackTrace // ignore: cast_nullable_to_non_nullable
                  as StackTrace,
      ),
    );
  }
}

/// @nodoc

class SendFailedButQueued implements MessageComposerSendResult {
  const SendFailedButQueued(
    this.message,
    this.error,
    this.stackTrace, {
    required this.willRetry,
  });

  final Message message;
  final Object error;
  final StackTrace stackTrace;
  final bool willRetry;

  /// Create a copy of MessageComposerSendResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendFailedButQueuedCopyWith<SendFailedButQueued> get copyWith =>
      _$SendFailedButQueuedCopyWithImpl<SendFailedButQueued>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendFailedButQueued &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other.error, error) &&
            (identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace) &&
            (identical(other.willRetry, willRetry) || other.willRetry == willRetry));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    message,
    const DeepCollectionEquality().hash(error),
    stackTrace,
    willRetry,
  );

  @override
  String toString() {
    return 'MessageComposerSendResult.failedButQueued(message: $message, error: $error, stackTrace: $stackTrace, willRetry: $willRetry)';
  }
}

/// @nodoc
abstract mixin class $SendFailedButQueuedCopyWith<$Res> implements $MessageComposerSendResultCopyWith<$Res> {
  factory $SendFailedButQueuedCopyWith(
    SendFailedButQueued value,
    $Res Function(SendFailedButQueued) _then,
  ) = _$SendFailedButQueuedCopyWithImpl;
  @useResult
  $Res call({
    Message message,
    Object error,
    StackTrace stackTrace,
    bool willRetry,
  });
}

/// @nodoc
class _$SendFailedButQueuedCopyWithImpl<$Res> implements $SendFailedButQueuedCopyWith<$Res> {
  _$SendFailedButQueuedCopyWithImpl(this._self, this._then);

  final SendFailedButQueued _self;
  final $Res Function(SendFailedButQueued) _then;

  /// Create a copy of MessageComposerSendResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
    Object? error = null,
    Object? stackTrace = null,
    Object? willRetry = null,
  }) {
    return _then(
      SendFailedButQueued(
        null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message,
        null == error ? _self.error : error,
        null == stackTrace
            ? _self.stackTrace
            : stackTrace // ignore: cast_nullable_to_non_nullable
                  as StackTrace,
        willRetry: null == willRetry
            ? _self.willRetry
            : willRetry // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

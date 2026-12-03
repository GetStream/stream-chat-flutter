// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stream_message_composer_interceptor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageComposerSendDetails {
  Channel get channel;
  Message get message;
  MessageComposerSendKind get kind;
  DateTime? get scheduledAt;

  /// Create a copy of MessageComposerSendDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageComposerSendDetailsCopyWith<MessageComposerSendDetails> get copyWith =>
      _$MessageComposerSendDetailsCopyWithImpl<MessageComposerSendDetails>(
        this as MessageComposerSendDetails,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageComposerSendDetails &&
            (identical(other.channel, channel) || other.channel == channel) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt));
  }

  @override
  int get hashCode => Object.hash(runtimeType, channel, message, kind, scheduledAt);

  @override
  String toString() {
    return 'MessageComposerSendDetails(channel: $channel, message: $message, kind: $kind, scheduledAt: $scheduledAt)';
  }
}

/// @nodoc
abstract mixin class $MessageComposerSendDetailsCopyWith<$Res> {
  factory $MessageComposerSendDetailsCopyWith(
    MessageComposerSendDetails value,
    $Res Function(MessageComposerSendDetails) _then,
  ) = _$MessageComposerSendDetailsCopyWithImpl;
  @useResult
  $Res call({
    Channel channel,
    Message message,
    MessageComposerSendKind kind,
    DateTime? scheduledAt,
  });
}

/// @nodoc
class _$MessageComposerSendDetailsCopyWithImpl<$Res> implements $MessageComposerSendDetailsCopyWith<$Res> {
  _$MessageComposerSendDetailsCopyWithImpl(this._self, this._then);

  final MessageComposerSendDetails _self;
  final $Res Function(MessageComposerSendDetails) _then;

  /// Create a copy of MessageComposerSendDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? channel = null,
    Object? message = null,
    Object? kind = null,
    Object? scheduledAt = freezed,
  }) {
    return _then(
      MessageComposerSendDetails(
        channel: null == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as Channel,
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as MessageComposerSendKind,
        scheduledAt: freezed == scheduledAt
            ? _self.scheduledAt
            : scheduledAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
mixin _$MessageComposerSendResultDetails {
  Channel get channel;
  MessageComposerSendKind get kind;
  MessageComposerSendResult get result;

  /// Create a copy of MessageComposerSendResultDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageComposerSendResultDetailsCopyWith<MessageComposerSendResultDetails> get copyWith =>
      _$MessageComposerSendResultDetailsCopyWithImpl<MessageComposerSendResultDetails>(
        this as MessageComposerSendResultDetails,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageComposerSendResultDetails &&
            (identical(other.channel, channel) || other.channel == channel) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.result, result) || other.result == result));
  }

  @override
  int get hashCode => Object.hash(runtimeType, channel, kind, result);

  @override
  String toString() {
    return 'MessageComposerSendResultDetails(channel: $channel, kind: $kind, result: $result)';
  }
}

/// @nodoc
abstract mixin class $MessageComposerSendResultDetailsCopyWith<$Res> {
  factory $MessageComposerSendResultDetailsCopyWith(
    MessageComposerSendResultDetails value,
    $Res Function(MessageComposerSendResultDetails) _then,
  ) = _$MessageComposerSendResultDetailsCopyWithImpl;
  @useResult
  $Res call({
    Channel channel,
    MessageComposerSendKind kind,
    MessageComposerSendResult result,
  });
}

/// @nodoc
class _$MessageComposerSendResultDetailsCopyWithImpl<$Res> implements $MessageComposerSendResultDetailsCopyWith<$Res> {
  _$MessageComposerSendResultDetailsCopyWithImpl(this._self, this._then);

  final MessageComposerSendResultDetails _self;
  final $Res Function(MessageComposerSendResultDetails) _then;

  /// Create a copy of MessageComposerSendResultDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? channel = null,
    Object? kind = null,
    Object? result = null,
  }) {
    return _then(
      MessageComposerSendResultDetails(
        channel: null == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as Channel,
        kind: null == kind
            ? _self.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as MessageComposerSendKind,
        result: null == result
            ? _self.result
            : result // ignore: cast_nullable_to_non_nullable
                  as MessageComposerSendResult,
      ),
    );
  }
}

/// @nodoc
mixin _$MessageComposerDraftDetails {
  Channel get channel;
  Message get message;

  /// Create a copy of MessageComposerDraftDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageComposerDraftDetailsCopyWith<MessageComposerDraftDetails> get copyWith =>
      _$MessageComposerDraftDetailsCopyWithImpl<MessageComposerDraftDetails>(
        this as MessageComposerDraftDetails,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageComposerDraftDetails &&
            (identical(other.channel, channel) || other.channel == channel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, channel, message);

  @override
  String toString() {
    return 'MessageComposerDraftDetails(channel: $channel, message: $message)';
  }
}

/// @nodoc
abstract mixin class $MessageComposerDraftDetailsCopyWith<$Res> {
  factory $MessageComposerDraftDetailsCopyWith(
    MessageComposerDraftDetails value,
    $Res Function(MessageComposerDraftDetails) _then,
  ) = _$MessageComposerDraftDetailsCopyWithImpl;
  @useResult
  $Res call({Channel channel, Message message});
}

/// @nodoc
class _$MessageComposerDraftDetailsCopyWithImpl<$Res> implements $MessageComposerDraftDetailsCopyWith<$Res> {
  _$MessageComposerDraftDetailsCopyWithImpl(this._self, this._then);

  final MessageComposerDraftDetails _self;
  final $Res Function(MessageComposerDraftDetails) _then;

  /// Create a copy of MessageComposerDraftDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? channel = null, Object? message = null}) {
    return _then(
      MessageComposerDraftDetails(
        channel: null == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as Channel,
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message,
      ),
    );
  }
}

/// @nodoc
mixin _$MessageComposerEditDetails {
  Channel get channel;
  Message get message;

  /// Create a copy of MessageComposerEditDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageComposerEditDetailsCopyWith<MessageComposerEditDetails> get copyWith =>
      _$MessageComposerEditDetailsCopyWithImpl<MessageComposerEditDetails>(
        this as MessageComposerEditDetails,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageComposerEditDetails &&
            (identical(other.channel, channel) || other.channel == channel) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, channel, message);

  @override
  String toString() {
    return 'MessageComposerEditDetails(channel: $channel, message: $message)';
  }
}

/// @nodoc
abstract mixin class $MessageComposerEditDetailsCopyWith<$Res> {
  factory $MessageComposerEditDetailsCopyWith(
    MessageComposerEditDetails value,
    $Res Function(MessageComposerEditDetails) _then,
  ) = _$MessageComposerEditDetailsCopyWithImpl;
  @useResult
  $Res call({Channel channel, Message message});
}

/// @nodoc
class _$MessageComposerEditDetailsCopyWithImpl<$Res> implements $MessageComposerEditDetailsCopyWith<$Res> {
  _$MessageComposerEditDetailsCopyWithImpl(this._self, this._then);

  final MessageComposerEditDetails _self;
  final $Res Function(MessageComposerEditDetails) _then;

  /// Create a copy of MessageComposerEditDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? channel = null, Object? message = null}) {
    return _then(
      MessageComposerEditDetails(
        channel: null == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as Channel,
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message,
      ),
    );
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_reminder.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageReminder {
  /// Create a copy of MessageReminder
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageReminderCopyWith<MessageReminder> get copyWith => _$MessageReminderCopyWithImpl<MessageReminder>(
    this as MessageReminder,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as MessageReminder;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageReminder &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.remindAt, _this.remindAt) || other.remindAt == _this.remindAt) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
  }

  @override
  int get hashCode {
    final _this = this as MessageReminder;
    return Object.hash(
      runtimeType,
      _this.channelCid,
      _this.channel,
      _this.messageId,
      _this.message,
      _this.userId,
      _this.user,
      _this.remindAt,
      _this.createdAt,
      _this.updatedAt,
    );
  }

  @override
  String toString() {
    final _this = this as MessageReminder;
    return 'MessageReminder(channelCid: ${_this.channelCid}, channel: ${_this.channel}, messageId: ${_this.messageId}, message: ${_this.message}, userId: ${_this.userId}, user: ${_this.user}, remindAt: ${_this.remindAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
  }
}

/// @nodoc
abstract mixin class $MessageReminderCopyWith<$Res> {
  factory $MessageReminderCopyWith(
    MessageReminder value,
    $Res Function(MessageReminder) _then,
  ) = _$MessageReminderCopyWithImpl;
  @useResult
  $Res call({
    String channelCid,
    ChannelModel? channel,
    String messageId,
    Message? message,
    String userId,
    User? user,
    DateTime? remindAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  });

  $ChannelModelCopyWith<$Res>? get channel;
}

/// @nodoc
class _$MessageReminderCopyWithImpl<$Res> implements $MessageReminderCopyWith<$Res> {
  _$MessageReminderCopyWithImpl(this._self, this._then);

  final MessageReminder _self;
  final $Res Function(MessageReminder) _then;

  /// Create a copy of MessageReminder
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? channelCid = null,
    Object? channel = freezed,
    Object? messageId = null,
    Object? message = freezed,
    Object? userId = null,
    Object? user = freezed,
    Object? remindAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      MessageReminder(
        channelCid: null == channelCid
            ? _self.channelCid
            : channelCid // ignore: cast_nullable_to_non_nullable
                  as String,
        channel: freezed == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel?,
        messageId: null == messageId
            ? _self.messageId
            : messageId // ignore: cast_nullable_to_non_nullable
                  as String,
        message: freezed == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message?,
        userId: null == userId
            ? _self.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        user: freezed == user
            ? _self.user
            : user // ignore: cast_nullable_to_non_nullable
                  as User?,
        remindAt: freezed == remindAt
            ? _self.remindAt
            : remindAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _self.updatedAt!
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }

  /// Create a copy of MessageReminder
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res>? get channel {
    if (_self.channel == null) {
      return null;
    }

    return $ChannelModelCopyWith<$Res>(_self.channel!, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'events.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AIIndicatorClearEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as AIIndicatorClearEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AIIndicatorClearEvent &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as AIIndicatorClearEvent;
    return Object.hash(
      runtimeType,
      _this.channelId,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as AIIndicatorClearEvent;
    return 'AIIndicatorClearEvent(channelId: ${_this.channelId}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$AIIndicatorStopEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as AIIndicatorStopEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AIIndicatorStopEvent &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as AIIndicatorStopEvent;
    return Object.hash(
      runtimeType,
      _this.channelId,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as AIIndicatorStopEvent;
    return 'AIIndicatorStopEvent(channelId: ${_this.channelId}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$AIIndicatorUpdateEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as AIIndicatorUpdateEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AIIndicatorUpdateEvent &&
            (identical(other.aiMessage, _this.aiMessage) || other.aiMessage == _this.aiMessage) &&
            (identical(other.aiState, _this.aiState) || other.aiState == _this.aiState) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as AIIndicatorUpdateEvent;
    return Object.hash(
      runtimeType,
      _this.aiMessage,
      _this.aiState,
      _this.channelId,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.messageId,
      _this.receivedAt,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as AIIndicatorUpdateEvent;
    return 'AIIndicatorUpdateEvent(aiMessage: ${_this.aiMessage}, aiState: ${_this.aiState}, channelId: ${_this.channelId}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, messageId: ${_this.messageId}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$AppUpdatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as AppUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppUpdatedEvent &&
            (identical(other.app, _this.app) || other.app == _this.app) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as AppUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.app,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as AppUpdatedEvent;
    return 'AppUpdatedEvent(app: ${_this.app}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$ChannelCreatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelCreatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelCreatedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ChannelCreatedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelCreatedEvent;
    return 'ChannelCreatedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ChannelDeletedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelDeletedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelDeletedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ChannelDeletedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelDeletedEvent;
    return 'ChannelDeletedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ChannelForkedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelForkedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelForkedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.fork, _this.fork) || other.fork == _this.fork) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ChannelForkedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.fork,
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelForkedEvent;
    return 'ChannelForkedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, fork: ${_this.fork}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ChannelFrozenEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelFrozenEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelFrozenEvent &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as ChannelFrozenEvent;
    return Object.hash(
      runtimeType,
      _this.channelId,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelFrozenEvent;
    return 'ChannelFrozenEvent(channelId: ${_this.channelId}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$ChannelHiddenEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelHiddenEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelHiddenEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.clearHistory, _this.clearHistory) || other.clearHistory == _this.clearHistory) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ChannelHiddenEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.clearHistory,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelHiddenEvent;
    return 'ChannelHiddenEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, clearHistory: ${_this.clearHistory}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ChannelKickedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelKickedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelKickedEvent &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as ChannelKickedEvent;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.team,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelKickedEvent;
    return 'ChannelKickedEvent(channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$ChannelRewoundEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelRewoundEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelRewoundEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.rewind, _this.rewind) || other.rewind == _this.rewind) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ChannelRewoundEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.rewind,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelRewoundEvent;
    return 'ChannelRewoundEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, rewind: ${_this.rewind}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ChannelTruncatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelTruncatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelTruncatedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ChannelTruncatedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.message,
      _this.messageId,
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelTruncatedEvent;
    return 'ChannelTruncatedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, message: ${_this.message}, messageId: ${_this.messageId}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ChannelUnFrozenEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelUnFrozenEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelUnFrozenEvent &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as ChannelUnFrozenEvent;
    return Object.hash(
      runtimeType,
      _this.channelId,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelUnFrozenEvent;
    return 'ChannelUnFrozenEvent(channelId: ${_this.channelId}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$ChannelUpdatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelUpdatedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ChannelUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.message,
      _this.messageId,
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelUpdatedEvent;
    return 'ChannelUpdatedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, message: ${_this.message}, messageId: ${_this.messageId}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ChannelVisibleEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelVisibleEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelVisibleEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ChannelVisibleEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelVisibleEvent;
    return 'ChannelVisibleEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$CustomEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as CustomEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CustomEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as CustomEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as CustomEvent;
    return 'CustomEvent(createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$DraftDeletedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as DraftDeletedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DraftDeletedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.draft, _this.draft) || other.draft == _this.draft) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as DraftDeletedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.draft,
      _this.parentId,
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as DraftDeletedEvent;
    return 'DraftDeletedEvent(cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, draft: ${_this.draft}, parentId: ${_this.parentId}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$DraftUpdatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as DraftUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DraftUpdatedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.draft, _this.draft) || other.draft == _this.draft) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as DraftUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.draft,
      _this.parentId,
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as DraftUpdatedEvent;
    return 'DraftUpdatedEvent(cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, draft: ${_this.draft}, parentId: ${_this.parentId}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$MaxStreakChangedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as MaxStreakChangedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MaxStreakChangedEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as MaxStreakChangedEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as MaxStreakChangedEvent;
    return 'MaxStreakChangedEvent(createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$MemberAddedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as MemberAddedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MemberAddedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.member, _this.member) || other.member == _this.member) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as MemberAddedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.member,
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as MemberAddedEvent;
    return 'MemberAddedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, member: ${_this.member}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$MemberRemovedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as MemberRemovedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MemberRemovedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.member, _this.member) || other.member == _this.member) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as MemberRemovedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.member,
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as MemberRemovedEvent;
    return 'MemberRemovedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, member: ${_this.member}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$MemberUpdatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as MemberUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MemberUpdatedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.member, _this.member) || other.member == _this.member) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as MemberUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.member,
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as MemberUpdatedEvent;
    return 'MemberUpdatedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, member: ${_this.member}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$MessageDeletedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as MessageDeletedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageDeletedEvent &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.deletedForMe, _this.deletedForMe) || other.deletedForMe == _this.deletedForMe) &&
            (identical(other.hardDelete, _this.hardDelete) || other.hardDelete == _this.hardDelete) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as MessageDeletedEvent;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.deletedForMe,
      _this.hardDelete,
      _this.message,
      _this.messageId,
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as MessageDeletedEvent;
    return 'MessageDeletedEvent(channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, deletedForMe: ${_this.deletedForMe}, hardDelete: ${_this.hardDelete}, message: ${_this.message}, messageId: ${_this.messageId}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$MessageDeliveredEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as MessageDeliveredEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageDeliveredEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.lastDeliveredAt, _this.lastDeliveredAt) ||
                other.lastDeliveredAt == _this.lastDeliveredAt) &&
            (identical(
                  other.lastDeliveredMessageId,
                  _this.lastDeliveredMessageId,
                ) ||
                other.lastDeliveredMessageId == _this.lastDeliveredMessageId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as MessageDeliveredEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.lastDeliveredAt,
      _this.lastDeliveredMessageId,
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as MessageDeliveredEvent;
    return 'MessageDeliveredEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, lastDeliveredAt: ${_this.lastDeliveredAt}, lastDeliveredMessageId: ${_this.lastDeliveredMessageId}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$MessageMarkAddedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as MessageMarkAddedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageMarkAddedEvent &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.mark, _this.mark) || other.mark == _this.mark) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as MessageMarkAddedEvent;
    return Object.hash(
      runtimeType,
      _this.channelId,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.mark,
      _this.messageId,
      _this.parentId,
      _this.receivedAt,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as MessageMarkAddedEvent;
    return 'MessageMarkAddedEvent(channelId: ${_this.channelId}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, mark: ${_this.mark}, messageId: ${_this.messageId}, parentId: ${_this.parentId}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$MessageNewEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as MessageNewEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageNewEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            const DeepCollectionEquality().equals(
              other.groupedUnreadChannels,
              _this.groupedUnreadChannels,
            ) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.parentAuthor, _this.parentAuthor) || other.parentAuthor == _this.parentAuthor) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            const DeepCollectionEquality().equals(
              other.threadParticipants,
              _this.threadParticipants,
            ) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels) &&
            (identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.watcherCount, _this.watcherCount) || other.watcherCount == _this.watcherCount));
  }

  @override
  int get hashCode {
    final _this = this as MessageNewEvent;
    return Object.hashAll([
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      const DeepCollectionEquality().hash(_this.groupedUnreadChannels),
      _this.message,
      _this.messageId,
      _this.parentAuthor,
      _this.receivedAt,
      _this.team,
      const DeepCollectionEquality().hash(_this.threadParticipants),
      _this.totalUnreadCount,
      _this.type,
      _this.unreadChannels,
      _this.unreadCount,
      _this.user,
      _this.watcherCount,
    ]);
  }

  @override
  String toString() {
    final _this = this as MessageNewEvent;
    return 'MessageNewEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, groupedUnreadChannels: ${_this.groupedUnreadChannels}, message: ${_this.message}, messageId: ${_this.messageId}, parentAuthor: ${_this.parentAuthor}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, threadParticipants: ${_this.threadParticipants}, totalUnreadCount: ${_this.totalUnreadCount}, type: ${_this.type}, unreadChannels: ${_this.unreadChannels}, unreadCount: ${_this.unreadCount}, user: ${_this.user}, watcherCount: ${_this.watcherCount})';
  }
}

/// @nodoc
mixin _$MessageReadEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as MessageReadEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageReadEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.lastReadMessageId, _this.lastReadMessageId) ||
                other.lastReadMessageId == _this.lastReadMessageId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.thread, _this.thread) || other.thread == _this.thread) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as MessageReadEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.lastReadMessageId,
      _this.receivedAt,
      _this.team,
      _this.thread,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as MessageReadEvent;
    return 'MessageReadEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, lastReadMessageId: ${_this.lastReadMessageId}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, thread: ${_this.thread}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$MessageUndeletedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as MessageUndeletedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageUndeletedEvent &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as MessageUndeletedEvent;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.message,
      _this.messageId,
      _this.receivedAt,
      _this.team,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as MessageUndeletedEvent;
    return 'MessageUndeletedEvent(channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, message: ${_this.message}, messageId: ${_this.messageId}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$MessageUpdatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as MessageUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageUpdatedEvent &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.messageUpdate, _this.messageUpdate) || other.messageUpdate == _this.messageUpdate) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as MessageUpdatedEvent;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.message,
      _this.messageId,
      _this.messageUpdate,
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as MessageUpdatedEvent;
    return 'MessageUpdatedEvent(channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, message: ${_this.message}, messageId: ${_this.messageId}, messageUpdate: ${_this.messageUpdate}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ModerationCustomActionEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ModerationCustomActionEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ModerationCustomActionEvent &&
            (identical(other.actionId, _this.actionId) || other.actionId == _this.actionId) &&
            const DeepCollectionEquality().equals(
              other.actionOptions,
              _this.actionOptions,
            ) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.reviewQueueItem, _this.reviewQueueItem) ||
                other.reviewQueueItem == _this.reviewQueueItem) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as ModerationCustomActionEvent;
    return Object.hash(
      runtimeType,
      _this.actionId,
      const DeepCollectionEquality().hash(_this.actionOptions),
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.message,
      _this.receivedAt,
      _this.reviewQueueItem,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as ModerationCustomActionEvent;
    return 'ModerationCustomActionEvent(actionId: ${_this.actionId}, actionOptions: ${_this.actionOptions}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, message: ${_this.message}, receivedAt: ${_this.receivedAt}, reviewQueueItem: ${_this.reviewQueueItem}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$ModerationFlaggedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ModerationFlaggedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ModerationFlaggedEvent &&
            (identical(other.contentType, _this.contentType) || other.contentType == _this.contentType) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.objectId, _this.objectId) || other.objectId == _this.objectId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as ModerationFlaggedEvent;
    return Object.hash(
      runtimeType,
      _this.contentType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.objectId,
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as ModerationFlaggedEvent;
    return 'ModerationFlaggedEvent(contentType: ${_this.contentType}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, objectId: ${_this.objectId}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$ModerationMarkReviewedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ModerationMarkReviewedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ModerationMarkReviewedEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.item, _this.item) || other.item == _this.item) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as ModerationMarkReviewedEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.item,
      _this.message,
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as ModerationMarkReviewedEvent;
    return 'ModerationMarkReviewedEvent(createdAt: ${_this.createdAt}, custom: ${_this.custom}, item: ${_this.item}, message: ${_this.message}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$NotificationAddedToChannelEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as NotificationAddedToChannelEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationAddedToChannelEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            const DeepCollectionEquality().equals(
              other.groupedUnreadChannels,
              _this.groupedUnreadChannels,
            ) &&
            (identical(other.member, _this.member) || other.member == _this.member) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels) &&
            (identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount));
  }

  @override
  int get hashCode {
    final _this = this as NotificationAddedToChannelEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      const DeepCollectionEquality().hash(_this.groupedUnreadChannels),
      _this.member,
      _this.receivedAt,
      _this.team,
      _this.totalUnreadCount,
      _this.type,
      _this.unreadChannels,
      _this.unreadCount,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationAddedToChannelEvent;
    return 'NotificationAddedToChannelEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, groupedUnreadChannels: ${_this.groupedUnreadChannels}, member: ${_this.member}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, totalUnreadCount: ${_this.totalUnreadCount}, type: ${_this.type}, unreadChannels: ${_this.unreadChannels}, unreadCount: ${_this.unreadCount})';
  }
}

/// @nodoc
mixin _$NotificationChannelDeletedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as NotificationChannelDeletedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationChannelDeletedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            const DeepCollectionEquality().equals(
              other.groupedUnreadChannels,
              _this.groupedUnreadChannels,
            ) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels) &&
            (identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount));
  }

  @override
  int get hashCode {
    final _this = this as NotificationChannelDeletedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      const DeepCollectionEquality().hash(_this.groupedUnreadChannels),
      _this.receivedAt,
      _this.team,
      _this.totalUnreadCount,
      _this.type,
      _this.unreadChannels,
      _this.unreadCount,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationChannelDeletedEvent;
    return 'NotificationChannelDeletedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, groupedUnreadChannels: ${_this.groupedUnreadChannels}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, totalUnreadCount: ${_this.totalUnreadCount}, type: ${_this.type}, unreadChannels: ${_this.unreadChannels}, unreadCount: ${_this.unreadCount})';
  }
}

/// @nodoc
mixin _$NotificationChannelMutesUpdatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as NotificationChannelMutesUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationChannelMutesUpdatedEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.me, _this.me) || other.me == _this.me) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as NotificationChannelMutesUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.me,
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationChannelMutesUpdatedEvent;
    return 'NotificationChannelMutesUpdatedEvent(createdAt: ${_this.createdAt}, custom: ${_this.custom}, me: ${_this.me}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$NotificationChannelPartialUpdatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as NotificationChannelPartialUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationChannelPartialUpdatedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as NotificationChannelPartialUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.team,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationChannelPartialUpdatedEvent;
    return 'NotificationChannelPartialUpdatedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$NotificationChannelRewoundEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as NotificationChannelRewoundEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationChannelRewoundEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            const DeepCollectionEquality().equals(
              other.groupedUnreadChannels,
              _this.groupedUnreadChannels,
            ) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.rewind, _this.rewind) || other.rewind == _this.rewind) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels) &&
            (identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount));
  }

  @override
  int get hashCode {
    final _this = this as NotificationChannelRewoundEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      const DeepCollectionEquality().hash(_this.groupedUnreadChannels),
      _this.receivedAt,
      _this.rewind,
      _this.team,
      _this.totalUnreadCount,
      _this.type,
      _this.unreadChannels,
      _this.unreadCount,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationChannelRewoundEvent;
    return 'NotificationChannelRewoundEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, groupedUnreadChannels: ${_this.groupedUnreadChannels}, receivedAt: ${_this.receivedAt}, rewind: ${_this.rewind}, team: ${_this.team}, totalUnreadCount: ${_this.totalUnreadCount}, type: ${_this.type}, unreadChannels: ${_this.unreadChannels}, unreadCount: ${_this.unreadCount})';
  }
}

/// @nodoc
mixin _$NotificationChannelTruncatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as NotificationChannelTruncatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationChannelTruncatedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            const DeepCollectionEquality().equals(
              other.groupedUnreadChannels,
              _this.groupedUnreadChannels,
            ) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels) &&
            (identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount));
  }

  @override
  int get hashCode {
    final _this = this as NotificationChannelTruncatedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      const DeepCollectionEquality().hash(_this.groupedUnreadChannels),
      _this.message,
      _this.messageId,
      _this.receivedAt,
      _this.team,
      _this.totalUnreadCount,
      _this.type,
      _this.unreadChannels,
      _this.unreadCount,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationChannelTruncatedEvent;
    return 'NotificationChannelTruncatedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, groupedUnreadChannels: ${_this.groupedUnreadChannels}, message: ${_this.message}, messageId: ${_this.messageId}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, totalUnreadCount: ${_this.totalUnreadCount}, type: ${_this.type}, unreadChannels: ${_this.unreadChannels}, unreadCount: ${_this.unreadCount})';
  }
}

/// @nodoc
mixin _$NotificationInviteAcceptedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as NotificationInviteAcceptedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationInviteAcceptedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.member, _this.member) || other.member == _this.member) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as NotificationInviteAcceptedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.member,
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationInviteAcceptedEvent;
    return 'NotificationInviteAcceptedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, member: ${_this.member}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$NotificationInviteRejectedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as NotificationInviteRejectedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationInviteRejectedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.member, _this.member) || other.member == _this.member) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as NotificationInviteRejectedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.member,
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationInviteRejectedEvent;
    return 'NotificationInviteRejectedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, member: ${_this.member}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$NotificationInvitedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as NotificationInvitedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationInvitedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.member, _this.member) || other.member == _this.member) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as NotificationInvitedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.member,
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationInvitedEvent;
    return 'NotificationInvitedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, member: ${_this.member}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$NotificationMarkReadEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as NotificationMarkReadEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationMarkReadEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            const DeepCollectionEquality().equals(
              other.groupedUnreadChannels,
              _this.groupedUnreadChannels,
            ) &&
            (identical(other.lastReadMessageId, _this.lastReadMessageId) ||
                other.lastReadMessageId == _this.lastReadMessageId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.thread, _this.thread) || other.thread == _this.thread) &&
            (identical(other.threadId, _this.threadId) || other.threadId == _this.threadId) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels) &&
            (identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount) &&
            (identical(
                  other.unreadThreadMessages,
                  _this.unreadThreadMessages,
                ) ||
                other.unreadThreadMessages == _this.unreadThreadMessages) &&
            (identical(other.unreadThreads, _this.unreadThreads) || other.unreadThreads == _this.unreadThreads) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as NotificationMarkReadEvent;
    return Object.hashAll([
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      const DeepCollectionEquality().hash(_this.groupedUnreadChannels),
      _this.lastReadMessageId,
      _this.receivedAt,
      _this.team,
      _this.thread,
      _this.threadId,
      _this.totalUnreadCount,
      _this.type,
      _this.unreadChannels,
      _this.unreadCount,
      _this.unreadThreadMessages,
      _this.unreadThreads,
      _this.user,
    ]);
  }

  @override
  String toString() {
    final _this = this as NotificationMarkReadEvent;
    return 'NotificationMarkReadEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, groupedUnreadChannels: ${_this.groupedUnreadChannels}, lastReadMessageId: ${_this.lastReadMessageId}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, thread: ${_this.thread}, threadId: ${_this.threadId}, totalUnreadCount: ${_this.totalUnreadCount}, type: ${_this.type}, unreadChannels: ${_this.unreadChannels}, unreadCount: ${_this.unreadCount}, unreadThreadMessages: ${_this.unreadThreadMessages}, unreadThreads: ${_this.unreadThreads}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$NotificationMarkUnreadEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as NotificationMarkUnreadEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationMarkUnreadEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(
                  other.firstUnreadMessageId,
                  _this.firstUnreadMessageId,
                ) ||
                other.firstUnreadMessageId == _this.firstUnreadMessageId) &&
            const DeepCollectionEquality().equals(
              other.groupedUnreadChannels,
              _this.groupedUnreadChannels,
            ) &&
            (identical(other.lastReadAt, _this.lastReadAt) || other.lastReadAt == _this.lastReadAt) &&
            (identical(other.lastReadMessageId, _this.lastReadMessageId) ||
                other.lastReadMessageId == _this.lastReadMessageId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.softUnread, _this.softUnread) || other.softUnread == _this.softUnread) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.threadId, _this.threadId) || other.threadId == _this.threadId) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels) &&
            (identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount) &&
            (identical(other.unreadMessages, _this.unreadMessages) || other.unreadMessages == _this.unreadMessages) &&
            (identical(
                  other.unreadThreadMessages,
                  _this.unreadThreadMessages,
                ) ||
                other.unreadThreadMessages == _this.unreadThreadMessages) &&
            (identical(other.unreadThreads, _this.unreadThreads) || other.unreadThreads == _this.unreadThreads) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as NotificationMarkUnreadEvent;
    return Object.hashAll([
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.firstUnreadMessageId,
      const DeepCollectionEquality().hash(_this.groupedUnreadChannels),
      _this.lastReadAt,
      _this.lastReadMessageId,
      _this.receivedAt,
      _this.softUnread,
      _this.team,
      _this.threadId,
      _this.totalUnreadCount,
      _this.type,
      _this.unreadChannels,
      _this.unreadCount,
      _this.unreadMessages,
      _this.unreadThreadMessages,
      _this.unreadThreads,
      _this.user,
    ]);
  }

  @override
  String toString() {
    final _this = this as NotificationMarkUnreadEvent;
    return 'NotificationMarkUnreadEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, firstUnreadMessageId: ${_this.firstUnreadMessageId}, groupedUnreadChannels: ${_this.groupedUnreadChannels}, lastReadAt: ${_this.lastReadAt}, lastReadMessageId: ${_this.lastReadMessageId}, receivedAt: ${_this.receivedAt}, softUnread: ${_this.softUnread}, team: ${_this.team}, threadId: ${_this.threadId}, totalUnreadCount: ${_this.totalUnreadCount}, type: ${_this.type}, unreadChannels: ${_this.unreadChannels}, unreadCount: ${_this.unreadCount}, unreadMessages: ${_this.unreadMessages}, unreadThreadMessages: ${_this.unreadThreadMessages}, unreadThreads: ${_this.unreadThreads}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$NotificationMutesUpdatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as NotificationMutesUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationMutesUpdatedEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.me, _this.me) || other.me == _this.me) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as NotificationMutesUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.me,
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationMutesUpdatedEvent;
    return 'NotificationMutesUpdatedEvent(createdAt: ${_this.createdAt}, custom: ${_this.custom}, me: ${_this.me}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$NotificationNewMessageEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as NotificationNewMessageEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationNewMessageEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            const DeepCollectionEquality().equals(
              other.groupedUnreadChannels,
              _this.groupedUnreadChannels,
            ) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.parentAuthor, _this.parentAuthor) || other.parentAuthor == _this.parentAuthor) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            const DeepCollectionEquality().equals(
              other.threadParticipants,
              _this.threadParticipants,
            ) &&
            (identical(other.totalUnreadCount, _this.totalUnreadCount) ||
                other.totalUnreadCount == _this.totalUnreadCount) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.unreadChannels, _this.unreadChannels) || other.unreadChannels == _this.unreadChannels) &&
            (identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount) &&
            (identical(other.watcherCount, _this.watcherCount) || other.watcherCount == _this.watcherCount));
  }

  @override
  int get hashCode {
    final _this = this as NotificationNewMessageEvent;
    return Object.hashAll([
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      const DeepCollectionEquality().hash(_this.groupedUnreadChannels),
      _this.message,
      _this.messageId,
      _this.parentAuthor,
      _this.receivedAt,
      _this.team,
      const DeepCollectionEquality().hash(_this.threadParticipants),
      _this.totalUnreadCount,
      _this.type,
      _this.unreadChannels,
      _this.unreadCount,
      _this.watcherCount,
    ]);
  }

  @override
  String toString() {
    final _this = this as NotificationNewMessageEvent;
    return 'NotificationNewMessageEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, groupedUnreadChannels: ${_this.groupedUnreadChannels}, message: ${_this.message}, messageId: ${_this.messageId}, parentAuthor: ${_this.parentAuthor}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, threadParticipants: ${_this.threadParticipants}, totalUnreadCount: ${_this.totalUnreadCount}, type: ${_this.type}, unreadChannels: ${_this.unreadChannels}, unreadCount: ${_this.unreadCount}, watcherCount: ${_this.watcherCount})';
  }
}

/// @nodoc
mixin _$NotificationRemovedFromChannelEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as NotificationRemovedFromChannelEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationRemovedFromChannelEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.member, _this.member) || other.member == _this.member) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as NotificationRemovedFromChannelEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.member,
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as NotificationRemovedFromChannelEvent;
    return 'NotificationRemovedFromChannelEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, member: ${_this.member}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$NotificationThreadMessageNewEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as NotificationThreadMessageNewEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NotificationThreadMessageNewEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.parentAuthor, _this.parentAuthor) || other.parentAuthor == _this.parentAuthor) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.threadId, _this.threadId) || other.threadId == _this.threadId) &&
            const DeepCollectionEquality().equals(
              other.threadParticipants,
              _this.threadParticipants,
            ) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(
                  other.unreadThreadMessages,
                  _this.unreadThreadMessages,
                ) ||
                other.unreadThreadMessages == _this.unreadThreadMessages) &&
            (identical(other.unreadThreads, _this.unreadThreads) || other.unreadThreads == _this.unreadThreads) &&
            (identical(other.watcherCount, _this.watcherCount) || other.watcherCount == _this.watcherCount));
  }

  @override
  int get hashCode {
    final _this = this as NotificationThreadMessageNewEvent;
    return Object.hashAll([
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.message,
      _this.messageId,
      _this.parentAuthor,
      _this.receivedAt,
      _this.team,
      _this.threadId,
      const DeepCollectionEquality().hash(_this.threadParticipants),
      _this.type,
      _this.unreadThreadMessages,
      _this.unreadThreads,
      _this.watcherCount,
    ]);
  }

  @override
  String toString() {
    final _this = this as NotificationThreadMessageNewEvent;
    return 'NotificationThreadMessageNewEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, message: ${_this.message}, messageId: ${_this.messageId}, parentAuthor: ${_this.parentAuthor}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, threadId: ${_this.threadId}, threadParticipants: ${_this.threadParticipants}, type: ${_this.type}, unreadThreadMessages: ${_this.unreadThreadMessages}, unreadThreads: ${_this.unreadThreads}, watcherCount: ${_this.watcherCount})';
  }
}

/// @nodoc
mixin _$PendingMessageEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as PendingMessageEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PendingMessageEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            const DeepCollectionEquality().equals(
              other.metadata,
              _this.metadata,
            ) &&
            (identical(other.method, _this.method) || other.method == _this.method) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as PendingMessageEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.message,
      const DeepCollectionEquality().hash(_this.metadata),
      _this.method,
      _this.receivedAt,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as PendingMessageEvent;
    return 'PendingMessageEvent(channel: ${_this.channel}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, message: ${_this.message}, metadata: ${_this.metadata}, method: ${_this.method}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$PollClosedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as PollClosedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollClosedEvent &&
            (identical(other.activityId, _this.activityId) || other.activityId == _this.activityId) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.poll, _this.poll) || other.poll == _this.poll) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as PollClosedEvent;
    return Object.hash(
      runtimeType,
      _this.activityId,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.messageId,
      _this.poll,
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as PollClosedEvent;
    return 'PollClosedEvent(activityId: ${_this.activityId}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, messageId: ${_this.messageId}, poll: ${_this.poll}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$PollDeletedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as PollDeletedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollDeletedEvent &&
            (identical(other.activityId, _this.activityId) || other.activityId == _this.activityId) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.poll, _this.poll) || other.poll == _this.poll) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as PollDeletedEvent;
    return Object.hash(
      runtimeType,
      _this.activityId,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.messageId,
      _this.poll,
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as PollDeletedEvent;
    return 'PollDeletedEvent(activityId: ${_this.activityId}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, messageId: ${_this.messageId}, poll: ${_this.poll}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$PollUpdatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as PollUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollUpdatedEvent &&
            (identical(other.activityId, _this.activityId) || other.activityId == _this.activityId) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.poll, _this.poll) || other.poll == _this.poll) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as PollUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.activityId,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.messageId,
      _this.poll,
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as PollUpdatedEvent;
    return 'PollUpdatedEvent(activityId: ${_this.activityId}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, messageId: ${_this.messageId}, poll: ${_this.poll}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$PollVoteCastedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as PollVoteCastedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollVoteCastedEvent &&
            (identical(other.activityId, _this.activityId) || other.activityId == _this.activityId) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.poll, _this.poll) || other.poll == _this.poll) &&
            (identical(other.pollVote, _this.pollVote) || other.pollVote == _this.pollVote) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as PollVoteCastedEvent;
    return Object.hash(
      runtimeType,
      _this.activityId,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.messageId,
      _this.poll,
      _this.pollVote,
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as PollVoteCastedEvent;
    return 'PollVoteCastedEvent(activityId: ${_this.activityId}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, messageId: ${_this.messageId}, poll: ${_this.poll}, pollVote: ${_this.pollVote}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$PollVoteChangedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as PollVoteChangedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollVoteChangedEvent &&
            (identical(other.activityId, _this.activityId) || other.activityId == _this.activityId) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.poll, _this.poll) || other.poll == _this.poll) &&
            (identical(other.pollVote, _this.pollVote) || other.pollVote == _this.pollVote) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as PollVoteChangedEvent;
    return Object.hash(
      runtimeType,
      _this.activityId,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.messageId,
      _this.poll,
      _this.pollVote,
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as PollVoteChangedEvent;
    return 'PollVoteChangedEvent(activityId: ${_this.activityId}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, messageId: ${_this.messageId}, poll: ${_this.poll}, pollVote: ${_this.pollVote}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$PollVoteRemovedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as PollVoteRemovedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollVoteRemovedEvent &&
            (identical(other.activityId, _this.activityId) || other.activityId == _this.activityId) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.poll, _this.poll) || other.poll == _this.poll) &&
            (identical(other.pollVote, _this.pollVote) || other.pollVote == _this.pollVote) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as PollVoteRemovedEvent;
    return Object.hash(
      runtimeType,
      _this.activityId,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.messageId,
      _this.poll,
      _this.pollVote,
      _this.receivedAt,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as PollVoteRemovedEvent;
    return 'PollVoteRemovedEvent(activityId: ${_this.activityId}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, messageId: ${_this.messageId}, poll: ${_this.poll}, pollVote: ${_this.pollVote}, receivedAt: ${_this.receivedAt}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$ReactionDeletedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ReactionDeletedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReactionDeletedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.reaction, _this.reaction) || other.reaction == _this.reaction) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            const DeepCollectionEquality().equals(
              other.threadParticipants,
              _this.threadParticipants,
            ) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ReactionDeletedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.message,
      _this.messageId,
      _this.reaction,
      _this.receivedAt,
      _this.team,
      const DeepCollectionEquality().hash(_this.threadParticipants),
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ReactionDeletedEvent;
    return 'ReactionDeletedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, message: ${_this.message}, messageId: ${_this.messageId}, reaction: ${_this.reaction}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, threadParticipants: ${_this.threadParticipants}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ReactionNewEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ReactionNewEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReactionNewEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.reaction, _this.reaction) || other.reaction == _this.reaction) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            const DeepCollectionEquality().equals(
              other.threadParticipants,
              _this.threadParticipants,
            ) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ReactionNewEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.message,
      _this.messageId,
      _this.reaction,
      _this.receivedAt,
      _this.team,
      const DeepCollectionEquality().hash(_this.threadParticipants),
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ReactionNewEvent;
    return 'ReactionNewEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, message: ${_this.message}, messageId: ${_this.messageId}, reaction: ${_this.reaction}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, threadParticipants: ${_this.threadParticipants}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ReactionUpdatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ReactionUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReactionUpdatedEvent &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.reaction, _this.reaction) || other.reaction == _this.reaction) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ReactionUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.channel,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.message,
      _this.messageId,
      _this.reaction,
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ReactionUpdatedEvent;
    return 'ReactionUpdatedEvent(channel: ${_this.channel}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, message: ${_this.message}, messageId: ${_this.messageId}, reaction: ${_this.reaction}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ReminderCreatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ReminderCreatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReminderCreatedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.reminder, _this.reminder) || other.reminder == _this.reminder) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as ReminderCreatedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.messageId,
      _this.parentId,
      _this.receivedAt,
      _this.reminder,
      _this.type,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as ReminderCreatedEvent;
    return 'ReminderCreatedEvent(cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, messageId: ${_this.messageId}, parentId: ${_this.parentId}, receivedAt: ${_this.receivedAt}, reminder: ${_this.reminder}, type: ${_this.type}, userId: ${_this.userId})';
  }
}

/// @nodoc
mixin _$ReminderDeletedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ReminderDeletedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReminderDeletedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.reminder, _this.reminder) || other.reminder == _this.reminder) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as ReminderDeletedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.messageId,
      _this.parentId,
      _this.receivedAt,
      _this.reminder,
      _this.type,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as ReminderDeletedEvent;
    return 'ReminderDeletedEvent(cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, messageId: ${_this.messageId}, parentId: ${_this.parentId}, receivedAt: ${_this.receivedAt}, reminder: ${_this.reminder}, type: ${_this.type}, userId: ${_this.userId})';
  }
}

/// @nodoc
mixin _$ReminderNotificationEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ReminderNotificationEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReminderNotificationEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.reminder, _this.reminder) || other.reminder == _this.reminder) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as ReminderNotificationEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.messageId,
      _this.parentId,
      _this.receivedAt,
      _this.reminder,
      _this.type,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as ReminderNotificationEvent;
    return 'ReminderNotificationEvent(cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, messageId: ${_this.messageId}, parentId: ${_this.parentId}, receivedAt: ${_this.receivedAt}, reminder: ${_this.reminder}, type: ${_this.type}, userId: ${_this.userId})';
  }
}

/// @nodoc
mixin _$ReminderUpdatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ReminderUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReminderUpdatedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.reminder, _this.reminder) || other.reminder == _this.reminder) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as ReminderUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.messageId,
      _this.parentId,
      _this.receivedAt,
      _this.reminder,
      _this.type,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as ReminderUpdatedEvent;
    return 'ReminderUpdatedEvent(cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, messageId: ${_this.messageId}, parentId: ${_this.parentId}, receivedAt: ${_this.receivedAt}, reminder: ${_this.reminder}, type: ${_this.type}, userId: ${_this.userId})';
  }
}

/// @nodoc
mixin _$ScheduledMessageCreatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ScheduledMessageCreatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledMessageCreatedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.scheduledMessage, _this.scheduledMessage) ||
                other.scheduledMessage == _this.scheduledMessage) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ScheduledMessageCreatedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.scheduledMessage,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ScheduledMessageCreatedEvent;
    return 'ScheduledMessageCreatedEvent(cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, scheduledMessage: ${_this.scheduledMessage}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ScheduledMessageDeletedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ScheduledMessageDeletedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledMessageDeletedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.scheduledMessage, _this.scheduledMessage) ||
                other.scheduledMessage == _this.scheduledMessage) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ScheduledMessageDeletedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.scheduledMessage,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ScheduledMessageDeletedEvent;
    return 'ScheduledMessageDeletedEvent(cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, scheduledMessage: ${_this.scheduledMessage}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ScheduledMessageFailedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ScheduledMessageFailedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledMessageFailedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.scheduledMessage, _this.scheduledMessage) ||
                other.scheduledMessage == _this.scheduledMessage) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ScheduledMessageFailedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.scheduledMessage,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ScheduledMessageFailedEvent;
    return 'ScheduledMessageFailedEvent(cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, scheduledMessage: ${_this.scheduledMessage}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ScheduledMessageSentEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ScheduledMessageSentEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledMessageSentEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.messageId, _this.messageId) || other.messageId == _this.messageId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.scheduledMessage, _this.scheduledMessage) ||
                other.scheduledMessage == _this.scheduledMessage) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ScheduledMessageSentEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.messageId,
      _this.receivedAt,
      _this.scheduledMessage,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ScheduledMessageSentEvent;
    return 'ScheduledMessageSentEvent(cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, messageId: ${_this.messageId}, receivedAt: ${_this.receivedAt}, scheduledMessage: ${_this.scheduledMessage}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ScheduledMessageUpdatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ScheduledMessageUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledMessageUpdatedEvent &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.scheduledMessage, _this.scheduledMessage) ||
                other.scheduledMessage == _this.scheduledMessage) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as ScheduledMessageUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.scheduledMessage,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as ScheduledMessageUpdatedEvent;
    return 'ScheduledMessageUpdatedEvent(cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, scheduledMessage: ${_this.scheduledMessage}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$ThreadUpdatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as ThreadUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ThreadUpdatedEvent &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.thread, _this.thread) || other.thread == _this.thread) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as ThreadUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.channelId,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.thread,
      _this.type,
    );
  }

  @override
  String toString() {
    final _this = this as ThreadUpdatedEvent;
    return 'ThreadUpdatedEvent(channelId: ${_this.channelId}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, thread: ${_this.thread}, type: ${_this.type})';
  }
}

/// @nodoc
mixin _$TypingStartEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as TypingStartEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TypingStartEvent &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.member, _this.member) || other.member == _this.member) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as TypingStartEvent;
    return Object.hash(
      runtimeType,
      _this.channelId,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.member,
      _this.parentId,
      _this.receivedAt,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as TypingStartEvent;
    return 'TypingStartEvent(channelId: ${_this.channelId}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, member: ${_this.member}, parentId: ${_this.parentId}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$TypingStopEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as TypingStopEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TypingStopEvent &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.member, _this.member) || other.member == _this.member) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as TypingStopEvent;
    return Object.hash(
      runtimeType,
      _this.channelId,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.member,
      _this.parentId,
      _this.receivedAt,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as TypingStopEvent;
    return 'TypingStopEvent(channelId: ${_this.channelId}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, member: ${_this.member}, parentId: ${_this.parentId}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$UserBannedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserBannedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserBannedEvent &&
            (identical(
                  other.banFromFutureChannels,
                  _this.banFromFutureChannels,
                ) ||
                other.banFromFutureChannels == _this.banFromFutureChannels) &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.expiration, _this.expiration) || other.expiration == _this.expiration) &&
            (identical(other.reason, _this.reason) || other.reason == _this.reason) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.reviewQueueItemId, _this.reviewQueueItemId) ||
                other.reviewQueueItemId == _this.reviewQueueItemId) &&
            (identical(other.shadow, _this.shadow) || other.shadow == _this.shadow) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.totalBans, _this.totalBans) || other.totalBans == _this.totalBans) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as UserBannedEvent;
    return Object.hashAll([
      runtimeType,
      _this.banFromFutureChannels,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      _this.createdBy,
      const DeepCollectionEquality().hash(_this.custom),
      _this.expiration,
      _this.reason,
      _this.receivedAt,
      _this.reviewQueueItemId,
      _this.shadow,
      _this.team,
      _this.totalBans,
      _this.type,
      _this.user,
    ]);
  }

  @override
  String toString() {
    final _this = this as UserBannedEvent;
    return 'UserBannedEvent(banFromFutureChannels: ${_this.banFromFutureChannels}, channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, createdBy: ${_this.createdBy}, custom: ${_this.custom}, expiration: ${_this.expiration}, reason: ${_this.reason}, receivedAt: ${_this.receivedAt}, reviewQueueItemId: ${_this.reviewQueueItemId}, shadow: ${_this.shadow}, team: ${_this.team}, totalBans: ${_this.totalBans}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$UserClaimedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserClaimedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserClaimedEvent &&
            (identical(other.claimedBy, _this.claimedBy) || other.claimedBy == _this.claimedBy) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as UserClaimedEvent;
    return Object.hash(
      runtimeType,
      _this.claimedBy,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as UserClaimedEvent;
    return 'UserClaimedEvent(claimedBy: ${_this.claimedBy}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$UserDeactivatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserDeactivatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserDeactivatedEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as UserDeactivatedEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      _this.createdBy,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as UserDeactivatedEvent;
    return 'UserDeactivatedEvent(createdAt: ${_this.createdAt}, createdBy: ${_this.createdBy}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$UserDeletedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserDeletedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserDeletedEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.deleteConversation, _this.deleteConversation) ||
                other.deleteConversation == _this.deleteConversation) &&
            (identical(
                  other.deleteConversationChannels,
                  _this.deleteConversationChannels,
                ) ||
                other.deleteConversationChannels == _this.deleteConversationChannels) &&
            (identical(other.deleteMessages, _this.deleteMessages) || other.deleteMessages == _this.deleteMessages) &&
            (identical(other.deleteUser, _this.deleteUser) || other.deleteUser == _this.deleteUser) &&
            (identical(other.hardDelete, _this.hardDelete) || other.hardDelete == _this.hardDelete) &&
            (identical(other.markMessagesDeleted, _this.markMessagesDeleted) ||
                other.markMessagesDeleted == _this.markMessagesDeleted) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as UserDeletedEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.deleteConversation,
      _this.deleteConversationChannels,
      _this.deleteMessages,
      _this.deleteUser,
      _this.hardDelete,
      _this.markMessagesDeleted,
      _this.receivedAt,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as UserDeletedEvent;
    return 'UserDeletedEvent(createdAt: ${_this.createdAt}, custom: ${_this.custom}, deleteConversation: ${_this.deleteConversation}, deleteConversationChannels: ${_this.deleteConversationChannels}, deleteMessages: ${_this.deleteMessages}, deleteUser: ${_this.deleteUser}, hardDelete: ${_this.hardDelete}, markMessagesDeleted: ${_this.markMessagesDeleted}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$UserGroupCreatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserGroupCreatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserGroupCreatedEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.userGroup, _this.userGroup) || other.userGroup == _this.userGroup));
  }

  @override
  int get hashCode {
    final _this = this as UserGroupCreatedEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
      _this.user,
      _this.userGroup,
    );
  }

  @override
  String toString() {
    final _this = this as UserGroupCreatedEvent;
    return 'UserGroupCreatedEvent(createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user}, userGroup: ${_this.userGroup})';
  }
}

/// @nodoc
mixin _$UserGroupDeletedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserGroupDeletedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserGroupDeletedEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.userGroup, _this.userGroup) || other.userGroup == _this.userGroup));
  }

  @override
  int get hashCode {
    final _this = this as UserGroupDeletedEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
      _this.user,
      _this.userGroup,
    );
  }

  @override
  String toString() {
    final _this = this as UserGroupDeletedEvent;
    return 'UserGroupDeletedEvent(createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user}, userGroup: ${_this.userGroup})';
  }
}

/// @nodoc
mixin _$UserGroupMemberAddedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserGroupMemberAddedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserGroupMemberAddedEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.userGroup, _this.userGroup) || other.userGroup == _this.userGroup));
  }

  @override
  int get hashCode {
    final _this = this as UserGroupMemberAddedEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      const DeepCollectionEquality().hash(_this.members),
      _this.receivedAt,
      _this.type,
      _this.user,
      _this.userGroup,
    );
  }

  @override
  String toString() {
    final _this = this as UserGroupMemberAddedEvent;
    return 'UserGroupMemberAddedEvent(createdAt: ${_this.createdAt}, custom: ${_this.custom}, members: ${_this.members}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user}, userGroup: ${_this.userGroup})';
  }
}

/// @nodoc
mixin _$UserGroupMemberRemovedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserGroupMemberRemovedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserGroupMemberRemovedEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.userGroup, _this.userGroup) || other.userGroup == _this.userGroup));
  }

  @override
  int get hashCode {
    final _this = this as UserGroupMemberRemovedEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      const DeepCollectionEquality().hash(_this.members),
      _this.receivedAt,
      _this.type,
      _this.user,
      _this.userGroup,
    );
  }

  @override
  String toString() {
    final _this = this as UserGroupMemberRemovedEvent;
    return 'UserGroupMemberRemovedEvent(createdAt: ${_this.createdAt}, custom: ${_this.custom}, members: ${_this.members}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user}, userGroup: ${_this.userGroup})';
  }
}

/// @nodoc
mixin _$UserGroupUpdatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserGroupUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserGroupUpdatedEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.userGroup, _this.userGroup) || other.userGroup == _this.userGroup));
  }

  @override
  int get hashCode {
    final _this = this as UserGroupUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
      _this.user,
      _this.userGroup,
    );
  }

  @override
  String toString() {
    final _this = this as UserGroupUpdatedEvent;
    return 'UserGroupUpdatedEvent(createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user}, userGroup: ${_this.userGroup})';
  }
}

/// @nodoc
mixin _$UserMessagesDeletedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserMessagesDeletedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserMessagesDeletedEvent &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.hardDelete, _this.hardDelete) || other.hardDelete == _this.hardDelete) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as UserMessagesDeletedEvent;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.hardDelete,
      _this.receivedAt,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as UserMessagesDeletedEvent;
    return 'UserMessagesDeletedEvent(channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, hardDelete: ${_this.hardDelete}, receivedAt: ${_this.receivedAt}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$UserMutedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserMutedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserMutedEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.targetUser, _this.targetUser) || other.targetUser == _this.targetUser) &&
            const DeepCollectionEquality().equals(
              other.targetUsers,
              _this.targetUsers,
            ) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as UserMutedEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.targetUser,
      const DeepCollectionEquality().hash(_this.targetUsers),
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as UserMutedEvent;
    return 'UserMutedEvent(createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, targetUser: ${_this.targetUser}, targetUsers: ${_this.targetUsers}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$UserPresenceChangedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserPresenceChangedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserPresenceChangedEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as UserPresenceChangedEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as UserPresenceChangedEvent;
    return 'UserPresenceChangedEvent(createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$UserReactivatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserReactivatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserReactivatedEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as UserReactivatedEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      _this.createdBy,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as UserReactivatedEvent;
    return 'UserReactivatedEvent(createdAt: ${_this.createdAt}, createdBy: ${_this.createdBy}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$UserUnbannedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserUnbannedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserUnbannedEvent &&
            const DeepCollectionEquality().equals(
              other.channelCustom,
              _this.channelCustom,
            ) &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelMemberCount, _this.channelMemberCount) ||
                other.channelMemberCount == _this.channelMemberCount) &&
            (identical(other.channelMessageCount, _this.channelMessageCount) ||
                other.channelMessageCount == _this.channelMessageCount) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.shadow, _this.shadow) || other.shadow == _this.shadow) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as UserUnbannedEvent;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.channelCustom),
      _this.channelId,
      _this.channelMemberCount,
      _this.channelMessageCount,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      _this.createdBy,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.shadow,
      _this.team,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as UserUnbannedEvent;
    return 'UserUnbannedEvent(channelCustom: ${_this.channelCustom}, channelId: ${_this.channelId}, channelMemberCount: ${_this.channelMemberCount}, channelMessageCount: ${_this.channelMessageCount}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, createdBy: ${_this.createdBy}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, shadow: ${_this.shadow}, team: ${_this.team}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$UserUpdatedEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserUpdatedEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserUpdatedEvent &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user));
  }

  @override
  int get hashCode {
    final _this = this as UserUpdatedEvent;
    return Object.hash(
      runtimeType,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
      _this.user,
    );
  }

  @override
  String toString() {
    final _this = this as UserUpdatedEvent;
    return 'UserUpdatedEvent(createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user})';
  }
}

/// @nodoc
mixin _$UserWatchingStartEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserWatchingStartEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserWatchingStartEvent &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.watcherCount, _this.watcherCount) || other.watcherCount == _this.watcherCount));
  }

  @override
  int get hashCode {
    final _this = this as UserWatchingStartEvent;
    return Object.hash(
      runtimeType,
      _this.channelId,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
      _this.user,
      _this.watcherCount,
    );
  }

  @override
  String toString() {
    final _this = this as UserWatchingStartEvent;
    return 'UserWatchingStartEvent(channelId: ${_this.channelId}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user}, watcherCount: ${_this.watcherCount})';
  }
}

/// @nodoc
mixin _$UserWatchingStopEvent {
  @override
  bool operator ==(Object other) {
    final _this = this as UserWatchingStopEvent;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserWatchingStopEvent &&
            (identical(other.channelId, _this.channelId) || other.channelId == _this.channelId) &&
            (identical(other.channelType, _this.channelType) || other.channelType == _this.channelType) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.receivedAt, _this.receivedAt) || other.receivedAt == _this.receivedAt) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.watcherCount, _this.watcherCount) || other.watcherCount == _this.watcherCount));
  }

  @override
  int get hashCode {
    final _this = this as UserWatchingStopEvent;
    return Object.hash(
      runtimeType,
      _this.channelId,
      _this.channelType,
      _this.cid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.receivedAt,
      _this.type,
      _this.user,
      _this.watcherCount,
    );
  }

  @override
  String toString() {
    final _this = this as UserWatchingStopEvent;
    return 'UserWatchingStopEvent(channelId: ${_this.channelId}, channelType: ${_this.channelType}, cid: ${_this.cid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, receivedAt: ${_this.receivedAt}, type: ${_this.type}, user: ${_this.user}, watcherCount: ${_this.watcherCount})';
  }
}

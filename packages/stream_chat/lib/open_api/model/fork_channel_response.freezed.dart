// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fork_channel_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ForkChannelResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ForkChannelResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ForkChannelResponse &&
            const DeepCollectionEquality().equals(
              other.activeLiveLocations,
              _this.activeLiveLocations,
            ) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.cooldownRemainingMs, _this.cooldownRemainingMs) ||
                other.cooldownRemainingMs == _this.cooldownRemainingMs) &&
            (identical(other.draft, _this.draft) || other.draft == _this.draft) &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.fork, _this.fork) || other.fork == _this.fork) &&
            (identical(other.hidden, _this.hidden) || other.hidden == _this.hidden) &&
            (identical(other.hideMessagesBefore, _this.hideMessagesBefore) ||
                other.hideMessagesBefore == _this.hideMessagesBefore) &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ) &&
            (identical(other.membership, _this.membership) || other.membership == _this.membership) &&
            const DeepCollectionEquality().equals(
              other.messages,
              _this.messages,
            ) &&
            const DeepCollectionEquality().equals(
              other.pendingMessages,
              _this.pendingMessages,
            ) &&
            const DeepCollectionEquality().equals(
              other.pinnedMessages,
              _this.pinnedMessages,
            ) &&
            (identical(other.pushPreferences, _this.pushPreferences) ||
                other.pushPreferences == _this.pushPreferences) &&
            const DeepCollectionEquality().equals(other.read, _this.read) &&
            const DeepCollectionEquality().equals(
              other.scheduledMessages,
              _this.scheduledMessages,
            ) &&
            const DeepCollectionEquality().equals(
              other.threads,
              _this.threads,
            ) &&
            (identical(other.watcherCount, _this.watcherCount) || other.watcherCount == _this.watcherCount) &&
            const DeepCollectionEquality().equals(
              other.watchers,
              _this.watchers,
            ));
  }

  @override
  int get hashCode {
    final _this = this as ForkChannelResponse;
    return Object.hashAll([
      runtimeType,
      const DeepCollectionEquality().hash(_this.activeLiveLocations),
      _this.channel,
      _this.cooldownRemainingMs,
      _this.draft,
      _this.duration,
      _this.fork,
      _this.hidden,
      _this.hideMessagesBefore,
      const DeepCollectionEquality().hash(_this.members),
      _this.membership,
      const DeepCollectionEquality().hash(_this.messages),
      const DeepCollectionEquality().hash(_this.pendingMessages),
      const DeepCollectionEquality().hash(_this.pinnedMessages),
      _this.pushPreferences,
      const DeepCollectionEquality().hash(_this.read),
      const DeepCollectionEquality().hash(_this.scheduledMessages),
      const DeepCollectionEquality().hash(_this.threads),
      _this.watcherCount,
      const DeepCollectionEquality().hash(_this.watchers),
    ]);
  }

  @override
  String toString() {
    final _this = this as ForkChannelResponse;
    return 'ForkChannelResponse(activeLiveLocations: ${_this.activeLiveLocations}, channel: ${_this.channel}, cooldownRemainingMs: ${_this.cooldownRemainingMs}, draft: ${_this.draft}, duration: ${_this.duration}, fork: ${_this.fork}, hidden: ${_this.hidden}, hideMessagesBefore: ${_this.hideMessagesBefore}, members: ${_this.members}, membership: ${_this.membership}, messages: ${_this.messages}, pendingMessages: ${_this.pendingMessages}, pinnedMessages: ${_this.pinnedMessages}, pushPreferences: ${_this.pushPreferences}, read: ${_this.read}, scheduledMessages: ${_this.scheduledMessages}, threads: ${_this.threads}, watcherCount: ${_this.watcherCount}, watchers: ${_this.watchers})';
  }
}

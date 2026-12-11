// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'thread_participant.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ThreadParticipant {
  @override
  bool operator ==(Object other) {
    final _this = this as ThreadParticipant;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ThreadParticipant &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.lastReadAt, _this.lastReadAt) || other.lastReadAt == _this.lastReadAt) &&
            (identical(other.lastThreadMessageAt, _this.lastThreadMessageAt) ||
                other.lastThreadMessageAt == _this.lastThreadMessageAt) &&
            (identical(other.leftThreadAt, _this.leftThreadAt) || other.leftThreadAt == _this.leftThreadAt) &&
            (identical(other.threadId, _this.threadId) || other.threadId == _this.threadId) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as ThreadParticipant;
    return Object.hash(
      runtimeType,
      _this.channelCid,
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.custom),
      _this.lastReadAt,
      _this.lastThreadMessageAt,
      _this.leftThreadAt,
      _this.threadId,
      _this.user,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as ThreadParticipant;
    return 'ThreadParticipant(channelCid: ${_this.channelCid}, createdAt: ${_this.createdAt}, custom: ${_this.custom}, lastReadAt: ${_this.lastReadAt}, lastThreadMessageAt: ${_this.lastThreadMessageAt}, leftThreadAt: ${_this.leftThreadAt}, threadId: ${_this.threadId}, user: ${_this.user}, userId: ${_this.userId})';
  }
}

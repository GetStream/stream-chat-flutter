// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'thread.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Thread {
  /// Create a copy of Thread
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ThreadCopyWith<Thread> get copyWith => _$ThreadCopyWithImpl<Thread>(this as Thread, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as Thread;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Thread &&
            (identical(
                  other.activeParticipantCount,
                  _this.activeParticipantCount,
                ) ||
                other.activeParticipantCount == _this.activeParticipantCount) &&
            (identical(other.channelCid, _this.channelCid) || other.channelCid == _this.channelCid) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt) &&
            (identical(other.createdByUserId, _this.createdByUserId) ||
                other.createdByUserId == _this.createdByUserId) &&
            (identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy) &&
            (identical(other.title, _this.title) || other.title == _this.title) &&
            (identical(other.parentMessageId, _this.parentMessageId) ||
                other.parentMessageId == _this.parentMessageId) &&
            (identical(other.parentMessage, _this.parentMessage) || other.parentMessage == _this.parentMessage) &&
            (identical(other.replyCount, _this.replyCount) || other.replyCount == _this.replyCount) &&
            (identical(other.participantCount, _this.participantCount) ||
                other.participantCount == _this.participantCount) &&
            const DeepCollectionEquality().equals(
              other.threadParticipants,
              _this.threadParticipants,
            ) &&
            (identical(other.lastMessageAt, _this.lastMessageAt) || other.lastMessageAt == _this.lastMessageAt) &&
            const DeepCollectionEquality().equals(
              other.latestReplies,
              _this.latestReplies,
            ) &&
            const DeepCollectionEquality().equals(other.read, _this.read) &&
            (identical(other.draft, _this.draft) || other.draft == _this.draft) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom));
  }

  @override
  int get hashCode {
    final _this = this as Thread;
    return Object.hashAll([
      runtimeType,
      _this.activeParticipantCount,
      _this.channelCid,
      _this.channel,
      _this.createdAt,
      _this.updatedAt,
      _this.deletedAt,
      _this.createdByUserId,
      _this.createdBy,
      _this.title,
      _this.parentMessageId,
      _this.parentMessage,
      _this.replyCount,
      _this.participantCount,
      const DeepCollectionEquality().hash(_this.threadParticipants),
      _this.lastMessageAt,
      const DeepCollectionEquality().hash(_this.latestReplies),
      const DeepCollectionEquality().hash(_this.read),
      _this.draft,
      const DeepCollectionEquality().hash(_this.custom),
    ]);
  }

  @override
  String toString() {
    final _this = this as Thread;
    return 'Thread(activeParticipantCount: ${_this.activeParticipantCount}, channelCid: ${_this.channelCid}, channel: ${_this.channel}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, deletedAt: ${_this.deletedAt}, createdByUserId: ${_this.createdByUserId}, createdBy: ${_this.createdBy}, title: ${_this.title}, parentMessageId: ${_this.parentMessageId}, parentMessage: ${_this.parentMessage}, replyCount: ${_this.replyCount}, participantCount: ${_this.participantCount}, threadParticipants: ${_this.threadParticipants}, lastMessageAt: ${_this.lastMessageAt}, latestReplies: ${_this.latestReplies}, read: ${_this.read}, draft: ${_this.draft}, custom: ${_this.custom})';
  }
}

/// @nodoc
abstract mixin class $ThreadCopyWith<$Res> {
  factory $ThreadCopyWith(Thread value, $Res Function(Thread) _then) = _$ThreadCopyWithImpl;
  @useResult
  $Res call({
    int? activeParticipantCount,
    ChannelModel? channel,
    String channelCid,
    String parentMessageId,
    Message? parentMessage,
    String createdByUserId,
    User? createdBy,
    int replyCount,
    int participantCount,
    List<ThreadParticipant> threadParticipants,
    DateTime? lastMessageAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    String? title,
    List<Message> latestReplies,
    List<Read>? read,
    Draft? draft,
    Map<String, Object?> custom,
  });

  $ChannelModelCopyWith<$Res>? get channel;
  $DraftCopyWith<$Res>? get draft;
}

/// @nodoc
class _$ThreadCopyWithImpl<$Res> implements $ThreadCopyWith<$Res> {
  _$ThreadCopyWithImpl(this._self, this._then);

  final Thread _self;
  final $Res Function(Thread) _then;

  /// Create a copy of Thread
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activeParticipantCount = freezed,
    Object? channel = freezed,
    Object? channelCid = null,
    Object? parentMessageId = null,
    Object? parentMessage = freezed,
    Object? createdByUserId = null,
    Object? createdBy = freezed,
    Object? replyCount = null,
    Object? participantCount = null,
    Object? threadParticipants = null,
    Object? lastMessageAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? deletedAt = freezed,
    Object? title = freezed,
    Object? latestReplies = null,
    Object? read = freezed,
    Object? draft = freezed,
    Object? custom = null,
  }) {
    return _then(
      Thread(
        activeParticipantCount: freezed == activeParticipantCount
            ? _self.activeParticipantCount
            : activeParticipantCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        channel: freezed == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel?,
        channelCid: null == channelCid
            ? _self.channelCid
            : channelCid // ignore: cast_nullable_to_non_nullable
                  as String,
        parentMessageId: null == parentMessageId
            ? _self.parentMessageId
            : parentMessageId // ignore: cast_nullable_to_non_nullable
                  as String,
        parentMessage: freezed == parentMessage
            ? _self.parentMessage
            : parentMessage // ignore: cast_nullable_to_non_nullable
                  as Message?,
        createdByUserId: null == createdByUserId
            ? _self.createdByUserId
            : createdByUserId // ignore: cast_nullable_to_non_nullable
                  as String,
        createdBy: freezed == createdBy
            ? _self.createdBy
            : createdBy // ignore: cast_nullable_to_non_nullable
                  as User?,
        replyCount: null == replyCount
            ? _self.replyCount
            : replyCount // ignore: cast_nullable_to_non_nullable
                  as int,
        participantCount: null == participantCount
            ? _self.participantCount
            : participantCount // ignore: cast_nullable_to_non_nullable
                  as int,
        threadParticipants: null == threadParticipants
            ? _self.threadParticipants
            : threadParticipants // ignore: cast_nullable_to_non_nullable
                  as List<ThreadParticipant>,
        lastMessageAt: freezed == lastMessageAt
            ? _self.lastMessageAt
            : lastMessageAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _self.updatedAt!
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        deletedAt: freezed == deletedAt
            ? _self.deletedAt
            : deletedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        title: freezed == title
            ? _self.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        latestReplies: null == latestReplies
            ? _self.latestReplies
            : latestReplies // ignore: cast_nullable_to_non_nullable
                  as List<Message>,
        read: freezed == read
            ? _self.read
            : read // ignore: cast_nullable_to_non_nullable
                  as List<Read>?,
        draft: freezed == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as Draft?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
      ),
    );
  }

  /// Create a copy of Thread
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

  /// Create a copy of Thread
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DraftCopyWith<$Res>? get draft {
    if (_self.draft == null) {
      return null;
    }

    return $DraftCopyWith<$Res>(_self.draft!, (value) {
      return _then(_self.copyWith(draft: value));
    });
  }
}

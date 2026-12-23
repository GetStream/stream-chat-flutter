// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelConfig {
  /// Create a copy of ChannelConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChannelConfigCopyWith<ChannelConfig> get copyWith => _$ChannelConfigCopyWithImpl<ChannelConfig>(
    this as ChannelConfig,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as ChannelConfig;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelConfig &&
            (identical(other.automod, _this.automod) || other.automod == _this.automod) &&
            const DeepCollectionEquality().equals(
              other.commands,
              _this.commands,
            ) &&
            (identical(other.connectEvents, _this.connectEvents) || other.connectEvents == _this.connectEvents) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.maxMessageLength, _this.maxMessageLength) ||
                other.maxMessageLength == _this.maxMessageLength) &&
            (identical(other.messageRetention, _this.messageRetention) ||
                other.messageRetention == _this.messageRetention) &&
            (identical(other.mutes, _this.mutes) || other.mutes == _this.mutes) &&
            (identical(other.reactions, _this.reactions) || other.reactions == _this.reactions) &&
            (identical(other.readEvents, _this.readEvents) || other.readEvents == _this.readEvents) &&
            (identical(other.replies, _this.replies) || other.replies == _this.replies) &&
            (identical(other.search, _this.search) || other.search == _this.search) &&
            (identical(other.polls, _this.polls) || other.polls == _this.polls) &&
            (identical(other.pushLevel, _this.pushLevel) || other.pushLevel == _this.pushLevel) &&
            (identical(other.pushNotifications, _this.pushNotifications) ||
                other.pushNotifications == _this.pushNotifications) &&
            (identical(other.chatPreferences, _this.chatPreferences) ||
                other.chatPreferences == _this.chatPreferences) &&
            (identical(other.typingEvents, _this.typingEvents) || other.typingEvents == _this.typingEvents) &&
            (identical(other.uploads, _this.uploads) || other.uploads == _this.uploads) &&
            (identical(other.urlEnrichment, _this.urlEnrichment) || other.urlEnrichment == _this.urlEnrichment) &&
            (identical(
                  other.skipLastMsgUpdateForSystemMsgs,
                  _this.skipLastMsgUpdateForSystemMsgs,
                ) ||
                other.skipLastMsgUpdateForSystemMsgs == _this.skipLastMsgUpdateForSystemMsgs) &&
            (identical(
                  other.userMessageReminders,
                  _this.userMessageReminders,
                ) ||
                other.userMessageReminders == _this.userMessageReminders) &&
            (identical(other.markMessagesPending, _this.markMessagesPending) ||
                other.markMessagesPending == _this.markMessagesPending) &&
            (identical(other.deliveryEvents, _this.deliveryEvents) || other.deliveryEvents == _this.deliveryEvents) &&
            (identical(other.sharedLocations, _this.sharedLocations) ||
                other.sharedLocations == _this.sharedLocations) &&
            (identical(other.voiceTranscription, _this.voiceTranscription) ||
                other.voiceTranscription == _this.voiceTranscription) &&
            const DeepCollectionEquality().equals(
              other.markTypes,
              _this.markTypes,
            ) &&
            (identical(
                  other.scheduledMessagesMaxPerChannel,
                  _this.scheduledMessagesMaxPerChannel,
                ) ||
                other.scheduledMessagesMaxPerChannel == _this.scheduledMessagesMaxPerChannel) &&
            (identical(
                  other.scheduledMessagesMaxPerUser,
                  _this.scheduledMessagesMaxPerUser,
                ) ||
                other.scheduledMessagesMaxPerUser == _this.scheduledMessagesMaxPerUser) &&
            (identical(
                  other.scheduledMessagesMinLeadTime,
                  _this.scheduledMessagesMinLeadTime,
                ) ||
                other.scheduledMessagesMinLeadTime == _this.scheduledMessagesMinLeadTime) &&
            (identical(
                  other.scheduledMessagesMaxLeadTime,
                  _this.scheduledMessagesMaxLeadTime,
                ) ||
                other.scheduledMessagesMaxLeadTime == _this.scheduledMessagesMaxLeadTime));
  }

  @override
  int get hashCode {
    final _this = this as ChannelConfig;
    return Object.hashAll([
      runtimeType,
      _this.automod,
      const DeepCollectionEquality().hash(_this.commands),
      _this.connectEvents,
      _this.createdAt,
      _this.updatedAt,
      _this.maxMessageLength,
      _this.messageRetention,
      _this.mutes,
      _this.reactions,
      _this.readEvents,
      _this.replies,
      _this.search,
      _this.polls,
      _this.pushLevel,
      _this.pushNotifications,
      _this.chatPreferences,
      _this.typingEvents,
      _this.uploads,
      _this.urlEnrichment,
      _this.skipLastMsgUpdateForSystemMsgs,
      _this.userMessageReminders,
      _this.markMessagesPending,
      _this.deliveryEvents,
      _this.sharedLocations,
      _this.voiceTranscription,
      const DeepCollectionEquality().hash(_this.markTypes),
      _this.scheduledMessagesMaxPerChannel,
      _this.scheduledMessagesMaxPerUser,
      _this.scheduledMessagesMinLeadTime,
      _this.scheduledMessagesMaxLeadTime,
    ]);
  }

  @override
  String toString() {
    final _this = this as ChannelConfig;
    return 'ChannelConfig(automod: ${_this.automod}, commands: ${_this.commands}, connectEvents: ${_this.connectEvents}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, maxMessageLength: ${_this.maxMessageLength}, messageRetention: ${_this.messageRetention}, mutes: ${_this.mutes}, reactions: ${_this.reactions}, readEvents: ${_this.readEvents}, replies: ${_this.replies}, search: ${_this.search}, polls: ${_this.polls}, pushLevel: ${_this.pushLevel}, pushNotifications: ${_this.pushNotifications}, chatPreferences: ${_this.chatPreferences}, typingEvents: ${_this.typingEvents}, uploads: ${_this.uploads}, urlEnrichment: ${_this.urlEnrichment}, skipLastMsgUpdateForSystemMsgs: ${_this.skipLastMsgUpdateForSystemMsgs}, userMessageReminders: ${_this.userMessageReminders}, markMessagesPending: ${_this.markMessagesPending}, deliveryEvents: ${_this.deliveryEvents}, sharedLocations: ${_this.sharedLocations}, voiceTranscription: ${_this.voiceTranscription}, markTypes: ${_this.markTypes}, scheduledMessagesMaxPerChannel: ${_this.scheduledMessagesMaxPerChannel}, scheduledMessagesMaxPerUser: ${_this.scheduledMessagesMaxPerUser}, scheduledMessagesMinLeadTime: ${_this.scheduledMessagesMinLeadTime}, scheduledMessagesMaxLeadTime: ${_this.scheduledMessagesMaxLeadTime})';
  }
}

/// @nodoc
abstract mixin class $ChannelConfigCopyWith<$Res> {
  factory $ChannelConfigCopyWith(
    ChannelConfig value,
    $Res Function(ChannelConfig) _then,
  ) = _$ChannelConfigCopyWithImpl;
  @useResult
  $Res call({
    String automod,
    List<Command> commands,
    bool connectEvents,
    DateTime? createdAt,
    DateTime? updatedAt,
    int maxMessageLength,
    String messageRetention,
    bool mutes,
    bool reactions,
    bool readEvents,
    bool replies,
    bool search,
    bool polls,
    PushLevel? pushLevel,
    bool pushNotifications,
    ChatPreferences? chatPreferences,
    bool typingEvents,
    bool uploads,
    bool urlEnrichment,
    bool skipLastMsgUpdateForSystemMsgs,
    bool userMessageReminders,
    bool markMessagesPending,
    bool deliveryEvents,
    bool sharedLocations,
    bool voiceTranscription,
    List<MessageMarkType> markTypes,
    int? scheduledMessagesMaxPerChannel,
    int? scheduledMessagesMaxPerUser,
    Duration? scheduledMessagesMinLeadTime,
    Duration? scheduledMessagesMaxLeadTime,
  });
}

/// @nodoc
class _$ChannelConfigCopyWithImpl<$Res> implements $ChannelConfigCopyWith<$Res> {
  _$ChannelConfigCopyWithImpl(this._self, this._then);

  final ChannelConfig _self;
  final $Res Function(ChannelConfig) _then;

  /// Create a copy of ChannelConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? automod = null,
    Object? commands = null,
    Object? connectEvents = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? maxMessageLength = null,
    Object? messageRetention = null,
    Object? mutes = null,
    Object? reactions = null,
    Object? readEvents = null,
    Object? replies = null,
    Object? search = null,
    Object? polls = null,
    Object? pushLevel = freezed,
    Object? pushNotifications = null,
    Object? chatPreferences = freezed,
    Object? typingEvents = null,
    Object? uploads = null,
    Object? urlEnrichment = null,
    Object? skipLastMsgUpdateForSystemMsgs = null,
    Object? userMessageReminders = null,
    Object? markMessagesPending = null,
    Object? deliveryEvents = null,
    Object? sharedLocations = null,
    Object? voiceTranscription = null,
    Object? markTypes = null,
    Object? scheduledMessagesMaxPerChannel = freezed,
    Object? scheduledMessagesMaxPerUser = freezed,
    Object? scheduledMessagesMinLeadTime = freezed,
    Object? scheduledMessagesMaxLeadTime = freezed,
  }) {
    return _then(
      ChannelConfig(
        automod: null == automod
            ? _self.automod
            : automod // ignore: cast_nullable_to_non_nullable
                  as String,
        commands: null == commands
            ? _self.commands
            : commands // ignore: cast_nullable_to_non_nullable
                  as List<Command>,
        connectEvents: null == connectEvents
            ? _self.connectEvents
            : connectEvents // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _self.updatedAt!
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        maxMessageLength: null == maxMessageLength
            ? _self.maxMessageLength
            : maxMessageLength // ignore: cast_nullable_to_non_nullable
                  as int,
        messageRetention: null == messageRetention
            ? _self.messageRetention
            : messageRetention // ignore: cast_nullable_to_non_nullable
                  as String,
        mutes: null == mutes
            ? _self.mutes
            : mutes // ignore: cast_nullable_to_non_nullable
                  as bool,
        reactions: null == reactions
            ? _self.reactions
            : reactions // ignore: cast_nullable_to_non_nullable
                  as bool,
        readEvents: null == readEvents
            ? _self.readEvents
            : readEvents // ignore: cast_nullable_to_non_nullable
                  as bool,
        replies: null == replies
            ? _self.replies
            : replies // ignore: cast_nullable_to_non_nullable
                  as bool,
        search: null == search
            ? _self.search
            : search // ignore: cast_nullable_to_non_nullable
                  as bool,
        polls: null == polls
            ? _self.polls
            : polls // ignore: cast_nullable_to_non_nullable
                  as bool,
        pushLevel: freezed == pushLevel
            ? _self.pushLevel
            : pushLevel // ignore: cast_nullable_to_non_nullable
                  as PushLevel?,
        pushNotifications: null == pushNotifications
            ? _self.pushNotifications
            : pushNotifications // ignore: cast_nullable_to_non_nullable
                  as bool,
        chatPreferences: freezed == chatPreferences
            ? _self.chatPreferences
            : chatPreferences // ignore: cast_nullable_to_non_nullable
                  as ChatPreferences?,
        typingEvents: null == typingEvents
            ? _self.typingEvents
            : typingEvents // ignore: cast_nullable_to_non_nullable
                  as bool,
        uploads: null == uploads
            ? _self.uploads
            : uploads // ignore: cast_nullable_to_non_nullable
                  as bool,
        urlEnrichment: null == urlEnrichment
            ? _self.urlEnrichment
            : urlEnrichment // ignore: cast_nullable_to_non_nullable
                  as bool,
        skipLastMsgUpdateForSystemMsgs: null == skipLastMsgUpdateForSystemMsgs
            ? _self.skipLastMsgUpdateForSystemMsgs
            : skipLastMsgUpdateForSystemMsgs // ignore: cast_nullable_to_non_nullable
                  as bool,
        userMessageReminders: null == userMessageReminders
            ? _self.userMessageReminders
            : userMessageReminders // ignore: cast_nullable_to_non_nullable
                  as bool,
        markMessagesPending: null == markMessagesPending
            ? _self.markMessagesPending
            : markMessagesPending // ignore: cast_nullable_to_non_nullable
                  as bool,
        deliveryEvents: null == deliveryEvents
            ? _self.deliveryEvents
            : deliveryEvents // ignore: cast_nullable_to_non_nullable
                  as bool,
        sharedLocations: null == sharedLocations
            ? _self.sharedLocations
            : sharedLocations // ignore: cast_nullable_to_non_nullable
                  as bool,
        voiceTranscription: null == voiceTranscription
            ? _self.voiceTranscription
            : voiceTranscription // ignore: cast_nullable_to_non_nullable
                  as bool,
        markTypes: null == markTypes
            ? _self.markTypes
            : markTypes // ignore: cast_nullable_to_non_nullable
                  as List<MessageMarkType>,
        scheduledMessagesMaxPerChannel: freezed == scheduledMessagesMaxPerChannel
            ? _self.scheduledMessagesMaxPerChannel
            : scheduledMessagesMaxPerChannel // ignore: cast_nullable_to_non_nullable
                  as int?,
        scheduledMessagesMaxPerUser: freezed == scheduledMessagesMaxPerUser
            ? _self.scheduledMessagesMaxPerUser
            : scheduledMessagesMaxPerUser // ignore: cast_nullable_to_non_nullable
                  as int?,
        scheduledMessagesMinLeadTime: freezed == scheduledMessagesMinLeadTime
            ? _self.scheduledMessagesMinLeadTime
            : scheduledMessagesMinLeadTime // ignore: cast_nullable_to_non_nullable
                  as Duration?,
        scheduledMessagesMaxLeadTime: freezed == scheduledMessagesMaxLeadTime
            ? _self.scheduledMessagesMaxLeadTime
            : scheduledMessagesMaxLeadTime // ignore: cast_nullable_to_non_nullable
                  as Duration?,
      ),
    );
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_config_with_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelConfigWithInfo {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelConfigWithInfo;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelConfigWithInfo &&
            const DeepCollectionEquality().equals(
              other.allowedFlagReasons,
              _this.allowedFlagReasons,
            ) &&
            (identical(other.autoTranslation, _this.autoTranslation) ||
                other.autoTranslation == _this.autoTranslation) &&
            (identical(other.automod, _this.automod) || other.automod == _this.automod) &&
            (identical(other.automodBehavior, _this.automodBehavior) ||
                other.automodBehavior == _this.automodBehavior) &&
            (identical(other.automodThresholds, _this.automodThresholds) ||
                other.automodThresholds == _this.automodThresholds) &&
            (identical(other.blocklist, _this.blocklist) || other.blocklist == _this.blocklist) &&
            (identical(other.blocklistBehavior, _this.blocklistBehavior) ||
                other.blocklistBehavior == _this.blocklistBehavior) &&
            const DeepCollectionEquality().equals(
              other.blocklists,
              _this.blocklists,
            ) &&
            (identical(other.chatPreferences, _this.chatPreferences) ||
                other.chatPreferences == _this.chatPreferences) &&
            const DeepCollectionEquality().equals(
              other.commands,
              _this.commands,
            ) &&
            (identical(other.connectEvents, _this.connectEvents) || other.connectEvents == _this.connectEvents) &&
            (identical(other.countMessages, _this.countMessages) || other.countMessages == _this.countMessages) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.customEvents, _this.customEvents) || other.customEvents == _this.customEvents) &&
            (identical(other.deliveryEvents, _this.deliveryEvents) || other.deliveryEvents == _this.deliveryEvents) &&
            const DeepCollectionEquality().equals(other.grants, _this.grants) &&
            (identical(other.markMessagesPending, _this.markMessagesPending) ||
                other.markMessagesPending == _this.markMessagesPending) &&
            const DeepCollectionEquality().equals(
              other.markTypes,
              _this.markTypes,
            ) &&
            (identical(other.maxMessageLength, _this.maxMessageLength) ||
                other.maxMessageLength == _this.maxMessageLength) &&
            (identical(other.messageDeleteWindow, _this.messageDeleteWindow) ||
                other.messageDeleteWindow == _this.messageDeleteWindow) &&
            (identical(other.messageEditWindow, _this.messageEditWindow) ||
                other.messageEditWindow == _this.messageEditWindow) &&
            (identical(other.messageRetention, _this.messageRetention) ||
                other.messageRetention == _this.messageRetention) &&
            (identical(other.mutes, _this.mutes) || other.mutes == _this.mutes) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.partitionSize, _this.partitionSize) || other.partitionSize == _this.partitionSize) &&
            (identical(other.partitionTtl, _this.partitionTtl) || other.partitionTtl == _this.partitionTtl) &&
            (identical(other.polls, _this.polls) || other.polls == _this.polls) &&
            (identical(other.pushLevel, _this.pushLevel) || other.pushLevel == _this.pushLevel) &&
            (identical(other.pushNotifications, _this.pushNotifications) ||
                other.pushNotifications == _this.pushNotifications) &&
            (identical(other.quotes, _this.quotes) || other.quotes == _this.quotes) &&
            (identical(other.reactions, _this.reactions) || other.reactions == _this.reactions) &&
            (identical(other.readEvents, _this.readEvents) || other.readEvents == _this.readEvents) &&
            (identical(other.reminders, _this.reminders) || other.reminders == _this.reminders) &&
            (identical(other.replies, _this.replies) || other.replies == _this.replies) &&
            (identical(
                  other.scheduledMessagesMaxLeadTimeSeconds,
                  _this.scheduledMessagesMaxLeadTimeSeconds,
                ) ||
                other.scheduledMessagesMaxLeadTimeSeconds == _this.scheduledMessagesMaxLeadTimeSeconds) &&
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
                  other.scheduledMessagesMinLeadTimeSeconds,
                  _this.scheduledMessagesMinLeadTimeSeconds,
                ) ||
                other.scheduledMessagesMinLeadTimeSeconds == _this.scheduledMessagesMinLeadTimeSeconds) &&
            (identical(other.search, _this.search) || other.search == _this.search) &&
            (identical(other.sharedLocations, _this.sharedLocations) ||
                other.sharedLocations == _this.sharedLocations) &&
            (identical(
                  other.skipLastMsgUpdateForSystemMsgs,
                  _this.skipLastMsgUpdateForSystemMsgs,
                ) ||
                other.skipLastMsgUpdateForSystemMsgs == _this.skipLastMsgUpdateForSystemMsgs) &&
            (identical(other.typingEvents, _this.typingEvents) || other.typingEvents == _this.typingEvents) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.uploads, _this.uploads) || other.uploads == _this.uploads) &&
            (identical(other.urlEnrichment, _this.urlEnrichment) || other.urlEnrichment == _this.urlEnrichment) &&
            (identical(
                  other.userMessageReminders,
                  _this.userMessageReminders,
                ) ||
                other.userMessageReminders == _this.userMessageReminders) &&
            (identical(other.voiceTranscription, _this.voiceTranscription) ||
                other.voiceTranscription == _this.voiceTranscription));
  }

  @override
  int get hashCode {
    final _this = this as ChannelConfigWithInfo;
    return Object.hashAll([
      runtimeType,
      const DeepCollectionEquality().hash(_this.allowedFlagReasons),
      _this.autoTranslation,
      _this.automod,
      _this.automodBehavior,
      _this.automodThresholds,
      _this.blocklist,
      _this.blocklistBehavior,
      const DeepCollectionEquality().hash(_this.blocklists),
      _this.chatPreferences,
      const DeepCollectionEquality().hash(_this.commands),
      _this.connectEvents,
      _this.countMessages,
      _this.createdAt,
      _this.customEvents,
      _this.deliveryEvents,
      const DeepCollectionEquality().hash(_this.grants),
      _this.markMessagesPending,
      const DeepCollectionEquality().hash(_this.markTypes),
      _this.maxMessageLength,
      _this.messageDeleteWindow,
      _this.messageEditWindow,
      _this.messageRetention,
      _this.mutes,
      _this.name,
      _this.partitionSize,
      _this.partitionTtl,
      _this.polls,
      _this.pushLevel,
      _this.pushNotifications,
      _this.quotes,
      _this.reactions,
      _this.readEvents,
      _this.reminders,
      _this.replies,
      _this.scheduledMessagesMaxLeadTimeSeconds,
      _this.scheduledMessagesMaxPerChannel,
      _this.scheduledMessagesMaxPerUser,
      _this.scheduledMessagesMinLeadTimeSeconds,
      _this.search,
      _this.sharedLocations,
      _this.skipLastMsgUpdateForSystemMsgs,
      _this.typingEvents,
      _this.updatedAt,
      _this.uploads,
      _this.urlEnrichment,
      _this.userMessageReminders,
      _this.voiceTranscription,
    ]);
  }

  @override
  String toString() {
    final _this = this as ChannelConfigWithInfo;
    return 'ChannelConfigWithInfo(allowedFlagReasons: ${_this.allowedFlagReasons}, autoTranslation: ${_this.autoTranslation}, automod: ${_this.automod}, automodBehavior: ${_this.automodBehavior}, automodThresholds: ${_this.automodThresholds}, blocklist: ${_this.blocklist}, blocklistBehavior: ${_this.blocklistBehavior}, blocklists: ${_this.blocklists}, chatPreferences: ${_this.chatPreferences}, commands: ${_this.commands}, connectEvents: ${_this.connectEvents}, countMessages: ${_this.countMessages}, createdAt: ${_this.createdAt}, customEvents: ${_this.customEvents}, deliveryEvents: ${_this.deliveryEvents}, grants: ${_this.grants}, markMessagesPending: ${_this.markMessagesPending}, markTypes: ${_this.markTypes}, maxMessageLength: ${_this.maxMessageLength}, messageDeleteWindow: ${_this.messageDeleteWindow}, messageEditWindow: ${_this.messageEditWindow}, messageRetention: ${_this.messageRetention}, mutes: ${_this.mutes}, name: ${_this.name}, partitionSize: ${_this.partitionSize}, partitionTtl: ${_this.partitionTtl}, polls: ${_this.polls}, pushLevel: ${_this.pushLevel}, pushNotifications: ${_this.pushNotifications}, quotes: ${_this.quotes}, reactions: ${_this.reactions}, readEvents: ${_this.readEvents}, reminders: ${_this.reminders}, replies: ${_this.replies}, scheduledMessagesMaxLeadTimeSeconds: ${_this.scheduledMessagesMaxLeadTimeSeconds}, scheduledMessagesMaxPerChannel: ${_this.scheduledMessagesMaxPerChannel}, scheduledMessagesMaxPerUser: ${_this.scheduledMessagesMaxPerUser}, scheduledMessagesMinLeadTimeSeconds: ${_this.scheduledMessagesMinLeadTimeSeconds}, search: ${_this.search}, sharedLocations: ${_this.sharedLocations}, skipLastMsgUpdateForSystemMsgs: ${_this.skipLastMsgUpdateForSystemMsgs}, typingEvents: ${_this.typingEvents}, updatedAt: ${_this.updatedAt}, uploads: ${_this.uploads}, urlEnrichment: ${_this.urlEnrichment}, userMessageReminders: ${_this.userMessageReminders}, voiceTranscription: ${_this.voiceTranscription})';
  }
}

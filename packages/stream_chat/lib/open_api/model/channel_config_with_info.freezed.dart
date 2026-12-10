// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_config_with_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelConfigWithInfo {
  List<String>? get allowedFlagReasons;
  AutoTranslationConfig? get autoTranslation;
  AutomodMode get automod;
  ChannelModerationBehavior get automodBehavior;
  Thresholds? get automodThresholds;
  String? get blocklist;
  ChannelModerationBehavior? get blocklistBehavior;
  List<BlockListOptions>? get blocklists;
  ChatPreferences? get chatPreferences;
  List<Command> get commands;
  bool get connectEvents;
  bool get countMessages;
  DateTime get createdAt;
  bool get customEvents;
  bool get deliveryEvents;
  Map<String, List<String>>? get grants;
  bool get markMessagesPending;
  List<String>? get markTypes;
  int get maxMessageLength;
  int get messageDeleteWindow;
  int get messageEditWindow;
  String get messageRetention;
  bool get mutes;
  String get name;
  int? get partitionSize;
  String? get partitionTtl;
  bool get polls;
  PushLevel? get pushLevel;
  bool get pushNotifications;
  bool get quotes;
  bool get reactions;
  bool get readEvents;
  bool get reminders;
  bool get replies;
  int? get scheduledMessagesMaxLeadTimeSeconds;
  int? get scheduledMessagesMaxPerChannel;
  int? get scheduledMessagesMaxPerUser;
  int? get scheduledMessagesMinLeadTimeSeconds;
  bool get search;
  bool get sharedLocations;
  bool get skipLastMsgUpdateForSystemMsgs;
  bool get typingEvents;
  DateTime get updatedAt;
  bool get uploads;
  bool get urlEnrichment;
  bool get userMessageReminders;
  bool get voiceTranscription;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelConfigWithInfo &&
            const DeepCollectionEquality().equals(
              other.allowedFlagReasons,
              allowedFlagReasons,
            ) &&
            (identical(other.autoTranslation, autoTranslation) || other.autoTranslation == autoTranslation) &&
            (identical(other.automod, automod) || other.automod == automod) &&
            (identical(other.automodBehavior, automodBehavior) || other.automodBehavior == automodBehavior) &&
            (identical(other.automodThresholds, automodThresholds) || other.automodThresholds == automodThresholds) &&
            (identical(other.blocklist, blocklist) || other.blocklist == blocklist) &&
            (identical(other.blocklistBehavior, blocklistBehavior) || other.blocklistBehavior == blocklistBehavior) &&
            const DeepCollectionEquality().equals(
              other.blocklists,
              blocklists,
            ) &&
            (identical(other.chatPreferences, chatPreferences) || other.chatPreferences == chatPreferences) &&
            const DeepCollectionEquality().equals(other.commands, commands) &&
            (identical(other.connectEvents, connectEvents) || other.connectEvents == connectEvents) &&
            (identical(other.countMessages, countMessages) || other.countMessages == countMessages) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.customEvents, customEvents) || other.customEvents == customEvents) &&
            (identical(other.deliveryEvents, deliveryEvents) || other.deliveryEvents == deliveryEvents) &&
            const DeepCollectionEquality().equals(other.grants, grants) &&
            (identical(other.markMessagesPending, markMessagesPending) ||
                other.markMessagesPending == markMessagesPending) &&
            const DeepCollectionEquality().equals(other.markTypes, markTypes) &&
            (identical(other.maxMessageLength, maxMessageLength) || other.maxMessageLength == maxMessageLength) &&
            (identical(other.messageDeleteWindow, messageDeleteWindow) ||
                other.messageDeleteWindow == messageDeleteWindow) &&
            (identical(other.messageEditWindow, messageEditWindow) || other.messageEditWindow == messageEditWindow) &&
            (identical(other.messageRetention, messageRetention) || other.messageRetention == messageRetention) &&
            (identical(other.mutes, mutes) || other.mutes == mutes) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.partitionSize, partitionSize) || other.partitionSize == partitionSize) &&
            (identical(other.partitionTtl, partitionTtl) || other.partitionTtl == partitionTtl) &&
            (identical(other.polls, polls) || other.polls == polls) &&
            (identical(other.pushLevel, pushLevel) || other.pushLevel == pushLevel) &&
            (identical(other.pushNotifications, pushNotifications) || other.pushNotifications == pushNotifications) &&
            (identical(other.quotes, quotes) || other.quotes == quotes) &&
            (identical(other.reactions, reactions) || other.reactions == reactions) &&
            (identical(other.readEvents, readEvents) || other.readEvents == readEvents) &&
            (identical(other.reminders, reminders) || other.reminders == reminders) &&
            (identical(other.replies, replies) || other.replies == replies) &&
            (identical(
                  other.scheduledMessagesMaxLeadTimeSeconds,
                  scheduledMessagesMaxLeadTimeSeconds,
                ) ||
                other.scheduledMessagesMaxLeadTimeSeconds == scheduledMessagesMaxLeadTimeSeconds) &&
            (identical(
                  other.scheduledMessagesMaxPerChannel,
                  scheduledMessagesMaxPerChannel,
                ) ||
                other.scheduledMessagesMaxPerChannel == scheduledMessagesMaxPerChannel) &&
            (identical(
                  other.scheduledMessagesMaxPerUser,
                  scheduledMessagesMaxPerUser,
                ) ||
                other.scheduledMessagesMaxPerUser == scheduledMessagesMaxPerUser) &&
            (identical(
                  other.scheduledMessagesMinLeadTimeSeconds,
                  scheduledMessagesMinLeadTimeSeconds,
                ) ||
                other.scheduledMessagesMinLeadTimeSeconds == scheduledMessagesMinLeadTimeSeconds) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.sharedLocations, sharedLocations) || other.sharedLocations == sharedLocations) &&
            (identical(
                  other.skipLastMsgUpdateForSystemMsgs,
                  skipLastMsgUpdateForSystemMsgs,
                ) ||
                other.skipLastMsgUpdateForSystemMsgs == skipLastMsgUpdateForSystemMsgs) &&
            (identical(other.typingEvents, typingEvents) || other.typingEvents == typingEvents) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.uploads, uploads) || other.uploads == uploads) &&
            (identical(other.urlEnrichment, urlEnrichment) || other.urlEnrichment == urlEnrichment) &&
            (identical(other.userMessageReminders, userMessageReminders) ||
                other.userMessageReminders == userMessageReminders) &&
            (identical(other.voiceTranscription, voiceTranscription) ||
                other.voiceTranscription == voiceTranscription));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    const DeepCollectionEquality().hash(allowedFlagReasons),
    autoTranslation,
    automod,
    automodBehavior,
    automodThresholds,
    blocklist,
    blocklistBehavior,
    const DeepCollectionEquality().hash(blocklists),
    chatPreferences,
    const DeepCollectionEquality().hash(commands),
    connectEvents,
    countMessages,
    createdAt,
    customEvents,
    deliveryEvents,
    const DeepCollectionEquality().hash(grants),
    markMessagesPending,
    const DeepCollectionEquality().hash(markTypes),
    maxMessageLength,
    messageDeleteWindow,
    messageEditWindow,
    messageRetention,
    mutes,
    name,
    partitionSize,
    partitionTtl,
    polls,
    pushLevel,
    pushNotifications,
    quotes,
    reactions,
    readEvents,
    reminders,
    replies,
    scheduledMessagesMaxLeadTimeSeconds,
    scheduledMessagesMaxPerChannel,
    scheduledMessagesMaxPerUser,
    scheduledMessagesMinLeadTimeSeconds,
    search,
    sharedLocations,
    skipLastMsgUpdateForSystemMsgs,
    typingEvents,
    updatedAt,
    uploads,
    urlEnrichment,
    userMessageReminders,
    voiceTranscription,
  ]);

  @override
  String toString() {
    return 'ChannelConfigWithInfo(allowedFlagReasons: $allowedFlagReasons, autoTranslation: $autoTranslation, automod: $automod, automodBehavior: $automodBehavior, automodThresholds: $automodThresholds, blocklist: $blocklist, blocklistBehavior: $blocklistBehavior, blocklists: $blocklists, chatPreferences: $chatPreferences, commands: $commands, connectEvents: $connectEvents, countMessages: $countMessages, createdAt: $createdAt, customEvents: $customEvents, deliveryEvents: $deliveryEvents, grants: $grants, markMessagesPending: $markMessagesPending, markTypes: $markTypes, maxMessageLength: $maxMessageLength, messageDeleteWindow: $messageDeleteWindow, messageEditWindow: $messageEditWindow, messageRetention: $messageRetention, mutes: $mutes, name: $name, partitionSize: $partitionSize, partitionTtl: $partitionTtl, polls: $polls, pushLevel: $pushLevel, pushNotifications: $pushNotifications, quotes: $quotes, reactions: $reactions, readEvents: $readEvents, reminders: $reminders, replies: $replies, scheduledMessagesMaxLeadTimeSeconds: $scheduledMessagesMaxLeadTimeSeconds, scheduledMessagesMaxPerChannel: $scheduledMessagesMaxPerChannel, scheduledMessagesMaxPerUser: $scheduledMessagesMaxPerUser, scheduledMessagesMinLeadTimeSeconds: $scheduledMessagesMinLeadTimeSeconds, search: $search, sharedLocations: $sharedLocations, skipLastMsgUpdateForSystemMsgs: $skipLastMsgUpdateForSystemMsgs, typingEvents: $typingEvents, updatedAt: $updatedAt, uploads: $uploads, urlEnrichment: $urlEnrichment, userMessageReminders: $userMessageReminders, voiceTranscription: $voiceTranscription)';
  }
}

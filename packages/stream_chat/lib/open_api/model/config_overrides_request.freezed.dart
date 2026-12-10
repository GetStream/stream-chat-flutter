// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_overrides_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigOverridesRequest {
  AutoTranslationConfig? get autoTranslation;
  String? get blocklist;
  BlocklistBehavior? get blocklistBehavior;
  ChatPreferences? get chatPreferences;
  List<String>? get commands;
  bool? get countMessages;
  Map<String, List<String>>? get grants;
  int? get maxMessageLength;
  PushLevel? get pushLevel;
  bool? get quotes;
  bool? get reactions;
  bool? get replies;
  bool? get sharedLocations;
  bool? get typingEvents;
  bool? get uploads;
  bool? get urlEnrichment;
  bool? get userMessageReminders;
  bool? get voiceTranscription;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConfigOverridesRequest &&
            (identical(other.autoTranslation, autoTranslation) || other.autoTranslation == autoTranslation) &&
            (identical(other.blocklist, blocklist) || other.blocklist == blocklist) &&
            (identical(other.blocklistBehavior, blocklistBehavior) || other.blocklistBehavior == blocklistBehavior) &&
            (identical(other.chatPreferences, chatPreferences) || other.chatPreferences == chatPreferences) &&
            const DeepCollectionEquality().equals(other.commands, commands) &&
            (identical(other.countMessages, countMessages) || other.countMessages == countMessages) &&
            const DeepCollectionEquality().equals(other.grants, grants) &&
            (identical(other.maxMessageLength, maxMessageLength) || other.maxMessageLength == maxMessageLength) &&
            (identical(other.pushLevel, pushLevel) || other.pushLevel == pushLevel) &&
            (identical(other.quotes, quotes) || other.quotes == quotes) &&
            (identical(other.reactions, reactions) || other.reactions == reactions) &&
            (identical(other.replies, replies) || other.replies == replies) &&
            (identical(other.sharedLocations, sharedLocations) || other.sharedLocations == sharedLocations) &&
            (identical(other.typingEvents, typingEvents) || other.typingEvents == typingEvents) &&
            (identical(other.uploads, uploads) || other.uploads == uploads) &&
            (identical(other.urlEnrichment, urlEnrichment) || other.urlEnrichment == urlEnrichment) &&
            (identical(other.userMessageReminders, userMessageReminders) ||
                other.userMessageReminders == userMessageReminders) &&
            (identical(other.voiceTranscription, voiceTranscription) ||
                other.voiceTranscription == voiceTranscription));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    autoTranslation,
    blocklist,
    blocklistBehavior,
    chatPreferences,
    const DeepCollectionEquality().hash(commands),
    countMessages,
    const DeepCollectionEquality().hash(grants),
    maxMessageLength,
    pushLevel,
    quotes,
    reactions,
    replies,
    sharedLocations,
    typingEvents,
    uploads,
    urlEnrichment,
    userMessageReminders,
    voiceTranscription,
  );

  @override
  String toString() {
    return 'ConfigOverridesRequest(autoTranslation: $autoTranslation, blocklist: $blocklist, blocklistBehavior: $blocklistBehavior, chatPreferences: $chatPreferences, commands: $commands, countMessages: $countMessages, grants: $grants, maxMessageLength: $maxMessageLength, pushLevel: $pushLevel, quotes: $quotes, reactions: $reactions, replies: $replies, sharedLocations: $sharedLocations, typingEvents: $typingEvents, uploads: $uploads, urlEnrichment: $urlEnrichment, userMessageReminders: $userMessageReminders, voiceTranscription: $voiceTranscription)';
  }
}

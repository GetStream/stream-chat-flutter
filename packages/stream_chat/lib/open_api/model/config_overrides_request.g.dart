// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_overrides_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConfigOverridesRequest _$ConfigOverridesRequestFromJson(
  Map<String, dynamic> json,
) => ConfigOverridesRequest(
  autoTranslation: json['auto_translation'] == null
      ? null
      : AutoTranslationConfig.fromJson(
          json['auto_translation'] as Map<String, dynamic>,
        ),
  blocklist: json['blocklist'] as String?,
  blocklistBehavior: json['blocklist_behavior'] as BlocklistBehavior?,
  chatPreferences: json['chat_preferences'] == null
      ? null
      : ChatPreferences.fromJson(
          json['chat_preferences'] as Map<String, dynamic>,
        ),
  commands: (json['commands'] as List<dynamic>?)?.map((e) => e as String).toList(),
  countMessages: json['count_messages'] as bool?,
  grants: (json['grants'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, (e as List<dynamic>).map((e) => e as String).toList()),
  ),
  maxMessageLength: (json['max_message_length'] as num?)?.toInt(),
  pushLevel: json['push_level'] as PushLevel?,
  quotes: json['quotes'] as bool?,
  reactions: json['reactions'] as bool?,
  replies: json['replies'] as bool?,
  sharedLocations: json['shared_locations'] as bool?,
  typingEvents: json['typing_events'] as bool?,
  uploads: json['uploads'] as bool?,
  urlEnrichment: json['url_enrichment'] as bool?,
  userMessageReminders: json['user_message_reminders'] as bool?,
  voiceTranscription: json['voice_transcription'] as bool?,
);

Map<String, dynamic> _$ConfigOverridesRequestToJson(
  ConfigOverridesRequest instance,
) => <String, dynamic>{
  'auto_translation': ?instance.autoTranslation?.toJson(),
  'blocklist': ?instance.blocklist,
  'blocklist_behavior': ?instance.blocklistBehavior,
  'chat_preferences': ?instance.chatPreferences?.toJson(),
  'commands': ?instance.commands,
  'count_messages': ?instance.countMessages,
  'grants': ?instance.grants,
  'max_message_length': ?instance.maxMessageLength,
  'push_level': ?instance.pushLevel,
  'quotes': ?instance.quotes,
  'reactions': ?instance.reactions,
  'replies': ?instance.replies,
  'shared_locations': ?instance.sharedLocations,
  'typing_events': ?instance.typingEvents,
  'uploads': ?instance.uploads,
  'url_enrichment': ?instance.urlEnrichment,
  'user_message_reminders': ?instance.userMessageReminders,
  'voice_transcription': ?instance.voiceTranscription,
};

import 'package:stream_chat/stream_chat.dart';

/// Writes a [ChannelConfig] in the format the local database stores.
extension ChannelConfigData on ChannelConfig {
  /// Serializes this configuration, its commands and chat preferences
  /// included.
  ///
  /// A missing push level, chat preferences or scheduled message limit is
  /// written as null; the lead times are written in whole seconds.
  Map<String, Object?> toData() => {
    'automod': automod,
    'commands': commands.map((it) => it.toData()).toList(),
    'connect_events': connectEvents,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
    'max_message_length': maxMessageLength,
    'message_retention': messageRetention,
    'mutes': mutes,
    'reactions': reactions,
    'read_events': readEvents,
    'replies': replies,
    'search': search,
    'polls': polls,
    'push_level': pushLevel,
    'push_notifications': pushNotifications,
    'chat_preferences': chatPreferences?.toData(),
    'typing_events': typingEvents,
    'uploads': uploads,
    'url_enrichment': urlEnrichment,
    'skip_last_msg_update_for_system_msgs': skipLastMsgUpdateForSystemMsgs,
    'user_message_reminders': userMessageReminders,
    'mark_messages_pending': markMessagesPending,
    'delivery_events': deliveryEvents,
    'shared_locations': sharedLocations,
    'voice_transcription': voiceTranscription,
    'mark_types': markTypes,
    'scheduled_messages_max_per_channel': scheduledMessagesMaxPerChannel,
    'scheduled_messages_max_per_user': scheduledMessagesMaxPerUser,
    'scheduled_messages_min_lead_time_seconds': scheduledMessagesMinLeadTime?.inSeconds,
    'scheduled_messages_max_lead_time_seconds': scheduledMessagesMaxLeadTime?.inSeconds,
  };
}

/// Reads a [ChannelConfig] written by [ChannelConfigData.toData].
///
/// A missing entry reads as [ChannelConfig]'s default for it.
ChannelConfig channelConfigFromData(Map<String, Object?> data) => ChannelConfig(
  automod: data['automod'] as String? ?? 'flag',
  commands:
      (data['commands'] as List<Object?>?)?.map((it) => commandFromData(it! as Map<String, Object?>)).toList() ??
      const [],
  connectEvents: data['connect_events'] as bool? ?? false,
  createdAt: _dateFromData(data['created_at']),
  updatedAt: _dateFromData(data['updated_at']),
  maxMessageLength: (data['max_message_length'] as num?)?.toInt() ?? 0,
  messageRetention: data['message_retention'] as String? ?? '',
  mutes: data['mutes'] as bool? ?? false,
  reactions: data['reactions'] as bool? ?? false,
  readEvents: data['read_events'] as bool? ?? false,
  replies: data['replies'] as bool? ?? false,
  search: data['search'] as bool? ?? false,
  polls: data['polls'] as bool? ?? false,
  pushLevel: data['push_level'] as PushLevel?,
  pushNotifications: data['push_notifications'] as bool? ?? true,
  chatPreferences: switch (data['chat_preferences']) {
    final Map<String, Object?> preferences => chatPreferencesFromData(preferences),
    _ => null,
  },
  typingEvents: data['typing_events'] as bool? ?? false,
  uploads: data['uploads'] as bool? ?? false,
  urlEnrichment: data['url_enrichment'] as bool? ?? false,
  skipLastMsgUpdateForSystemMsgs: data['skip_last_msg_update_for_system_msgs'] as bool? ?? false,
  userMessageReminders: data['user_message_reminders'] as bool? ?? false,
  markMessagesPending: data['mark_messages_pending'] as bool? ?? false,
  deliveryEvents: data['delivery_events'] as bool? ?? false,
  sharedLocations: data['shared_locations'] as bool? ?? false,
  voiceTranscription: data['voice_transcription'] as bool? ?? false,
  markTypes: (data['mark_types'] as List<Object?>?)?.map((it) => it! as MessageMarkType).toList() ?? const [],
  scheduledMessagesMaxPerChannel: (data['scheduled_messages_max_per_channel'] as num?)?.toInt(),
  scheduledMessagesMaxPerUser: (data['scheduled_messages_max_per_user'] as num?)?.toInt(),
  scheduledMessagesMinLeadTime: _secondsFromData(data['scheduled_messages_min_lead_time_seconds']),
  scheduledMessagesMaxLeadTime: _secondsFromData(data['scheduled_messages_max_lead_time_seconds']),
);

/// Writes a [Command] in the format the local database stores.
extension CommandData on Command {
  /// Serializes this command's name, description, arguments and set.
  Map<String, Object?> toData() => {
    'name': name,
    'description': description,
    'args': args,
    'set': set,
  };
}

/// Reads a [Command] written by [CommandData.toData].
///
/// A missing description, arguments or set reads as empty, as does a set that
/// is not text.
Command commandFromData(Map<String, Object?> data) => Command(
  name: data['name']! as String,
  description: data['description'] as String? ?? '',
  args: data['args'] as String? ?? '',
  set: CommandSet(switch (data['set']) {
    final String set => set,
    _ => '',
  }),
);

/// Writes [ChatPreferences] in the format the local database stores.
extension ChatPreferencesData on ChatPreferences {
  /// Serializes these preferences, leaving out the levels that are null.
  Map<String, Object?> toData() => {
    'channel_mentions': ?channelMentions,
    'default_preference': ?defaultPreference,
    'direct_mentions': ?directMentions,
    'group_mentions': ?groupMentions,
    'here_mentions': ?hereMentions,
    'role_mentions': ?roleMentions,
    'thread_replies': ?threadReplies,
  };
}

/// Reads [ChatPreferences] written by [ChatPreferencesData.toData].
ChatPreferences chatPreferencesFromData(Map<String, Object?> data) => ChatPreferences(
  channelMentions: data['channel_mentions'] as ChatPreferenceLevel?,
  defaultPreference: data['default_preference'] as ChatPreferenceLevel?,
  directMentions: data['direct_mentions'] as ChatPreferenceLevel?,
  groupMentions: data['group_mentions'] as ChatPreferenceLevel?,
  hereMentions: data['here_mentions'] as ChatPreferenceLevel?,
  roleMentions: data['role_mentions'] as ChatPreferenceLevel?,
  threadReplies: data['thread_replies'] as ChatPreferenceLevel?,
);

DateTime? _dateFromData(Object? data) => switch (data) {
  final String date => DateTime.parse(date),
  _ => null,
};

Duration? _secondsFromData(Object? data) => switch (data) {
  final num seconds => Duration(seconds: seconds.toInt()),
  _ => null,
};

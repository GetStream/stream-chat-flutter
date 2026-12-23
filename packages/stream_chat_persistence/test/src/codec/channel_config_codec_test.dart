import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_chat_persistence/src/codec/channel_config_codec.dart';

import 'stored_format.dart';

void main() {
  ChannelConfig config({PushLevel? pushLevel, ChatPreferences? chatPreferences}) => ChannelConfig(
    automod: 'simple',
    commands: [Command(name: 'giphy', description: 'Post a random gif', args: '[text]', set: CommandSet.fun)],
    connectEvents: true,
    createdAt: DateTime.utc(2026),
    updatedAt: DateTime.utc(2026, 2),
    maxMessageLength: 5000,
    messageRetention: 'infinite',
    mutes: true,
    reactions: true,
    readEvents: true,
    replies: true,
    search: true,
    polls: true,
    pushLevel: pushLevel,
    pushNotifications: false,
    chatPreferences: chatPreferences,
    typingEvents: true,
    uploads: true,
    urlEnrichment: true,
    skipLastMsgUpdateForSystemMsgs: true,
    userMessageReminders: true,
    markMessagesPending: true,
    markTypes: const [MessageMarkType.played],
    deliveryEvents: true,
    sharedLocations: true,
    voiceTranscription: true,
    scheduledMessagesMaxPerChannel: 10,
    scheduledMessagesMaxPerUser: 100,
    scheduledMessagesMinLeadTime: const Duration(minutes: 1),
    scheduledMessagesMaxLeadTime: const Duration(days: 120),
  );

  test('ChannelConfigData.toData writes every field under its stored key', () {
    expectStored(
      config(
        pushLevel: PushLevel.directMentions,
        chatPreferences: const ChatPreferences(directMentions: ChatPreferenceLevel.all),
      ).toData(),
      {
        'automod': 'simple',
        'commands': [
          {'name': 'giphy', 'description': 'Post a random gif', 'args': '[text]', 'set': 'fun_set'},
        ],
        'connect_events': true,
        'created_at': '2026-01-01T00:00:00.000Z',
        'updated_at': '2026-02-01T00:00:00.000Z',
        'max_message_length': 5000,
        'message_retention': 'infinite',
        'mutes': true,
        'reactions': true,
        'read_events': true,
        'replies': true,
        'search': true,
        'polls': true,
        'push_level': 'direct_mentions',
        'push_notifications': false,
        'chat_preferences': {'direct_mentions': 'all'},
        'typing_events': true,
        'uploads': true,
        'url_enrichment': true,
        'skip_last_msg_update_for_system_msgs': true,
        'user_message_reminders': true,
        'mark_messages_pending': true,
        'delivery_events': true,
        'shared_locations': true,
        'voice_transcription': true,
        'mark_types': ['played'],
        'scheduled_messages_max_per_channel': 10,
        'scheduled_messages_max_per_user': 100,
        'scheduled_messages_min_lead_time_seconds': 60,
        'scheduled_messages_max_lead_time_seconds': const Duration(days: 120).inSeconds,
      },
    );
  });

  test('ChannelConfigData.toData writes a missing push level and chat preferences as null', () {
    final data = config().toData();

    expect(data, containsPair('push_level', null));
    expect(data, containsPair('chat_preferences', null));
  });

  test('channelConfigFromData reads back the configuration written by toData', () {
    final data = config(
      pushLevel: PushLevel.directMentions,
      chatPreferences: const ChatPreferences(directMentions: ChatPreferenceLevel.all),
    ).toData();

    expect(channelConfigFromData(data).toData(), data);
  });

  test('channelConfigFromData reads a missing voice transcription as off', () {
    expect(channelConfigFromData(const {}).voiceTranscription, isFalse);
  });

  test('channelConfigFromData reads the scheduled message limits', () {
    final config = channelConfigFromData({
      'scheduled_messages_max_per_channel': 10,
      'scheduled_messages_max_per_user': 100,
      'scheduled_messages_min_lead_time_seconds': 60,
      'scheduled_messages_max_lead_time_seconds': const Duration(days: 120).inSeconds,
    });

    expect(config.scheduledMessagesMaxPerChannel, 10);
    expect(config.scheduledMessagesMaxPerUser, 100);
    expect(config.scheduledMessagesMinLeadTime, const Duration(minutes: 1));
    expect(config.scheduledMessagesMaxLeadTime, const Duration(days: 120));
  });

  test('channelConfigFromData has no scheduled message limits when none are given', () {
    final config = channelConfigFromData({});

    expect(config.scheduledMessagesMaxPerChannel, isNull);
    expect(config.scheduledMessagesMaxPerUser, isNull);
    expect(config.scheduledMessagesMinLeadTime, isNull);
    expect(config.scheduledMessagesMaxLeadTime, isNull);
  });
}

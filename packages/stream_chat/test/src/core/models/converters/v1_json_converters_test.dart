import 'package:stream_chat/src/core/models/channel_config.dart';
import 'package:stream_chat/src/core/models/channel_model.dart';
import 'package:stream_chat/src/core/models/channel_mute.dart';
import 'package:stream_chat/src/core/models/chat_preferences.dart';
import 'package:stream_chat/src/core/models/command.dart';
import 'package:stream_chat/src/core/models/converters/v1_json_converters.dart';
import 'package:stream_chat/src/core/models/device.dart';
import 'package:stream_chat/src/core/models/message_mark.dart';
import 'package:stream_chat/src/core/models/push_level.dart';
import 'package:stream_chat/src/core/models/push_provider.dart';
import 'package:stream_chat/src/core/models/user.dart';
import 'package:test/test.dart';

import '../../../utils.dart';

void main() {
  test('ChannelMute.fromJson reads every channel config field from its v1 keys', () {
    final channel = _mutedChannelFromJson(const {
      'id': 'general',
      'type': 'messaging',
      'cid': 'messaging:general',
      'config': {
        'automod': 'simple',
        'commands': [
          {'name': 'giphy', 'description': 'Post a random gif', 'args': '[text]', 'set': 'fun_set'},
        ],
        'connect_events': true,
        'created_at': '2026-01-01T00:00:00Z',
        'updated_at': '2026-02-01T00:00:00Z',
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
        'scheduled_messages_max_lead_time_seconds': 10368000,
      },
    });

    final config = channel.config;
    expect(config.automod, 'simple');
    expect(config.commands.single.name, 'giphy');
    expect(config.commands.single.set, CommandSet.fun);
    expect(config.connectEvents, isTrue);
    expect(config.createdAt, DateTime.utc(2026));
    expect(config.updatedAt, DateTime.utc(2026, 2));
    expect(config.maxMessageLength, 5000);
    expect(config.messageRetention, 'infinite');
    expect(config.mutes, isTrue);
    expect(config.reactions, isTrue);
    expect(config.readEvents, isTrue);
    expect(config.replies, isTrue);
    expect(config.search, isTrue);
    expect(config.polls, isTrue);
    expect(config.pushLevel, PushLevel.directMentions);
    expect(config.pushNotifications, isFalse);
    expect(config.chatPreferences, const ChatPreferences(directMentions: ChatPreferenceLevel.all));
    expect(config.typingEvents, isTrue);
    expect(config.uploads, isTrue);
    expect(config.urlEnrichment, isTrue);
    expect(config.skipLastMsgUpdateForSystemMsgs, isTrue);
    expect(config.userMessageReminders, isTrue);
    expect(config.markMessagesPending, isTrue);
    expect(config.deliveryEvents, isTrue);
    expect(config.sharedLocations, isTrue);
    expect(config.voiceTranscription, isTrue);
    expect(config.markTypes, [MessageMarkType.played]);
    expect(config.scheduledMessagesMaxPerChannel, 10);
    expect(config.scheduledMessagesMaxPerUser, 100);
    expect(config.scheduledMessagesMinLeadTime, const Duration(minutes: 1));
    expect(config.scheduledMessagesMaxLeadTime, const Duration(days: 120));
  });

  test('ChannelMute.fromJson reads a channel config without its optional keys with the defaults', () {
    final config = _mutedChannelFromJson(const {
      'id': 'general',
      'type': 'messaging',
      'cid': 'messaging:general',
      'config': <String, Object?>{},
    }).config;

    expect(config.automod, 'flag');
    expect(config.commands, isEmpty);
    expect(config.pushNotifications, isTrue);
    expect(config.pushLevel, isNull);
    expect(config.chatPreferences, isNull);
    expect(config.maxMessageLength, 0);
    expect(config.voiceTranscription, isFalse);
    expect(config.markTypes, isEmpty);
    expect(config.scheduledMessagesMaxPerChannel, isNull);
    expect(config.scheduledMessagesMaxPerUser, isNull);
    expect(config.scheduledMessagesMinLeadTime, isNull);
    expect(config.scheduledMessagesMaxLeadTime, isNull);
  });

  test('ChannelMute.fromJson reads a channel without a config with the default config', () {
    final channel = _mutedChannelFromJson(const {'id': 'general', 'type': 'messaging', 'cid': 'messaging:general'});

    // A default config is stamped with the time it is created.
    final createdAt = DateTime.utc(2026);
    expect(
      channel.config.copyWith(createdAt: createdAt, updatedAt: createdAt),
      ChannelConfig(createdAt: createdAt, updatedAt: createdAt),
    );
  });

  test('ChannelMute.fromJson reads every member field from its v1 keys, with custom data in custom, without role', () {
    final channel = _mutedChannelFromJson(const {
      'id': 'general',
      'type': 'messaging',
      'cid': 'messaging:general',
      'members': [
        {
          'user': {'id': 'mo', 'role': 'user', 'name': 'Mo'},
          'user_id': 'mo',
          'role': 'user',
          'channel_role': 'channel_member',
          'invited': true,
          'invite_accepted_at': '2020-01-02T00:00:00Z',
          'invite_rejected_at': '2020-01-03T00:00:00Z',
          'is_moderator': true,
          'banned': true,
          'ban_expires': '2020-01-04T00:00:00Z',
          'shadow_banned': true,
          'pinned_at': '2020-01-05T00:00:00Z',
          'archived_at': '2020-01-06T00:00:00Z',
          'created_at': '2020-01-07T00:00:00Z',
          'updated_at': '2020-01-08T00:00:00Z',
          'deleted_messages': ['msg-1', 'msg-2'],
          'notifications_muted': true,
          'status': 'member',
          'ban_from_future_channels': true,
          'future_channel_ban_expires': '2020-01-09T00:00:00Z',
          'deleted_at': '2020-01-10T00:00:00Z',
          'nickname': 'Momo',
        },
      ],
    });

    final member = channel.members!.single;
    expect(member.user?.id, 'mo');
    expect(member.userId, 'mo');
    expect(member.channelRole, 'channel_member');
    expect(member.invited, isTrue);
    expect(member.inviteAcceptedAt, DateTime.utc(2020, 1, 2));
    expect(member.inviteRejectedAt, DateTime.utc(2020, 1, 3));
    expect(member.isModerator, isTrue);
    expect(member.banned, isTrue);
    expect(member.banExpires, DateTime.utc(2020, 1, 4));
    expect(member.shadowBanned, isTrue);
    expect(member.pinnedAt, DateTime.utc(2020, 1, 5));
    expect(member.archivedAt, DateTime.utc(2020, 1, 6));
    expect(member.createdAt, DateTime.utc(2020, 1, 7));
    expect(member.updatedAt, DateTime.utc(2020, 1, 8));
    expect(member.deletedMessages, ['msg-1', 'msg-2']);
    expect(member.notificationsMuted, isTrue);
    expect(member.status, 'member');
    expect(member.banFromFutureChannels, isTrue);
    expect(member.futureChannelBanExpires, DateTime.utc(2020, 1, 9));
    expect(member.deletedAt, DateTime.utc(2020, 1, 10));
    expect(member.custom, {'nickname': 'Momo'});
  });

  test('ChannelMute.fromJson reads the channel members from their v1 keys', () {
    final channel = _mutedChannelFromJson(const {
      'id': 'general',
      'type': 'messaging',
      'cid': 'messaging:general',
      'members': [
        {'user_id': 'mo', 'channel_role': 'channel_moderator'},
        {'user_id': 'jo', 'channel_role': 'channel_member'},
      ],
    });

    expect(channel.members?.map((it) => (it.userId, it.channelRole)), [
      ('mo', 'channel_moderator'),
      ('jo', 'channel_member'),
    ]);
  });

  test('ChannelMute.fromJson reads a v1 channel with its custom data at the root', () {
    final channel = _mutedChannelFromJson(jsonFixture('channel.json'));

    expect(channel.activeMemberCount, 3);
    expect(channel.custom, {
      'cats': true,
      'fruit': ['bananas', 'apples'],
    });
  });

  test('ChannelMute.fromJson reads a zero last_message_at as no date', () {
    final channel = _mutedChannelFromJson(const {
      'id': 'general',
      'type': 'messaging',
      'cid': 'messaging:general',
      'last_message_at': '0001-01-01T00:00:00Z',
    });

    expect(channel.lastMessageAt, isNull);
  });

  test('ChannelMute.fromJson reads every channel field from its v1 keys', () {
    final channel = _mutedChannelFromJson(const {
      'id': 'general',
      'type': 'messaging',
      'cid': 'messaging:general',
      'own_capabilities': ['send-message', 'read-events'],
      'created_by': {'id': 'creator'},
      'frozen': true,
      'last_message_at': '2026-03-04T00:00:00Z',
      'created_at': '2026-01-01T00:00:00Z',
      'updated_at': '2026-02-01T00:00:00Z',
      'deleted_at': '2026-03-01T00:00:00Z',
      'member_count': 2,
      'message_count': 42,
      'team': 'blue',
      'cooldown': 30,
      'filter_tags': ['support'],
      'disabled': true,
      'hidden': true,
      'muted': true,
      'blocked': true,
      'truncated_at': '2026-02-02T00:00:00Z',
      'truncated_by': {'id': 'truncator', 'name': 'Truncator'},
      'auto_translation_enabled': true,
      'auto_translation_language': 'fr',
    });

    expect(channel.ownCapabilities, [ChannelCapability.sendMessage, ChannelCapability.readEvents]);
    expect(channel.createdBy?.id, 'creator');
    expect(channel.frozen, isTrue);
    expect(channel.lastMessageAt, DateTime.utc(2026, 3, 4));
    expect(channel.createdAt, DateTime.utc(2026));
    expect(channel.updatedAt, DateTime.utc(2026, 2));
    expect(channel.deletedAt, DateTime.utc(2026, 3));
    expect(channel.memberCount, 2);
    expect(channel.messageCount, 42);
    expect(channel.team, 'blue');
    expect(channel.cooldown, 30);
    expect(channel.filterTags, ['support']);
    expect(channel.disabled, isTrue);
    expect(channel.hidden, isTrue);
    expect(channel.muted, isTrue);
    expect(channel.blocked, isTrue);
    expect(channel.truncatedAt, DateTime.utc(2026, 2, 2));
    expect(channel.truncatedBy?.id, 'truncator');
    expect(channel.truncatedBy?.name, 'Truncator');
    expect(channel.autoTranslationEnabled, isTrue);
    expect(channel.autoTranslationLanguage, 'fr');
    expect(channel.custom, isEmpty);
  });

  test('ChannelMute.fromJson leaves the channel fields the model does not carry out of its custom data', () {
    final channel = _mutedChannelFromJson(const {
      'id': 'general',
      'type': 'messaging',
      'cid': 'messaging:general',
      'hide_messages_before': '0001-01-01T00:00:00Z',
      'mute_expires_at': '2026-01-01T00:00:00Z',
      'color': 'red',
    });

    expect(channel.custom, {'color': 'red'});
  });

  test('ChannelMute.toJson writes the channel id, type, frozen flag, cooldown and custom data at the root', () {
    final mute = ChannelMute(
      user: User(id: 'mo'),
      channel: ChannelModel(cid: 'messaging:general', frozen: true, cooldown: 30, custom: const {'name': 'General'}),
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    );

    expect(mute.toJson()['channel'], {
      'id': 'general',
      'type': 'messaging',
      'frozen': true,
      'cooldown': 30,
      'name': 'General',
    });
  });

  test('ChannelMute.toJson leaves out channel custom data named like a channel field', () {
    final mute = ChannelMute(
      user: User(id: 'mo'),
      channel: ChannelModel(cid: 'messaging:general', custom: const {'id': 'custom', 'hidden': true, 'color': 'red'}),
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    );

    expect(mute.toJson()['channel'], {
      'id': 'general',
      'type': 'messaging',
      'frozen': false,
      'cooldown': 0,
      'color': 'red',
    });
  });

  test('ChannelMute.fromJson reads back the channel toJson writes', () {
    final mute = ChannelMute(
      user: User(id: 'mo'),
      channel: ChannelModel(cid: 'messaging:general', frozen: true, cooldown: 30, custom: const {'name': 'General'}),
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    );

    final channel = ChannelMute.fromJson(mute.toJson()).channel;

    expect(channel.cid, 'messaging:general');
    expect(channel.frozen, isTrue);
    expect(channel.cooldown, 30);
    expect(channel.custom, {'name': 'General'});
  });

  test('DeviceV1JsonConverter.fromJson reads a v1 device, ignoring the fields a Device does not carry', () {
    const converter = DeviceV1JsonConverter();

    final device = converter.fromJson({
      'id': 'device-id',
      'push_provider': 'firebase',
      'push_provider_name': 'staging',
      'user_id': 'user-id',
      'created_at': '2020-04-23T14:36:21.838196Z',
      'disabled': false,
    });

    expect(device, const Device(id: 'device-id', pushProvider: PushProvider.firebase));
  });

  test('DeviceV1JsonConverter.toJson writes the device under its wire keys', () {
    const converter = DeviceV1JsonConverter();

    final json = converter.toJson(const Device(id: 'device-id', pushProvider: PushProvider.apn));

    expect(json, {'id': 'device-id', 'push_provider': 'apn'});
  });

  test('DeviceV1JsonConverter.fromJson reads back what toJson writes', () {
    const converter = DeviceV1JsonConverter();

    final device = converter.fromJson(
      converter.toJson(const Device(id: 'device-id', pushProvider: PushProvider.huawei)),
    );

    expect(device, const Device(id: 'device-id', pushProvider: PushProvider.huawei));
  });
}

ChannelModel _mutedChannelFromJson(Map<String, Object?> channel) => ChannelMute.fromJson({
  'user': {'id': 'mo'},
  'channel': channel,
  'created_at': '2026-01-01T00:00:00Z',
  'updated_at': '2026-01-01T00:00:00Z',
}).channel;

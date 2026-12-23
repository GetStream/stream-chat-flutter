import 'package:stream_chat/src/core/models/chat_preferences.dart';
import 'package:stream_chat/src/core/models/push_preference.dart';
import 'package:test/test.dart';

void main() {
  group('src/models/push_preference', () {
    test('should parse json correctly', () {
      final pushPreference = PushPreference.fromJson(const {
        'chat_level': 'direct_mentions',
        'disabled_until': '2024-12-31T23:59:59Z',
      });

      expect(pushPreference.chatLevel, ChatLevel.directMentions);
      expect(
        pushPreference.disabledUntil,
        DateTime.parse('2024-12-31T23:59:59Z'),
      );
    });

    test('should parse default enum values', () {
      final pushPreference = PushPreference.fromJson(const {
        'chat_level': 'default',
      });

      expect(pushPreference.chatLevel, ChatLevel.defaultValue);
    });

    test('should parse chatPreferences', () {
      final pushPreference = PushPreference.fromJson(const {
        'chat_preferences': {
          'default_preference': 'all',
          'direct_mentions': 'none',
          'role_mentions': 'all',
        },
      });

      expect(pushPreference.chatLevel, isNull);
      expect(
        pushPreference.chatPreferences?.defaultPreference,
        ChatPreferenceLevel.all,
      );
      expect(
        pushPreference.chatPreferences?.directMentions,
        ChatPreferenceLevel.none,
      );
      expect(
        pushPreference.chatPreferences?.roleMentions,
        ChatPreferenceLevel.all,
      );
      expect(pushPreference.chatPreferences?.groupMentions, isNull);
    });

    test('should parse a quiet-hours schedule', () {
      final pushPreference = PushPreference.fromJson(const {
        'schedule': {
          'timezone': 'Europe/Amsterdam',
          'quiet_hours': [
            {
              'start': '22:00',
              'end': '07:00',
              'days': ['sat', 'sun'],
            },
          ],
        },
      });

      expect(
        pushPreference,
        const PushPreference(
          schedule: PushSchedule(
            timezone: 'Europe/Amsterdam',
            quietHours: [
              QuietHoursRule(
                start: '22:00',
                end: '07:00',
                days: [QuietHoursDay.saturday, QuietHoursDay.sunday],
              ),
            ],
          ),
        ),
      );
    });

    test('should parse a rule without days as every day', () {
      final pushPreference = PushPreference.fromJson(const {
        'schedule': {
          'timezone': 'Europe/Amsterdam',
          'quiet_hours': [
            {'start': '12:00', 'end': '13:00'},
          ],
        },
      });

      expect(pushPreference.schedule?.quietHours.single.days, isEmpty);
    });

    test('should read back the schedule it writes', () {
      const pushPreference = PushPreference(
        schedule: PushSchedule(
          timezone: 'Europe/Amsterdam',
          quietHours: [
            QuietHoursRule(start: '22:00', end: '07:00', days: [QuietHoursDay.friday]),
          ],
        ),
      );

      expect(PushPreference.fromJson(pushPreference.toJson()), pushPreference);
    });

    group('equality with quiet hours', () {
      const rule = QuietHoursRule(start: '22:00', end: '07:00', days: [QuietHoursDay.friday]);
      const preference = PushPreference(
        schedule: PushSchedule(timezone: 'Europe/Amsterdam', quietHours: [rule]),
      );

      test('differs from a preference without a schedule', () {
        expect(preference, isNot(const PushPreference()));
      });

      test('differs from a schedule in another time zone', () {
        expect(
          preference,
          isNot(
            const PushPreference(
              schedule: PushSchedule(timezone: 'UTC', quietHours: [rule]),
            ),
          ),
        );
      });

      test('differs from a rule on other days', () {
        expect(
          preference,
          isNot(
            const PushPreference(
              schedule: PushSchedule(
                timezone: 'Europe/Amsterdam',
                quietHours: [QuietHoursRule(start: '22:00', end: '07:00')],
              ),
            ),
          ),
        );
      });

      test('differs from a rule with another start', () {
        expect(
          preference,
          isNot(
            const PushPreference(
              schedule: PushSchedule(
                timezone: 'Europe/Amsterdam',
                quietHours: [
                  QuietHoursRule(start: '23:00', end: '07:00', days: [QuietHoursDay.friday]),
                ],
              ),
            ),
          ),
        );
      });

      test('differs from a rule with another end', () {
        expect(
          preference,
          isNot(
            const PushPreference(
              schedule: PushSchedule(
                timezone: 'Europe/Amsterdam',
                quietHours: [
                  QuietHoursRule(start: '22:00', end: '08:00', days: [QuietHoursDay.friday]),
                ],
              ),
            ),
          ),
        );
      });
    });
  });

  group('src/models/channel_push_preference', () {
    test('should parse json correctly', () {
      final channelPushPreference = ChannelPushPreference.fromJson(const {
        'chat_level': 'none',
        'disabled_until': '2024-12-31T23:59:59Z',
      });

      expect(channelPushPreference.chatLevel, ChatLevel.none);
      expect(
        channelPushPreference.disabledUntil,
        DateTime.parse('2024-12-31T23:59:59Z'),
      );
    });

    test('should create correctly', () {
      final channelPushPreference = ChannelPushPreference(
        chatLevel: ChatLevel.all,
        disabledUntil: DateTime.parse('2024-12-31T23:59:59Z'),
      );

      expect(channelPushPreference.chatLevel, ChatLevel.all);
      expect(
        channelPushPreference.disabledUntil,
        DateTime.parse('2024-12-31T23:59:59Z'),
      );
    });

    test('should parse chatPreferences', () {
      final channelPushPreference = ChannelPushPreference.fromJson(const {
        'chat_preferences': {
          'here_mentions': 'all',
          'channel_mentions': 'none',
        },
      });

      expect(channelPushPreference.chatLevel, isNull);
      expect(
        channelPushPreference.chatPreferences?.hereMentions,
        ChatPreferenceLevel.all,
      );
      expect(
        channelPushPreference.chatPreferences?.channelMentions,
        ChatPreferenceLevel.none,
      );
    });
  });
}

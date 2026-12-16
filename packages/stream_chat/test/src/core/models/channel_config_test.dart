import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

void main() {
  test('reads the scheduled message limits', () {
    final config = ChannelConfig.fromJson({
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

  test('has no scheduled message limits when none are given', () {
    final config = ChannelConfig.fromJson({});

    expect(config.scheduledMessagesMaxPerChannel, isNull);
    expect(config.scheduledMessagesMaxPerUser, isNull);
    expect(config.scheduledMessagesMinLeadTime, isNull);
    expect(config.scheduledMessagesMaxLeadTime, isNull);
  });

  test('writes the scheduled message lead times as seconds', () {
    final json = ChannelConfig(
      scheduledMessagesMinLeadTime: const Duration(minutes: 1),
      scheduledMessagesMaxLeadTime: const Duration(days: 120),
    ).toJson();

    expect(json['scheduled_messages_min_lead_time_seconds'], 60);
    expect(json['scheduled_messages_max_lead_time_seconds'], const Duration(days: 120).inSeconds);
  });

  test('reads whether voice recordings are transcribed automatically', () {
    final config = ChannelConfig.fromJson({'voice_transcription': true});

    expect(config.voiceTranscription, isTrue);
  });

  test('leaves voice transcription off when the config omits it', () {
    final config = ChannelConfig.fromJson({});

    expect(config.voiceTranscription, isFalse);
  });

  test('reads the message edit and delete windows', () {
    final config = ChannelConfig.fromJson({
      'message_edit_window': 900,
      'message_delete_window': const Duration(days: 2).inSeconds,
    });

    expect(config.messageEditWindow, const Duration(minutes: 15));
    expect(config.messageDeleteWindow, const Duration(days: 2));
  });

  test('has no message edit or delete window when none are given', () {
    final config = ChannelConfig.fromJson({});

    expect(config.messageEditWindow, Duration.zero);
    expect(config.messageDeleteWindow, Duration.zero);
  });

  test('writes the message edit and delete windows as seconds', () {
    final json = ChannelConfig(
      messageEditWindow: const Duration(minutes: 15),
      messageDeleteWindow: const Duration(days: 2),
    ).toJson();

    expect(json['message_edit_window'], 900);
    expect(json['message_delete_window'], const Duration(days: 2).inSeconds);
  });
}

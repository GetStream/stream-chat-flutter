import 'package:stream_core/stream_core.dart' show Standard;

import '../../../open_api/api.dart' as api;
import '../../core/models/chat_preferences.dart';
import '../../core/models/push_preference.dart';
import '../../core/models/request/push_preference_input.dart';
import '../../core/models/response/upsert_push_preferences_response.dart';
import 'channels_mapper.dart';
import 'event_users_mapper.dart';

/// Maps a [PushPreferenceInput] to the generated [api.PushPreferenceInput].
extension PushPreferenceInputMapper on PushPreferenceInput {
  /// Converts this input into an [api.PushPreferenceInput].
  api.PushPreferenceInput toRequest() => api.PushPreferenceInput(
    channelCid: channelCid,
    chatLevel: chatLevel?.let(api.PushPreferenceInputChatLevel.new),
    chatPreferences: chatPreferences?.toRequest(),
    disabledUntil: disabledUntil,
    removeDisable: removeDisable,
    schedule: schedule?.toRequest(),
    removeSchedule: removeSchedule,
  );
}

/// Maps [ChatPreferences] to the generated [api.ChatPreferencesInput].
extension ChatPreferencesRequestMapper on ChatPreferences {
  /// Converts these preferences into an [api.ChatPreferencesInput].
  api.ChatPreferencesInput toRequest() => api.ChatPreferencesInput(
    channelMentions: channelMentions?.let(api.ChatPreferencesInputChannelMentions.new),
    defaultPreference: defaultPreference?.let(api.ChatPreferencesInputDefaultPreference.new),
    directMentions: directMentions?.let(api.ChatPreferencesInputDirectMentions.new),
    groupMentions: groupMentions?.let(api.ChatPreferencesInputGroupMentions.new),
    hereMentions: hereMentions?.let(api.ChatPreferencesInputHereMentions.new),
    roleMentions: roleMentions?.let(api.ChatPreferencesInputRoleMentions.new),
    threadReplies: threadReplies?.let(api.ChatPreferencesInputThreadReplies.new),
  );
}

/// Maps a [PushSchedule] to the generated [api.PushScheduleInput].
extension PushScheduleRequestMapper on PushSchedule {
  /// Converts this schedule into an [api.PushScheduleInput].
  api.PushScheduleInput toRequest() => api.PushScheduleInput(
    timezone: timezone,
    quietHours: [for (final rule in quietHours) rule.toRequest()],
  );
}

/// Maps a [QuietHoursRule] to the generated [api.QuietHoursRuleInput].
extension QuietHoursRuleRequestMapper on QuietHoursRule {
  /// Converts this rule into an [api.QuietHoursRuleInput].
  api.QuietHoursRuleInput toRequest() => api.QuietHoursRuleInput(
    start: start,
    end: end,
    days: [for (final day in days) api.QuietHoursRuleInputDays(day)],
  );
}

/// Maps a generated [api.UpsertPushPreferencesResponse] to an
/// [UpsertPushPreferencesResponse].
extension UpsertPushPreferencesResponseMapper on api.UpsertPushPreferencesResponse {
  /// Converts this response into an [UpsertPushPreferencesResponse].
  UpsertPushPreferencesResponse toModel() => UpsertPushPreferencesResponse(
    duration: duration,
    userPreferences: {
      for (final MapEntry(:key, :value) in userPreferences.entries) key: value.toModel(),
    },
    userChannelPreferences: {
      for (final MapEntry(key: userId, value: channels) in userChannelPreferences.entries)
        userId: {
          for (final MapEntry(key: cid, value: preference) in channels.entries) cid: preference.toModel(),
        },
    },
  );
}

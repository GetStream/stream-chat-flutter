import 'package:freezed_annotation/freezed_annotation.dart';

import '../push_preference.dart';

part 'upsert_push_preferences_response.freezed.dart';

/// The push preferences a [StreamChatClient.setPushPreferences] call leaves
/// in place for the user and for each changed channel.
@freezed
class UpsertPushPreferencesResponse with _$UpsertPushPreferencesResponse {
  /// Creates a new [UpsertPushPreferencesResponse].
  const UpsertPushPreferencesResponse({
    required this.duration,
    this.userPreferences = const {},
    this.userChannelPreferences = const {},
  });

  /// How long the request took to handle, such as `4.21ms`.
  @override
  final String duration;

  /// The preferences of each user in the update, keyed by user id.
  @override
  final Map<String, PushPreference> userPreferences;

  /// The resulting preferences of each changed channel, keyed by user id and
  /// then by channel cid.
  @override
  final Map<String, Map<String, ChannelPushPreference>> userChannelPreferences;
}

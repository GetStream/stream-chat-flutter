import 'package:freezed_annotation/freezed_annotation.dart';

import '../chat_preferences.dart';
import '../push_preference.dart';

part 'push_preference_input.freezed.dart';

/// A change to the current user's push notification preferences, either for
/// the user as a whole or for one channel.
///
/// Only the values that are set change; everything left null keeps its
/// current setting.
///
/// See also:
///
///  * [StreamChatClient.setPushPreferences], which applies these changes.
@Freezed(copyWith: false)
class PushPreferenceInput with _$PushPreferenceInput {
  /// Creates a change to the current user's own push preferences.
  const PushPreferenceInput({
    this.chatLevel,
    this.chatPreferences,
    this.disabledUntil,
    this.removeDisable,
    this.schedule,
    this.removeSchedule,
  }) : channelCid = null;

  /// Creates a change to the current user's push preferences in the channel
  /// [channelCid].
  const PushPreferenceInput.channel({
    required String this.channelCid,
    this.chatLevel,
    this.chatPreferences,
    this.disabledUntil,
    this.removeDisable,
  }) : schedule = null,
       removeSchedule = null;

  /// The cid of the channel this change applies to, such as
  /// `messaging:general`, or null for a change to the user's own preferences.
  @override
  final String? channelCid;

  /// Which chat messages send a push notification.
  ///
  /// Setting it clears any [chatPreferences] already in place.
  @override
  final ChatLevel? chatLevel;

  /// Granular per-category push preferences for chat messages.
  ///
  /// Mutually exclusive with [chatLevel]: setting them clears the
  /// [chatLevel] already in place.
  @override
  final ChatPreferences? chatPreferences;

  /// The time until which push notifications are snoozed.
  @override
  final DateTime? disabledUntil;

  /// Whether to end a snooze set through [disabledUntil].
  @override
  final bool? removeDisable;

  /// Recurring quiet hours that replace the user's current schedule.
  ///
  /// Cannot be set together with [disabledUntil] on the same input, and is
  /// always null for a channel input.
  @override
  final PushSchedule? schedule;

  /// Whether to clear the user's quiet-hours schedule.
  ///
  /// Always null for a channel input.
  @override
  final bool? removeSchedule;
}

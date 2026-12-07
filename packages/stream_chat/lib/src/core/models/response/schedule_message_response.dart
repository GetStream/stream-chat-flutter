import 'package:freezed_annotation/freezed_annotation.dart';

import '../message.dart';
import '../scheduled_message.dart';

part 'schedule_message_response.freezed.dart';

/// The result of scheduling a message.
///
/// See also:
///
///  * [StreamChatClient.scheduleMessage] and [Channel.scheduleMessage], which
///    return it.
@freezed
class ScheduleMessageResponse with _$ScheduleMessageResponse {
  /// Creates a new [ScheduleMessageResponse].
  const ScheduleMessageResponse({
    required this.duration,
    required this.message,
    this.scheduledMessage,
  });

  /// How long the request took to handle, such as `4.21ms`.
  @override
  final String duration;

  /// The message that was scheduled, or sent right away.
  ///
  /// When [scheduledMessage] is set, this is a preview of what will be sent
  /// and is not in the channel yet.
  @override
  final Message message;

  /// The scheduled message, as stored.
  ///
  /// Null when the message was sent right away, because its time had passed.
  @override
  final ScheduledMessage? scheduledMessage;
}

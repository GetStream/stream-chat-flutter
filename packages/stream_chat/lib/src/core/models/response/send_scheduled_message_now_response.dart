import 'package:freezed_annotation/freezed_annotation.dart';

import '../scheduled_message.dart';

part 'send_scheduled_message_now_response.freezed.dart';

/// The result of sending a scheduled message right away.
///
/// See also:
///
///  * [StreamChatClient.sendScheduledMessageNow], which returns it.
@freezed
class SendScheduledMessageNowResponse with _$SendScheduledMessageNowResponse {
  /// Creates a new [SendScheduledMessageNowResponse].
  const SendScheduledMessageNowResponse({
    required this.duration,
    required this.scheduledMessage,
  });

  /// How long the request took to handle, such as `4.21ms`.
  @override
  final String duration;

  /// The scheduled message being sent.
  ///
  /// It can still be waiting to go out; an [EventType.scheduledMessageSent]
  /// event follows once it has been sent.
  @override
  final ScheduledMessage scheduledMessage;
}

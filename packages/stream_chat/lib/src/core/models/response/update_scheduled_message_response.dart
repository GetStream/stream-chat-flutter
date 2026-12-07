import 'package:freezed_annotation/freezed_annotation.dart';

import '../scheduled_message.dart';

part 'update_scheduled_message_response.freezed.dart';

/// The result of editing or rescheduling a scheduled message.
///
/// See also:
///
///  * [StreamChatClient.updateScheduledMessage] and
///    [StreamChatClient.rescheduleMessage], which return it.
@freezed
class UpdateScheduledMessageResponse with _$UpdateScheduledMessageResponse {
  /// Creates a new [UpdateScheduledMessageResponse].
  const UpdateScheduledMessageResponse({
    required this.duration,
    required this.scheduledMessage,
  });

  /// How long the request took to handle, such as `4.21ms`.
  @override
  final String duration;

  /// The scheduled message as saved.
  @override
  final ScheduledMessage scheduledMessage;
}

import 'package:freezed_annotation/freezed_annotation.dart';

import '../scheduled_message.dart';

part 'delete_scheduled_message_response.freezed.dart';

/// The result of deleting a scheduled message.
///
/// See also:
///
///  * [StreamChatClient.deleteScheduledMessage], which returns it.
@freezed
class DeleteScheduledMessageResponse with _$DeleteScheduledMessageResponse {
  /// Creates a new [DeleteScheduledMessageResponse].
  const DeleteScheduledMessageResponse({
    required this.duration,
    required this.scheduledMessage,
  });

  /// How long the request took to handle, such as `4.21ms`.
  @override
  final String duration;

  /// The scheduled message deleted, with the status it had then.
  @override
  final ScheduledMessage scheduledMessage;
}

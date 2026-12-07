import 'package:freezed_annotation/freezed_annotation.dart';

import '../scheduled_message.dart';

part 'query_scheduled_messages_response.freezed.dart';

/// One page of the current user's scheduled messages matching a query.
///
/// See also:
///
///  * [StreamChatClient.queryScheduledMessages], which returns it.
@freezed
class QueryScheduledMessagesResponse with _$QueryScheduledMessagesResponse {
  /// Creates a new [QueryScheduledMessagesResponse].
  const QueryScheduledMessagesResponse({
    required this.duration,
    required this.scheduledMessages,
    this.next,
  });

  /// How long the request took to handle, such as `4.21ms`.
  @override
  final String duration;

  /// The scheduled messages on this page.
  @override
  final List<ScheduledMessage> scheduledMessages;

  /// The cursor for the next page, or null on the last page.
  @override
  final String? next;
}

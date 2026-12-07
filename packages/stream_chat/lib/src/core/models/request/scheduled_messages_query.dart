/// @docImport '../response/query_scheduled_messages_response.dart';
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../scheduled_message.dart';

part 'scheduled_messages_query.freezed.dart';

/// A query for a page of the current user's scheduled messages.
///
/// The page lists the scheduled and sending ones first, then the failed ones,
/// each by [ScheduledMessage.scheduledAt].
///
/// ```dart
/// const query = ScheduledMessagesQuery(
///   cid: 'messaging:general',
///   statuses: [ScheduledMessageStatus.failed],
///   limit: 25,
/// );
///
/// final page = await client.queryScheduledMessages(query: query);
/// if (page case Success(data: QueryScheduledMessagesResponse(:final next?))) {
///   await client.queryScheduledMessages(query: query.copyWith(next: next));
/// }
/// ```
@freezed
class ScheduledMessagesQuery with _$ScheduledMessagesQuery {
  /// Creates a query for a page of the current user's scheduled messages.
  const ScheduledMessagesQuery({
    this.cid,
    this.statuses,
    this.limit,
    this.next,
  });

  /// The channel to list scheduled messages from, or null for every channel.
  @override
  final String? cid;

  /// The statuses the listed ones have, or null for any status.
  ///
  /// A status is one of [ScheduledMessageStatus.scheduled],
  /// [ScheduledMessageStatus.sending] and [ScheduledMessageStatus.failed].
  @override
  final List<ScheduledMessageStatus>? statuses;

  /// The number of scheduled messages in the page, from 1 to 100.
  @override
  final int? limit;

  /// The cursor of the page to get, or null for the first page.
  ///
  /// Taken from [QueryScheduledMessagesResponse.next] of the previous page.
  @override
  final String? next;
}

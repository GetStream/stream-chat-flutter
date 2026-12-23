import 'package:stream_core/stream_core.dart' show PatternMatching, Result;

import '../../open_api/api.dart' as api;
import '../core/models/message.dart';
import '../core/models/request/scheduled_messages_query.dart';
import '../core/models/response/delete_scheduled_message_response.dart';
import '../core/models/response/query_scheduled_messages_response.dart';
import '../core/models/response/schedule_message_response.dart';
import '../core/models/response/send_scheduled_message_now_response.dart';
import '../core/models/response/update_scheduled_message_response.dart';
import 'mapper/messages_mapper.dart';
import 'mapper/scheduled_messages_mapper.dart';

/// Repository dedicated to the current user's scheduled messages.
class ScheduledMessagesRepository {
  /// Creates a new scheduled messages repository.
  const ScheduledMessagesRepository(this._api);

  final api.DefaultApi _api;

  /// Schedules [message] to be sent to the channel [channelId] of
  /// [channelType] at [scheduledAt].
  ///
  /// If [skipPush] is true, no push notification is sent for it. If
  /// [skipEnrichUrl] is true, the links in its text get no preview.
  Future<Result<ScheduleMessageResponse>> scheduleMessage(
    String channelId,
    String channelType,
    Message message,
    DateTime scheduledAt, {
    bool skipPush = false,
    bool skipEnrichUrl = false,
  }) async {
    final result = await _api.sendMessage(
      type: channelType,
      id: channelId,
      sendMessageRequest: api.SendMessageRequest(
        message: message.toRequest(),
        scheduledAt: scheduledAt,
        skipPush: skipPush,
        skipEnrichUrl: skipEnrichUrl,
      ),
    );

    return result.map((response) => response.toScheduleMessageResponse());
  }

  /// Fetches the page of the current user's scheduled messages that [query]
  /// describes.
  Future<Result<QueryScheduledMessagesResponse>> queryScheduledMessages(ScheduledMessagesQuery query) async {
    final result = await _api.queryScheduledMessages(queryScheduledMessagesRequest: query.toRequest());

    return result.map((response) => response.toModel());
  }

  /// Changes the scheduled message [id], replacing its message with [message]
  /// and moving it to [scheduledAt], whichever of them are given.
  Future<Result<UpdateScheduledMessageResponse>> updateScheduledMessage(
    String id, {
    Message? message,
    DateTime? scheduledAt,
  }) async {
    final result = await _api.updateScheduledMessage(
      id: id,
      updateScheduledMessageRequest: api.UpdateScheduledMessageRequest(
        message: message?.toRequest(),
        scheduledAt: scheduledAt,
      ),
    );

    return result.map((response) => response.toModel());
  }

  /// Deletes the scheduled message [id] before it is sent.
  Future<Result<DeleteScheduledMessageResponse>> deleteScheduledMessage(String id) async {
    final result = await _api.deleteScheduledMessage(id: id);

    return result.map((response) => response.toModel());
  }

  /// Sends the scheduled message [id] right away.
  Future<Result<SendScheduledMessageNowResponse>> sendScheduledMessageNow(String id) async {
    final result = await _api.sendScheduledMessageNow(id: id);

    return result.map((response) => response.toModel());
  }
}

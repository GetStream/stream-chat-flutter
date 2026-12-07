import '../../../open_api/api.dart' as api;
import '../../core/models/channel_model.dart';
import '../../core/models/location.dart';
import '../../core/models/message.dart';
import '../../core/models/request/scheduled_messages_query.dart';
import '../../core/models/response/delete_scheduled_message_response.dart';
import '../../core/models/response/query_scheduled_messages_response.dart';
import '../../core/models/response/schedule_message_response.dart';
import '../../core/models/response/send_scheduled_message_now_response.dart';
import '../../core/models/response/update_scheduled_message_response.dart';
import '../../core/models/scheduled_message.dart';
import '../../core/models/user.dart';
import '../../core/util/message_decoding.dart';
import 'attachments_mapper.dart';
import 'channels_mapper.dart';
import 'messages_mapper.dart';
import 'users_mapper.dart';

/// Maps a generated [api.SendMessageResponse] that scheduled a message to a
/// [ScheduleMessageResponse].
extension ScheduleMessageResponseMapper on api.SendMessageResponse {
  /// Converts this response into a [ScheduleMessageResponse].
  ScheduleMessageResponse toScheduleMessageResponse() => ScheduleMessageResponse(
    duration: duration,
    message: message.toModel(),
    scheduledMessage: scheduledMessage?.toModel(),
  );
}

/// Maps a generated [api.QueryScheduledMessagesResponse] to a
/// [QueryScheduledMessagesResponse].
extension QueryScheduledMessagesResponseMapper on api.QueryScheduledMessagesResponse {
  /// Converts this response into a [QueryScheduledMessagesResponse].
  QueryScheduledMessagesResponse toModel() => QueryScheduledMessagesResponse(
    duration: duration,
    scheduledMessages: [for (final scheduledMessage in scheduledMessages) scheduledMessage.toModel()],
    next: next,
  );
}

/// Maps a generated [api.UpdateScheduledMessageResponse] to an
/// [UpdateScheduledMessageResponse].
extension UpdateScheduledMessageResponseMapper on api.UpdateScheduledMessageResponse {
  /// Converts this response into an [UpdateScheduledMessageResponse].
  UpdateScheduledMessageResponse toModel() => UpdateScheduledMessageResponse(
    duration: duration,
    scheduledMessage: scheduledMessage.toModel(),
  );
}

/// Maps a generated [api.DeleteScheduledMessageResponse] to a
/// [DeleteScheduledMessageResponse].
extension DeleteScheduledMessageResponseMapper on api.DeleteScheduledMessageResponse {
  /// Converts this response into a [DeleteScheduledMessageResponse].
  DeleteScheduledMessageResponse toModel() => DeleteScheduledMessageResponse(
    duration: duration,
    scheduledMessage: scheduledMessage.toModel(),
  );
}

/// Maps a generated [api.SendScheduledMessageNowResponse] to a
/// [SendScheduledMessageNowResponse].
extension SendScheduledMessageNowResponseMapper on api.SendScheduledMessageNowResponse {
  /// Converts this response into a [SendScheduledMessageNowResponse].
  SendScheduledMessageNowResponse toModel() => SendScheduledMessageNowResponse(
    duration: duration,
    scheduledMessage: scheduledMessage.toModel(),
  );
}

/// Maps a [ScheduledMessagesQuery] to the generated
/// [api.QueryScheduledMessagesRequest].
extension ScheduledMessagesQueryMapper on ScheduledMessagesQuery {
  /// Converts this query into the request that runs it.
  ///
  /// The filter is left out when it names no channel and no status.
  api.QueryScheduledMessagesRequest toRequest() => api.QueryScheduledMessagesRequest(
    filter: switch ((cid, statuses)) {
      (null, null) => null,
      _ => api.ScheduledMessagesFilter(
        cid: cid,
        status: statuses?.map(api.ScheduledMessageQueryStatus.new).toList(),
      ),
    },
    limit: limit,
    next: next,
  );
}

/// Maps a generated [api.ScheduledMessageResponse] to a [ScheduledMessage].
extension ScheduledMessageResponseMapper on api.ScheduledMessageResponse {
  /// Converts this response into a [ScheduledMessage].
  ///
  /// Its message takes the ID, the sender and the times of the scheduled
  /// message, as [ScheduledMessage.message] describes.
  ScheduledMessage toModel() {
    final sender = user.toModel();

    return ScheduledMessage(
      id: id,
      cid: cid,
      channel: channel?.toModel(),
      user: sender,
      message: message.toModel().copyWith(
        id: id,
        user: sender,
        createdAt: scheduledAt,
        updatedAt: updatedAt,
      ),
      scheduledAt: scheduledAt,
      status: ScheduledMessageStatus(status),
      failure: _failure,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  // Only a failed one has a failure, and one without a reason failed to send.
  ScheduledMessageFailure? get _failure {
    if (status != api.ScheduledMessageStatus.failed) return null;

    return .sendingFailed(
      reason: switch (failureReason) {
        final reason? => ScheduledMessageSendingFailureReason(reason),
        null => null,
      },
    );
  }
}

/// Maps a generated [api.ScheduledMessageChannelResponse] to a [ChannelModel].
extension ScheduledMessageChannelResponseMapper on api.ScheduledMessageChannelResponse {
  /// Converts this summary into a [ChannelModel] carrying its member count,
  /// the members it lists, and the name and image it has.
  ChannelModel toModel() => ChannelModel(
    id: id,
    type: type,
    cid: cid,
    memberCount: memberCount,
    members: [for (final member in members) member.toModel()],
    custom: {
      if (name case final name?) 'name': name,
      if (image case final image?) 'image': image,
    },
  );
}

/// Maps a generated [api.ScheduledMessageContentResponse] to a [Message].
extension ScheduledMessageContentResponseMapper on api.ScheduledMessageContentResponse {
  /// Converts this content into a [Message].
  ///
  /// A mentioned user carries only its ID.
  Message toModel() => Message(
    text: text,
    type: type ?? MessageType.regular,
    attachments: [for (final attachment in attachments ?? const <api.Attachment>[]) attachment.toModel()],
    mentionedChannel: mentionedChannel,
    mentionedGroupIds: mentionedGroupIds,
    mentionedHere: mentionedHere,
    mentionedRoles: mentionedRoles,
    mentionedUsers: [for (final id in mentionedUsers ?? const <String>[]) User(id: id)],
    silent: silent ?? false,
    parentId: parentId,
    quotedMessageId: quotedMessageId,
    quotedMessage: quotedMessage?.toModel(),
    showInChannel: showInChannel,
    pinned: pinned ?? false,
    pinExpires: pinExpires,
    pollId: pollId,
    custom: custom,
    restrictedVisibility: restrictedVisibility,
    sharedLocation: switch (sharedLocation) {
      final location? => Location(
        latitude: location.latitude ?? 0,
        longitude: location.longitude ?? 0,
        createdByDeviceId: location.createdByDeviceId,
        endAt: location.endAt,
      ),
      null => null,
    },
    html: html,
    mml: mml,
  ).withDerivedState();
}

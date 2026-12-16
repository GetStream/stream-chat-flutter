/// @docImport '../models/channel_model.dart';
library;

import 'dart:convert';

import '../http/stream_http_client.dart';
import '../models/channel_state.dart';
import '../models/event.dart';
import '../models/filter.dart';
import '../models/message.dart';
import '../models/message_delivery.dart';
import 'requests.dart';
import 'responses.dart';
import 'sort_order.dart';

/// Defines the api dedicated to channel operations
class ChannelApi {
  /// Initialize a new channel api
  ChannelApi(this._client);

  final StreamHttpClient _client;

  String _getChannelUrl(String channelId, String channelType) => '/channels/$channelType/$channelId';

  /// Queries a channel's messages, members and other fields.
  ///
  /// If [includeScheduledMessages] is true, the result's
  /// [ChannelState.scheduledMessages] lists the current user's scheduled
  /// messages in the channel, thread replies included.
  Future<ChannelState> queryChannel(
    String channelType, {
    bool state = true,
    bool watch = false,
    bool presence = false,
    String? channelId,
    Map<String, Object?>? channelData,
    PaginationParams? messagesPagination,
    PaginationParams? membersPagination,
    PaginationParams? watchersPagination,
    bool includeScheduledMessages = false,
  }) async {
    var channelPath = '/channels/$channelType';
    if (channelId != null) channelPath = '$channelPath/$channelId';
    final response = await _client.post(
      '$channelPath/query',
      data: {
        'state': state,
        'watch': watch,
        'presence': presence,
        if (channelData != null) 'data': channelData,
        if (messagesPagination != null) 'messages': messagesPagination,
        if (membersPagination != null) 'members': membersPagination,
        if (watchersPagination != null) 'watchers': watchersPagination,
        if (includeScheduledMessages) 'include_scheduled_messages': true,
      },
    );
    return ChannelState.fromJson(response.data);
  }

  /// Requests channels with a given query from the API.
  ///
  /// Either an inline [filter]/[sort] pair or a [predefinedFilter] identifier
  /// (optionally interpolated with [filterValues] and [sortValues]) can be
  /// provided. With a predefined filter, the filter and sort it stands for are
  /// returned on [QueryChannelsResponse].
  ///
  /// If [includeScheduledMessages] is true, each returned channel's
  /// [ChannelState.scheduledMessages] lists the current user's scheduled
  /// messages in it, thread replies included.
  ///
  /// If [includeActiveMemberCount] is true, each returned channel has its
  /// [ChannelModel.activeMemberCount] set.
  Future<QueryChannelsResponse> queryChannels({
    Filter? filter,
    SortOrder<ChannelState>? sort,
    String? predefinedFilter,
    Map<String, Object?>? filterValues,
    Map<String, Object?>? sortValues,
    int? memberLimit,
    int? messageLimit,
    bool state = true,
    bool watch = true,
    bool presence = false,
    bool includeScheduledMessages = false,
    bool includeActiveMemberCount = false,
    PaginationParams paginationParams = const PaginationParams(),
  }) async {
    final response = await _client.get(
      '/channels',
      queryParameters: {
        'payload': jsonEncode({
          // default options
          'state': state,
          'watch': watch,
          'presence': presence,

          // passed options
          if (sort != null) 'sort': sort,
          if (filter != null) 'filter_conditions': filter,
          if (predefinedFilter != null) 'predefined_filter': predefinedFilter,
          if (filterValues != null) 'filter_values': filterValues,
          if (sortValues != null) 'sort_values': sortValues,
          if (memberLimit != null) 'member_limit': memberLimit,
          if (messageLimit != null) 'message_limit': messageLimit,
          if (includeScheduledMessages) 'include_scheduled_messages': true,
          if (includeActiveMemberCount) 'include_active_member_count': true,

          // pagination
          ...paginationParams.toJson(),
        }),
      },
    );
    return QueryChannelsResponse.fromJson(response.data);
  }

  /// Mark all channels for this user as read
  Future<EmptyResponse> markAllRead() async {
    final response = await _client.post('/channels/read', data: {});
    return EmptyResponse.fromJson(response.data);
  }

  /// Replaces the [channelId] of type [ChannelType] data with [data]
  Future<UpdateChannelResponse> updateChannel(
    String channelId,
    String channelType,
    Map<String, Object?> data, {
    Message? message,
  }) async {
    final response = await _client.post(
      _getChannelUrl(channelId, channelType),
      data: {
        'data': data,
        if (message != null) 'message': message.copyWith(updatedAt: DateTime.now()),
      },
    );
    return UpdateChannelResponse.fromJson(response.data);
  }

  /// Updates the [channelId] of type [ChannelType] data with [data]
  Future<PartialUpdateChannelResponse> updateChannelPartial(
    String channelId,
    String channelType, {
    Map<String, Object?>? set,
    List<String>? unset,
  }) async {
    final response = await _client.patch(
      _getChannelUrl(channelId, channelType),
      data: {
        if (set != null) 'set': set,
        if (unset != null) 'unset': unset,
      },
    );
    return PartialUpdateChannelResponse.fromJson(response.data);
  }

  /// Enable slowdown
  Future<PartialUpdateChannelResponse> enableSlowdown(
    String channelId,
    String channelType,
    int cooldown,
  ) async {
    final response = await updateChannelPartial(
      channelId,
      channelType,
      set: {
        'cooldown': cooldown,
      },
    );
    return response;
  }

  /// Disable slowdown
  Future<PartialUpdateChannelResponse> disableSlowdown(
    String channelId,
    String channelType,
  ) async {
    final response = await updateChannelPartial(
      channelId,
      channelType,
      set: {
        'cooldown': 0,
      },
    );
    return response;
  }

  /// Accept invitation to the channel
  Future<AcceptInviteResponse> acceptChannelInvite(
    String channelId,
    String channelType, {
    Message? message,
  }) async {
    final response = await _client.post(
      _getChannelUrl(channelId, channelType),
      data: {
        'accept_invite': true,
        'message': message,
      },
    );
    return AcceptInviteResponse.fromJson(response.data);
  }

  /// Reject invitation to the channel
  Future<RejectInviteResponse> rejectChannelInvite(
    String channelId,
    String channelType, {
    Message? message,
  }) async {
    final response = await _client.post(
      _getChannelUrl(channelId, channelType),
      data: {
        'reject_invite': true,
        'message': message,
      },
    );
    return RejectInviteResponse.fromJson(response.data);
  }

  /// Invite members to the channel
  Future<InviteMembersResponse> inviteChannelMembers(
    String channelId,
    String channelType,
    List<String> memberIds, {
    Message? message,
  }) async {
    final response = await _client.post(
      _getChannelUrl(channelId, channelType),
      data: {
        'invites': memberIds,
        'message': message,
      },
    );
    return InviteMembersResponse.fromJson(response.data);
  }

  /// Add members to the channel
  Future<AddMembersResponse> addMembers(
    String channelId,
    String channelType,
    List<String> memberIds, {
    Message? message,
    bool hideHistory = false,
    DateTime? hideHistoryBefore,
  }) async {
    final response = await _client.post(
      _getChannelUrl(channelId, channelType),
      data: {
        'add_members': memberIds,
        if (message != null) 'message': message,
        // [hideHistoryBefore] takes precedence over [hideHistory]
        ...switch (hideHistoryBefore?.toUtc().toIso8601String()) {
          final hideBefore? => {'hide_history_before': hideBefore},
          _ => {'hide_history': hideHistory},
        },
      },
    );
    return AddMembersResponse.fromJson(response.data);
  }

  /// Remove members from the channel
  Future<RemoveMembersResponse> removeMembers(
    String channelId,
    String channelType,
    List<String> memberIds, {
    Message? message,
  }) async {
    final response = await _client.post(
      _getChannelUrl(channelId, channelType),
      data: {
        'remove_members': memberIds,
        'message': message,
      },
    );
    return RemoveMembersResponse.fromJson(response.data);
  }

  /// Send an event on this channel
  Future<EmptyResponse> sendEvent(
    String channelId,
    String channelType,
    Event event,
  ) async {
    final response = await _client.post(
      '${_getChannelUrl(channelId, channelType)}/event',
      data: {'event': event},
    );
    return EmptyResponse.fromJson(response.data);
  }

  /// Delete this channel. Messages are permanently removed.
  Future<EmptyResponse> deleteChannel(
    String channelId,
    String channelType,
  ) async {
    final response = await _client.delete(
      _getChannelUrl(channelId, channelType),
    );
    return EmptyResponse.fromJson(response.data);
  }

  /// Removes all messages from the channel
  Future<EmptyResponse> truncateChannel(
    String channelId,
    String channelType, {
    Message? message,
    bool? skipPush,
    DateTime? truncatedAt,
  }) async {
    final response = await _client.post(
      '${_getChannelUrl(channelId, channelType)}/truncate',
      data: {
        if (message != null) 'message': message,
        if (skipPush != null) 'skip_push': skipPush,
        if (truncatedAt != null) 'truncated_at': truncatedAt.toUtc().toIso8601String(),
      },
    );
    return EmptyResponse.fromJson(response.data);
  }

  /// Hides the channel from [StreamChatClient.queryChannels] for the user
  /// until a message is added If [clearHistory] is set to true - all messages
  /// will be removed for the user
  Future<EmptyResponse> hideChannel(
    String channelId,
    String channelType, {
    bool clearHistory = false,
  }) async {
    final response = await _client.post(
      '${_getChannelUrl(channelId, channelType)}/hide',
      data: {'clear_history': clearHistory},
    );
    return EmptyResponse.fromJson(response.data);
  }

  /// Removes the hidden status for the channel
  Future<EmptyResponse> showChannel(
    String channelId,
    String channelType,
  ) async {
    final response = await _client.post(
      '${_getChannelUrl(channelId, channelType)}/show',
      data: {},
    );
    return EmptyResponse.fromJson(response.data);
  }

  /// Mark [channelId] of type [channelType] all messages as read
  /// Optionally provide a [messageId] if you want to mark channel as
  /// read from particular message onwards
  Future<EmptyResponse> markRead(
    String channelId,
    String channelType, {
    String? messageId,
  }) async {
    final response = await _client.post(
      '${_getChannelUrl(channelId, channelType)}/read',
      data: {if (messageId != null) 'message_id': messageId},
    );
    return EmptyResponse.fromJson(response.data);
  }

  /// Marks the channel as unread, from [messageId] onwards or as a whole.
  ///
  /// With a [messageId], that message and every newer one become unread.
  /// Without one, the whole channel is marked as unread with no unread count.
  Future<EmptyResponse> markUnread(
    String channelId,
    String channelType, [
    String? messageId,
  ]) async {
    final response = await _client.post(
      '${_getChannelUrl(channelId, channelType)}/unread',
      data: {'message_id': ?messageId},
    );
    return EmptyResponse.fromJson(response.data);
  }

  /// Marks the channel as unread by a given [timestamp].
  ///
  /// All messages after the provided timestamp will be marked as unread.
  Future<EmptyResponse> markUnreadByTimestamp(
    String channelId,
    String channelType,
    DateTime timestamp,
  ) async {
    final response = await _client.post(
      '${_getChannelUrl(channelId, channelType)}/unread',
      data: {'message_timestamp': timestamp.toUtc().toIso8601String()},
    );
    return EmptyResponse.fromJson(response.data);
  }

  /// Mark the provided [threadId] of the channel as read.
  Future<EmptyResponse> markThreadRead(
    String channelId,
    String channelType,
    String threadId,
  ) async {
    final response = await _client.post(
      '${_getChannelUrl(channelId, channelType)}/read',
      data: {'thread_id': threadId},
    );
    return EmptyResponse.fromJson(response.data);
  }

  /// Mark the provided [threadId] of the channel as unread.
  Future<EmptyResponse> markThreadUnread(
    String channelId,
    String channelType,
    String threadId,
  ) async {
    final response = await _client.post(
      '${_getChannelUrl(channelId, channelType)}/unread',
      data: {'thread_id': threadId},
    );
    return EmptyResponse.fromJson(response.data);
  }

  /// Stop watching the channel
  Future<EmptyResponse> stopWatching(
    String channelId,
    String channelType,
  ) async {
    final response = await _client.post(
      '${_getChannelUrl(channelId, channelType)}/stop-watching',
      data: {},
    );
    return EmptyResponse.fromJson(response.data);
  }

  /// Updates some of the member data
  Future<PartialUpdateMemberResponse> updateMemberPartial({
    required String channelId,
    required String channelType,
    Map<String, Object?>? set,
    List<String>? unset,
  }) async {
    final response = await _client.patch(
      // Note: user_id is not required for client side Apis as it can be fetched
      // directly from the user token but, for the api path is built with it
      // so we need to pass it as a placeholder.
      '${_getChannelUrl(channelId, channelType)}/member/{user_id}',
      data: {
        if (set != null) 'set': set,
        if (unset != null) 'unset': unset,
      },
    );
    return PartialUpdateMemberResponse.fromJson(response.data);
  }

  /// Sends delivery receipts for the latest messages in multiple channels.
  ///
  /// Accepts up to 100 channels per call.
  Future<EmptyResponse> markChannelsDelivered(
    List<MessageDelivery> deliveries,
  ) async {
    final response = await _client.post(
      '/channels/delivered',
      data: jsonEncode({
        'latest_delivered_messages': deliveries,
      }),
    );
    return EmptyResponse.fromJson(response.data);
  }
}

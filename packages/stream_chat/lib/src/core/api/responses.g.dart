// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'responses.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorResponse _$ErrorResponseFromJson(Map<String, dynamic> json) => ErrorResponse()
  ..duration = json['duration'] as String?
  ..code = (json['code'] as num?)?.toInt()
  ..message = json['message'] as String?
  ..statusCode = (json['StatusCode'] as num?)?.toInt()
  ..moreInfo = json['more_info'] as String?;

Map<String, dynamic> _$ErrorResponseToJson(ErrorResponse instance) => <String, dynamic>{
  'duration': instance.duration,
  'code': instance.code,
  'message': instance.message,
  'StatusCode': instance.statusCode,
  'more_info': instance.moreInfo,
};

SyncResponse _$SyncResponseFromJson(Map<String, dynamic> json) => SyncResponse()
  ..duration = json['duration'] as String?
  ..events = (json['events'] as List<dynamic>?)?.map((e) => Event.fromJson(e as Map<String, dynamic>)).toList() ?? [];

QueryChannelsResponse _$QueryChannelsResponseFromJson(
  Map<String, dynamic> json,
) => QueryChannelsResponse()
  ..duration = json['duration'] as String?
  ..channels =
      (json['channels'] as List<dynamic>?)?.map((e) => ChannelState.fromJson(e as Map<String, dynamic>)).toList() ?? []
  ..predefinedFilter = json['predefined_filter'] == null
      ? null
      : PredefinedFilter.fromJson(
          json['predefined_filter'] as Map<String, dynamic>,
        );

TranslateMessageResponse _$TranslateMessageResponseFromJson(
  Map<String, dynamic> json,
) => TranslateMessageResponse()
  ..duration = json['duration'] as String?
  ..message = Message.fromJson(json['message'] as Map<String, dynamic>);

TranscribeMessageResponse _$TranscribeMessageResponseFromJson(
  Map<String, dynamic> json,
) => TranscribeMessageResponse()
  ..duration = json['duration'] as String?
  ..message = json['message'] == null ? null : Message.fromJson(json['message'] as Map<String, dynamic>);

QueryMembersResponse _$QueryMembersResponseFromJson(
  Map<String, dynamic> json,
) => QueryMembersResponse()
  ..duration = json['duration'] as String?
  ..members =
      (json['members'] as List<dynamic>?)?.map((e) => Member.fromJson(e as Map<String, dynamic>)).toList() ?? [];

PartialUpdateMemberResponse _$PartialUpdateMemberResponseFromJson(
  Map<String, dynamic> json,
) => PartialUpdateMemberResponse()
  ..duration = json['duration'] as String?
  ..channelMember = Member.fromJson(
    json['channel_member'] as Map<String, dynamic>,
  );

QueryUsersResponse _$QueryUsersResponseFromJson(Map<String, dynamic> json) => QueryUsersResponse()
  ..duration = json['duration'] as String?
  ..users = (json['users'] as List<dynamic>?)?.map((e) => User.fromJson(e as Map<String, dynamic>)).toList() ?? [];

QueryBannedUsersResponse _$QueryBannedUsersResponseFromJson(
  Map<String, dynamic> json,
) => QueryBannedUsersResponse()
  ..duration = json['duration'] as String?
  ..bans = (json['bans'] as List<dynamic>?)?.map((e) => BannedUser.fromJson(e as Map<String, dynamic>)).toList() ?? [];

QueryReactionsResponse _$QueryReactionsResponseFromJson(
  Map<String, dynamic> json,
) => QueryReactionsResponse()
  ..duration = json['duration'] as String?
  ..reactions =
      (json['reactions'] as List<dynamic>?)?.map((e) => Reaction.fromJson(e as Map<String, dynamic>)).toList() ?? []
  ..next = json['next'] as String?;

QueryRepliesResponse _$QueryRepliesResponseFromJson(
  Map<String, dynamic> json,
) => QueryRepliesResponse()
  ..duration = json['duration'] as String?
  ..messages =
      (json['messages'] as List<dynamic>?)?.map((e) => Message.fromJson(e as Map<String, dynamic>)).toList() ?? [];

ListDevicesResponse _$ListDevicesResponseFromJson(Map<String, dynamic> json) => ListDevicesResponse()
  ..duration = json['duration'] as String?
  ..devices =
      (json['devices'] as List<dynamic>?)?.map((e) => Device.fromJson(e as Map<String, dynamic>)).toList() ?? [];

SendAttachmentResponse _$SendAttachmentResponseFromJson(
  Map<String, dynamic> json,
) => SendAttachmentResponse()
  ..duration = json['duration'] as String?
  ..file = json['file'] as String?;

SendFileResponse _$SendFileResponseFromJson(Map<String, dynamic> json) => SendFileResponse()
  ..duration = json['duration'] as String?
  ..file = json['file'] as String?
  ..thumbUrl = json['thumb_url'] as String?;

SendReactionResponse _$SendReactionResponseFromJson(
  Map<String, dynamic> json,
) => SendReactionResponse()
  ..duration = json['duration'] as String?
  ..message = Message.fromJson(json['message'] as Map<String, dynamic>)
  ..reaction = Reaction.fromJson(json['reaction'] as Map<String, dynamic>);

SendMessageMarkResponse _$SendMessageMarkResponseFromJson(
  Map<String, dynamic> json,
) => SendMessageMarkResponse()
  ..duration = json['duration'] as String?
  ..mark = MessageMark.fromJson(json['mark'] as Map<String, dynamic>)
  ..created = json['created'] as bool;

QueryMessageMarksResponse _$QueryMessageMarksResponseFromJson(
  Map<String, dynamic> json,
) => QueryMessageMarksResponse()
  ..duration = json['duration'] as String?
  ..marks =
      (json['marks'] as List<dynamic>?)?.map((e) => MessageMark.fromJson(e as Map<String, dynamic>)).toList() ?? []
  ..next = json['next'] as String?;

ConnectGuestUserResponse _$ConnectGuestUserResponseFromJson(
  Map<String, dynamic> json,
) => ConnectGuestUserResponse()
  ..duration = json['duration'] as String?
  ..accessToken = json['access_token'] as String
  ..user = User.fromJson(json['user'] as Map<String, dynamic>);

UpdateUsersResponse _$UpdateUsersResponseFromJson(Map<String, dynamic> json) => UpdateUsersResponse()
  ..duration = json['duration'] as String?
  ..users =
      (json['users'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, User.fromJson(e as Map<String, dynamic>)),
      ) ??
      {};

UpdateMessageResponse _$UpdateMessageResponseFromJson(
  Map<String, dynamic> json,
) => UpdateMessageResponse()
  ..duration = json['duration'] as String?
  ..message = Message.fromJson(json['message'] as Map<String, dynamic>);

SendMessageResponse _$SendMessageResponseFromJson(Map<String, dynamic> json) => SendMessageResponse()
  ..duration = json['duration'] as String?
  ..message = Message.fromJson(json['message'] as Map<String, dynamic>);

GetMessageResponse _$GetMessageResponseFromJson(Map<String, dynamic> json) => GetMessageResponse()
  ..duration = json['duration'] as String?
  ..message = Message.fromJson(json['message'] as Map<String, dynamic>)
  ..channel = json['channel'] == null ? null : ChannelModel.fromJson(json['channel'] as Map<String, dynamic>);

SearchMessagesResponse _$SearchMessagesResponseFromJson(
  Map<String, dynamic> json,
) => SearchMessagesResponse()
  ..duration = json['duration'] as String?
  ..results =
      (json['results'] as List<dynamic>?)
          ?.map((e) => GetMessageResponse.fromJson(e as Map<String, dynamic>))
          .toList() ??
      []
  ..next = json['next'] as String?
  ..previous = json['previous'] as String?;

SearchAllResponse _$SearchAllResponseFromJson(Map<String, dynamic> json) => SearchAllResponse()
  ..duration = json['duration'] as String?
  ..users = json['users'] == null
      ? null
      : SearchAllSection<User>.fromJson(
          json['users'] as Map<String, dynamic>,
          (value) => User.fromJson(value as Map<String, dynamic>),
        )
  ..channels = json['channels'] == null
      ? null
      : SearchAllSection<ChannelState>.fromJson(
          json['channels'] as Map<String, dynamic>,
          (value) => ChannelState.fromJson(value as Map<String, dynamic>),
        )
  ..messages = json['messages'] == null
      ? null
      : SearchAllSection<SearchMessageResult>.fromJson(
          json['messages'] as Map<String, dynamic>,
          (value) => SearchMessageResult.fromJson(
            value as Map<String, dynamic>,
          ),
        );

GetMessagesByIdResponse _$GetMessagesByIdResponseFromJson(
  Map<String, dynamic> json,
) => GetMessagesByIdResponse()
  ..duration = json['duration'] as String?
  ..messages =
      (json['messages'] as List<dynamic>?)?.map((e) => Message.fromJson(e as Map<String, dynamic>)).toList() ?? [];

UpdateChannelResponse _$UpdateChannelResponseFromJson(
  Map<String, dynamic> json,
) => UpdateChannelResponse()
  ..duration = json['duration'] as String?
  ..channel = ChannelModel.fromJson(json['channel'] as Map<String, dynamic>)
  ..members = (json['members'] as List<dynamic>?)?.map((e) => Member.fromJson(e as Map<String, dynamic>)).toList()
  ..message = json['message'] == null ? null : Message.fromJson(json['message'] as Map<String, dynamic>);

PartialUpdateChannelResponse _$PartialUpdateChannelResponseFromJson(
  Map<String, dynamic> json,
) => PartialUpdateChannelResponse()
  ..duration = json['duration'] as String?
  ..channel = ChannelModel.fromJson(json['channel'] as Map<String, dynamic>)
  ..members = (json['members'] as List<dynamic>?)?.map((e) => Member.fromJson(e as Map<String, dynamic>)).toList();

InviteMembersResponse _$InviteMembersResponseFromJson(
  Map<String, dynamic> json,
) => InviteMembersResponse()
  ..duration = json['duration'] as String?
  ..channel = ChannelModel.fromJson(json['channel'] as Map<String, dynamic>)
  ..members = (json['members'] as List<dynamic>?)?.map((e) => Member.fromJson(e as Map<String, dynamic>)).toList() ?? []
  ..message = json['message'] == null ? null : Message.fromJson(json['message'] as Map<String, dynamic>);

RemoveMembersResponse _$RemoveMembersResponseFromJson(
  Map<String, dynamic> json,
) => RemoveMembersResponse()
  ..duration = json['duration'] as String?
  ..channel = ChannelModel.fromJson(json['channel'] as Map<String, dynamic>)
  ..members = (json['members'] as List<dynamic>?)?.map((e) => Member.fromJson(e as Map<String, dynamic>)).toList() ?? []
  ..message = json['message'] == null ? null : Message.fromJson(json['message'] as Map<String, dynamic>);

SendActionResponse _$SendActionResponseFromJson(Map<String, dynamic> json) => SendActionResponse()
  ..duration = json['duration'] as String?
  ..message = json['message'] == null ? null : Message.fromJson(json['message'] as Map<String, dynamic>);

AddMembersResponse _$AddMembersResponseFromJson(Map<String, dynamic> json) => AddMembersResponse()
  ..duration = json['duration'] as String?
  ..channel = ChannelModel.fromJson(json['channel'] as Map<String, dynamic>)
  ..members = (json['members'] as List<dynamic>?)?.map((e) => Member.fromJson(e as Map<String, dynamic>)).toList() ?? []
  ..message = json['message'] == null ? null : Message.fromJson(json['message'] as Map<String, dynamic>);

AcceptInviteResponse _$AcceptInviteResponseFromJson(
  Map<String, dynamic> json,
) => AcceptInviteResponse()
  ..duration = json['duration'] as String?
  ..channel = ChannelModel.fromJson(json['channel'] as Map<String, dynamic>)
  ..members = (json['members'] as List<dynamic>?)?.map((e) => Member.fromJson(e as Map<String, dynamic>)).toList() ?? []
  ..message = json['message'] == null ? null : Message.fromJson(json['message'] as Map<String, dynamic>);

RejectInviteResponse _$RejectInviteResponseFromJson(
  Map<String, dynamic> json,
) => RejectInviteResponse()
  ..duration = json['duration'] as String?
  ..channel = ChannelModel.fromJson(json['channel'] as Map<String, dynamic>)
  ..members = (json['members'] as List<dynamic>?)?.map((e) => Member.fromJson(e as Map<String, dynamic>)).toList() ?? []
  ..message = json['message'] == null ? null : Message.fromJson(json['message'] as Map<String, dynamic>);

EmptyResponse _$EmptyResponseFromJson(Map<String, dynamic> json) =>
    EmptyResponse()..duration = json['duration'] as String?;

ChannelStateResponse _$ChannelStateResponseFromJson(
  Map<String, dynamic> json,
) => ChannelStateResponse()
  ..duration = json['duration'] as String?
  ..channel = ChannelModel.fromJson(json['channel'] as Map<String, dynamic>)
  ..messages =
      (json['messages'] as List<dynamic>?)?.map((e) => Message.fromJson(e as Map<String, dynamic>)).toList() ?? []
  ..members = (json['members'] as List<dynamic>?)?.map((e) => Member.fromJson(e as Map<String, dynamic>)).toList() ?? []
  ..watcherCount = (json['watcher_count'] as num?)?.toInt() ?? 0
  ..read = (json['read'] as List<dynamic>?)?.map((e) => Read.fromJson(e as Map<String, dynamic>)).toList() ?? [];

OGAttachmentResponse _$OGAttachmentResponseFromJson(
  Map<String, dynamic> json,
) => OGAttachmentResponse()
  ..duration = json['duration'] as String?
  ..ogScrapeUrl = json['og_scrape_url'] as String
  ..assetUrl = json['asset_url'] as String?
  ..authorLink = json['author_link'] as String?
  ..authorName = json['author_name'] as String?
  ..imageUrl = json['image_url'] as String?
  ..text = json['text'] as String?
  ..thumbUrl = json['thumb_url'] as String?
  ..title = json['title'] as String?
  ..titleLink = json['title_link'] as String?
  ..type = json['type'] as String?;

UserBlockResponse _$UserBlockResponseFromJson(Map<String, dynamic> json) => UserBlockResponse()
  ..duration = json['duration'] as String?
  ..blockedByUserId = json['blocked_by_user_id'] as String? ?? ''
  ..blockedUserId = json['blocked_user_id'] as String? ?? ''
  ..createdAt = DateTime.parse(json['created_at'] as String);

BlockedUsersResponse _$BlockedUsersResponseFromJson(
  Map<String, dynamic> json,
) => BlockedUsersResponse()
  ..duration = json['duration'] as String?
  ..blocks =
      (json['blocks'] as List<dynamic>?)?.map((e) => UserBlock.fromJson(e as Map<String, dynamic>)).toList() ?? [];

CreatePollResponse _$CreatePollResponseFromJson(Map<String, dynamic> json) => CreatePollResponse()
  ..duration = json['duration'] as String?
  ..poll = Poll.fromJson(json['poll'] as Map<String, dynamic>);

GetPollResponse _$GetPollResponseFromJson(Map<String, dynamic> json) => GetPollResponse()
  ..duration = json['duration'] as String?
  ..poll = Poll.fromJson(json['poll'] as Map<String, dynamic>);

UpdatePollResponse _$UpdatePollResponseFromJson(Map<String, dynamic> json) => UpdatePollResponse()
  ..duration = json['duration'] as String?
  ..poll = Poll.fromJson(json['poll'] as Map<String, dynamic>);

CreatePollOptionResponse _$CreatePollOptionResponseFromJson(
  Map<String, dynamic> json,
) => CreatePollOptionResponse()
  ..duration = json['duration'] as String?
  ..pollOption = PollOption.fromJson(
    json['poll_option'] as Map<String, dynamic>,
  );

GetPollOptionResponse _$GetPollOptionResponseFromJson(
  Map<String, dynamic> json,
) => GetPollOptionResponse()
  ..duration = json['duration'] as String?
  ..pollOption = PollOption.fromJson(
    json['poll_option'] as Map<String, dynamic>,
  );

UpdatePollOptionResponse _$UpdatePollOptionResponseFromJson(
  Map<String, dynamic> json,
) => UpdatePollOptionResponse()
  ..duration = json['duration'] as String?
  ..pollOption = PollOption.fromJson(
    json['poll_option'] as Map<String, dynamic>,
  );

CastPollVoteResponse _$CastPollVoteResponseFromJson(
  Map<String, dynamic> json,
) => CastPollVoteResponse()
  ..duration = json['duration'] as String?
  ..vote = PollVote.fromJson(json['vote'] as Map<String, dynamic>);

RemovePollVoteResponse _$RemovePollVoteResponseFromJson(
  Map<String, dynamic> json,
) => RemovePollVoteResponse()
  ..duration = json['duration'] as String?
  ..vote = PollVote.fromJson(json['vote'] as Map<String, dynamic>);

QueryPollsResponse _$QueryPollsResponseFromJson(Map<String, dynamic> json) => QueryPollsResponse()
  ..duration = json['duration'] as String?
  ..polls = (json['polls'] as List<dynamic>?)?.map((e) => Poll.fromJson(e as Map<String, dynamic>)).toList() ?? []
  ..next = json['next'] as String?;

QueryPollVotesResponse _$QueryPollVotesResponseFromJson(
  Map<String, dynamic> json,
) => QueryPollVotesResponse()
  ..duration = json['duration'] as String?
  ..votes = (json['votes'] as List<dynamic>?)?.map((e) => PollVote.fromJson(e as Map<String, dynamic>)).toList() ?? []
  ..next = json['next'] as String?;

GetThreadResponse _$GetThreadResponseFromJson(Map<String, dynamic> json) => GetThreadResponse()
  ..duration = json['duration'] as String?
  ..thread = Thread.fromJson(json['thread'] as Map<String, dynamic>);

UpdateThreadResponse _$UpdateThreadResponseFromJson(
  Map<String, dynamic> json,
) => UpdateThreadResponse()
  ..duration = json['duration'] as String?
  ..thread = Thread.fromJson(json['thread'] as Map<String, dynamic>);

QueryThreadsResponse _$QueryThreadsResponseFromJson(
  Map<String, dynamic> json,
) => QueryThreadsResponse()
  ..duration = json['duration'] as String?
  ..threads = (json['threads'] as List<dynamic>?)?.map((e) => Thread.fromJson(e as Map<String, dynamic>)).toList() ?? []
  ..next = json['next'] as String?;

CreateDraftResponse _$CreateDraftResponseFromJson(Map<String, dynamic> json) => CreateDraftResponse()
  ..duration = json['duration'] as String?
  ..draft = Draft.fromJson(json['draft'] as Map<String, dynamic>);

GetDraftResponse _$GetDraftResponseFromJson(Map<String, dynamic> json) => GetDraftResponse()
  ..duration = json['duration'] as String?
  ..draft = Draft.fromJson(json['draft'] as Map<String, dynamic>);

QueryDraftsResponse _$QueryDraftsResponseFromJson(Map<String, dynamic> json) => QueryDraftsResponse()
  ..duration = json['duration'] as String?
  ..drafts = (json['drafts'] as List<dynamic>?)?.map((e) => Draft.fromJson(e as Map<String, dynamic>)).toList() ?? []
  ..next = json['next'] as String?;

CreateReminderResponse _$CreateReminderResponseFromJson(
  Map<String, dynamic> json,
) => CreateReminderResponse()
  ..duration = json['duration'] as String?
  ..reminder = MessageReminder.fromJson(
    json['reminder'] as Map<String, dynamic>,
  );

UpdateReminderResponse _$UpdateReminderResponseFromJson(
  Map<String, dynamic> json,
) => UpdateReminderResponse()
  ..duration = json['duration'] as String?
  ..reminder = MessageReminder.fromJson(
    json['reminder'] as Map<String, dynamic>,
  );

QueryRemindersResponse _$QueryRemindersResponseFromJson(
  Map<String, dynamic> json,
) => QueryRemindersResponse()
  ..duration = json['duration'] as String?
  ..reminders =
      (json['reminders'] as List<dynamic>?)?.map((e) => MessageReminder.fromJson(e as Map<String, dynamic>)).toList() ??
      []
  ..next = json['next'] as String?;

QueryScheduledMessagesResponse _$QueryScheduledMessagesResponseFromJson(
  Map<String, dynamic> json,
) => QueryScheduledMessagesResponse()
  ..duration = json['duration'] as String?
  ..scheduledMessages =
      (json['scheduled_messages'] as List<dynamic>?)
          ?.map((e) => ScheduledMessage.fromJson(e as Map<String, dynamic>))
          .toList() ??
      []
  ..next = json['next'] as String?;

ScheduleMessageResponse _$ScheduleMessageResponseFromJson(
  Map<String, dynamic> json,
) => ScheduleMessageResponse()
  ..duration = json['duration'] as String?
  ..message = Message.fromJson(json['message'] as Map<String, dynamic>)
  ..scheduledMessage = json['scheduled_message'] == null
      ? null
      : ScheduledMessage.fromJson(
          json['scheduled_message'] as Map<String, dynamic>,
        );

UpdateScheduledMessageResponse _$UpdateScheduledMessageResponseFromJson(
  Map<String, dynamic> json,
) => UpdateScheduledMessageResponse()
  ..duration = json['duration'] as String?
  ..scheduledMessage = ScheduledMessage.fromJson(
    json['scheduled_message'] as Map<String, dynamic>,
  );

DeleteScheduledMessageResponse _$DeleteScheduledMessageResponseFromJson(
  Map<String, dynamic> json,
) => DeleteScheduledMessageResponse()
  ..duration = json['duration'] as String?
  ..scheduledMessage = ScheduledMessage.fromJson(
    json['scheduled_message'] as Map<String, dynamic>,
  );

SendScheduledMessageNowResponse _$SendScheduledMessageNowResponseFromJson(
  Map<String, dynamic> json,
) => SendScheduledMessageNowResponse()
  ..duration = json['duration'] as String?
  ..scheduledMessage = ScheduledMessage.fromJson(
    json['scheduled_message'] as Map<String, dynamic>,
  );

GetUnreadCountResponse _$GetUnreadCountResponseFromJson(
  Map<String, dynamic> json,
) => GetUnreadCountResponse()
  ..duration = json['duration'] as String?
  ..totalUnreadCount = (json['total_unread_count'] as num).toInt()
  ..totalUnreadThreadsCount = (json['total_unread_threads_count'] as num).toInt()
  ..totalUnreadCountByTeam = (json['total_unread_count_by_team'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, (e as num).toInt()),
  )
  ..channels = (json['channels'] as List<dynamic>)
      .map((e) => UnreadCountsChannel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..channelType = (json['channel_type'] as List<dynamic>)
      .map((e) => UnreadCountsChannelType.fromJson(e as Map<String, dynamic>))
      .toList()
  ..threads = (json['threads'] as List<dynamic>)
      .map((e) => UnreadCountsThread.fromJson(e as Map<String, dynamic>))
      .toList();

UpsertPushPreferencesResponse _$UpsertPushPreferencesResponseFromJson(
  Map<String, dynamic> json,
) => UpsertPushPreferencesResponse()
  ..duration = json['duration'] as String?
  ..userPreferences = _userPreferencesFromJson(
    json['user_preferences'] as Map<String, dynamic>?,
  )
  ..userChannelPreferences =
      (json['user_channel_preferences'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
          k,
          (e as Map<String, dynamic>).map(
            (k, e) => MapEntry(
              k,
              ChannelPushPreference.fromJson(e as Map<String, dynamic>),
            ),
          ),
        ),
      ) ??
      {};

GetActiveLiveLocationsResponse _$GetActiveLiveLocationsResponseFromJson(
  Map<String, dynamic> json,
) => GetActiveLiveLocationsResponse()
  ..duration = json['duration'] as String?
  ..activeLiveLocations = (json['active_live_locations'] as List<dynamic>)
      .map((e) => Location.fromJson(e as Map<String, dynamic>))
      .toList();

ListUserGroupsResponse _$ListUserGroupsResponseFromJson(
  Map<String, dynamic> json,
) => ListUserGroupsResponse()
  ..duration = json['duration'] as String?
  ..userGroups =
      (json['user_groups'] as List<dynamic>?)?.map((e) => UserGroup.fromJson(e as Map<String, dynamic>)).toList() ?? [];

SearchUserGroupsResponse _$SearchUserGroupsResponseFromJson(
  Map<String, dynamic> json,
) => SearchUserGroupsResponse()
  ..duration = json['duration'] as String?
  ..userGroups =
      (json['user_groups'] as List<dynamic>?)?.map((e) => UserGroup.fromJson(e as Map<String, dynamic>)).toList() ?? [];

CreateUserGroupResponse _$CreateUserGroupResponseFromJson(
  Map<String, dynamic> json,
) => CreateUserGroupResponse()
  ..duration = json['duration'] as String?
  ..userGroup = UserGroup.fromJson(json['user_group'] as Map<String, dynamic>);

GetUserGroupResponse _$GetUserGroupResponseFromJson(
  Map<String, dynamic> json,
) => GetUserGroupResponse()
  ..duration = json['duration'] as String?
  ..userGroup = UserGroup.fromJson(json['user_group'] as Map<String, dynamic>);

UpdateUserGroupResponse _$UpdateUserGroupResponseFromJson(
  Map<String, dynamic> json,
) => UpdateUserGroupResponse()
  ..duration = json['duration'] as String?
  ..userGroup = UserGroup.fromJson(json['user_group'] as Map<String, dynamic>);

AddUserGroupMembersResponse _$AddUserGroupMembersResponseFromJson(
  Map<String, dynamic> json,
) => AddUserGroupMembersResponse()
  ..duration = json['duration'] as String?
  ..userGroup = UserGroup.fromJson(json['user_group'] as Map<String, dynamic>);

RemoveUserGroupMembersResponse _$RemoveUserGroupMembersResponseFromJson(
  Map<String, dynamic> json,
) => RemoveUserGroupMembersResponse()
  ..duration = json['duration'] as String?
  ..userGroup = UserGroup.fromJson(json['user_group'] as Map<String, dynamic>);

SearchRolesResponse _$SearchRolesResponseFromJson(Map<String, dynamic> json) => SearchRolesResponse()
  ..duration = json['duration'] as String?
  ..roles = (json['roles'] as List<dynamic>?)?.map((e) => Role.fromJson(e as Map<String, dynamic>)).toList() ?? [];

GetAppSettingsResponse _$GetAppSettingsResponseFromJson(
  Map<String, dynamic> json,
) => GetAppSettingsResponse()
  ..duration = json['duration'] as String?
  ..app = AppSettings.fromJson(json['app'] as Map<String, dynamic>);

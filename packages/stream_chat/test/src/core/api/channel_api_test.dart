import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/src/core/api/channel_api.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../../mocks.dart';

void main() {
  String _getChannelUrl(String channelId, String channelType) => '/channels/$channelType/$channelId';

  ChannelState _generateChannelState(
    String channelId,
    String channelType,
  ) {
    final channel = ChannelModel(id: channelId, type: channelType);
    final messages = List.generate(
      3,
      (index) => Message(
        id: 'test-message-id-$index',
        text: 'test-message-text-$index',
      ),
    );
    final members = List.generate(
      3,
      (index) => Member(userId: 'test-user-id-$index'),
    );
    final reads = List.generate(
      3,
      (index) => Read(
        lastRead: DateTime.now(),
        user: User(id: 'test-user-id-$index'),
        lastReadMessageId: 'last-message-id-$index',
      ),
    );
    final watchers = List.generate(
      3,
      (index) => User(id: 'test-user-id-$index'),
    );
    final state = ChannelState(
      channel: channel,
      messages: messages,
      pinnedMessages: messages,
      members: members,
      read: reads,
      watchers: watchers,
      watcherCount: watchers.length,
    );
    return state;
  }

  Response successResponse(String path, {Object? data}) => Response(
    data: data,
    requestOptions: RequestOptions(path: path),
    statusCode: 200,
  );

  late final client = MockHttpClient();
  late ChannelApi channelApi;

  setUp(() {
    channelApi = ChannelApi(client);
  });

  test('queryChannel', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    const channelData = <String, Object>{'name': 'test-channel'};
    const messagePagination = PaginationParams();
    const membersPagination = PaginationParams();
    const watchersPagination = PaginationParams();

    const channelPath = '/channels/$channelType/$channelId';
    const path = '$channelPath/query';

    final channelState = _generateChannelState(channelId, channelType);

    final data = {
      'state': true,
      'watch': false,
      'presence': false,
      'data': channelData,
      'messages': messagePagination,
      'members': membersPagination,
      'watchers': watchersPagination,
    };

    when(
      () => client.post(
        path,
        data: data,
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: channelState.toJson(),
      ),
    );

    final res = await channelApi.queryChannel(
      channelType,
      channelId: channelId,
      channelData: channelData,
      messagesPagination: messagePagination,
      membersPagination: membersPagination,
      watchersPagination: watchersPagination,
    );

    expect(res, isNotNull);
    expect(res.messages?.length, channelState.messages?.length);
    expect(res.pinnedMessages?.length, channelState.pinnedMessages?.length);
    expect(res.members?.length, channelState.members?.length);
    expect(res.read?.length, channelState.read?.length);
    expect(res.watchers?.length, channelState.watchers?.length);
    expect(res.watcherCount, channelState.watcherCount);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('queryChannels', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';

    final filter = ChannelFilter.in_(ChannelFilterField.cid, const ['test-cid']);
    final sort = [ChannelSort.desc(ChannelSortField.custom('test-field'))];
    const memberLimit = 33;
    const messageLimit = 33;

    const path = '/channels';

    final channelState = _generateChannelState(channelId, channelType);

    final payload = jsonEncode({
      // default options
      'state': true,
      'watch': true,
      'presence': false,

      // passed options
      'sort': sort,
      'filter_conditions': filter,
      'member_limit': memberLimit,
      'message_limit': messageLimit,

      // pagination
      ...const PaginationParams().toJson(),
    });

    when(
      () => client.get(
        path,
        queryParameters: {
          'payload': payload,
        },
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'channels': [channelState.toJson()],
        },
      ),
    );

    final res = await channelApi.queryChannels(
      filter: filter,
      sort: sort,
      memberLimit: memberLimit,
      messageLimit: messageLimit,
    );

    expect(res, isNotNull);
    expect(res.channels, isNotEmpty);

    verify(
      () => client.get(path, queryParameters: {'payload': payload}),
    ).called(1);
    verifyNoMoreInteractions(client);
  });

  test('queryChannel asks for the scheduled messages', () async {
    const path = '/channels/messaging/general/query';
    const payload = {
      'state': true,
      'watch': false,
      'presence': false,
      'include_scheduled_messages': true,
    };
    when(() => client.post(path, data: payload)).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'channel': {'cid': 'messaging:general'},
        },
      ),
    );

    await channelApi.queryChannel(
      'messaging',
      channelId: 'general',
      includeScheduledMessages: true,
    );

    verify(() => client.post(path, data: payload)).called(1);
  });

  test('queryChannel reads the scheduled messages', () async {
    const path = '/channels/messaging/general/query';
    const scheduledMessage = {
      'id': 'scheduled-id',
      'cid': 'messaging:general',
      'user': {'id': 'test-user-id'},
      'message': {'text': 'Good morning'},
      'scheduled_at': '2026-11-02T09:00:00.000Z',
      'status': 'scheduled',
      'created_at': '2026-10-29T00:00:00.000Z',
      'updated_at': '2026-10-29T00:00:00.000Z',
    };
    when(() => client.post(path, data: any(named: 'data'))).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'channel': {'cid': 'messaging:general'},
          'scheduled_messages': [scheduledMessage],
        },
      ),
    );

    final res = await channelApi.queryChannel(
      'messaging',
      channelId: 'general',
      includeScheduledMessages: true,
    );

    expect(res.scheduledMessages?.single.id, 'scheduled-id');
    verify(() => client.post(path, data: any(named: 'data'))).called(1);
  });

  test('queryChannels asks for the scheduled messages', () async {
    const path = '/channels';
    final payload = jsonEncode({
      'state': true,
      'watch': true,
      'presence': false,
      'include_scheduled_messages': true,
      ...const PaginationParams().toJson(),
    });

    when(
      () => client.get(path, queryParameters: {'payload': payload}),
    ).thenAnswer(
      (_) async => successResponse(path, data: {'channels': <Object>[]}),
    );

    await channelApi.queryChannels(includeScheduledMessages: true);

    verify(() => client.get(path, queryParameters: {'payload': payload})).called(1);
  });

  test('queryChannels with predefined filter', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';

    const predefinedFilter = 'sample-app-list';
    const filterValues = {'user_id': 'test-user-id'};
    const sortValues = {'pinned_first': true};

    const path = '/channels';

    final channelState = _generateChannelState(channelId, channelType);

    final payload = jsonEncode({
      // default options
      'state': true,
      'watch': true,
      'presence': false,

      // passed options
      'predefined_filter': predefinedFilter,
      'filter_values': filterValues,
      'sort_values': sortValues,

      // pagination
      ...const PaginationParams().toJson(),
    });

    final resolvedSort = [
      {'field': 'last_message_at', 'direction': -1},
    ];

    when(
      () => client.get(
        path,
        queryParameters: {
          'payload': payload,
        },
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'channels': [channelState.toJson()],
          'predefined_filter': {
            'name': predefinedFilter,
            'filter': {
              'members': {
                r'$in': ['test-user-id'],
              },
            },
            'sort': resolvedSort,
          },
        },
      ),
    );

    final res = await channelApi.queryChannels(
      predefinedFilter: predefinedFilter,
      filterValues: filterValues,
      sortValues: sortValues,
    );

    expect(res, isNotNull);
    expect(res.channels, isNotEmpty);
    expect(res.predefinedFilter, isNotNull);
    expect(res.predefinedFilter!.name, predefinedFilter);
    expect(
      res.predefinedFilter!.filter.toJson(),
      const ChannelFilter.raw({
        'members': {
          r'$in': ['test-user-id'],
        },
      }).toJson(),
    );
    expect(res.predefinedFilter!.sort, hasLength(1));
    expect(res.predefinedFilter!.sort!.first.field.remote, 'last_message_at');
    expect(res.predefinedFilter!.sort!.first.direction, SortDirection.desc);

    verify(
      () => client.get(path, queryParameters: {'payload': payload}),
    ).called(1);
    verifyNoMoreInteractions(client);
  });

  test('queryChannels asks for the active member count when requested', () async {
    const path = '/channels';

    when(
      () => client.get(path, queryParameters: any(named: 'queryParameters')),
    ).thenAnswer((_) async => successResponse(path, data: {'channels': []}));

    await channelApi.queryChannels(includeActiveMemberCount: true);

    final captured = verify(
      () => client.get(path, queryParameters: captureAny(named: 'queryParameters')),
    ).captured;
    final queryParameters = captured.single as Map<String, Object?>;
    final payload = jsonDecode(queryParameters['payload']! as String) as Map<String, Object?>;
    expect(payload['include_active_member_count'], isTrue);
  });

  test('updateChannel', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    const data = {'name': 'test-channel-name'};
    final message = Message(id: 'test-message-id', text: 'channel-updated');

    final path = _getChannelUrl(channelId, channelType);

    final channelModel = ChannelModel(
      id: channelId,
      type: channelType,
      custom: data,
    );

    when(
      () => client.post(
        path,
        data: any(
          named: 'data',
          that: wrapMatcher((Map v) => containsPair('data', data).matches(v, {}) && contains('message').matches(v, {})),
        ),
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'channel': channelModel.toJson(),
          'message': message.toJson(),
        },
      ),
    );

    final res = await channelApi.updateChannel(
      channelId,
      channelType,
      data,
      message: message,
    );

    expect(res, isNotNull);
    expect(res.channel.cid, channelModel.cid);
    expect(res.message?.id, message.id);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('acceptChannelInvite', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    final message = Message(id: 'test-message-id', text: 'channel-accepted');

    final channelModel = ChannelModel(id: channelId, type: channelType);

    final path = _getChannelUrl(channelId, channelType);

    when(
      () => client.post(
        path,
        data: {
          'accept_invite': true,
          'message': message,
        },
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'channel': channelModel.toJson(),
          'message': message.toJson(),
        },
      ),
    );

    final res = await channelApi.acceptChannelInvite(
      channelId,
      channelType,
      message: message,
    );

    expect(res, isNotNull);
    expect(res.channel.cid, channelModel.cid);
    expect(res.message?.id, message.id);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('rejectChannelInvite', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    final message = Message(id: 'test-message-id', text: 'channel-rejected');

    final channelModel = ChannelModel(id: channelId, type: channelType);

    final path = _getChannelUrl(channelId, channelType);

    when(
      () => client.post(
        path,
        data: {
          'reject_invite': true,
          'message': message,
        },
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'channel': channelModel.toJson(),
          'message': message.toJson(),
        },
      ),
    );

    final res = await channelApi.rejectChannelInvite(
      channelId,
      channelType,
      message: message,
    );

    expect(res, isNotNull);
    expect(res.channel.cid, channelModel.cid);
    expect(res.message?.id, message.id);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('inviteChannelMembers', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    const memberIds = ['test-member-id-1', 'test-member-id-2'];
    final channelModel = ChannelModel(id: channelId, type: channelType);
    final message = Message(id: 'test-message-id', text: 'members-invited');

    final path = _getChannelUrl(channelId, channelType);

    when(
      () => client.post(
        path,
        data: {
          'invites': memberIds,
          'message': message,
        },
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'channel': channelModel.toJson(),
          'message': message.toJson(),
        },
      ),
    );

    final res = await channelApi.inviteChannelMembers(
      channelId,
      channelType,
      memberIds,
      message: message,
    );

    expect(res, isNotNull);
    expect(res.channel.cid, channelModel.cid);
    expect(res.message?.id, message.id);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('addMembers', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    const memberIds = ['test-member-id-1', 'test-member-id-2'];
    final channelModel = ChannelModel(id: channelId, type: channelType);
    final message = Message(id: 'test-message-id', text: 'members-added');
    const hideHistory = true;

    final path = _getChannelUrl(channelId, channelType);

    when(
      () => client.post(
        path,
        data: {
          'add_members': memberIds,
          'message': message,
          'hide_history': hideHistory,
        },
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'channel': channelModel.toJson(),
          'message': message.toJson(),
        },
      ),
    );

    final res = await channelApi.addMembers(
      channelId,
      channelType,
      memberIds,
      message: message,
      hideHistory: hideHistory,
    );

    expect(res, isNotNull);
    expect(res.channel.cid, channelModel.cid);
    expect(res.message?.id, message.id);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('addMembers with hideHistoryBefore', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    const memberIds = ['test-member-id-1', 'test-member-id-2'];
    final channelModel = ChannelModel(id: channelId, type: channelType);
    final message = Message(id: 'test-message-id', text: 'members-added');
    final hideHistoryBefore = DateTime.parse('2024-01-01T00:00:00Z');

    final path = _getChannelUrl(channelId, channelType);

    when(
      () => client.post(
        path,
        data: {
          'add_members': memberIds,
          'message': message,
          'hide_history_before': hideHistoryBefore.toUtc().toIso8601String(),
        },
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'channel': channelModel.toJson(),
          'message': message.toJson(),
        },
      ),
    );

    final res = await channelApi.addMembers(
      channelId,
      channelType,
      memberIds,
      message: message,
      hideHistoryBefore: hideHistoryBefore,
    );

    expect(res, isNotNull);
    expect(res.channel.cid, channelModel.cid);
    expect(res.message?.id, message.id);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('addMembers with hideHistoryBefore takes precedence over hideHistory', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    const memberIds = ['test-member-id-1', 'test-member-id-2'];
    final channelModel = ChannelModel(id: channelId, type: channelType);
    final message = Message(id: 'test-message-id', text: 'members-added');
    const hideHistory = true;
    final hideHistoryBefore = DateTime.parse('2024-01-01T00:00:00Z');

    final path = _getChannelUrl(channelId, channelType);

    when(
      () => client.post(
        path,
        data: {
          'add_members': memberIds,
          'message': message,
          'hide_history_before': hideHistoryBefore.toUtc().toIso8601String(),
        },
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'channel': channelModel.toJson(),
          'message': message.toJson(),
        },
      ),
    );

    final res = await channelApi.addMembers(
      channelId,
      channelType,
      memberIds,
      message: message,
      hideHistory: hideHistory,
      hideHistoryBefore: hideHistoryBefore,
    );

    expect(res, isNotNull);
    expect(res.channel.cid, channelModel.cid);
    expect(res.message?.id, message.id);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('removeMembers', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    const memberIds = ['test-member-id-1', 'test-member-id-2'];
    final channelModel = ChannelModel(id: channelId, type: channelType);
    final message = Message(id: 'test-message-id', text: 'members-removed');

    final path = _getChannelUrl(channelId, channelType);

    when(
      () => client.post(
        path,
        data: {
          'remove_members': memberIds,
          'message': message,
        },
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'channel': channelModel.toJson(),
          'message': message.toJson(),
        },
      ),
    );

    final res = await channelApi.removeMembers(
      channelId,
      channelType,
      memberIds,
      message: message,
    );

    expect(res, isNotNull);
    expect(res.channel.cid, channelModel.cid);
    expect(res.message?.id, message.id);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('sendEvent', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    final event = Event(type: 'event.test');

    final path = '${_getChannelUrl(channelId, channelType)}/event';

    when(
      () => client.post(path, data: {'event': event}),
    ).thenAnswer((_) async => successResponse(path, data: <String, dynamic>{}));

    final res = await channelApi.sendEvent(channelId, channelType, event);

    expect(res, isNotNull);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('truncateChannel sends an empty body when no options are given', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    final path = '${_getChannelUrl(channelId, channelType)}/truncate';

    when(
      () => client.post(path, data: {}),
    ).thenAnswer((_) async => successResponse(path, data: <String, dynamic>{}));

    final res = await channelApi.truncateChannel(channelId, channelType);

    expect(res, isNotNull);
    verify(() => client.post(path, data: {})).called(1);
    verifyNoMoreInteractions(client);
  });

  test('truncateChannel sends a local truncatedAt as a UTC string', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    final truncatedAt = DateTime.utc(2100, 1, 1, 8).toLocal();
    final path = '${_getChannelUrl(channelId, channelType)}/truncate';

    when(
      () => client.post(path, data: {'truncated_at': '2100-01-01T08:00:00.000Z'}),
    ).thenAnswer((_) async => successResponse(path, data: <String, dynamic>{}));

    final res = await channelApi.truncateChannel(channelId, channelType, truncatedAt: truncatedAt);

    expect(res, isNotNull);
    verify(() => client.post(path, data: {'truncated_at': '2100-01-01T08:00:00.000Z'})).called(1);
    verifyNoMoreInteractions(client);
  });

  test('truncateChannel sends skipPush', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    final path = '${_getChannelUrl(channelId, channelType)}/truncate';

    when(
      () => client.post(path, data: {'skip_push': true}),
    ).thenAnswer((_) async => successResponse(path, data: <String, dynamic>{}));

    final res = await channelApi.truncateChannel(channelId, channelType, skipPush: true);

    expect(res, isNotNull);
    verify(() => client.post(path, data: {'skip_push': true})).called(1);
    verifyNoMoreInteractions(client);
  });

  test('truncateChannel sends the message', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    final message = Message(id: 'test-message-id', text: 'channel-truncated');
    final path = '${_getChannelUrl(channelId, channelType)}/truncate';

    when(
      () => client.post(path, data: {'message': message}),
    ).thenAnswer((_) async => successResponse(path, data: <String, dynamic>{}));

    final res = await channelApi.truncateChannel(channelId, channelType, message: message);

    expect(res, isNotNull);
    verify(() => client.post(path, data: {'message': message})).called(1);
    verifyNoMoreInteractions(client);
  });

  test('stopWatching', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';

    final path = '${_getChannelUrl(channelId, channelType)}/stop-watching';

    when(() => client.post(path, data: {})).thenAnswer((_) async => successResponse(path, data: <String, dynamic>{}));

    final res = await channelApi.stopWatching(channelId, channelType);

    expect(res, isNotNull);

    verify(() => client.post(path, data: {})).called(1);
    verifyNoMoreInteractions(client);
  });
}

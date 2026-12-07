import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/open_api/api.dart' as api;
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../mocks.dart';

void main() {
  test(
    'StreamChatClient.queryBannedUsers sends the filter, sort, page bounds and expired-ban exclusion',
    () async {
      final defaultApi = _defaultApi(const []);
      final client = _client(defaultApi);

      await client.queryBannedUsers(
        filter: BannedUserFilter.equal(BannedUserFilterField.channelCid, 'messaging:general'),
        sort: [BannedUserSort.desc(BannedUserSortField.createdAt)],
        pagination: PaginationParams(
          limit: 20,
          offset: 40,
          createdAtAfter: DateTime.utc(2026, 9, 1),
          createdAtAfterOrEqual: DateTime.utc(2026, 9, 2),
          createdAtBefore: DateTime.utc(2026, 9, 3),
          createdAtBeforeOrEqual: DateTime.utc(2026, 9, 4),
        ),
        excludeExpiredBans: true,
      );

      verify(
        () => defaultApi.queryBannedUsers(
          payload: api.QueryBannedUsersPayload(
            filterConditions: const {
              'channel_cid': {r'$eq': 'messaging:general'},
            },
            sort: const [api.SortParamRequest(field: 'created_at', direction: -1)],
            limit: 20,
            offset: 40,
            createdAtAfter: DateTime.utc(2026, 9, 1),
            createdAtAfterOrEqual: DateTime.utc(2026, 9, 2),
            createdAtBefore: DateTime.utc(2026, 9, 3),
            createdAtBeforeOrEqual: DateTime.utc(2026, 9, 4),
            excludeExpiredBans: true,
          ),
        ),
      ).called(1);
      verifyNoMoreInteractions(defaultApi);
    },
  );

  test('StreamChatClient.queryBannedUsers returns every field of each ban', () async {
    final client = _client(
      _defaultApi([
        api.BanResponse(
          user: _userResponse(id: 'banned-user', name: 'Banned User'),
          bannedBy: _userResponse(id: 'moderator', name: 'Moderator'),
          channel: _channelResponse(),
          createdAt: DateTime.utc(2026, 9, 1),
          expires: DateTime.utc(2026, 10, 1),
          shadow: true,
          reason: 'spam',
        ),
      ]),
    );

    final res = await client.queryBannedUsers(filter: const BannedUserFilter.raw({}));

    final response = res.getOrThrow();
    expect(response.duration, '4.21ms');
    final ban = response.bans.single;
    expect(ban.user.id, 'banned-user');
    expect(ban.user.name, 'Banned User');
    expect(ban.bannedBy?.id, 'moderator');
    expect(ban.bannedBy?.name, 'Moderator');
    expect(ban.channel?.cid, 'messaging:general');
    expect(ban.createdAt, DateTime.utc(2026, 9, 1));
    expect(ban.expires, DateTime.utc(2026, 10, 1));
    expect(ban.shadow, isTrue);
    expect(ban.reason, 'spam');
  });

  test('StreamChatClient.queryBannedUsers leaves out a ban that comes without its user', () async {
    final client = _client(
      _defaultApi([
        api.BanResponse(createdAt: DateTime.utc(2026, 9, 1)),
        api.BanResponse(
          user: _userResponse(id: 'banned-user', name: 'Banned User'),
          createdAt: DateTime.utc(2026, 9, 2),
        ),
      ]),
    );

    final res = await client.queryBannedUsers(filter: const BannedUserFilter.raw({}));

    expect(res.getOrThrow().bans.map((ban) => ban.user.id), ['banned-user']);
  });

  test('StreamChatClient.queryBannedUsers reads a ban without a shadow flag as not a shadow ban', () async {
    final client = _client(
      _defaultApi([
        api.BanResponse(
          user: _userResponse(id: 'banned-user', name: 'Banned User'),
          createdAt: DateTime.utc(2026, 9, 1),
        ),
      ]),
    );

    final res = await client.queryBannedUsers(filter: const BannedUserFilter.raw({}));

    expect(res.getOrThrow().bans.single.shadow, isFalse);
  });

  test('StreamChatClient.queryBannedUsers returns the failure without throwing', () async {
    const error = StreamClientException(message: 'boom');
    final defaultApi = MockDefaultApi();
    when(
      () => defaultApi.queryBannedUsers(payload: any(named: 'payload')),
    ).thenAnswer((_) async => const Result.failure(error));
    final client = _client(defaultApi);

    final res = await client.queryBannedUsers(filter: const BannedUserFilter.raw({}));

    expect(res.exceptionOrNull(), error);
  });
}

MockDefaultApi _defaultApi(List<api.BanResponse> bans) {
  final defaultApi = MockDefaultApi();
  when(() => defaultApi.queryBannedUsers(payload: any(named: 'payload'))).thenAnswer(
    (_) async => Result.success(api.QueryBannedUsersResponse(duration: '4.21ms', bans: bans)),
  );
  return defaultApi;
}

StreamChatClient _client(api.DefaultApi defaultApi) {
  final client = StreamChatClient('test-api-key', defaultApi: defaultApi);
  addTearDown(client.dispose);
  return client;
}

api.UserResponse _userResponse({required String id, required String name}) => api.UserResponse(
  id: id,
  name: name,
  role: 'user',
  banned: false,
  online: false,
  language: 'en',
  teams: const [],
  blockedUserIds: const [],
  custom: const {},
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

api.ChannelResponse _channelResponse() => api.ChannelResponse(
  cid: 'messaging:general',
  id: 'general',
  type: 'messaging',
  disabled: false,
  frozen: false,
  custom: const {},
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

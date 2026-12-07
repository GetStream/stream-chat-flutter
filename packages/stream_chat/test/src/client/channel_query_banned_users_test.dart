import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/open_api/api.dart' as api;
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../mocks.dart';

const _cid = 'messaging:general';

void main() {
  test('Channel.queryBannedUsers matches every ban on the channel when no filter is given', () async {
    final defaultApi = _defaultApi();
    final channel = _channel(defaultApi);

    await channel.queryBannedUsers();

    verify(
      () => defaultApi.queryBannedUsers(
        payload: const api.QueryBannedUsersPayload(
          filterConditions: {
            'channel_cid': {r'$eq': _cid},
          },
        ),
      ),
    ).called(1);
  });

  test('Channel.queryBannedUsers sends a given filter in place of the channel one', () async {
    final defaultApi = _defaultApi();
    final channel = _channel(defaultApi);

    await channel.queryBannedUsers(
      filter: BannedUserFilter.equal(BannedUserFilterField.userId, 'banned-user'),
    );

    verify(
      () => defaultApi.queryBannedUsers(
        payload: const api.QueryBannedUsersPayload(
          filterConditions: {
            'user_id': {r'$eq': 'banned-user'},
          },
        ),
      ),
    ).called(1);
  });

  test('Channel.queryBannedUsers returns the bans the client query answers', () async {
    final channel = _channel(_defaultApi());

    final res = await channel.queryBannedUsers();

    expect(res.getOrThrow().bans.map((ban) => ban.user.id), ['banned-user']);
  });

  test('Channel.queryBannedUsers returns the failure without throwing', () async {
    const error = StreamClientException(message: 'boom');
    final defaultApi = MockDefaultApi();
    when(
      () => defaultApi.queryBannedUsers(payload: any(named: 'payload')),
    ).thenAnswer((_) async => const Result.failure(error));
    final channel = _channel(defaultApi);

    final res = await channel.queryBannedUsers();

    expect(res.exceptionOrNull(), error);
  });
}

MockDefaultApi _defaultApi() {
  final defaultApi = MockDefaultApi();
  when(() => defaultApi.queryBannedUsers(payload: any(named: 'payload'))).thenAnswer(
    (_) async => Result.success(
      api.QueryBannedUsersResponse(
        duration: '4.21ms',
        bans: [
          api.BanResponse(
            user: api.UserResponse(
              id: 'banned-user',
              role: 'user',
              banned: false,
              online: false,
              language: 'en',
              teams: const [],
              blockedUserIds: const [],
              custom: const {},
              createdAt: DateTime.utc(2026),
              updatedAt: DateTime.utc(2026),
            ),
            createdAt: DateTime.utc(2026, 9, 1),
          ),
        ],
      ),
    ),
  );
  return defaultApi;
}

Channel _channel(api.DefaultApi defaultApi) {
  final client = StreamChatClient('test-api-key', defaultApi: defaultApi);
  addTearDown(client.dispose);
  final channel = Channel.fromState(client, ChannelState(channel: ChannelModel(cid: _cid)));
  addTearDown(channel.dispose);
  return channel;
}

import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/open_api/api.dart' as api;
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../fakes.dart';
import '../mocks.dart';
import '../utils.dart';
import '../ws/fake_chat_server.dart';

void main() {
  setUpAll(() => registerFallbackValue(const api.UpsertPushPreferencesRequest(preferences: [])));

  test('StreamChatClient.setPushPreferences sends every field of a change to the user', () async {
    final defaultApi = _defaultApi();
    final client = _client(defaultApi);

    await client.setPushPreferences([
      PushPreferenceInput(
        chatLevel: ChatLevel.allMentions,
        chatPreferences: const ChatPreferences(
          channelMentions: ChatPreferenceLevel.all,
          defaultPreference: ChatPreferenceLevel.none,
          directMentions: ChatPreferenceLevel.all,
          groupMentions: ChatPreferenceLevel.none,
          hereMentions: ChatPreferenceLevel.all,
          roleMentions: ChatPreferenceLevel.none,
          threadReplies: ChatPreferenceLevel.all,
        ),
        disabledUntil: DateTime.utc(2026, 12, 31),
        removeDisable: true,
        schedule: const PushSchedule(
          timezone: 'Europe/Amsterdam',
          quietHours: [
            QuietHoursRule(start: '22:00', end: '07:00', days: [QuietHoursDay.friday, QuietHoursDay.saturday]),
          ],
        ),
        removeSchedule: false,
      ),
    ]);

    verify(
      () => defaultApi.updatePushNotificationPreferences(
        upsertPushPreferencesRequest: api.UpsertPushPreferencesRequest(
          preferences: [
            api.PushPreferenceInput(
              chatLevel: api.PushPreferenceInputChatLevel.allMentions,
              chatPreferences: const api.ChatPreferencesInput(
                channelMentions: api.ChatPreferencesInputChannelMentions.all,
                defaultPreference: api.ChatPreferencesInputDefaultPreference.none,
                directMentions: api.ChatPreferencesInputDirectMentions.all,
                groupMentions: api.ChatPreferencesInputGroupMentions.none,
                hereMentions: api.ChatPreferencesInputHereMentions.all,
                roleMentions: api.ChatPreferencesInputRoleMentions.none,
                threadReplies: api.ChatPreferencesInputThreadReplies.all,
              ),
              disabledUntil: DateTime.utc(2026, 12, 31),
              removeDisable: true,
              schedule: const api.PushScheduleInput(
                timezone: 'Europe/Amsterdam',
                quietHours: [
                  api.QuietHoursRuleInput(
                    start: '22:00',
                    end: '07:00',
                    days: [api.QuietHoursRuleInputDays.fri, api.QuietHoursRuleInputDays.sat],
                  ),
                ],
              ),
              removeSchedule: false,
            ),
          ],
        ),
      ),
    ).called(1);
    verifyNoMoreInteractions(defaultApi);
  });

  test('StreamChatClient.setPushPreferences sends a channel change with its cid', () async {
    final defaultApi = _defaultApi();
    final client = _client(defaultApi);

    await client.setPushPreferences([
      PushPreferenceInput.channel(
        channelCid: 'messaging:general',
        chatLevel: ChatLevel.none,
        disabledUntil: DateTime.utc(2026, 12, 31),
        removeDisable: false,
      ),
    ]);

    verify(
      () => defaultApi.updatePushNotificationPreferences(
        upsertPushPreferencesRequest: api.UpsertPushPreferencesRequest(
          preferences: [
            api.PushPreferenceInput(
              channelCid: 'messaging:general',
              chatLevel: api.PushPreferenceInputChatLevel.none,
              disabledUntil: DateTime.utc(2026, 12, 31),
              removeDisable: false,
            ),
          ],
        ),
      ),
    ).called(1);
  });

  test('StreamChatClient.setPushPreferences sends a quiet-hours rule without days as an empty list', () async {
    final defaultApi = _defaultApi();
    final client = _client(defaultApi);

    await client.setPushPreferences([
      const PushPreferenceInput(
        schedule: PushSchedule(
          timezone: 'Europe/Amsterdam',
          quietHours: [QuietHoursRule(start: '00:00', end: '24:00')],
        ),
      ),
    ]);

    verify(
      () => defaultApi.updatePushNotificationPreferences(
        upsertPushPreferencesRequest: const api.UpsertPushPreferencesRequest(
          preferences: [
            api.PushPreferenceInput(
              schedule: api.PushScheduleInput(
                timezone: 'Europe/Amsterdam',
                quietHours: [api.QuietHoursRuleInput(start: '00:00', end: '24:00', days: [])],
              ),
            ),
          ],
        ),
      ),
    ).called(1);
  });

  test('StreamChatClient.setPushPreferences sends every change in the order given', () async {
    final defaultApi = _defaultApi();
    final client = _client(defaultApi);

    await client.setPushPreferences([
      const PushPreferenceInput(chatLevel: ChatLevel.all),
      const PushPreferenceInput.channel(channelCid: 'messaging:general', chatLevel: ChatLevel.none),
    ]);

    verify(
      () => defaultApi.updatePushNotificationPreferences(
        upsertPushPreferencesRequest: const api.UpsertPushPreferencesRequest(
          preferences: [
            api.PushPreferenceInput(chatLevel: api.PushPreferenceInputChatLevel.all),
            api.PushPreferenceInput(
              channelCid: 'messaging:general',
              chatLevel: api.PushPreferenceInputChatLevel.none,
            ),
          ],
        ),
      ),
    ).called(1);
  });

  test('StreamChatClient.setPushPreferences returns every field of the user preferences', () async {
    final client = _client(
      _defaultApi(
        userPreferences: {
          'user-id': api.PushPreferencesResponse(
            chatLevel: 'direct_mentions',
            chatPreferences: _chatPreferencesResponse,
            disabledUntil: DateTime.utc(2026, 12, 31),
            schedule: const api.PushScheduleResponse(
              timezone: 'Europe/Amsterdam',
              quietHours: [
                api.QuietHoursRuleResponse(start: '22:00', end: '07:00', days: ['fri']),
              ],
            ),
          ),
        },
      ),
    );

    final res = await client.setPushPreferences([const PushPreferenceInput(chatLevel: ChatLevel.directMentions)]);

    expect(
      res.getOrThrow(),
      UpsertPushPreferencesResponse(
        duration: '4.21ms',
        userPreferences: {
          'user-id': PushPreference(
            chatLevel: ChatLevel.directMentions,
            chatPreferences: _chatPreferences,
            disabledUntil: DateTime.utc(2026, 12, 31),
            schedule: const PushSchedule(
              timezone: 'Europe/Amsterdam',
              quietHours: [
                QuietHoursRule(start: '22:00', end: '07:00', days: [QuietHoursDay.friday]),
              ],
            ),
          ),
        },
      ),
    );
  });

  test('StreamChatClient.setPushPreferences returns every field of each channel preference', () async {
    final client = _client(
      _defaultApi(
        userChannelPreferences: {
          'user-id': {
            'messaging:general': api.ChannelPushPreferencesResponse(
              chatLevel: 'none',
              chatPreferences: _chatPreferencesResponse,
              disabledUntil: DateTime.utc(2026, 12, 31),
            ),
          },
        },
      ),
    );

    final res = await client.setPushPreferences([
      const PushPreferenceInput.channel(channelCid: 'messaging:general', chatLevel: ChatLevel.none),
    ]);

    expect(
      res.getOrThrow(),
      UpsertPushPreferencesResponse(
        duration: '4.21ms',
        userChannelPreferences: {
          'user-id': {
            'messaging:general': ChannelPushPreference(
              chatLevel: ChatLevel.none,
              chatPreferences: _chatPreferences,
              disabledUntil: DateTime.utc(2026, 12, 31),
            ),
          },
        },
      ),
    );
  });

  test("StreamChatClient.setPushPreferences applies the current user's new preferences to them", () async {
    final client = await _connectedClient(
      _defaultApi(userPreferences: {'user-id': const api.PushPreferencesResponse(chatLevel: 'none')}),
    );

    expect(
      client.state.currentUserStream.map((user) => user?.pushPreferences),
      emitsThrough(const PushPreference(chatLevel: ChatLevel.none)),
    );

    await client.setPushPreferences([const PushPreferenceInput(chatLevel: ChatLevel.none)]);
  });

  test('StreamChatClient.setPushPreferences ignores the preferences of other users', () async {
    final client = await _connectedClient(
      _defaultApi(userPreferences: {'other-user-id': const api.PushPreferencesResponse(chatLevel: 'none')}),
    );

    await client.setPushPreferences([const PushPreferenceInput(chatLevel: ChatLevel.none)]);
    await pumpEventQueue();

    expect(client.state.currentUser?.pushPreferences, isNull);
  });

  test('StreamChatClient.setPushPreferences reports each changed channel of the current user', () async {
    final client = await _connectedClient(
      _defaultApi(
        userChannelPreferences: {
          'user-id': {
            'messaging:general': const api.ChannelPushPreferencesResponse(chatLevel: 'none'),
            'messaging:random': const api.ChannelPushPreferencesResponse(chatLevel: 'all'),
          },
        },
      ),
    );

    final events = client.on(EventType.channelPushPreferenceUpdated).cast<ChannelPushPreferenceUpdatedEvent>();
    expect(
      events.map((event) => (event.cid, event.channelPushPreference)),
      emitsInOrder([
        ('messaging:general', const ChannelPushPreference(chatLevel: ChatLevel.none)),
        ('messaging:random', const ChannelPushPreference(chatLevel: ChatLevel.all)),
      ]),
    );

    await client.setPushPreferences([
      const PushPreferenceInput.channel(channelCid: 'messaging:general', chatLevel: ChatLevel.none),
      const PushPreferenceInput.channel(channelCid: 'messaging:random', chatLevel: ChatLevel.all),
    ]);
  });

  test('StreamChatClient.setPushPreferences returns the failure without throwing', () async {
    const error = StreamClientException(message: 'boom');
    final defaultApi = MockDefaultApi();
    when(
      () => defaultApi.updatePushNotificationPreferences(
        upsertPushPreferencesRequest: any(named: 'upsertPushPreferencesRequest'),
      ),
    ).thenAnswer((_) async => const Result.failure(error));
    final client = _client(defaultApi);

    final res = await client.setPushPreferences([const PushPreferenceInput(chatLevel: ChatLevel.none)]);

    expect(res.exceptionOrNull(), error);
  });

  test('StreamChatClient.setPushPreferences leaves the current user alone when it fails', () async {
    final defaultApi = MockDefaultApi();
    when(
      () => defaultApi.updatePushNotificationPreferences(
        upsertPushPreferencesRequest: any(named: 'upsertPushPreferencesRequest'),
      ),
    ).thenAnswer((_) async => const Result.failure(StreamClientException(message: 'boom')));
    final client = await _connectedClient(
      defaultApi,
      user: OwnUser(
        id: 'user-id',
        pushPreferences: const PushPreference(chatLevel: ChatLevel.all),
      ),
    );

    await client.setPushPreferences([const PushPreferenceInput(chatLevel: ChatLevel.none)]);
    await pumpEventQueue();

    expect(client.state.currentUser?.pushPreferences, const PushPreference(chatLevel: ChatLevel.all));
  });
}

const _chatPreferencesResponse = api.ChatPreferencesResponse(
  channelMentions: 'all',
  defaultPreference: 'none',
  directMentions: 'all',
  groupMentions: 'none',
  hereMentions: 'all',
  roleMentions: 'none',
  threadReplies: 'all',
);

const _chatPreferences = ChatPreferences(
  channelMentions: ChatPreferenceLevel.all,
  defaultPreference: ChatPreferenceLevel.none,
  directMentions: ChatPreferenceLevel.all,
  groupMentions: ChatPreferenceLevel.none,
  hereMentions: ChatPreferenceLevel.all,
  roleMentions: ChatPreferenceLevel.none,
  threadReplies: ChatPreferenceLevel.all,
);

MockDefaultApi _defaultApi({
  Map<String, api.PushPreferencesResponse> userPreferences = const {},
  Map<String, Map<String, api.ChannelPushPreferencesResponse>> userChannelPreferences = const {},
}) {
  final defaultApi = MockDefaultApi();
  when(
    () => defaultApi.updatePushNotificationPreferences(
      upsertPushPreferencesRequest: any(named: 'upsertPushPreferencesRequest'),
    ),
  ).thenAnswer(
    (_) async => Result.success(
      api.UpsertPushPreferencesResponse(
        duration: '4.21ms',
        userPreferences: userPreferences,
        userChannelPreferences: userChannelPreferences,
      ),
    ),
  );
  return defaultApi;
}

Future<StreamChatClient> _connectedClient(MockDefaultApi defaultApi, {OwnUser? user}) async {
  when(defaultApi.getApp).thenAnswer((_) async => Result.success(fakeGetApplicationResponse()));
  final ownUser = user ?? OwnUser(id: 'user-id');
  final ws = FakeChatServer(user: ownUser);
  final client = StreamChatClient('test-api-key', defaultApi: defaultApi, wsProvider: ws.connect);
  addTearDown(client.dispose);
  await client.connectUser(ownUser, testUserToken(ownUser.id).rawValue);
  return client;
}

StreamChatClient _client(api.DefaultApi defaultApi) {
  final client = StreamChatClient('test-api-key', defaultApi: defaultApi);
  addTearDown(client.dispose);
  return client;
}

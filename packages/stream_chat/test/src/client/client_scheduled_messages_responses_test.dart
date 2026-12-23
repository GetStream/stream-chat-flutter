import 'package:clock/clock.dart' show Clock, withClock;
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/open_api/api.dart' as api;
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../fakes.dart';
import 'message_fixtures.dart' as messages;
import 'scheduled_messages_harness.dart';

// The requests each scheduled message call sends, the responses it returns,
// and the failures it returns instead of throwing.
void main() {
  final harness = useScheduledMessageClient();

  test(
    'StreamChatClient.scheduleMessage sends the message, time and push options and returns the scheduled message',
    () async {
      final message = Message(
        id: 'scheduled-id',
        text: 'Good morning @mo',
        mentionedUsers: [User(id: 'mo')],
        parentId: 'parent-id',
        showInChannel: true,
        quotedMessageId: 'quoted-id',
        custom: const {'mood': 'happy'},
      );
      final request = api.SendMessageRequest(
        message: const api.MessageRequest(
          id: 'scheduled-id',
          text: 'Good morning @mo',
          type: api.MessageRequestType.regular,
          attachments: [],
          mentionedUsers: ['mo'],
          parentId: 'parent-id',
          quotedMessageId: 'quoted-id',
          showInChannel: true,
          silent: false,
          pinned: false,
          custom: {'mood': 'happy'},
        ),
        scheduledAt: scheduledAt,
        skipPush: true,
        skipEnrichUrl: true,
      );
      when(
        () => harness.defaultApi.sendMessage(type: 'messaging', id: 'general', sendMessageRequest: request),
      ).thenAnswer(
        (_) async => Result.success(
          api.SendMessageResponse(
            duration: '0.01ms',
            message: messages.generatedMessage,
            scheduledMessage: _generatedScheduledMessage,
          ),
        ),
      );

      final result = await withClockAt(
        now,
        () => harness.client.scheduleMessage(
          message,
          'general',
          'messaging',
          scheduledAt: scheduledAt,
          skipPush: true,
          skipEnrichUrl: true,
        ),
      );

      final response = result.getOrThrow();
      expect(response.duration, '0.01ms');
      expect(response.message, messages.expectedMessageLike(response.message));
      expect(response.scheduledMessage, _expectedScheduledMessageLike(response.scheduledMessage!));
      verify(
        () => harness.defaultApi.sendMessage(type: 'messaging', id: 'general', sendMessageRequest: request),
      ).called(1);
    },
  );

  test('StreamChatClient.scheduleMessage returns no scheduled message for one sent right away', () async {
    final message = Message(id: 'sent-id', text: 'Good morning');
    harness.stubSchedule(message, () async => sentRightAway(message));

    final response = (await harness.schedule(message)).getOrThrow();

    expect(response.message.id, 'sent-id');
    expect(response.scheduledMessage, isNull);
  });

  test('StreamChatClient.scheduleMessage returns the failure without throwing', () async {
    final message = Message(id: 'a', text: 'Good morning');
    harness.stubSchedule(message, () async => Result.failure(rejected));

    final result = await harness.schedule(message);

    expect(result, isA<Failure>().having((it) => it.error, 'error', rejected));
  });

  test('Channel.scheduleMessage returns the failure without throwing', () async {
    final message = Message(id: 'a', text: 'Good morning');
    harness
      ..stubSchedule(message, () async => Result.failure(rejected))
      ..stubQueryChannel(
        ChannelState(
          channel: ChannelModel(id: 'general', type: 'messaging'),
        ),
      );
    final channel = harness.client.channel('messaging', id: 'general');
    await channel.watch();

    final result = await withClockAt(now, () => channel.scheduleMessage(message, scheduledAt: scheduledAt));

    expect(result, isA<Failure>().having((it) => it.error, 'error', rejected));
  });

  test(
    'StreamChatClient.queryScheduledMessages sends the channel, statuses, limit and cursor and returns the page',
    () async {
      const request = api.QueryScheduledMessagesRequest(
        filter: api.ScheduledMessagesFilter(
          cid: testCid,
          status: [api.ScheduledMessageQueryStatus.scheduled, api.ScheduledMessageQueryStatus.failed],
        ),
        limit: 10,
        next: 'page-2',
      );
      when(() => harness.defaultApi.queryScheduledMessages(queryScheduledMessagesRequest: request)).thenAnswer(
        (_) async => Result.success(
          api.QueryScheduledMessagesResponse(
            duration: '0.01ms',
            scheduledMessages: [_generatedScheduledMessage],
            next: 'page-3',
          ),
        ),
      );

      final result = await harness.client.queryScheduledMessages(
        query: const ScheduledMessagesQuery(
          cid: testCid,
          statuses: [ScheduledMessageStatus.scheduled, ScheduledMessageStatus.failed],
          limit: 10,
          next: 'page-2',
        ),
      );

      final response = result.getOrThrow();
      final channel = response.scheduledMessages.single.channel!;
      expect((channel.cid, channel.id, channel.type), (testCid, 'general', 'messaging'));
      expect(channel.memberCount, 2);
      expect(channel.members, [fakeChannelMember()]);
      expect(
        response,
        QueryScheduledMessagesResponse(
          duration: '0.01ms',
          scheduledMessages: [_expectedScheduledMessageLike(response.scheduledMessages.single)],
          next: 'page-3',
        ),
      );
    },
  );

  test('StreamChatClient.queryScheduledMessages reads the message a scheduled message quotes', () async {
    harness.stubQuery(
      Result.success(
        api.QueryScheduledMessagesResponse(
          duration: '0.01ms',
          scheduledMessages: [
            _generatedScheduledMessageWith(quotedMessage: messages.generatedMessage),
          ],
        ),
      ),
    );

    final response = (await harness.client.queryScheduledMessages()).getOrThrow();

    final quoted = response.scheduledMessages.single.message.quotedMessage;
    expect(quoted, messages.expectedMessageLike(quoted!));
  });

  test('StreamChatClient.queryScheduledMessages reads no failure on a scheduled message that has not failed', () async {
    harness.stubQuery(
      Result.success(
        api.QueryScheduledMessagesResponse(
          duration: '0.01ms',
          scheduledMessages: [_generatedScheduledMessageWith(status: api.ScheduledMessageStatus.scheduled)],
        ),
      ),
    );

    final response = (await harness.client.queryScheduledMessages()).getOrThrow();

    expect(response.scheduledMessages.single.failure, isNull);
  });

  test('StreamChatClient.queryScheduledMessages sends no filter when the query names none', () async {
    harness.stubQuery(fakePage(const []));

    await harness.client.queryScheduledMessages();

    verify(
      () => harness.defaultApi.queryScheduledMessages(
        queryScheduledMessagesRequest: const api.QueryScheduledMessagesRequest(),
      ),
    ).called(1);
  });

  test('StreamChatClient.queryScheduledMessages returns the failure without throwing', () async {
    harness.stubQuery(const Result.failure(offline));

    final result = await harness.client.queryScheduledMessages();

    expect(result, isA<Failure>().having((it) => it.error, 'error', offline));
  });

  test('StreamChatClient.loadScheduledMessages returns the failure without throwing', () async {
    harness.stubQuery(const Result.failure(offline));

    final result = await harness.client.loadScheduledMessages();

    expect(result, isA<Failure>().having((it) => it.error, 'error', offline));
  });

  test('StreamChatClient.updateScheduledMessage sends the message and time and returns the saved copy', () async {
    await harness.hold([fakeScheduledMessage('scheduled-id')]);
    final edited = Message(id: 'scheduled-id', text: 'Good evening');
    final later = DateTime.utc(2026, 11, 3, 9);
    final request = api.UpdateScheduledMessageRequest(
      message: const api.MessageRequest(
        id: 'scheduled-id',
        text: 'Good evening',
        type: api.MessageRequestType.regular,
        attachments: [],
        mentionedUsers: [],
        silent: false,
        pinned: false,
        custom: {},
      ),
      scheduledAt: later,
    );
    when(
      () => harness.defaultApi.updateScheduledMessage(id: 'scheduled-id', updateScheduledMessageRequest: request),
    ).thenAnswer(
      (_) async => Result.success(
        api.UpdateScheduledMessageResponse(duration: '0.01ms', scheduledMessage: _generatedScheduledMessage),
      ),
    );

    final result = await harness.client.updateScheduledMessage('scheduled-id', edited, scheduledAt: later);

    final response = result.getOrThrow();
    expect(
      response,
      UpdateScheduledMessageResponse(
        duration: '0.01ms',
        scheduledMessage: _expectedScheduledMessageLike(response.scheduledMessage),
      ),
    );
  });

  test('StreamChatClient.updateScheduledMessage returns the failure without throwing', () async {
    await harness.hold([fakeScheduledMessage('a')]);
    final edited = Message(id: 'a', text: 'Good evening');
    when(() => harness.updateCall('a', message: edited)).thenAnswer((_) async => Result.failure(rejected));

    final result = await harness.client.updateScheduledMessage('a', edited);

    expect(result, isA<Failure>().having((it) => it.error, 'error', rejected));
  });

  test('StreamChatClient.rescheduleMessage returns the failure without throwing', () async {
    await harness.hold([fakeScheduledMessage('a')]);
    final later = DateTime.utc(2026, 11, 3, 9);
    when(() => harness.updateCall('a', scheduledAt: later)).thenAnswer((_) async => Result.failure(rejected));

    final result = await harness.client.rescheduleMessage('a', scheduledAt: later);

    expect(result, isA<Failure>().having((it) => it.error, 'error', rejected));
  });

  test('StreamChatClient.deleteScheduledMessage returns the deleted copy', () async {
    when(() => harness.defaultApi.deleteScheduledMessage(id: 'scheduled-id')).thenAnswer(
      (_) async => Result.success(
        api.DeleteScheduledMessageResponse(duration: '0.01ms', scheduledMessage: _generatedScheduledMessage),
      ),
    );

    final result = await harness.client.deleteScheduledMessage('scheduled-id');

    final response = result.getOrThrow();
    expect(
      response,
      DeleteScheduledMessageResponse(
        duration: '0.01ms',
        scheduledMessage: _expectedScheduledMessageLike(response.scheduledMessage),
      ),
    );
  });

  test('StreamChatClient.deleteScheduledMessage returns the failure without throwing', () async {
    when(() => harness.defaultApi.deleteScheduledMessage(id: 'a')).thenAnswer((_) async => Result.failure(rejected));

    final result = await harness.client.deleteScheduledMessage('a');

    expect(result, isA<Failure>().having((it) => it.error, 'error', rejected));
  });

  test('StreamChatClient.sendScheduledMessageNow returns the scheduled message being sent', () async {
    when(() => harness.defaultApi.sendScheduledMessageNow(id: 'scheduled-id')).thenAnswer(
      (_) async => Result.success(
        api.SendScheduledMessageNowResponse(duration: '0.01ms', scheduledMessage: _generatedScheduledMessage),
      ),
    );

    final result = await harness.client.sendScheduledMessageNow('scheduled-id');

    final response = result.getOrThrow();
    expect(
      response,
      SendScheduledMessageNowResponse(
        duration: '0.01ms',
        scheduledMessage: _expectedScheduledMessageLike(response.scheduledMessage),
      ),
    );
  });

  test('StreamChatClient.sendScheduledMessageNow returns the failure without throwing', () async {
    when(() => harness.defaultApi.sendScheduledMessageNow(id: 'a')).thenAnswer((_) async => Result.failure(rejected));

    final result = await harness.client.sendScheduledMessageNow('a');

    expect(result, isA<Failure>().having((it) => it.error, 'error', rejected));
  });

  test('StreamChatClient.resendScheduledMessage returns the failure without throwing', () async {
    final failed = await harness.scheduleUnreachable(Message(id: 'a', text: 'Good morning'));
    harness.stubSchedule(failed.message, () async => const Result.failure(offline));

    final result = await withClockAt(now, () => harness.client.resendScheduledMessage('a'));

    expect(result, isA<Failure>().having((it) => it.error, 'error', offline));
  });
}

// Runs [body] with the clock fixed at [time].
T withClockAt<T>(DateTime time, T Function() body) => withClock(Clock.fixed(time), body);

// A generated scheduled message with every field the SDK reads.
final _generatedScheduledMessage = _generatedScheduledMessageWith();

// The [_generatedScheduledMessage], with [status] and quoting [quotedMessage]
// if given.
api.ScheduledMessageResponse _generatedScheduledMessageWith({
  api.ScheduledMessageStatus status = api.ScheduledMessageStatus.failed,
  api.MessageResponse? quotedMessage,
}) => api.ScheduledMessageResponse(
  channel: api.ScheduledMessageChannelResponse(
    cid: testCid,
    id: 'general',
    type: 'messaging',
    name: 'General',
    image: 'https://example.com/general.png',
    memberCount: 2,
    members: [fakeChannelMemberResponse()],
  ),
  cid: testCid,
  createdAt: DateTime.utc(2026, 10, 29),
  failureReason: api.ScheduledMessageFailureReason.channelFrozen,
  id: 'scheduled-id',
  message: api.ScheduledMessageContentResponse(
    attachments: const [
      api.Attachment(type: 'image', imageUrl: 'https://cdn.example.com/cat.png', custom: {'size': 10}),
    ],
    custom: const {'mood': 'happy'},
    html: '<p>Good morning</p>',
    mentionedChannel: true,
    mentionedGroupIds: const ['group-id'],
    mentionedHere: false,
    mentionedRoles: const ['admin'],
    mentionedUsers: const ['mo'],
    mml: '<mml></mml>',
    parentId: 'parent-id',
    pinExpires: DateTime.utc(2026, 12),
    pinned: true,
    pollId: 'poll-id',
    quotedMessage: quotedMessage,
    quotedMessageId: 'quoted-id',
    restrictedVisibility: const ['mo'],
    sharedLocation: api.ScheduledMessageLocation(
      createdByDeviceId: 'device-id',
      endAt: DateTime.utc(2026, 11, 3),
      latitude: 1.5,
      longitude: 2.5,
    ),
    showInChannel: true,
    silent: true,
    text: 'Good morning @mo',
    type: 'regular',
  ),
  scheduledAt: DateTime.utc(2026, 11, 2, 9),
  status: status,
  updatedAt: DateTime.utc(2026, 10, 30),
  user: fakeUserResponse('scheduler'),
);

// The [ScheduledMessage] that [_generatedScheduledMessage] maps to.
//
// A received attachment gets a new local id, and a shared location is dated
// when it is read, so those values are taken from [actual]. A scheduled message compares its channel summary by its custom
// data, which holds the name and image.
ScheduledMessage _expectedScheduledMessageLike(ScheduledMessage actual) => ScheduledMessage(
  id: 'scheduled-id',
  cid: testCid,
  channel: ChannelModel(
    cid: testCid,
    id: 'general',
    type: 'messaging',
    custom: const {'name': 'General', 'image': 'https://example.com/general.png'},
  ),
  user: fakeUser('scheduler'),
  message: Message(
    id: 'scheduled-id',
    text: 'Good morning @mo',
    attachments: [
      Attachment(
        id: actual.message.attachments.single.id,
        type: 'image',
        imageUrl: 'https://cdn.example.com/cat.png',
        custom: const {'size': 10},
        uploadState: const UploadState.success(),
      ),
    ],
    mentionedChannel: true,
    mentionedGroupIds: const ['group-id'],
    mentionedHere: false,
    mentionedRoles: const ['admin'],
    mentionedUsers: [User(id: 'mo')],
    silent: true,
    parentId: 'parent-id',
    quotedMessageId: 'quoted-id',
    showInChannel: true,
    pinned: true,
    pinExpires: DateTime.utc(2026, 12),
    pollId: 'poll-id',
    custom: const {'mood': 'happy'},
    restrictedVisibility: const ['mo'],
    sharedLocation: Location(
      latitude: 1.5,
      longitude: 2.5,
      createdByDeviceId: 'device-id',
      endAt: DateTime.utc(2026, 11, 3),
      createdAt: actual.message.sharedLocation?.createdAt,
      updatedAt: actual.message.sharedLocation?.updatedAt,
    ),
    html: '<p>Good morning</p>',
    mml: '<mml></mml>',
    user: fakeUser('scheduler'),
    createdAt: DateTime.utc(2026, 11, 2, 9),
    updatedAt: DateTime.utc(2026, 10, 30),
    state: MessageState.sent,
  ),
  scheduledAt: DateTime.utc(2026, 11, 2, 9),
  status: ScheduledMessageStatus.failed,
  failure: const ScheduledMessageFailure.sendingFailed(
    reason: ScheduledMessageSendingFailureReason.channelFrozen,
  ),
  createdAt: DateTime.utc(2026, 10, 29),
  updatedAt: DateTime.utc(2026, 10, 30),
);

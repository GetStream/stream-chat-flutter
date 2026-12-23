import 'package:clock/clock.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/open_api/api.dart' as api;
import 'package:stream_chat/src/repository/mapper/attachments_mapper.dart' show AttachmentRequestMapper;
import 'package:stream_chat/src/repository/mapper/messages_mapper.dart' show MessageRequestMapper;
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../fakes.dart';
import '../mocks.dart';
import '../utils.dart';
import '../ws/fake_chat_server.dart';
import 'query_channels_fixtures.dart';

// Fixtures and a connected client shared by the scheduled message tests.

const testCid = 'messaging:general';

final testUser = fakeUser('test-user-id');
final testToken = testUserToken(testUser.id).rawValue;
// The error a request on a scheduled message that no longer exists gets.
final missingError = apiException(
  code: StreamErrorCode.notFound,
  message: 'UpdateScheduledMessage failed with error: "scheduled message a not found"',
  statusCode: 404,
);

// The error a request on a scheduled message quoting a deleted message gets.
final quoteDeletedError = apiException(
  code: StreamErrorCode.notFound,
  message: 'UpdateScheduledMessage failed with error: "Can\'t quote this message. The message has been deleted"',
  statusCode: 404,
);
const offline = StreamNetworkException(message: 'No connection');

// The codes of the errors that refuse a scheduled message request because the
// time is too far ahead, the message can no longer be changed, is being sent,
// was changed at the same time, was already sent, or was deleted.
const scheduledAtTooFarCode = 116;
const scheduledMessageNotEditableCode = 120;
const scheduledMessageSendingCode = 121;
const scheduledMessageConflictCode = 122;
const scheduledMessageAlreadySentCode = 123;
const scheduledMessageCanceledCode = 124;

// The error that refuses a scheduled message request with [code].
StreamApiException refusedWith(int code) {
  return apiException(code: StreamErrorCode(code), message: 'Refused');
}

// The time the scheduling tests run at, and the time they schedule for.
final now = DateTime.utc(2026, 10, 30, 12);
final scheduledAt = now.add(const Duration(days: 1));

// An error that refuses to schedule a message.
final rejected = apiException(message: 'Too many scheduled messages');

// The generated answer for [message] scheduled as [scheduledMessage].
Result<api.SendMessageResponse> scheduled(Message message, ScheduledMessage scheduledMessage) {
  return Result.success(
    api.SendMessageResponse(
      duration: '0.01ms',
      message: generatedMessage(message),
      scheduledMessage: generatedScheduledMessage(scheduledMessage),
    ),
  );
}

// The generated answer for [message] when its time had passed and it was sent.
Result<api.SendMessageResponse> sentRightAway(Message message) {
  return Result.success(api.SendMessageResponse(duration: '0.01ms', message: generatedMessage(message)));
}

// A scheduled message in a channel other than [testCid].
final elsewhere = fakeScheduledMessage('there', cid: 'messaging:other', scheduledAt: DateTime.utc(2026, 11, 3));

// A scheduled message as the server returns it, or, unless [isOnServer], one
// never on the server, which has no server dates.
//
// One on the server is built the way the client reads it from the server: its
// message carries its ID, its user and its dates, and is sent.
ScheduledMessage fakeScheduledMessage(
  String id, {
  String cid = testCid,
  DateTime? scheduledAt,
  DateTime? updatedAt,
  String text = 'Good morning',
  String? parentId,
  ScheduledMessageStatus status = ScheduledMessageStatus.scheduled,
  ScheduledMessageFailure? failure,
  bool isOnServer = true,
}) {
  final at = scheduledAt ?? DateTime.utc(2026, 11, 2, 9);
  final changedAt = updatedAt ?? DateTime.utc(2026, 10, 29);
  return ScheduledMessage(
    id: id,
    cid: cid,
    user: testUser,
    message: isOnServer
        ? serverMessage(
            Message(id: id, text: text, parentId: parentId),
            scheduledAt: at,
            updatedAt: changedAt,
          )
        : Message(id: id, text: text, parentId: parentId),
    scheduledAt: at,
    status: status,
    failure: failure,
    createdAt: isOnServer ? DateTime.utc(2026, 10, 29) : null,
    updatedAt: isOnServer ? changedAt : null,
  );
}

// [message] as the client reads it back from a scheduled message on the
// server, scheduled at [scheduledAt] and last changed at [updatedAt].
Message serverMessage(Message message, {required DateTime scheduledAt, required DateTime updatedAt}) {
  return message.copyWith(
    user: testUser,
    createdAt: scheduledAt,
    updatedAt: updatedAt,
    state: updatedAt.isAfter(scheduledAt) ? MessageState.updated : MessageState.sent,
  );
}

// The generated form of [scheduledMessage], which the client reads back as an
// equal one when [scheduledMessage] is shaped like [fakeScheduledMessage]'s.
api.ScheduledMessageResponse generatedScheduledMessage(ScheduledMessage scheduledMessage) {
  final message = scheduledMessage.message;
  return api.ScheduledMessageResponse(
    cid: scheduledMessage.cid,
    createdAt: scheduledMessage.createdAt,
    failureReason: switch (scheduledMessage.failure) {
      ScheduledMessageSendingFailed(:final reason?) => api.ScheduledMessageFailureReason(reason),
      _ => null,
    },
    id: scheduledMessage.id,
    message: api.ScheduledMessageContentResponse(
      attachments: [for (final attachment in message.attachments) attachment.toRequest()],
      custom: message.custom,
      mentionedUsers: [for (final user in message.mentionedUsers) user.id],
      parentId: message.parentId,
      quotedMessageId: message.quotedMessageId,
      showInChannel: message.showInChannel,
      silent: message.silent,
      text: message.text ?? '',
      type: message.type,
    ),
    scheduledAt: scheduledMessage.scheduledAt,
    status: api.ScheduledMessageStatus(scheduledMessage.status),
    updatedAt: scheduledMessage.updatedAt,
    user: fakeUserResponse(scheduledMessage.user.id),
  );
}

// The generated form of [message], as a scheduling answer carries it.
api.MessageResponse generatedMessage(Message message) => api.MessageResponse(
  attachments: const [],
  cid: testCid,
  createdAt: DateTime.utc(2026, 10, 30),
  custom: message.custom,
  deletedReplyCount: 0,
  html: '',
  id: message.id,
  latestReactions: const [],
  mentionedChannel: false,
  mentionedHere: false,
  mentionedUsers: const [],
  ownReactions: const [],
  pinned: false,
  reactionCounts: const {},
  reactionScores: const {},
  replyCount: 0,
  restrictedVisibility: const [],
  shadowed: false,
  silent: false,
  text: message.text ?? '',
  type: message.type,
  updatedAt: DateTime.utc(2026, 10, 30),
  user: fakeUserResponse(testUser.id),
);

Result<api.QueryScheduledMessagesResponse> fakePage(List<ScheduledMessage> messages, {String? next}) {
  return Result.success(
    api.QueryScheduledMessagesResponse(
      duration: '0.01ms',
      scheduledMessages: messages.map(generatedScheduledMessage).toList(),
      next: next,
    ),
  );
}

Result<api.UpdateScheduledMessageResponse> fakeUpdate(ScheduledMessage message) {
  return Result.success(
    api.UpdateScheduledMessageResponse(duration: '0.01ms', scheduledMessage: generatedScheduledMessage(message)),
  );
}

Result<api.DeleteScheduledMessageResponse> fakeDelete(ScheduledMessage message) {
  return Result.success(
    api.DeleteScheduledMessageResponse(duration: '0.01ms', scheduledMessage: generatedScheduledMessage(message)),
  );
}

Result<api.SendScheduledMessageNowResponse> fakeSendNow(ScheduledMessage message) {
  return Result.success(
    api.SendScheduledMessageNowResponse(duration: '0.01ms', scheduledMessage: generatedScheduledMessage(message)),
  );
}

// The generated request that schedules [message] at [at].
api.SendMessageRequest scheduleRequest(
  Message message,
  DateTime at, {
  bool skipPush = false,
  bool skipEnrichUrl = false,
}) {
  return api.SendMessageRequest(
    message: message.toRequest(),
    scheduledAt: at,
    skipPush: skipPush,
    skipEnrichUrl: skipEnrichUrl,
  );
}

// The generated request that replaces a scheduled message's message with
// [message] and moves it to [scheduledAt], whichever are given.
api.UpdateScheduledMessageRequest updateRequest({Message? message, DateTime? scheduledAt}) {
  return api.UpdateScheduledMessageRequest(message: message?.toRequest(), scheduledAt: scheduledAt);
}

List<String> idsOf(List<ScheduledMessage>? messages) => [for (final it in messages ?? const []) it.id];

// A query for the page after [next]; null is the first.
Matcher pageAfter(String? next) => isA<api.QueryScheduledMessagesRequest>().having((q) => q.next, 'next', next);

// Matches a future that completes with a failure whose error matches
// [matcher].
Matcher completesWithFailure(Object? matcher) {
  return completion(isA<Failure>().having((it) => it.error, 'error', matcher));
}

// Awaits [request], expecting it to fail with [fails] when given, and to
// succeed otherwise.
Future<void> expectRequest(Future<Result<Object?>> request, Object? fails) async {
  if (fails == null) {
    await expectLater(request, completion(isA<Success<Object?>>()));
    return;
  }

  await expectLater(request, completesWithFailure(fails));
}

Future<void> settle() => pumpEventQueue();

// Gives each test a client connected as [testUser] on a fake API, with the
// scheduled messages loaded unless [loaded] is false.
ScheduledMessageHarness useScheduledMessageClient({bool loaded = true}) {
  final harness = ScheduledMessageHarness();

  setUpAll(() {
    registerFallbackValue(FakeMessage());
    registerFallbackValue(const PaginationParams());
    registerFallbackValue(<String, Object?>{});
    registerFallbackValue(const api.ChannelGetOrCreateRequest());
    registerFallbackValue(const api.QueryChannelsRequest());
    registerFallbackValue(const api.QueryScheduledMessagesRequest());
    registerFallbackValue(const api.UpdateScheduledMessageRequest());
    registerFallbackValue(const api.SendMessageRequest(message: api.MessageRequest()));
  });

  setUp(() async {
    final defaultApi = harness.defaultApi = MockDefaultApi();
    when(defaultApi.getApp).thenAnswer((_) async => Result.success(fakeGetApplicationResponse()));
    final fileUploader = harness.fileUploader = MockAttachmentFileUploader();
    harness.logs.clear();
    final client = harness.client = StreamChatClient(
      'test-api-key',
      defaultApi: defaultApi,
      chatApi: FakeChatApi(),
      wsProvider: FakeChatServer().connect,
      attachmentFileUploaderProvider: (_) => fileUploader,
      logConfig: StreamLogConfig(handler: _CapturingHandler(harness.logs.add)),
    );
    addTearDown(client.dispose);
    await client.connectUser(testUser, testToken);
    // The connection recovers once connected, before anything is loaded.
    await settle();
    if (loaded) await harness.loadAllScheduledMessages();
  });

  return harness;
}

// A client connected as [testUser] on a fake API, and the helpers that drive
// it. Each test gets a new client.
class ScheduledMessageHarness {
  late MockDefaultApi defaultApi;
  late MockAttachmentFileUploader fileUploader;
  late StreamChatClient client;

  // The messages the client logged.
  final logs = <String>[];

  // Loads an empty list, so the scheduled messages count as all loaded.
  Future<void> loadAllScheduledMessages() async {
    stubQuery(fakePage(const []));
    await client.loadScheduledMessages();
    clearInteractions(defaultApi);
  }

  // Delivers [type] for [message] the way a web-socket event arrives.
  Future<void> receive(String type, ScheduledMessage message) async {
    final user = message.user;
    client.handleEvent(switch (type) {
      EventType.scheduledMessageCreated => ScheduledMessageCreatedEvent(
        cid: message.cid,
        scheduledMessage: message,
        user: user,
        isLocal: false,
      ),
      EventType.scheduledMessageUpdated => ScheduledMessageUpdatedEvent(
        cid: message.cid,
        scheduledMessage: message,
        user: user,
        isLocal: false,
      ),
      EventType.scheduledMessageFailed => ScheduledMessageFailedEvent(
        cid: message.cid,
        scheduledMessage: message,
        user: user,
        isLocal: false,
      ),
      EventType.scheduledMessageSent => ScheduledMessageSentEvent(
        cid: message.cid,
        scheduledMessage: message,
        user: user,
        messageId: message.id,
        isLocal: false,
      ),
      _ => ScheduledMessageDeletedEvent(cid: message.cid, scheduledMessage: message, user: user, isLocal: false),
    });
    await settle();
  }

  // The statuses the scheduled message [id] is listed with while [run] runs,
  // one for each copy of it listed, and null when it stops being listed. What
  // [run] throws is thrown, so a test of a misuse asserts it.
  Future<List<ScheduledMessageStatus?>> statusesDuring(
    Future<void> Function() run, {
    String id = 'a',
  }) async {
    ScheduledMessage? listed(List<ScheduledMessage> scheduledMessages) {
      return scheduledMessages.where((it) => it.id == id).firstOrNull;
    }

    final statuses = <ScheduledMessageStatus?>[];
    var last = listed(client.state.scheduledMessages);
    final subscription = client.state.scheduledMessagesStream.listen((scheduledMessages) {
      final copy = listed(scheduledMessages);
      if (copy == last) return;

      last = copy;
      statuses.add(copy?.status);
    });

    try {
      await run();
      await settle();
    } finally {
      await subscription.cancel();
    }

    return statuses;
  }

  // Makes the client hold [messages], as if each had just been scheduled.
  Future<void> hold(List<ScheduledMessage> messages) async {
    for (final message in messages) {
      await receive(EventType.scheduledMessageCreated, message);
    }
  }

  // Schedules [message] at [scheduledAt], then lets the events it emits
  // through.
  Future<Result<ScheduleMessageResponse>> schedule(Message message) async {
    try {
      return await withClock(
        Clock.fixed(now),
        () => client.scheduleMessage(message, 'general', 'messaging', scheduledAt: scheduledAt),
      );
    } finally {
      await settle();
    }
  }

  // The request that schedules [message] at [at], for `when` and `verify`.
  Future<Result<api.SendMessageResponse>> scheduleCall(Message message, [DateTime? at]) {
    return defaultApi.sendMessage(
      type: 'messaging',
      id: 'general',
      sendMessageRequest: scheduleRequest(message, at ?? scheduledAt),
    );
  }

  // Any request that schedules or sends a message, for `when` and `verify`.
  Future<Result<api.SendMessageResponse>> anyScheduleCall() {
    return defaultApi.sendMessage(
      type: any(named: 'type'),
      id: any(named: 'id'),
      sendMessageRequest: any(named: 'sendMessageRequest'),
    );
  }

  // The request that changes the scheduled message [id], for `when` and
  // `verify`.
  Future<Result<api.UpdateScheduledMessageResponse>> updateCall(String id, {Message? message, DateTime? scheduledAt}) {
    return defaultApi.updateScheduledMessage(
      id: id,
      updateScheduledMessageRequest: updateRequest(message: message, scheduledAt: scheduledAt),
    );
  }

  // Answers scheduling [message] at [scheduledAt] with [answer].
  void stubSchedule(Message message, Future<Result<api.SendMessageResponse>> Function() answer) {
    when(() => scheduleCall(message)).thenAnswer((_) => answer());
  }

  // Schedules [message] while the server can't be reached.
  Future<ScheduledMessage> scheduleUnreachable(Message message) async {
    stubSchedule(message, () async => const Result.failure(offline));
    await expectLater(schedule(message), completesWithFailure(offline));
    return client.state.scheduledMessages.single;
  }

  // Answers every query with [response].
  void stubQuery(Result<api.QueryScheduledMessagesResponse> response) {
    when(
      () => defaultApi.queryScheduledMessages(
        queryScheduledMessagesRequest: any(named: 'queryScheduledMessagesRequest'),
      ),
    ).thenAnswer((_) async => response);
  }

  // Answers a query for the page after [next] with [answer]; null is the first.
  void stubPage(String? next, Future<Result<api.QueryScheduledMessagesResponse>> Function() answer) {
    when(
      () => defaultApi.queryScheduledMessages(
        queryScheduledMessagesRequest: any(named: 'queryScheduledMessagesRequest', that: pageAfter(next)),
      ),
    ).thenAnswer((_) => answer());
  }

  // Answers every query of the channel [testCid] with [channelState].
  void stubQueryChannel(ChannelState channelState) {
    when(
      () => defaultApi.getOrCreateChannel(
        type: 'messaging',
        id: 'general',
        channelGetOrCreateRequest: any(named: 'channelGetOrCreateRequest'),
      ),
    ).thenAnswer((_) async => Result.success(generatedChannelStateResponse(channelState)));
  }

  // Answers every channel list query with [channelStates].
  void stubQueryChannels(List<ChannelState> channelStates) {
    when(
      () => defaultApi.queryChannels(queryChannelsRequest: any(named: 'queryChannelsRequest')),
    ).thenAnswer((_) async => Result.success(generatedQueryChannelsResponse(channelStates)));
  }
}

// Hands the message of each record the client logs to [_onMessage].
class _CapturingHandler extends StreamLogHandler {
  const _CapturingHandler(this._onMessage);

  final void Function(String message) _onMessage;

  @override
  void handle(StreamLogRecord record) => _onMessage(record.message);
}

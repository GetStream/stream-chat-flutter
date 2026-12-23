// ignore_for_file: lines_longer_than_80_chars, cascade_invocations, deprecated_member_use_from_same_package, avoid_redundant_argument_values

import 'dart:async';

import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../../fakes.dart';
import '../../matchers.dart';
import '../../mocks.dart';
import '../../utils.dart';

void main() {
  ChannelState _generateChannelState(
    String channelId,
    String channelType, {
    DateTime? lastMessageAt,
    List<ChannelCapability>? ownCapabilities,
    bool mockChannelConfig = false,
  }) {
    ChannelConfig? config;
    if (mockChannelConfig) {
      config = MockChannelConfig();
      when(() => config!.readEvents).thenReturn(true);
      when(() => config!.typingEvents).thenReturn(true);
    }
    final channel = ChannelModel(
      id: channelId,
      type: channelType,
      config: config,
      ownCapabilities: ownCapabilities,
      lastMessageAt: lastMessageAt,
    );
    final state = ChannelState(channel: channel);
    return state;
  }

  group('Non-Initialized Channel', () {
    late final client = MockStreamChatClient();
    late final moderationClient = MockModerationClient();
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    late Channel channel;

    setUpAll(() {
      // fake clientState
      final clientState = FakeClientState();
      when(() => client.state).thenReturn(clientState);
    });

    setUp(() {
      when(() => client.moderation).thenReturn(moderationClient);
      channel = Channel(client, channelType, channelId);
    });

    tearDown(() {
      channel.dispose();
    });

    test('should be able to set `custom`', () {
      expect(channel.custom.isEmpty, isTrue);

      expect(
        () => channel.custom = {'name': 'test-channel-name'},
        returnsNormally,
      );

      expect(channel.custom.isEmpty, isFalse);
      expect(channel.custom.containsKey('name'), isTrue);
      expect(channel.custom['name'], 'test-channel-name');
    });

    test('should be able to get and set `image`', () {
      expect(channel.custom.isEmpty, isTrue);

      const imageUrl = 'https://getstream.io/some-image';
      channel.image = imageUrl;

      expect(channel.image, imageUrl);
      expect(channel.custom['image'], imageUrl);

      const newImage = 'https://getstream.io/new-image';
      final newChannelInstance = Channel(
        client,
        channelType,
        channelId,
        data: const CreateChannelData(custom: {'image': newImage}),
      );

      expect(newChannelInstance.image, newImage);
      expect(newChannelInstance.custom['image'], newImage);
    });

    test('should be able to get and set `name`', () {
      expect(channel.custom.isEmpty, isTrue);

      const name = 'Channel name';
      channel.name = name;

      expect(channel.name, name);
      expect(channel.custom['name'], name);

      const newName = 'New channel name';
      final newChannelInstance = Channel(
        client,
        channelType,
        channelId,
        data: const CreateChannelData(custom: {'name': newName}),
      );

      expect(newChannelInstance.name, newName);
      expect(newChannelInstance.custom['name'], newName);
    });

    test('setters remain usable after a failed watch()', () async {
      // Make initialization fail.
      when(
        () => client.queryChannel(
          channelType,
          channelId: any(named: 'channelId'),
          channelData: any(named: 'channelData'),
          state: any(named: 'state'),
          watch: any(named: 'watch'),
          presence: any(named: 'presence'),
          messagesPagination: any(named: 'messagesPagination'),
          membersPagination: any(named: 'membersPagination'),
          watchersPagination: any(named: 'watchersPagination'),
          includeScheduledMessages: any(named: 'includeScheduledMessages'),
        ),
      ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.inputError, statusCode: 400)));

      // A failed watch() also completes `initialized` with the error. Attach
      // the expectation up-front so that error has a listener the moment it
      // occurs and isn't reported as an unhandled async error.
      final initializedFailure = expectLater(
        channel.initialized,
        throwsA(isA<StreamApiException>()),
      );

      expect((await channel.watch()).exceptionOrNull(), isA<StreamApiException>());
      await initializedFailure;

      // Init never *succeeded*, so the raw setters must still work. Previously
      // they threw because the completer was merely `isCompleted` (it had
      // completed with an error).
      expect(() => channel.name = 'New name', returnsNormally);
      expect(channel.name, 'New name');
    });

    test('Channel.watch creates the channel with its data and the name set before watching', () async {
      when(
        () => client.queryChannel(
          channelType,
          channelId: any(named: 'channelId'),
          channelData: any(named: 'channelData'),
          state: any(named: 'state'),
          watch: any(named: 'watch'),
          presence: any(named: 'presence'),
          messagesPagination: any(named: 'messagesPagination'),
          membersPagination: any(named: 'membersPagination'),
          watchersPagination: any(named: 'watchersPagination'),
          includeScheduledMessages: any(named: 'includeScheduledMessages'),
        ),
      ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.inputError, statusCode: 400)));
      final newChannel = Channel(
        client,
        channelType,
        channelId,
        data: const CreateChannelData(
          members: [ChannelMemberData(userId: 'mo')],
          custom: {'topic': 'travel'},
        ),
      )..name = 'Travel';
      addTearDown(newChannel.dispose);
      final initializedFailure = expectLater(newChannel.initialized, throwsA(isA<StreamApiException>()));

      await newChannel.watch();

      verify(
        () => client.queryChannel(
          channelType,
          channelId: channelId,
          channelData: const CreateChannelData(
            members: [ChannelMemberData(userId: 'mo')],
            custom: {'topic': 'travel', 'name': 'Travel'},
          ),
          state: any(named: 'state'),
          watch: true,
          presence: any(named: 'presence'),
          messagesPagination: any(named: 'messagesPagination'),
          membersPagination: any(named: 'membersPagination'),
          watchersPagination: any(named: 'watchersPagination'),
          includeScheduledMessages: any(named: 'includeScheduledMessages'),
        ),
      ).called(1);
      await initializedFailure;
    });

    test('Channel.watch returns a failure and fails initialization when the fetched state cannot be applied', () async {
      // A channel without an id adopts the one of the fetched channel, which
      // this state lacks.
      when(
        () => client.queryChannel(
          channelType,
          channelId: any(named: 'channelId'),
          channelData: any(named: 'channelData'),
          state: any(named: 'state'),
          watch: any(named: 'watch'),
          presence: any(named: 'presence'),
          messagesPagination: any(named: 'messagesPagination'),
          membersPagination: any(named: 'membersPagination'),
          watchersPagination: any(named: 'watchersPagination'),
          includeScheduledMessages: any(named: 'includeScheduledMessages'),
        ),
      ).thenAnswer(
        (_) async => const Result.success(ChannelStateResponse(duration: '0ms', channelState: ChannelState())),
      );
      final distinctChannel = Channel(client, channelType, null);
      addTearDown(distinctChannel.dispose);
      final initializedFailure = expectLater(distinctChannel.initialized, throwsA(isA<TypeError>()));

      final res = await distinctChannel.watch();

      expect(res.exceptionOrNull(), isA<TypeError>());
      await initializedFailure;
    });

    test('requests a transcript before the channel is initialized', () async {
      final message = Message(id: 'voice-note');
      when(
        () => client.transcribeMessage(message.id),
      ).thenAnswer((_) async => _transcribeResult(message));

      await channel.transcribeMessage(message);

      verify(() => client.transcribeMessage(message.id)).called(1);
    });
  });

  group('Initialized Channel with Persistence', () {
    late final client = MockStreamChatClientWithPersistence();
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    const channelCid = '$channelType:$channelId';
    late Channel channel;

    setUpAll(() {
      // Fallback values
      registerFallbackValue(FakeMessage());
      registerFallbackValue(<Message>[]);
      registerFallbackValue(FakeAttachmentFile());
      registerFallbackValue(const ChannelFilter.raw({}));
      registerFallbackValue(const BannedUserFilter.raw({}));

      final retryPolicy = RetryPolicy(
        shouldRetry: (_, __, ___) => false,
        delayFactor: Duration.zero,
      );
      when(() => client.retryPolicy).thenReturn(retryPolicy);

      // fake clientState
      final clientState = FakeClientState();
      when(() => client.state).thenReturn(clientState);

      // mock persistence client
      final channelThreads = <String, List<Message>>{};
      when(() => client.chatPersistenceClient.getChannelThreads(channelCid)).thenAnswer((_) async => channelThreads);
      final channelState = _generateChannelState(channelId, channelType);
      when(() => client.chatPersistenceClient.getChannelStateByCid(channelCid)).thenAnswer((_) async => channelState);
      when(() => client.chatPersistenceClient.updateMessages(channelCid, any())).thenAnswer((_) => Future.value());

      // mock channel delivery reporter
      when(
        () => client.channelDeliveryReporter.submitForDelivery(any()),
      ).thenAnswer((_) async {});
    });

    // Setting up a initialized channel
    setUp(() {
      final channelState = _generateChannelState(channelId, channelType);
      channel = Channel.fromState(client, channelState);
    });

    tearDown(() {
      channel.dispose();
    });

    test('Channel.getReplies returns the stored replies and adds them to the thread state without fetching them when '
        'preferOffline is true', () async {
      const parentId = 'test-parent-id';
      final storedReplies = [Message(id: 'stored-reply-id', parentId: parentId)];
      when(
        () => client.chatPersistenceClient.getReplies(
          parentId,
          options: const PaginationParams(limit: 30, lessThan: 'older-id'),
        ),
      ).thenAnswer((_) async => storedReplies);

      final res = await channel.getReplies(parentId, limit: 30, idLt: 'older-id', preferOffline: true);

      expect(res.getOrNull(), GetRepliesResponse(duration: '0ms', messages: storedReplies));
      expect(channel.state!.threads[parentId]?.map((it) => it.id), ['stored-reply-id']);
      verifyNever(
        () => client.getReplies(
          any(),
          limit: any(named: 'limit'),
          idLt: any(named: 'idLt'),
        ),
      );
    });

    test('Channel.getReplies fetches the replies when preferOffline is true but the storage cannot be read', () async {
      const parentId = 'test-parent-id';
      when(
        () => client.chatPersistenceClient.getReplies(parentId, options: const PaginationParams(limit: 20)),
      ).thenThrow(StateError('database closed'));
      final response = GetRepliesResponse(
        duration: '0.01ms',
        messages: [Message(id: 'fetched-reply-id', parentId: parentId)],
      );
      when(() => client.getReplies(parentId, limit: 20)).thenAnswer((_) async => Result.success(response));

      final res = await channel.getReplies(parentId, limit: 20, preferOffline: true);

      expect(res.getOrNull(), response);
    });

    test('Channel.getReplies fetches the replies when preferOffline is true but none are stored', () async {
      const parentId = 'test-parent-id';
      when(
        () => client.chatPersistenceClient.getReplies(parentId, options: const PaginationParams(limit: 30)),
      ).thenAnswer((_) async => []);
      final response = GetRepliesResponse(
        duration: '0.01ms',
        messages: [Message(id: 'fetched-reply-id', parentId: parentId)],
      );
      when(() => client.getReplies(parentId, limit: 30)).thenAnswer((_) async => Result.success(response));

      final res = await channel.getReplies(parentId, limit: 30, preferOffline: true);

      expect(res.getOrNull(), response);
      verify(() => client.getReplies(parentId, limit: 30)).called(1);
    });

    void stubQueryChannel(Result<ChannelStateResponse> result) {
      when(
        () => client.queryChannel(
          channelType,
          channelId: any(named: 'channelId'),
          channelData: any(named: 'channelData'),
          state: any(named: 'state'),
          watch: any(named: 'watch'),
          presence: any(named: 'presence'),
          messagesPagination: any(named: 'messagesPagination'),
          membersPagination: any(named: 'membersPagination'),
          watchersPagination: any(named: 'watchersPagination'),
          includeScheduledMessages: any(named: 'includeScheduledMessages'),
        ),
      ).thenAnswer((_) async => result);
    }

    test('Channel.query answers from the offline storage when preferOffline is true and it holds messages', () async {
      final storedState = ChannelState(
        channel: ChannelModel(cid: channelCid),
        messages: [Message(id: 'stored-message-id')],
      );
      when(() => client.chatPersistenceClient.getChannelStateByCid(channelCid)).thenAnswer((_) async => storedState);

      final res = await channel.query(preferOffline: true);

      expect(res.getOrNull(), ChannelStateResponse(duration: '0ms', channelState: storedState));
      expect(channel.state!.messages.map((it) => it.id), contains('stored-message-id'));
      verifyNever(
        () => client.queryChannel(
          any(),
          channelId: any(named: 'channelId'),
          channelData: any(named: 'channelData'),
          state: any(named: 'state'),
          watch: any(named: 'watch'),
          presence: any(named: 'presence'),
          messagesPagination: any(named: 'messagesPagination'),
          membersPagination: any(named: 'membersPagination'),
          watchersPagination: any(named: 'watchersPagination'),
          includeScheduledMessages: any(named: 'includeScheduledMessages'),
        ),
      );
    });

    test('Channel.query fetches the state when preferOffline is true but the storage cannot be read', () async {
      when(
        () => client.chatPersistenceClient.getChannelStateByCid(channelCid),
      ).thenThrow(StateError('database closed'));
      final fetchedState = ChannelState(channel: ChannelModel(cid: channelCid));
      stubQueryChannel(Result.success(ChannelStateResponse(duration: '0.01ms', channelState: fetchedState)));

      final res = await channel.query(preferOffline: true);

      expect(res.getOrNull(), ChannelStateResponse(duration: '0.01ms', channelState: fetchedState));
    });

    test('Channel.query fetches the state when preferOffline is true but the stored state has no messages', () async {
      final storedState = ChannelState(
        channel: ChannelModel(cid: channelCid),
        messages: const [],
      );
      when(() => client.chatPersistenceClient.getChannelStateByCid(channelCid)).thenAnswer((_) async => storedState);
      final fetchedState = ChannelState(channel: ChannelModel(cid: channelCid));
      stubQueryChannel(Result.success(ChannelStateResponse(duration: '0.01ms', channelState: fetchedState)));

      final res = await channel.query(preferOffline: true);

      expect(res.getOrNull(), ChannelStateResponse(duration: '0.01ms', channelState: fetchedState));
    });

    test('Channel.query answers from the offline storage when fetching the state fails', () async {
      final storedState = ChannelState(channel: ChannelModel(cid: channelCid));
      when(() => client.chatPersistenceClient.getChannelStateByCid(channelCid)).thenAnswer((_) async => storedState);
      stubQueryChannel(const Result.failure(StreamClientException(message: 'boom')));

      final res = await channel.query();

      expect(res.getOrNull(), ChannelStateResponse(duration: '0ms', channelState: storedState));
    });

    test('Channel.query returns the failure and fails initialization when fetching the state and reading the offline '
        'storage both fail', () async {
      const error = StreamClientException(message: 'boom');
      when(
        () => client.chatPersistenceClient.getChannelStateByCid(channelCid),
      ).thenThrow(StateError('database closed'));
      stubQueryChannel(const Result.failure(error));
      final uninitializedChannel = Channel(client, channelType, channelId);
      addTearDown(uninitializedChannel.dispose);
      // Attach the expectation up-front so the error `initialized` completes
      // with has a listener and isn't reported as an unhandled async error.
      final initializedFailure = expectLater(uninitializedChannel.initialized, throwsA(error));

      final res = await uninitializedChannel.query();

      expect(res.exceptionOrNull(), error);
      await initializedFailure;
    });

    test('Channel.watch returns the failure without answering from the offline storage', () async {
      const error = StreamClientException(message: 'boom');
      stubQueryChannel(const Result.failure(error));

      final res = await channel.watch();

      expect(res.exceptionOrNull(), error);
    });

    test('Channel.query reads the offline cache even when scheduled messages are asked for', () async {
      final cached =
          _generateChannelState(
            channelId,
            channelType,
          ).copyWith(
            messages: [Message(id: 'cached', text: 'From the cache')],
          );
      when(
        () => client.chatPersistenceClient.getChannelStateByCid(
          channelCid,
          messagePagination: any(named: 'messagePagination'),
        ),
      ).thenAnswer((_) async => cached);
      when(() => client.channelDeliveryReporter.submitForDelivery(any())).thenAnswer((_) async {});
      await pumpEventQueue();
      // The group shares one client mock.
      clearInteractions(client);

      final res = await channel.query(preferOffline: true, includeScheduledMessages: true);

      expect(res.getOrNull(), ChannelStateResponse(duration: '0ms', channelState: cached));
      verifyNever(
        () => client.queryChannel(
          any(),
          channelId: any(named: 'channelId'),
          channelData: any(named: 'channelData'),
          state: any(named: 'state'),
          watch: any(named: 'watch'),
          presence: any(named: 'presence'),
          messagesPagination: any(named: 'messagesPagination'),
          membersPagination: any(named: 'membersPagination'),
          watchersPagination: any(named: 'watchersPagination'),
          includeScheduledMessages: any(named: 'includeScheduledMessages'),
        ),
      );
    });
  });

  group('Initialized Channel', () {
    late final client = MockStreamChatClient();
    late final moderationClient = MockModerationClient();
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    const channelCid = '$channelType:$channelId';
    late Channel channel;

    setUpAll(() {
      // Fallback values
      registerFallbackValue(FakeMessage());
      registerFallbackValue(FakeAttachmentFile());

      final retryPolicy = RetryPolicy(
        shouldRetry: (_, __, ___) => false,
        delayFactor: Duration.zero,
      );
      when(() => client.retryPolicy).thenReturn(retryPolicy);

      // fake clientState
      final clientState = FakeClientState();
      when(() => client.state).thenReturn(clientState);

      // mock channel delivery reporter
      when(
        () => client.channelDeliveryReporter.submitForDelivery(any()),
      ).thenAnswer((_) async {});
    });

    // Setting up a initialized channel
    setUp(() {
      when(() => client.moderation).thenReturn(moderationClient);
      final channelState = _generateChannelState(
        channelId,
        channelType,
        mockChannelConfig: true,
        ownCapabilities: [ChannelCapability.readEvents],
      );
      channel = Channel.fromState(client, channelState);
    });

    tearDown(() {
      channel.dispose();
      clearInteractions(client);
    });

    test('should throw if trying to set `custom`', () {
      expect(() => channel.custom = {'name': 'test-channel-name'}, throwsA(isA<StateError>()));
    });

    test('Channel.custom reads the current channel, even when its custom data is empty', () {
      final channel = Channel.fromState(
        client,
        ChannelState(
          channel: ChannelModel(cid: channelCid, custom: const {'name': 'Old name'}),
        ),
      );
      addTearDown(channel.dispose);

      channel.state!.updateChannelState(ChannelState(channel: ChannelModel(cid: channelCid)));

      expect(channel.custom, isEmpty);
    });

    test('should throw if trying to set `image`', () {
      expect(() => channel.image = 'https://stream.io/some-image', throwsA(isA<StateError>()));
    });

    test('should throw if trying to set `name`', () {
      expect(() => channel.name = 'New name', throwsA(isA<StateError>()));
    });

    group('`.scheduleMessage`', () {
      final scheduledAt = DateTime.utc(2026, 10, 31, 12);

      ScheduledMessage scheduledMessageFor(Message message) => ScheduledMessage(
        id: message.id,
        cid: channelCid,
        user: client.state.currentUser!,
        message: message,
        scheduledAt: scheduledAt,
        status: ScheduledMessageStatus.scheduled,
        createdAt: DateTime.utc(2026, 10, 29),
        updatedAt: DateTime.utc(2026, 10, 29),
      );

      test('keeps a scheduled message out of the channel', () async {
        final message = Message(id: 'scheduled-id', text: 'Good morning');
        when(
          () => client.scheduleMessage(message, channelId, channelType, scheduledAt: scheduledAt),
        ).thenAnswer(
          (_) async => Result.success(
            ScheduleMessageResponse(
              duration: '0ms',
              message: message,
              scheduledMessage: scheduledMessageFor(message),
            ),
          ),
        );

        final res = await channel.scheduleMessage(message, scheduledAt: scheduledAt);

        expect(res.getOrThrow().scheduledMessage?.id, message.id);
        expect(channel.state!.messages, isEmpty);
      });

      test('keeps a scheduled thread reply out of the thread', () async {
        final reply = Message(id: 'reply-id', text: 'Good morning', parentId: 'parent-id', showInChannel: true);
        when(
          () => client.scheduleMessage(reply, channelId, channelType, scheduledAt: scheduledAt),
        ).thenAnswer(
          (_) async => Result.success(
            ScheduleMessageResponse(
              duration: '0ms',
              message: reply,
              scheduledMessage: scheduledMessageFor(reply),
            ),
          ),
        );

        await channel.scheduleMessage(reply, scheduledAt: scheduledAt);

        expect(channel.state!.threads['parent-id'], isNull);
        expect(channel.state!.messages, isEmpty);
      });

      test("a message sent right away isn't in the channel after scheduling", () async {
        final message = Message(id: 'sent-id', text: 'Good morning');
        when(
          () => client.scheduleMessage(message, channelId, channelType, scheduledAt: scheduledAt),
        ).thenAnswer((_) async => Result.success(ScheduleMessageResponse(duration: '0ms', message: message)));

        final res = await channel.scheduleMessage(message, scheduledAt: scheduledAt);

        expect(res.getOrThrow().scheduledMessage, isNull);
        expect(channel.state!.messages, isEmpty);
      });

      test('the message.new event of a message sent right away adds it', () async {
        final message = Message(id: 'sent-id', text: 'Good morning');
        when(
          () => client.scheduleMessage(message, channelId, channelType, scheduledAt: scheduledAt),
        ).thenAnswer((_) async => Result.success(ScheduleMessageResponse(duration: '0ms', message: message)));
        await channel.scheduleMessage(message, scheduledAt: scheduledAt);

        client.addEvent(MessageNewEvent(cid: channel.cid, message: message, watcherCount: 1));
        await pumpEventQueue();

        expect(channel.state!.messages.single.id, 'sent-id');
      });
    });

    group('`.sendMessage`', () {
      test('queues a failed send for retry when the failure is retriable', () async {
        // The enqueue gate used to test a type nothing throws any more, so a
        // failed send never reached the queue at all. The retry is observable
        // as a second attempt, since adding to the queue processes it.
        final message = Message(id: 'retriable-id', text: 'hi', user: client.state.currentUser);

        when(
          () => client.sendMessage(any(that: isSameMessageAs(message)), channelId, channelType),
        ).thenAnswer((_) async => Result.failure(apiException(statusCode: 500)));

        final result = await channel.sendMessage(message);
        expect(result.exceptionOrNull(), isA<StreamChatException>());
        await Future.delayed(const Duration(milliseconds: 50));

        verify(
          () => client.sendMessage(any(that: isSameMessageAs(message)), channelId, channelType),
        ).called(greaterThan(1));
      });

      test('does not queue a failed send when the failure is not retriable', () async {
        final message = Message(id: 'refused-id', text: 'hi', user: client.state.currentUser);

        when(
          () => client.sendMessage(any(that: isSameMessageAs(message)), channelId, channelType),
        ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.notAllowed, statusCode: 403)));

        final result = await channel.sendMessage(message);
        expect(result.exceptionOrNull(), isA<StreamChatException>());
        await Future.delayed(const Duration(milliseconds: 50));

        verify(
          () => client.sendMessage(any(that: isSameMessageAs(message)), channelId, channelType),
        ).called(1);
      });

      test('should work fine', () async {
        final message = Message(
          id: 'test-message-id',
          text: 'Hello world!',
          user: client.state.currentUser,
        );

        final sendMessageResponse = SendMessageResponse(
          duration: '0.01ms',
          message: message.copyWith(state: MessageState.sent),
        );

        when(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
          ),
        ).thenAnswer((_) async => Result.success(sendMessageResponse));

        expectLater(
          // skipping first seed message list -> [] messages
          channel.state?.messagesStream.skip(1),
          emitsInOrder([
            [
              isSameMessageAs(
                message.copyWith(state: MessageState.sending()),
                matchMessageState: true,
              ),
            ],
            [
              isSameMessageAs(
                message.copyWith(state: MessageState.sent),
                matchMessageState: true,
              ),
            ],
          ]),
        );

        final res = await channel.sendMessage(message);

        expect(res.isSuccess, isTrue);
        expect(res.getOrNull()!.message.id, message.id);

        verify(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
          ),
        ).called(1);
      });

      test(
        'should mark a refused send as failed with skipPush: true, skipEnrichUrl: false',
        () async {
          final message = Message(
            id: 'test-message-id',
            text: 'Hello world!',
            user: client.state.currentUser,
          );

          when(
            () => client.sendMessage(
              any(that: isSameMessageAs(message)),
              channelId,
              channelType,
              skipPush: true,
            ),
          ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.notAllowed, statusCode: 403)));

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.messagesStream.skip(1),
            emitsInOrder([
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sending(skipPush: true, skipEnrichUrl: false),
                  ),
                  matchMessageState: true,
                ),
              ],
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sendingFailed(
                      skipPush: true,
                      skipEnrichUrl: false,
                    ),
                  ),
                  matchMessageState: true,
                ),
              ],
            ]),
          );

          final result = await channel.sendMessage(
            message,
            skipPush: true,
          );
          expect(
            result.exceptionOrNull(),
            isA<StreamApiException>().having((it) => it.code, 'code', StreamErrorCode.notAllowed),
          );
        },
      );

      test(
        'should mark a refused send as failed with skipPush: true, skipEnrichUrl: true',
        () async {
          final message = Message(
            id: 'test-message-id-2',
            text: 'Hello world!',
            user: client.state.currentUser,
          );

          when(
            () => client.sendMessage(
              any(that: isSameMessageAs(message)),
              channelId,
              channelType,
              skipPush: true,
              skipEnrichUrl: true,
            ),
          ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.notAllowed, statusCode: 403)));

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.messagesStream.skip(1),
            emitsInOrder([
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sending(skipPush: true, skipEnrichUrl: true),
                  ),
                  matchMessageState: true,
                ),
              ],
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sendingFailed(
                      skipPush: true,
                      skipEnrichUrl: true,
                    ),
                  ),
                  matchMessageState: true,
                ),
              ],
            ]),
          );

          final result = await channel.sendMessage(
            message,
            skipPush: true,
            skipEnrichUrl: true,
          );
          expect(
            result.exceptionOrNull(),
            isA<StreamApiException>().having((it) => it.code, 'code', StreamErrorCode.notAllowed),
          );
        },
      );

      test(
        'should mark a refused send as failed with skipPush: false, skipEnrichUrl: true',
        () async {
          final message = Message(
            id: 'test-message-id-3',
            text: 'Hello world!',
            user: client.state.currentUser,
          );

          when(
            () => client.sendMessage(
              any(that: isSameMessageAs(message)),
              channelId,
              channelType,
              skipEnrichUrl: true,
            ),
          ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.notAllowed, statusCode: 403)));

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.messagesStream.skip(1),
            emitsInOrder([
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sending(skipPush: false, skipEnrichUrl: true),
                  ),
                  matchMessageState: true,
                ),
              ],
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sendingFailed(
                      skipPush: false,
                      skipEnrichUrl: true,
                    ),
                  ),
                  matchMessageState: true,
                ),
              ],
            ]),
          );

          final result = await channel.sendMessage(
            message,
            skipEnrichUrl: true,
          );
          expect(
            result.exceptionOrNull(),
            isA<StreamApiException>().having((it) => it.code, 'code', StreamErrorCode.notAllowed),
          );
        },
      );

      test(
        'should mark a refused send as failed with skipPush: false, skipEnrichUrl: false',
        () async {
          final message = Message(
            id: 'test-message-id-4',
            text: 'Hello world!',
            user: client.state.currentUser,
          );

          when(
            () => client.sendMessage(
              any(that: isSameMessageAs(message)),
              channelId,
              channelType,
            ),
          ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.notAllowed, statusCode: 403)));

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.messagesStream.skip(1),
            emitsInOrder([
              [
                isSameMessageAs(
                  message.copyWith(state: MessageState.sending()),
                  matchMessageState: true,
                ),
              ],
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sendingFailed(
                      skipPush: false,
                      skipEnrichUrl: false,
                    ),
                  ),
                  matchMessageState: true,
                ),
              ],
            ]),
          );

          final result = await channel.sendMessage(
            message,
          );
          expect(
            result.exceptionOrNull(),
            isA<StreamApiException>().having((it) => it.code, 'code', StreamErrorCode.notAllowed),
          );
        },
      );

      test('should re-send the message through the retry queue when the failure is retriable', () async {
        final message = Message(
          id: 'test-message-id',
          text: 'Hello world!',
          user: client.state.currentUser,
        );

        when(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
          ),
        ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.internalError, statusCode: 500)));

        final result = await channel.sendMessage(message);
        expect(result.exceptionOrNull(), isA<StreamApiException>());
        await pumpEventQueue();

        // Once for the original send, once for the queue's retry attempt.
        verify(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
          ),
        ).called(2);
      });

      test('should not re-send the message when the failure is not retriable', () async {
        final message = Message(
          id: 'test-message-id',
          text: 'Hello world!',
          user: client.state.currentUser,
        );

        when(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
          ),
        ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.inputError, statusCode: 400)));

        final result = await channel.sendMessage(message);
        expect(result.exceptionOrNull(), isA<StreamApiException>());
        await pumpEventQueue();

        verify(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
          ),
        ).called(1);
      });

      test('should update message state even when non-retriable error occurs', () async {
        final message = Message(
          id: 'test-message-id',
          text: 'Hello world!',
          user: client.state.currentUser,
        );

        when(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
          ),
        ).thenAnswer(
          (_) async =>
              Result.failure(apiException(code: StreamErrorCode.inputError, statusCode: 400, message: 'Input error')),
        );

        expectLater(
          // skipping first seed message list -> [] messages
          channel.state?.messagesStream.skip(1),
          emitsInOrder([
            [
              isSameMessageAs(
                message.copyWith(state: MessageState.sending()),
                matchMessageState: true,
              ),
            ],
            [
              isSameMessageAs(
                message.copyWith(
                  state: MessageState.sendingFailed(
                    skipPush: false,
                    skipEnrichUrl: false,
                  ),
                ),
                matchMessageState: true,
              ),
            ],
          ]),
        );

        final result = await channel.sendMessage(message);
        expect(result.exceptionOrNull(), isA<StreamApiException>());
      });

      test('Channel.sendMessage returns a thrown error as a client failure and keeps the message failed', () async {
        final message = Message(id: 'test-message-id', text: 'Hello world!', user: client.state.currentUser);
        final error = StateError('boom');

        when(
          () => client.sendMessage(any(that: isSameMessageAs(message)), channelId, channelType),
        ).thenThrow(error);

        final result = await channel.sendMessage(message);
        await pumpEventQueue();

        expect(
          result.exceptionOrNull(),
          isA<StreamClientException>().having((e) => e.cause, 'cause', same(error)),
        );
        expect(
          channel.state!.messages.single.state,
          MessageState.sendingFailed(skipPush: false, skipEnrichUrl: false),
        );
      });

      test('Channel.sendMessage does not queue a send whose request throws', () async {
        final message = Message(id: 'test-message-id', text: 'Hello world!', user: client.state.currentUser);

        when(
          () => client.sendMessage(any(that: isSameMessageAs(message)), channelId, channelType),
        ).thenThrow(StateError('boom'));

        await channel.sendMessage(message);
        await pumpEventQueue();

        // A retry would send it again, so a single call means it was not
        // queued.
        verify(
          () => client.sendMessage(any(that: isSameMessageAs(message)), channelId, channelType),
        ).called(1);
      });

      test('with attachments should work just fine', () async {
        final attachments = List.generate(
          3,
          (index) => Attachment(
            id: 'test-attachment-id-$index',
            type: index.isEven ? 'image' : 'file',
            file: AttachmentFile(size: index * 33, path: 'test-file-path'),
          ),
        );

        final message = Message(
          id: 'test-message-id',
          attachments: attachments,
        );

        const sendImageResult = Result<UploadedFile>.success(
          UploadedFile(fileUrl: 'test-image-url'),
        );
        const sendFileResult = Result<UploadedFile>.success(
          UploadedFile(fileUrl: 'test-file-url'),
        );

        when(
          () => client.sendImage(
            any(),
            channelId,
            channelType,
            onSendProgress: any(named: 'onSendProgress'),
            cancelToken: any(named: 'cancelToken'),
            custom: any(named: 'custom'),
          ),
        ).thenAnswer((_) async => sendImageResult);

        when(
          () => client.sendFile(
            any(),
            channelId,
            channelType,
            onSendProgress: any(named: 'onSendProgress'),
            cancelToken: any(named: 'cancelToken'),
            custom: any(named: 'custom'),
          ),
        ).thenAnswer((_) async => sendFileResult);

        when(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
          ),
        ).thenAnswer(
          (_) async => Result.success(
            SendMessageResponse(
              duration: '0.01ms',
              message: message.copyWith(
                attachments: attachments
                    .map((it) => it.copyWith(uploadState: const UploadState.success()))
                    .toList(growable: false),
                state: MessageState.sent,
              ),
            ),
          ),
        );

        expectLater(
          // skipping first seed message list -> [] messages
          channel.state?.messagesStream.skip(1),
          emitsInOrder(
            [
              // preparing attachments to upload
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sending(),
                    attachments: [...attachments.map((it) => it.copyWith(uploadState: const UploadState.preparing()))],
                  ),
                  matchMessageState: true,
                  matchAttachments: true,
                  matchAttachmentsUploadState: true,
                ),
              ],
              // 0th attachment is successfully uploaded
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sending(),
                    attachments: [...attachments]
                      ..[0] = attachments[0].copyWith(
                        uploadState: const UploadState.success(),
                      ),
                  ),
                  matchMessageState: true,
                  matchAttachments: true,
                  matchAttachmentsUploadState: true,
                ),
              ],
              // 0th and 1st attachment is successfully uploaded
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sending(),
                    attachments: [...attachments]
                      ..[0] = attachments[0].copyWith(
                        uploadState: const UploadState.success(),
                      )
                      ..[1] = attachments[1].copyWith(
                        uploadState: const UploadState.success(),
                      ),
                  ),
                  matchMessageState: true,
                  matchAttachments: true,
                  matchAttachmentsUploadState: true,
                ),
              ],
              // all the attachments are successfully uploaded
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sending(),
                    attachments: [...attachments.map((it) => it.copyWith(uploadState: const UploadState.success()))],
                  ),
                  matchMessageState: true,
                  matchAttachments: true,
                  matchAttachmentsUploadState: true,
                ),
              ],
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sent,
                    attachments: [...attachments.map((it) => it.copyWith(uploadState: const UploadState.success()))],
                  ),
                  matchMessageState: true,
                  matchAttachments: true,
                  matchAttachmentsUploadState: true,
                ),
              ],
            ],
          ),
        );

        final res = await channel.sendMessage(message);

        expect(res.isSuccess, isTrue);
        expect(res.getOrNull()!.message.id, message.id);
        expect(res.getOrNull()!.message.attachments.length, message.attachments.length);
        expect(
          res.getOrNull()!.message.attachments.every(
            (it) => it.uploadState == const UploadState.success(),
          ),
          isTrue,
        );

        verify(
          () => client.sendImage(
            any(),
            channelId,
            channelType,
            onSendProgress: any(named: 'onSendProgress'),
            cancelToken: any(named: 'cancelToken'),
            custom: any(named: 'custom'),
          ),
        ).called(2);

        verify(
          () => client.sendFile(
            any(),
            channelId,
            channelType,
            onSendProgress: any(named: 'onSendProgress'),
            cancelToken: any(named: 'cancelToken'),
            custom: any(named: 'custom'),
          ),
        ).called(1);

        verify(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
          ),
        ).called(1);
      });

      test('Channel.sendMessage sends an uploaded image with its URL as the imageUrl', () async {
        final attachment = Attachment(
          id: 'test-attachment-id',
          type: 'image',
          file: AttachmentFile(size: 100, path: 'test-file-path'),
        );
        final message = Message(id: 'test-message-id', attachments: [attachment]);

        when(
          () => client.sendImage(
            any(),
            channelId,
            channelType,
            onSendProgress: any(named: 'onSendProgress'),
            cancelToken: any(named: 'cancelToken'),
            custom: any(named: 'custom'),
          ),
        ).thenAnswer((_) async => const Result.success(UploadedFile(fileUrl: 'image-url')));
        when(() => client.sendMessage(any(), channelId, channelType)).thenAnswer(
          (_) async => Result.success(
            SendMessageResponse(
              duration: '0.01ms',
              message: message.copyWith(state: MessageState.sent),
            ),
          ),
        );

        await channel.sendMessage(message);

        final sent = verify(() => client.sendMessage(captureAny(), channelId, channelType)).captured.single as Message;
        expect(sent.attachments.single.imageUrl, 'image-url');
      });

      test('Channel.sendMessage sends an uploaded file with its URL and thumbnail', () async {
        final attachment = Attachment(
          id: 'test-attachment-id',
          type: 'video',
          file: AttachmentFile(size: 100, path: 'test-file-path'),
        );
        final message = Message(id: 'test-message-id', attachments: [attachment]);

        when(
          () => client.sendFile(
            any(),
            channelId,
            channelType,
            onSendProgress: any(named: 'onSendProgress'),
            cancelToken: any(named: 'cancelToken'),
            custom: any(named: 'custom'),
          ),
        ).thenAnswer(
          (_) async => const Result.success(UploadedFile(fileUrl: 'clip-url', thumbUrl: 'thumb-url')),
        );
        when(() => client.sendMessage(any(), channelId, channelType)).thenAnswer(
          (_) async => Result.success(
            SendMessageResponse(
              duration: '0.01ms',
              message: message.copyWith(state: MessageState.sent),
            ),
          ),
        );

        await channel.sendMessage(message);

        final sent = verify(() => client.sendMessage(captureAny(), channelId, channelType)).captured.single as Message;
        expect(
          sent.attachments.single,
          isA<Attachment>()
              .having((it) => it.assetUrl, 'assetUrl', 'clip-url')
              .having((it) => it.thumbUrl, 'thumbUrl', 'thumb-url'),
        );
      });

      test('Channel.sendMessage marks an attachment failed when its upload fails', () async {
        final attachment = Attachment(
          id: 'test-attachment-id',
          type: 'image',
          file: AttachmentFile(size: 100, path: 'test-file-path'),
        );
        final message = Message(id: 'test-message-id', attachments: [attachment]);

        when(
          () => client.sendImage(
            any(),
            channelId,
            channelType,
            onSendProgress: any(named: 'onSendProgress'),
            cancelToken: any(named: 'cancelToken'),
            custom: any(named: 'custom'),
          ),
        ).thenAnswer((_) async => const Result.failure(StreamClientException(message: 'boom')));

        final result = await channel.sendMessage(message);
        expect(result.exceptionOrNull(), isA<StreamClientException>());

        final stored = channel.state!.messages.single.attachments.single;
        expect(stored.uploadState, isA<UploadStateFailed>());
      });

      test('should not send if the message is invalid', () async {
        final message = Message(id: 'test-message-id');

        final result = await channel.sendMessage(message);
        expect(result.exceptionOrNull(), isA<StreamClientException>());

        verifyNever(
          () => client.sendMessage(any(), channelId, channelType),
        );
      });

      test('should report a superseded send as a cancelled request', () async {
        final attachment = Attachment(
          id: 'test-attachment-id',
          type: 'image',
          file: AttachmentFile(size: 100, path: 'test-file-path'),
        );

        final message = Message(id: 'test-message-id', attachments: [attachment]);

        // Holds the first send inside its attachment upload, so the second one
        // arrives while it is still in flight.
        final upload = Completer<Result<UploadedFile>>();
        when(
          () => client.sendImage(
            any(),
            channelId,
            channelType,
            onSendProgress: any(named: 'onSendProgress'),
            cancelToken: any(named: 'cancelToken'),
            custom: any(named: 'custom'),
          ),
        ).thenAnswer((_) => upload.future);
        addTearDown(
          () => upload.complete(const Result<UploadedFile>.success(UploadedFile(fileUrl: 'url'))),
        );

        final superseded = channel.sendMessage(message);
        await pumpEventQueue();
        unawaited(channel.sendMessage(message));

        // The caller stopped it, so it is a cancelled request rather than an
        // SDK failure a crash tracker should hear about.
        final result = await superseded;
        expect(
          result.exceptionOrNull(),
          isA<StreamNetworkException>().having((it) => it.isCancelled, 'isCancelled', isTrue),
        );
      });

      test('superseded by a newer send leaves the newer one sending', () async {
        final message = Message(
          id: 'test-message-id',
          attachments: [
            Attachment(
              id: 'test-attachment-id',
              type: AttachmentType.image,
              file: AttachmentFile(size: 100, path: 'test-file-path'),
            ),
          ],
        );

        final upload = Completer<Result<UploadedFile>>();
        when(
          () => client.sendImage(
            any(),
            channelId,
            channelType,
            onSendProgress: any(named: 'onSendProgress'),
            cancelToken: any(named: 'cancelToken'),
            custom: any(named: 'custom'),
          ),
        ).thenAnswer((_) => upload.future);
        addTearDown(
          () => upload.complete(const Result<UploadedFile>.success(UploadedFile(fileUrl: 'url'))),
        );

        final first = channel.sendMessage(message).then<void>((_) {}, onError: (_) {});
        await pumpEventQueue();

        channel.sendMessage(message).ignore();
        await first;

        expect(channel.state!.messages.single.state, MessageState.sending());
      });

      test(
        'should not send empty message when all attachments are cancelled',
        () async {
          final attachment = Attachment(
            id: 'test-attachment-id',
            type: 'image',
            file: AttachmentFile(size: 100, path: 'test-file-path'),
          );

          final message = Message(
            id: 'test-message-id',
            attachments: [attachment],
          );

          when(
            () => client.sendImage(
              any(),
              channelId,
              channelType,
              onSendProgress: any(named: 'onSendProgress'),
              cancelToken: any(named: 'cancelToken'),
              custom: any(named: 'custom'),
            ),
          ).thenAnswer(
            (_) async => const Result.failure(StreamNetworkException(message: 'Request cancelled', isCancelled: true)),
          );

          final result = await channel.sendMessage(message);
          expect(result.exceptionOrNull(), isA<StreamClientException>());

          verify(
            () => client.sendImage(
              any(),
              channelId,
              channelType,
              onSendProgress: any(named: 'onSendProgress'),
              cancelToken: any(named: 'cancelToken'),
              custom: any(named: 'custom'),
            ),
          );

          verifyNever(
            () => client.sendMessage(any(), channelId, channelType),
          );
        },
      );

      test(
        'should send message when attachment is cancelled but text exists',
        () async {
          final attachment = Attachment(
            id: 'test-attachment-id',
            type: 'image',
            file: AttachmentFile(size: 100, path: 'test-file-path'),
          );

          final message = Message(
            id: 'test-message-id',
            text: 'Hello world!',
            attachments: [attachment],
          );

          when(
            () => client.sendImage(
              any(),
              channelId,
              channelType,
              onSendProgress: any(named: 'onSendProgress'),
              cancelToken: any(named: 'cancelToken'),
              custom: any(named: 'custom'),
            ),
          ).thenAnswer(
            (_) async => const Result.failure(StreamNetworkException(message: 'Request cancelled', isCancelled: true)),
          );

          when(
            () => client.sendMessage(
              any(that: isSameMessageAs(message)),
              channelId,
              channelType,
            ),
          ).thenAnswer(
            (_) async => Result.success(
              SendMessageResponse(
                duration: '0.01ms',
                message: message.copyWith(
                  attachments: [],
                  state: MessageState.sent,
                ),
              ),
            ),
          );

          final res = await channel.sendMessage(message);

          expect(res.isSuccess, isTrue);
          expect(res.getOrNull()!.message.text, 'Hello world!');

          verify(
            () => client.sendImage(
              any(),
              channelId,
              channelType,
              onSendProgress: any(named: 'onSendProgress'),
              cancelToken: any(named: 'cancelToken'),
              custom: any(named: 'custom'),
            ),
          );

          verify(
            () => client.sendMessage(
              any(that: isSameMessageAs(message)),
              channelId,
              channelType,
            ),
          );
        },
      );

      test(
        'should send message when attachment is cancelled but quoted message exists',
        () async {
          final attachment = Attachment(
            id: 'test-attachment-id',
            type: 'image',
            file: AttachmentFile(size: 100, path: 'test-file-path'),
          );

          final quotedMessage = Message(
            id: 'quoted-123',
            text: 'Original message',
          );

          final message = Message(
            id: 'test-message-id',
            attachments: [attachment],
            quotedMessageId: quotedMessage.id,
          );

          when(
            () => client.sendImage(
              any(),
              channelId,
              channelType,
              onSendProgress: any(named: 'onSendProgress'),
              cancelToken: any(named: 'cancelToken'),
              custom: any(named: 'custom'),
            ),
          ).thenAnswer(
            (_) async => const Result.failure(StreamNetworkException(message: 'Request cancelled', isCancelled: true)),
          );

          when(
            () => client.sendMessage(
              any(that: isSameMessageAs(message)),
              channelId,
              channelType,
            ),
          ).thenAnswer(
            (_) async => Result.success(
              SendMessageResponse(
                duration: '0.01ms',
                message: message.copyWith(
                  attachments: [],
                  state: MessageState.sent,
                ),
              ),
            ),
          );

          final res = await channel.sendMessage(message);

          expect(res.isSuccess, isTrue);
          expect(res.getOrNull()!.message.quotedMessageId, quotedMessage.id);

          verify(
            () => client.sendImage(
              any(),
              channelId,
              channelType,
              onSendProgress: any(named: 'onSendProgress'),
              cancelToken: any(named: 'cancelToken'),
              custom: any(named: 'custom'),
            ),
          );

          verify(
            () => client.sendMessage(
              any(that: isSameMessageAs(message)),
              channelId,
              channelType,
            ),
          );
        },
      );

      test(
        'should send message when attachment is cancelled but poll exists',
        () async {
          final attachment = Attachment(
            id: 'test-attachment-id',
            type: 'image',
            file: AttachmentFile(size: 100, path: 'test-file-path'),
          );

          final message = Message(
            id: 'test-message-id',
            attachments: [attachment],
            pollId: 'poll-123',
          );

          when(
            () => client.sendImage(
              any(),
              channelId,
              channelType,
              onSendProgress: any(named: 'onSendProgress'),
              cancelToken: any(named: 'cancelToken'),
              custom: any(named: 'custom'),
            ),
          ).thenAnswer(
            (_) async => const Result.failure(StreamNetworkException(message: 'Request cancelled', isCancelled: true)),
          );

          when(
            () => client.sendMessage(
              any(that: isSameMessageAs(message)),
              channelId,
              channelType,
            ),
          ).thenAnswer(
            (_) async => Result.success(
              SendMessageResponse(
                duration: '0.01ms',
                message: message.copyWith(
                  attachments: [],
                  state: MessageState.sent,
                ),
              ),
            ),
          );

          final res = await channel.sendMessage(message);

          expect(res.isSuccess, isTrue);
          expect(res.getOrNull()!.message.pollId, 'poll-123');

          verify(
            () => client.sendImage(
              any(),
              channelId,
              channelType,
              onSendProgress: any(named: 'onSendProgress'),
              cancelToken: any(named: 'cancelToken'),
              custom: any(named: 'custom'),
            ),
          );

          verify(
            () => client.sendMessage(
              any(that: isSameMessageAs(message)),
              channelId,
              channelType,
            ),
          );
        },
      );
    });

    group('`.sendStaticLocation`', () {
      const deviceId = 'test-device-id';
      const locationId = 'test-location-id';
      const coordinates = LocationCoordinate(
        latitude: 40.7128,
        longitude: -74.0060,
      );

      test('should create a static location and call sendMessage', () async {
        when(
          () => client.sendMessage(any(), channelId, channelType),
        ).thenAnswer(
          (_) async => Result.success(
            SendMessageResponse(
              duration: '0.01ms',
              message: Message(
                id: locationId,
                text: 'Location shared',
                custom: const {'custom': 'data'},
                sharedLocation: Location(
                  channelCid: channel.cid,
                  messageId: locationId,
                  userId: client.state.currentUser?.id,
                  latitude: coordinates.latitude,
                  longitude: coordinates.longitude,
                  createdByDeviceId: deviceId,
                ),
              ),
            ),
          ),
        );

        final response = await channel.sendStaticLocation(
          id: locationId,
          messageText: 'Location shared',
          createdByDeviceId: deviceId,
          location: coordinates,
          custom: {'custom': 'data'},
        );

        expect(response.isSuccess, isTrue);
        expect(response.getOrNull()!.message.id, locationId);
        expect(response.getOrNull()!.message.text, 'Location shared');
        expect(response.getOrNull()!.message.custom['custom'], 'data');
        expect(response.getOrNull()!.message.sharedLocation, isNotNull);

        verify(
          () => client.sendMessage(any(), channelId, channelType),
        ).called(1);
      });
    });

    group('`.startLiveLocationSharing`', () {
      const deviceId = 'test-device-id';
      const locationId = 'test-location-id';
      final endSharingAt = DateTime.timestamp().add(const Duration(hours: 1));
      const coordinates = LocationCoordinate(
        latitude: 40.7128,
        longitude: -74.0060,
      );

      test(
        'should create message with live location and call sendMessage',
        () async {
          when(
            () => client.sendMessage(any(), channelId, channelType),
          ).thenAnswer(
            (_) async => Result.success(
              SendMessageResponse(
                duration: '0.01ms',
                message: Message(
                  id: locationId,
                  text: 'Location shared',
                  custom: const {'custom': 'data'},
                  sharedLocation: Location(
                    channelCid: channel.cid,
                    messageId: locationId,
                    userId: client.state.currentUser?.id,
                    latitude: coordinates.latitude,
                    longitude: coordinates.longitude,
                    createdByDeviceId: deviceId,
                    endAt: endSharingAt,
                  ),
                ),
              ),
            ),
          );

          final response = await channel.startLiveLocationSharing(
            id: locationId,
            messageText: 'Location shared',
            createdByDeviceId: deviceId,
            location: coordinates,
            endSharingAt: endSharingAt,
            custom: {'custom': 'data'},
          );

          expect(response.isSuccess, isTrue);
          expect(response.getOrNull()!.message.id, locationId);
          expect(response.getOrNull()!.message.text, 'Location shared');
          expect(response.getOrNull()!.message.custom['custom'], 'data');
          expect(response.getOrNull()!.message.sharedLocation, isNotNull);
          expect(response.getOrNull()!.message.sharedLocation?.endAt, endSharingAt);

          verify(
            () => client.sendMessage(any(), channelId, channelType),
          ).called(1);
        },
      );
    });

    test('Channel.createDraft saves the draft in this channel and returns the saved draft', () async {
      final draftMessage = DraftMessage(id: 'draft-id', text: 'Draft message text');
      final response = CreateDraftResponse(
        duration: '0.01ms',
        draft: Draft(channelCid: channelCid, createdAt: DateTime.utc(2024, 6, 1), message: draftMessage),
      );
      when(
        () => client.createDraft(draftMessage, channelId, channelType),
      ).thenAnswer((_) async => Result.success(response));

      final res = await channel.createDraft(draftMessage);

      expect(res.getOrNull(), response);
      verify(() => client.createDraft(draftMessage, channelId, channelType)).called(1);
    });

    test('Channel.createDraft keeps the draft in the channel state when the request fails', () async {
      final draftMessage = DraftMessage(text: 'Typed while offline');
      const error = StreamNetworkException(message: 'No connection');
      when(
        () => client.createDraft(draftMessage, channelId, channelType),
      ).thenAnswer((_) async => const Result.failure(error));

      final res = await channel.createDraft(draftMessage);

      expect(res.isFailure, isTrue);
      expect(channel.state!.draft?.message, draftMessage);
    });

    test('Channel.createDraft leaves the channel draft alone for a thread whose parent is not loaded', () async {
      final threadDraft = DraftMessage(text: 'Thread reply', parentId: 'unloaded-parent-id');
      const error = StreamNetworkException(message: 'No connection');
      when(
        () => client.createDraft(threadDraft, channelId, channelType),
      ).thenAnswer((_) async => const Result.failure(error));

      final res = await channel.createDraft(threadDraft);

      expect(res.isFailure, isTrue);
      expect(channel.state!.draft, isNull);
    });

    test('Channel.deleteDraft removes the draft from the channel state when the request fails', () async {
      channel.state!.updateDraft(
        Draft(
          channelCid: channelCid,
          createdAt: DateTime.now(),
          message: DraftMessage(text: 'Old draft'),
        ),
      );
      const error = StreamNetworkException(message: 'No connection');
      when(
        () => client.deleteDraft(channelId, channelType, parentId: any(named: 'parentId')),
      ).thenAnswer((_) async => const Result.failure(error));

      final res = await channel.deleteDraft();
      await Future<void>.delayed(Duration.zero);

      expect(res.isFailure, isTrue);
      expect(channel.state!.draft, isNull);
    });

    test('Channel.getDraft fetches the draft of this channel', () async {
      final response = GetDraftResponse(
        duration: '0.01ms',
        draft: Draft(
          channelCid: channelCid,
          createdAt: DateTime.utc(2024, 6, 1),
          message: DraftMessage(id: 'draft-id', text: 'Draft message text'),
        ),
      );
      when(() => client.getDraft(channelId, channelType)).thenAnswer((_) async => Result.success(response));

      final res = await channel.getDraft();

      expect(res.getOrNull(), response);
      verify(() => client.getDraft(channelId, channelType)).called(1);
    });

    test('Channel.getDraft with a parent id fetches the draft of that thread', () async {
      const parentId = 'parent-123';
      final response = GetDraftResponse(
        duration: '0.01ms',
        draft: Draft(
          channelCid: channelCid,
          createdAt: DateTime.utc(2024, 6, 1),
          message: DraftMessage(id: 'draft-id', text: 'Draft message text', parentId: parentId),
          parentId: parentId,
        ),
      );
      when(
        () => client.getDraft(channelId, channelType, parentId: parentId),
      ).thenAnswer((_) async => Result.success(response));

      final res = await channel.getDraft(parentId: parentId);

      expect(res.getOrNull(), response);
      verify(() => client.getDraft(channelId, channelType, parentId: parentId)).called(1);
    });

    test('Channel.deleteDraft deletes the draft of this channel and returns a success', () async {
      when(() => client.deleteDraft(channelId, channelType)).thenAnswer((_) async => const Result.success(null));

      final res = await channel.deleteDraft();

      expect(res.isSuccess, isTrue);
      verify(() => client.deleteDraft(channelId, channelType)).called(1);
    });

    test('Channel.deleteDraft with a parent id deletes the draft of that thread and returns a success', () async {
      const parentId = 'parent-123';
      when(
        () => client.deleteDraft(channelId, channelType, parentId: parentId),
      ).thenAnswer((_) async => const Result.success(null));

      final res = await channel.deleteDraft(parentId: parentId);

      expect(res.isSuccess, isTrue);
      verify(() => client.deleteDraft(channelId, channelType, parentId: parentId)).called(1);
    });

    test("Channel.createReminder sends the due date and returns the client's createReminder response", () async {
      const messageId = 'test-message-id';
      final remindAt = DateTime.utc(2024, 6, 15, 14, 30);
      final response = CreateReminderResponse(
        duration: '0.01ms',
        reminder: MessageReminder(channelCid: channelCid, messageId: messageId, userId: 'test-user-id'),
      );
      when(
        () => client.createReminder(messageId, remindAt: remindAt),
      ).thenAnswer((_) async => Result.success(response));

      final res = await channel.createReminder(messageId, remindAt: remindAt);

      expect(res.getOrNull(), response);
      verify(() => client.createReminder(messageId, remindAt: remindAt)).called(1);
    });

    test("Channel.createReminder sends no due date and returns the client's createReminder response", () async {
      const messageId = 'test-message-id';
      final response = CreateReminderResponse(
        duration: '0.01ms',
        reminder: MessageReminder(channelCid: channelCid, messageId: messageId, userId: 'test-user-id'),
      );
      when(() => client.createReminder(messageId)).thenAnswer((_) async => Result.success(response));

      final res = await channel.createReminder(messageId);

      expect(res.getOrNull(), response);
      verify(() => client.createReminder(messageId)).called(1);
    });

    test("Channel.updateReminder sends the due date and returns the client's updateReminder response", () async {
      const messageId = 'test-message-id';
      final remindAt = DateTime.utc(2024, 8, 20, 16, 45);
      final response = UpdateReminderResponse(
        duration: '0.01ms',
        reminder: MessageReminder(channelCid: channelCid, messageId: messageId, userId: 'test-user-id'),
      );
      when(
        () => client.updateReminder(messageId, remindAt: remindAt),
      ).thenAnswer((_) async => Result.success(response));

      final res = await channel.updateReminder(messageId, remindAt: remindAt);

      expect(res.getOrNull(), response);
      verify(() => client.updateReminder(messageId, remindAt: remindAt)).called(1);
    });

    test("Channel.updateReminder sends no due date and returns the client's updateReminder response", () async {
      const messageId = 'test-message-id';
      final response = UpdateReminderResponse(
        duration: '0.01ms',
        reminder: MessageReminder(channelCid: channelCid, messageId: messageId, userId: 'test-user-id'),
      );
      when(() => client.updateReminder(messageId)).thenAnswer((_) async => Result.success(response));

      final res = await channel.updateReminder(messageId);

      expect(res.getOrNull(), response);
      verify(() => client.updateReminder(messageId)).called(1);
    });

    test("Channel.deleteReminder returns the client's deleteReminder response", () async {
      const messageId = 'test-message-id';
      const response = DeleteReminderResponse(duration: '0.01ms');
      when(() => client.deleteReminder(messageId)).thenAnswer((_) async => const Result.success(response));

      final res = await channel.deleteReminder(messageId);

      expect(res.getOrNull(), response);
      verify(() => client.deleteReminder(messageId)).called(1);
    });

    group('`.updateMessage`', () {
      test('should work fine', () async {
        final message = Message(
          id: 'test-message-id',
          state: MessageState.sent,
        );

        final updateMessageResponse = UpdateMessageResponse(duration: '0.01ms', message: message);

        when(
          () => client.updateMessage(any(that: isSameMessageAs(message))),
        ).thenAnswer((_) async => Result.success(updateMessageResponse));

        expectLater(
          // skipping first seed message list -> [] messages
          channel.state?.messagesStream.skip(1),
          emitsInOrder([
            [
              isSameMessageAs(
                message.copyWith(state: MessageState.updating()),
                matchMessageState: true,
              ),
            ],
            [
              isSameMessageAs(
                message.copyWith(state: MessageState.updated),
                matchMessageState: true,
              ),
            ],
          ]),
        );

        final res = await channel.updateMessage(message);

        expect(res.isSuccess, isTrue);
        expect(res.getOrNull()!.message.id, message.id);

        verify(
          () => client.updateMessage(
            any(that: isSameMessageAs(message)),
          ),
        ).called(1);
      });

      test('with attachments should work just fine', () async {
        final attachments = List.generate(
          3,
          (index) => Attachment(
            id: 'test-attachment-id-$index',
            type: index.isEven ? 'image' : 'file',
            file: AttachmentFile(size: index * 33, path: 'test-file-path'),
          ),
        );

        final message = Message(
          id: 'test-message-id',
          attachments: attachments,
        );

        const sendImageResult = Result<UploadedFile>.success(
          UploadedFile(fileUrl: 'test-image-url'),
        );
        const sendFileResult = Result<UploadedFile>.success(
          UploadedFile(fileUrl: 'test-file-url'),
        );

        when(
          () => client.sendImage(
            any(),
            channelId,
            channelType,
            onSendProgress: any(named: 'onSendProgress'),
            cancelToken: any(named: 'cancelToken'),
            custom: any(named: 'custom'),
          ),
        ).thenAnswer((_) async => sendImageResult);

        when(
          () => client.sendFile(
            any(),
            channelId,
            channelType,
            onSendProgress: any(named: 'onSendProgress'),
            cancelToken: any(named: 'cancelToken'),
            custom: any(named: 'custom'),
          ),
        ).thenAnswer((_) async => sendFileResult);

        when(
          () => client.updateMessage(
            any(that: isSameMessageAs(message)),
          ),
        ).thenAnswer(
          (_) async => Result.success(
            UpdateMessageResponse(
              duration: '0.01ms',
              message: message.copyWith(
                state: MessageState.sent,
                attachments: attachments
                    .map((it) => it.copyWith(uploadState: const UploadState.success()))
                    .toList(growable: false),
              ),
            ),
          ),
        );

        expectLater(
          // skipping first seed message list -> [] messages
          channel.state?.messagesStream.skip(1),
          emitsInOrder(
            [
              // preparing attachments to upload
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.updating(),
                    attachments: [...attachments.map((it) => it.copyWith(uploadState: const UploadState.preparing()))],
                  ),
                  matchMessageState: true,
                  matchAttachments: true,
                  matchAttachmentsUploadState: true,
                ),
              ],
              // 0th attachment is successfully uploaded
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.updating(),
                    attachments: [...attachments]
                      ..[0] = attachments[0].copyWith(
                        uploadState: const UploadState.success(),
                      ),
                  ),
                  matchMessageState: true,
                  matchAttachments: true,
                  matchAttachmentsUploadState: true,
                ),
              ],
              // 0th and 1st attachment is successfully uploaded
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.updating(),
                    attachments: [...attachments]
                      ..[0] = attachments[0].copyWith(
                        uploadState: const UploadState.success(),
                      )
                      ..[1] = attachments[1].copyWith(
                        uploadState: const UploadState.success(),
                      ),
                  ),
                  matchMessageState: true,
                  matchAttachments: true,
                  matchAttachmentsUploadState: true,
                ),
              ],
              // all the attachments are successfully uploaded
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.updating(),
                    attachments: [...attachments.map((it) => it.copyWith(uploadState: const UploadState.success()))],
                  ),
                  matchMessageState: true,
                  matchAttachments: true,
                  matchAttachmentsUploadState: true,
                ),
              ],
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.updated,
                    attachments: [...attachments.map((it) => it.copyWith(uploadState: const UploadState.success()))],
                  ),
                  matchMessageState: true,
                  matchAttachments: true,
                  matchAttachmentsUploadState: true,
                ),
              ],
            ],
          ),
        );

        final res = await channel.updateMessage(message);

        expect(res.isSuccess, isTrue);
        expect(res.getOrNull()!.message.id, message.id);
        expect(res.getOrNull()!.message.attachments.length, message.attachments.length);
        expect(
          res.getOrNull()!.message.attachments.every(
            (it) => it.uploadState == const UploadState.success(),
          ),
          isTrue,
        );

        verify(
          () => client.sendImage(
            any(),
            channelId,
            channelType,
            onSendProgress: any(named: 'onSendProgress'),
            cancelToken: any(named: 'cancelToken'),
            custom: any(named: 'custom'),
          ),
        ).called(2);

        verify(
          () => client.sendFile(
            any(),
            channelId,
            channelType,
            onSendProgress: any(named: 'onSendProgress'),
            cancelToken: any(named: 'cancelToken'),
            custom: any(named: 'custom'),
          ),
        ).called(1);

        verify(
          () => client.updateMessage(
            any(that: isSameMessageAs(message)),
          ),
        ).called(1);
      });

      test('should update message state even when the error is not a StreamChatException', () async {
        final message = Message(
          id: 'test-message-id-error-1',
          state: MessageState.sent,
        );

        when(
          () => client.updateMessage(
            any(that: isSameMessageAs(message)),
            skipEnrichUrl: true,
          ),
        ).thenThrow(ArgumentError('Invalid argument'));

        expectLater(
          // skipping first seed message list -> [] messages
          channel.state?.messagesStream.skip(1),
          emitsInOrder([
            [
              isSameMessageAs(
                message.copyWith(
                  state: MessageState.updating(skipPush: false, skipEnrichUrl: true),
                ),
                matchMessageState: true,
              ),
            ],
            [
              isSameMessageAs(
                message.copyWith(
                  state: MessageState.updatingFailed(
                    skipPush: false,
                    skipEnrichUrl: true,
                  ),
                ),
                matchMessageState: true,
              ),
            ],
          ]),
        );

        final result = await channel.updateMessage(message, skipEnrichUrl: true);
        expect(
          result.exceptionOrNull(),
          isA<StreamClientException>().having((e) => e.cause, 'cause', isA<ArgumentError>()),
        );
      });

      test(
        'should mark the message failed and report the failure as retriable with skipPush: false, skipEnrichUrl: true',
        () async {
          final message = Message(
            id: 'test-message-id-retry-1',
            state: MessageState.sent,
          );

          // Create a retriable error (data == null)
          when(
            () => client.updateMessage(
              any(that: isSameMessageAs(message)),
              skipEnrichUrl: true,
            ),
          ).thenAnswer(
            (_) async => Result.failure(
              apiException(code: StreamErrorCode.requestTimeout, statusCode: 408, message: 'Request timed out'),
            ),
          );

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.messagesStream.skip(1),
            emitsInOrder([
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.updating(skipPush: false, skipEnrichUrl: true),
                  ),
                  matchMessageState: true,
                ),
              ],
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.updatingFailed(
                      skipPush: false,
                      skipEnrichUrl: true,
                    ),
                  ),
                  matchMessageState: true,
                ),
              ],
            ]),
          );

          final result = await channel.updateMessage(message, skipEnrichUrl: true);
          expect(
            result.exceptionOrNull(),
            isA<StreamApiException>()
                .having((it) => it.code, 'code', StreamErrorCode.requestTimeout)
                .having((it) => it.isRetriable, 'isRetriable', isTrue),
          );
        },
      );

      test(
        'should mark the message failed and report the failure as retriable with skipPush: true, skipEnrichUrl: false',
        () async {
          final message = Message(
            id: 'test-message-id-retry-2',
            state: MessageState.sent,
          );

          // Create a retriable error (data == null)
          when(
            () => client.updateMessage(
              any(that: isSameMessageAs(message)),
              skipPush: true,
            ),
          ).thenAnswer(
            (_) async => Result.failure(
              apiException(code: StreamErrorCode.internalError, statusCode: 500, message: 'Internal system error'),
            ),
          );

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.messagesStream.skip(1),
            emitsInOrder([
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.updating(skipPush: true, skipEnrichUrl: false),
                  ),
                  matchMessageState: true,
                ),
              ],
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.updatingFailed(
                      skipPush: true,
                      skipEnrichUrl: false,
                    ),
                  ),
                  matchMessageState: true,
                ),
              ],
            ]),
          );

          final result = await channel.updateMessage(message, skipPush: true);
          expect(
            result.exceptionOrNull(),
            isA<StreamApiException>()
                .having((it) => it.code, 'code', StreamErrorCode.internalError)
                .having((it) => it.isRetriable, 'isRetriable', isTrue),
          );
        },
      );

      test('should re-send the update through the retry queue when the failure is retriable', () async {
        final message = Message(id: 'test-message-id-retry-3', state: MessageState.sent);

        when(
          () => client.updateMessage(any(that: isSameMessageAs(message))),
        ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.internalError, statusCode: 500)));

        await channel.updateMessage(message);
        await pumpEventQueue();

        // Once for the original update, once for the queue's retry attempt.
        verify(() => client.updateMessage(any(that: isSameMessageAs(message)))).called(2);
      });

      test('should not re-send the update when the failure is not retriable', () async {
        final message = Message(id: 'test-message-id-error-4', state: MessageState.sent);

        when(
          () => client.updateMessage(any(that: isSameMessageAs(message))),
        ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.notAllowed, statusCode: 403)));

        await channel.updateMessage(message);
        await pumpEventQueue();

        verify(() => client.updateMessage(any(that: isSameMessageAs(message)))).called(1);
      });

      test('should handle a non-retriable failure with skipPush: true, skipEnrichUrl: true', () async {
        final message = Message(
          id: 'test-message-id-error-2',
          state: MessageState.sent,
        );

        when(
          () => client.updateMessage(
            any(that: isSameMessageAs(message)),
            skipPush: true,
            skipEnrichUrl: true,
          ),
        ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.notAllowed, statusCode: 403)));

        expectLater(
          // skipping first seed message list -> [] messages
          channel.state?.messagesStream.skip(1),
          emitsInOrder([
            [
              isSameMessageAs(
                message.copyWith(
                  state: MessageState.updating(skipPush: true, skipEnrichUrl: true),
                ),
                matchMessageState: true,
              ),
            ],
            [
              isSameMessageAs(
                message.copyWith(
                  state: MessageState.updatingFailed(
                    skipPush: true,
                    skipEnrichUrl: true,
                  ),
                ),
                matchMessageState: true,
              ),
            ],
          ]),
        );

        final result = await channel.updateMessage(
          message,
          skipPush: true,
          skipEnrichUrl: true,
        );
        expect(
          result.exceptionOrNull(),
          isA<StreamApiException>().having((it) => it.code, 'code', StreamErrorCode.notAllowed),
        );
      });

      test('should handle a non-retriable failure with skipPush: false, skipEnrichUrl: false', () async {
        final message = Message(
          id: 'test-message-id-error-3',
          state: MessageState.sent,
        );

        when(
          () => client.updateMessage(
            any(that: isSameMessageAs(message)),
          ),
        ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.notAllowed, statusCode: 403)));

        expectLater(
          // skipping first seed message list -> [] messages
          channel.state?.messagesStream.skip(1),
          emitsInOrder([
            [
              isSameMessageAs(
                message.copyWith(state: MessageState.updating()),
                matchMessageState: true,
              ),
            ],
            [
              isSameMessageAs(
                message.copyWith(
                  state: MessageState.updatingFailed(
                    skipPush: false,
                    skipEnrichUrl: false,
                  ),
                ),
                matchMessageState: true,
              ),
            ],
          ]),
        );

        final result = await channel.updateMessage(message);
        expect(
          result.exceptionOrNull(),
          isA<StreamApiException>().having((it) => it.code, 'code', StreamErrorCode.notAllowed),
        );
      });

      test('superseded by a newer update leaves the newer one updating', () async {
        final message = Message(
          id: 'test-message-id',
          state: MessageState.sent,
          attachments: [
            Attachment(
              id: 'test-attachment-id',
              type: AttachmentType.image,
              file: AttachmentFile(size: 100, path: 'test-file-path'),
            ),
          ],
        );

        final upload = Completer<Result<UploadedFile>>();
        when(
          () => client.sendImage(
            any(),
            channelId,
            channelType,
            onSendProgress: any(named: 'onSendProgress'),
            cancelToken: any(named: 'cancelToken'),
            custom: any(named: 'custom'),
          ),
        ).thenAnswer((_) => upload.future);
        addTearDown(
          () => upload.complete(const Result<UploadedFile>.success(UploadedFile(fileUrl: 'url'))),
        );

        final first = channel.updateMessage(message).then<void>((_) {}, onError: (_) {});
        await pumpEventQueue();

        channel.updateMessage(message).ignore();
        await first;

        expect(channel.state!.messages.single.state, MessageState.updating());
      });
    });

    group('`ChannelClientState.updateMessage`', () {
      test('upsert: true (default) adds an unknown message', () async {
        final message = Message(
          id: 'unknown-message',
          user: client.state.currentUser,
          text: 'hello',
          createdAt: DateTime.utc(2026),
        );

        expect(channel.state!.messages, isEmpty);

        channel.state!.updateMessage(message);

        expect(channel.state!.messages.map((m) => m.id), ['unknown-message']);
      });

      test('upsert: false does NOT add an unknown message', () async {
        final message = Message(
          id: 'unknown-message',
          user: client.state.currentUser,
          text: 'hello',
          createdAt: DateTime.utc(2026),
        );

        expect(channel.state!.messages, isEmpty);

        channel.state!.updateMessage(message, upsert: false);

        expect(channel.state!.messages, isEmpty);
      });

      test('upsert: false updates a message already in the window', () async {
        const messageId = 'known-message';
        final seeded = Message(
          id: messageId,
          user: client.state.currentUser,
          text: 'old',
          createdAt: DateTime.utc(2026),
        );
        channel.state!.updateChannelState(
          channel.state!.channelState.copyWith(messages: [seeded]),
        );

        channel.state!.updateMessage(
          seeded.copyWith(text: 'new'),
          upsert: false,
        );

        final stored = channel.state!.messages.single;
        expect(stored.id, equals(messageId));
        expect(stored.text, equals('new'));
      });
    });

    group('`ChannelClientState.replaceMessage`', () {
      test('does not add an unknown message', () async {
        final message = Message(
          id: 'unknown-message',
          user: client.state.currentUser,
          text: 'hello',
          createdAt: DateTime.utc(2026),
        );

        channel.state!.replaceMessage(message);

        expect(channel.state!.messages, isEmpty);
      });

      test('replaces a message already in the window', () async {
        const messageId = 'known-message';
        final seeded = Message(
          id: messageId,
          user: client.state.currentUser,
          text: 'old',
          createdAt: DateTime.utc(2026),
        );
        channel.state!.updateChannelState(
          channel.state!.channelState.copyWith(messages: [seeded]),
        );

        channel.state!.replaceMessage(seeded.copyWith(text: 'new'));

        expect(channel.state!.messages.single.text, 'new');
      });
    });

    test('`.updateMessagePartial`', () async {
      final message = Message(
        id: 'test-message-id',
        state: MessageState.sent,
      );

      const set = {'text': 'Update Message text'};
      const unset = ['pinExpires'];

      final updateMessageResponse = UpdateMessagePartialResponse(
        duration: '0.01ms',
        message: message.copyWith(text: set['text'], pinExpires: null),
      );

      when(
        () => client.updateMessagePartial(message.id, set: set, unset: unset),
      ).thenAnswer((_) async => Result.success(updateMessageResponse));

      expectLater(
        // skipping first seed message list -> [] messages
        channel.state?.messagesStream.skip(1),
        emitsInOrder([
          [
            isSameMessageAs(
              message.copyWith(
                state: MessageState.partialUpdating(set: set, unset: unset),
              ),
              matchText: true,
              matchMessageState: true,
            ),
          ],
          [
            isSameMessageAs(
              updateMessageResponse.message!.copyWith(
                state: MessageState.updated,
              ),
              matchText: true,
              matchMessageState: true,
            ),
          ],
        ]),
      );

      final res = await channel.updateMessagePartial(
        message,
        set: set,
        unset: unset,
      );

      expect(res.isSuccess, isTrue);
      expect(res.getOrNull()!.message!.id, message.id);
      expect(res.getOrNull()!.message!.id, message.id);
      expect(res.getOrNull()!.message!.text, set['text']);
      expect(res.getOrNull()!.message!.pinExpires, isNull);

      verify(
        () => client.updateMessagePartial(message.id, set: set, unset: unset),
      ).called(1);
    });

    group('`.updateMessagePartial` error handling', () {
      test(
        'should mark the message failed and report the failure as retriable with skipEnrichUrl: true',
        () async {
          final message = Message(
            id: 'test-message-id-retry-partial-1',
            state: MessageState.sent,
          );

          // Add message to channel state first
          channel.state?.updateMessage(message);

          const set = {'text': 'Update Message text'};
          const unset = ['pinExpires'];

          // Create a retriable error (data == null)
          when(
            () => client.updateMessagePartial(
              message.id,
              set: set,
              unset: unset,
              skipEnrichUrl: true,
            ),
          ).thenAnswer(
            (_) async => Result.failure(
              apiException(code: StreamErrorCode.requestTimeout, statusCode: 408, message: 'Request timed out'),
            ),
          );

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.messagesStream.skip(1),
            emitsInOrder([
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.partialUpdating(set: set, unset: unset, skipEnrichUrl: true),
                  ),
                  matchText: true,
                  matchMessageState: true,
                ),
              ],
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.partialUpdatingFailed(
                      set: set,
                      unset: unset,
                      skipEnrichUrl: true,
                    ),
                  ),
                  matchText: true,
                  matchMessageState: true,
                ),
              ],
            ]),
          );

          final result = await channel.updateMessagePartial(
            message,
            set: set,
            unset: unset,
            skipEnrichUrl: true,
          );
          expect(
            result.exceptionOrNull(),
            isA<StreamApiException>()
                .having((it) => it.code, 'code', StreamErrorCode.requestTimeout)
                .having((it) => it.isRetriable, 'isRetriable', isTrue),
          );
        },
      );

      test(
        'should mark the message failed and report the failure as retriable with skipEnrichUrl: false',
        () async {
          final message = Message(
            id: 'test-message-id-retry-partial-2',
            state: MessageState.sent,
          );

          // Add message to channel state first
          channel.state?.updateMessage(message);

          const set = {'text': 'Update Message text'};
          const unset = ['pinExpires'];

          // Create a retriable error (data == null)
          when(
            () => client.updateMessagePartial(
              message.id,
              set: set,
              unset: unset,
            ),
          ).thenAnswer(
            (_) async => Result.failure(
              apiException(code: StreamErrorCode.internalError, statusCode: 500, message: 'Internal system error'),
            ),
          );

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.messagesStream.skip(1),
            emitsInOrder([
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.partialUpdating(set: set, unset: unset, skipEnrichUrl: false),
                  ),
                  matchText: true,
                  matchMessageState: true,
                ),
              ],
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.partialUpdatingFailed(
                      set: set,
                      unset: unset,
                      skipEnrichUrl: false,
                    ),
                  ),
                  matchText: true,
                  matchMessageState: true,
                ),
              ],
            ]),
          );

          final result = await channel.updateMessagePartial(
            message,
            set: set,
            unset: unset,
          );
          expect(
            result.exceptionOrNull(),
            isA<StreamApiException>()
                .having((it) => it.code, 'code', StreamErrorCode.internalError)
                .having((it) => it.isRetriable, 'isRetriable', isTrue),
          );
        },
      );

      test('should re-send the partial update through the retry queue when the failure is retriable', () async {
        final message = Message(id: 'test-message-id-retry-partial-3', state: MessageState.sent);
        const set = {'text': 'Update Message text'};

        when(
          () => client.updateMessagePartial(message.id, set: set),
        ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.internalError, statusCode: 500)));

        await channel.updateMessagePartial(message, set: set);
        await pumpEventQueue();

        // Once for the original update, once for the queue's retry attempt.
        verify(() => client.updateMessagePartial(message.id, set: set)).called(2);
      });

      test('should not re-send the partial update when the failure is not retriable', () async {
        final message = Message(id: 'test-message-id-error-partial-4', state: MessageState.sent);
        const set = {'text': 'Update Message text'};

        when(
          () => client.updateMessagePartial(message.id, set: set),
        ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.notAllowed, statusCode: 403)));

        await channel.updateMessagePartial(message, set: set);
        await pumpEventQueue();

        verify(() => client.updateMessagePartial(message.id, set: set)).called(1);
      });

      test('should handle a non-retriable failure with skipEnrichUrl: true', () async {
        final message = Message(
          id: 'test-message-id-error-partial-2',
          state: MessageState.sent,
        );

        // Add message to channel state first
        channel.state?.updateMessage(message);

        const set = {'text': 'Update Message text'};
        const unset = ['pinExpires'];

        when(
          () => client.updateMessagePartial(
            message.id,
            set: set,
            unset: unset,
            skipEnrichUrl: true,
          ),
        ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.notAllowed, statusCode: 403)));

        expectLater(
          // skipping first seed message list -> [] messages
          channel.state?.messagesStream.skip(1),
          emitsInOrder([
            [
              isSameMessageAs(
                message.copyWith(
                  state: MessageState.partialUpdating(set: set, unset: unset, skipEnrichUrl: true),
                ),
                matchText: true,
                matchMessageState: true,
              ),
            ],
            [
              isSameMessageAs(
                message.copyWith(
                  state: MessageState.partialUpdatingFailed(
                    set: set,
                    unset: unset,
                    skipEnrichUrl: true,
                  ),
                ),
                matchText: true,
                matchMessageState: true,
              ),
            ],
          ]),
        );

        final result = await channel.updateMessagePartial(
          message,
          set: set,
          unset: unset,
          skipEnrichUrl: true,
        );
        expect(
          result.exceptionOrNull(),
          isA<StreamApiException>().having((it) => it.code, 'code', StreamErrorCode.notAllowed),
        );
      });

      test('should handle a non-retriable failure with skipEnrichUrl: false', () async {
        final message = Message(
          id: 'test-message-id-error-partial-3',
          state: MessageState.sent,
        );

        // Add message to channel state first
        channel.state?.updateMessage(message);

        const set = {'text': 'Update Message text'};
        const unset = ['pinExpires'];

        when(
          () => client.updateMessagePartial(
            message.id,
            set: set,
            unset: unset,
          ),
        ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.notAllowed, statusCode: 403)));

        expectLater(
          // skipping first seed message list -> [] messages
          channel.state?.messagesStream.skip(1),
          emitsInOrder([
            [
              isSameMessageAs(
                message.copyWith(
                  state: MessageState.partialUpdating(set: set, unset: unset, skipEnrichUrl: false),
                ),
                matchText: true,
                matchMessageState: true,
              ),
            ],
            [
              isSameMessageAs(
                message.copyWith(
                  state: MessageState.partialUpdatingFailed(
                    set: set,
                    unset: unset,
                    skipEnrichUrl: false,
                  ),
                ),
                matchText: true,
                matchMessageState: true,
              ),
            ],
          ]),
        );

        final result = await channel.updateMessagePartial(
          message,
          set: set,
          unset: unset,
        );
        expect(
          result.exceptionOrNull(),
          isA<StreamApiException>().having((it) => it.code, 'code', StreamErrorCode.notAllowed),
        );
      });
    });

    group('`.deleteMessage`', () {
      test('should work fine', () async {
        const messageId = 'test-message-id';
        final message = Message(
          id: messageId,
          createdAt: DateTime.now(),
          state: MessageState.sent,
        );

        when(
          () => client.deleteMessage(messageId),
        ).thenAnswer((_) async => Result.success(DeleteMessageResponse(duration: '0.01ms', message: message)));

        // A soft delete only updates a message already in the loaded window,
        // so seed it first — a delete must never insert a phantom record.
        channel.state?.addNewMessage(message);

        expectLater(
          // skip the seeded message -> [message]
          channel.state?.messagesStream.skip(1),
          emitsInOrder([
            [
              isSameMessageAs(
                message.copyWith(state: MessageState.softDeleting),
                matchMessageState: true,
              ),
            ],
            [
              isSameMessageAs(
                message.copyWith(state: MessageState.softDeleted),
                matchMessageState: true,
              ),
            ],
          ]),
        );

        final res = await channel.deleteMessage(message);

        expect(res.isSuccess, isTrue);

        verify(() => client.deleteMessage(messageId)).called(1);
      });

      test('marks a message that is already gone as deleted', () async {
        const messageId = 'test-message-id';
        final message = Message(
          id: messageId,
          createdAt: DateTime.now(),
          state: MessageState.sent,
        );
        const errorMessage = 'DeleteMessage failed with error: "message with id test-message-id has been deleted"';
        when(() => client.deleteMessage(messageId)).thenAnswer(
          (_) async => Result.failure(
            apiException(code: StreamErrorCode.notFound, statusCode: 404, message: errorMessage),
          ),
        );
        channel.state?.addNewMessage(message);

        final res = await channel.deleteMessage(message);

        expect(res.isSuccess, isTrue);
        expect(channel.state?.messages.single.state, MessageState.softDeleted);
      });

      test('removes a hard-deleted message that is already gone', () async {
        const messageId = 'test-message-id';
        final message = Message(
          id: messageId,
          attachments: [
            Attachment(type: 'image', imageUrl: 'test-image-url'),
            Attachment(type: 'file', assetUrl: 'test-asset-url'),
          ],
          createdAt: DateTime.now(),
          state: MessageState.sent,
        );
        const errorMessage = 'DeleteMessage failed with error: "message with id test-message-id doesn\'t exist"';
        when(() => client.deleteMessage(messageId, hard: true)).thenAnswer(
          (_) async => Result.failure(
            apiException(code: StreamErrorCode.notFound, statusCode: 404, message: errorMessage),
          ),
        );
        when(
          () => client.deleteImage(any(), channelId, channelType),
        ).thenAnswer((_) async => const Result.success(null));
        when(
          () => client.deleteFile(any(), channelId, channelType),
        ).thenAnswer((_) async => const Result.success(null));
        channel.state?.addNewMessage(message);

        await channel.deleteMessage(message, hard: true);

        expect(channel.state?.messages, isEmpty);
      });

      test('deletes the attachments of a hard-deleted message that is already gone', () async {
        const messageId = 'test-message-id';
        final message = Message(
          id: messageId,
          attachments: [
            Attachment(type: 'image', imageUrl: 'test-image-url'),
            Attachment(type: 'file', assetUrl: 'test-asset-url'),
          ],
          createdAt: DateTime.now(),
          state: MessageState.sent,
        );
        const errorMessage = 'DeleteMessage failed with error: "message with id test-message-id doesn\'t exist"';
        when(() => client.deleteMessage(messageId, hard: true)).thenAnswer(
          (_) async => Result.failure(
            apiException(code: StreamErrorCode.notFound, statusCode: 404, message: errorMessage),
          ),
        );
        when(
          () => client.deleteImage(any(), channelId, channelType),
        ).thenAnswer((_) async => const Result.success(null));
        when(
          () => client.deleteFile(any(), channelId, channelType),
        ).thenAnswer((_) async => const Result.success(null));
        channel.state?.addNewMessage(message);

        await channel.deleteMessage(message, hard: true);

        verify(() => client.deleteImage('test-image-url', channelId, channelType)).called(1);
        verify(() => client.deleteFile('test-asset-url', channelId, channelType)).called(1);
      });

      test('should delete attachments for hard delete', () async {
        final attachments = List.generate(
          3,
          (index) => Attachment(
            id: 'test-attachment-id-$index',
            type: index.isEven ? 'image' : 'file',
            file: AttachmentFile(size: index * 33, path: 'test-file-path'),
            imageUrl: index.isEven ? 'test-image-url-$index' : null,
            assetUrl: index.isOdd ? 'test-asset-url-$index' : null,
            uploadState: const UploadState.success(),
          ),
        );

        const messageId = 'test-message-id';
        final message = Message(
          id: messageId,
          attachments: attachments,
          createdAt: DateTime.now(),
          state: MessageState.sent,
        );

        when(
          () => client.deleteMessage(messageId, hard: true),
        ).thenAnswer((_) async => Result.success(DeleteMessageResponse(duration: '0.01ms', message: message)));

        when(
          () => client.deleteImage(any(), channelId, channelType),
        ).thenAnswer((_) async => const Result.success(null));

        when(
          () => client.deleteFile(any(), channelId, channelType),
        ).thenAnswer((_) async => const Result.success(null));

        final res = await channel.deleteMessage(message, hard: true);
        expect(res.isSuccess, isTrue);

        verify(() => client.deleteMessage(messageId, hard: true)).called(1);

        verify(() => client.deleteImage(any(), channelId, channelType)).called(2);

        verify(() => client.deleteFile(any(), channelId, channelType)).called(1);
      });

      test(
        'should hard delete the message if the state is sending or failed',
        () async {
          const messageId = 'test-message-id';
          final message = Message(
            id: messageId,
            text: 'Hello World!',
            state: MessageState.sending(),
          );

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.messagesStream.skip(1),
            emitsInOrder([
              [
                isSameMessageAs(
                  message.copyWith(state: MessageState.sending()),
                  matchMessageState: true,
                ),
              ],
              const [], // message is hard deleted from state
            ]),
          );

          // Add message to channel state first
          channel.state?.addNewMessage(message);

          final res = await channel.deleteMessage(message);

          expect(res.isSuccess, isTrue);
          verifyNever(() => client.deleteMessage(messageId));
        },
      );

      test(
        'Channel.deleteMessage of a message that was never sent returns a 0ms response with the deleted message',
        () async {
          final message = Message(id: 'test-message-id', text: 'Hello World!', state: MessageState.sending());
          channel.state?.addNewMessage(message);

          final result = await channel.deleteMessage(message);

          final response = result.getOrNull()!;
          expect(response.duration, '0ms');
          expect(response.message.id, message.id);
          expect(response.message.state, MessageState.hardDeleted);
          verifyNever(() => client.deleteMessage(any(), hard: any(named: 'hard')));
        },
      );

      test('Channel.deleteMessage returns the failure to delete the message', () async {
        final message = Message(id: 'test-message-id', createdAt: DateTime.now(), state: MessageState.sent);
        final error = apiException(code: StreamErrorCode.notAllowed, statusCode: 403);
        when(() => client.deleteMessage(message.id)).thenAnswer((_) async => Result.failure(error));

        final result = await channel.deleteMessage(message);

        expect(result.exceptionOrNull(), error);
      });

      test('Channel.deleteMessage keeps a message whose delete fails as failed to soft delete', () async {
        final message = Message(id: 'test-message-id', createdAt: DateTime.now(), state: MessageState.sent);
        channel.state?.addNewMessage(message);
        when(
          () => client.deleteMessage(message.id),
        ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.notAllowed, statusCode: 403)));

        await channel.deleteMessage(message);

        expect(channel.state!.messages.single.state, MessageState.softDeletingFailed);
      });

      test('Channel.deleteMessage does not retry a delete whose failure is not retriable', () async {
        final message = Message(id: 'test-message-id', createdAt: DateTime.now(), state: MessageState.sent);
        when(
          () => client.deleteMessage(message.id),
        ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.notAllowed, statusCode: 403)));

        await channel.deleteMessage(message);
        await pumpEventQueue();

        verify(() => client.deleteMessage(message.id)).called(1);
      });
    });

    group('`.deleteMessageForMe`', () {
      test('should work fine', () async {
        const messageId = 'test-message-id';
        final message = Message(
          id: messageId,
          createdAt: DateTime.now(),
          state: MessageState.sent,
        );

        when(
          () => client.deleteMessageForMe(messageId),
        ).thenAnswer((_) async => Result.success(DeleteMessageResponse(duration: '0.01ms', message: message)));

        // A soft delete only updates a message already in the loaded window,
        // so seed it first — a delete must never insert a phantom record.
        channel.state?.addNewMessage(message);

        expectLater(
          // skip the seeded message -> [message]
          channel.state?.messagesStream.skip(1),
          emitsInOrder([
            [
              isSameMessageAs(
                message.copyWith(state: MessageState.deletingForMe),
                matchMessageState: true,
              ),
            ],
            [
              isSameMessageAs(
                message.copyWith(state: MessageState.deletedForMe),
                matchMessageState: true,
              ),
            ],
          ]),
        );

        final res = await channel.deleteMessageForMe(message);

        expect(res.isSuccess, isTrue);

        verify(() => client.deleteMessageForMe(messageId)).called(1);
      });

      test(
        'should hard delete the message if the state is sending or failed',
        () async {
          const messageId = 'test-message-id';
          final message = Message(
            id: messageId,
            text: 'Hello World!',
            state: MessageState.sending(),
          );

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.messagesStream.skip(1),
            emitsInOrder([
              [
                isSameMessageAs(
                  message.copyWith(state: MessageState.sending()),
                  matchMessageState: true,
                ),
              ],
              const [], // message is hard deleted from state
            ]),
          );

          // Add message to channel state first
          channel.state?.addNewMessage(message);

          final res = await channel.deleteMessageForMe(message);

          expect(res.isSuccess, isTrue);
          verifyNever(() => client.deleteMessageForMe(messageId));
        },
      );
    });

    group('`.pinMessage`', () {
      test('should work fine without passing timeoutOrExpirationDate', () async {
        final message = Message(id: 'test-message-id');

        when(
          () => client.updateMessagePartial(
            message.id,
            set: any(named: 'set'),
            unset: any(named: 'unset'),
          ),
        ).thenAnswer(
          (_) async => Result.success(
            UpdateMessagePartialResponse(
              duration: '0.01ms',
              message: message.copyWith(
                pinned: true,
                pinExpires: null,
              ),
            ),
          ),
        );

        expectLater(
          // skipping first seed message list -> [] messages
          channel.state?.messagesStream.skip(1),
          emitsInOrder([
            [
              isA<Message>().having((it) => it.state.isUpdating, 'isUpdating', isTrue),
            ],
            [
              isSameMessageAs(
                message.copyWith(state: MessageState.updated),
                matchMessageState: true,
              ),
            ],
          ]),
        );

        final res = await channel.pinMessage(message);

        expect(res.isSuccess, isTrue);
        expect(res.getOrNull()!.message!.pinned, isTrue);
        expect(res.getOrNull()!.message!.pinExpires, isNull);

        verify(
          () => client.updateMessagePartial(
            message.id,
            set: any(named: 'set'),
            unset: any(named: 'unset'),
          ),
        ).called(1);
      });

      test(
        'should work fine if passed timeoutOrExpirationDate as num(seconds)',
        () async {
          final message = Message(id: 'test-message-id');
          const timeoutOrExpirationDate = 300; // 300 seconds

          when(
            () => client.updateMessagePartial(
              message.id,
              set: any(named: 'set'),
              unset: any(named: 'unset'),
            ),
          ).thenAnswer(
            (_) async => Result.success(
              UpdateMessagePartialResponse(
                duration: '0.01ms',
                message: message.copyWith(
                  pinned: true,
                  pinExpires: DateTime.now().add(
                    const Duration(seconds: timeoutOrExpirationDate),
                  ),
                ),
              ),
            ),
          );

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.messagesStream.skip(1),
            emitsInOrder([
              [
                isA<Message>().having((it) => it.state.isUpdating, 'isUpdating', isTrue),
              ],
              [
                isSameMessageAs(
                  message.copyWith(state: MessageState.updated),
                  matchMessageState: true,
                ),
              ],
            ]),
          );

          final res = await channel.pinMessage(
            message,
            timeoutOrExpirationDate: timeoutOrExpirationDate,
          );

          expect(res.isSuccess, isTrue);
          expect(res.getOrNull()!.message!.pinned, isTrue);
          expect(res.getOrNull()!.message!.pinExpires, isNotNull);

          verify(
            () => client.updateMessagePartial(
              message.id,
              set: any(named: 'set'),
              unset: any(named: 'unset'),
            ),
          ).called(1);
        },
      );

      test(
        'should work fine if passed timeoutOrExpirationDate as DateTime',
        () async {
          final message = Message(id: 'test-message-id');
          final timeoutOrExpirationDate = DateTime.now().add(const Duration(days: 3)); // 3 days

          when(
            () => client.updateMessagePartial(
              message.id,
              set: any(named: 'set'),
              unset: any(named: 'unset'),
            ),
          ).thenAnswer(
            (_) async => Result.success(
              UpdateMessagePartialResponse(
                duration: '0.01ms',
                message: message.copyWith(
                  pinned: true,
                  pinExpires: timeoutOrExpirationDate,
                ),
              ),
            ),
          );

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.messagesStream.skip(1),
            emitsInOrder([
              [
                isA<Message>().having((it) => it.state.isUpdating, 'isUpdating', isTrue),
              ],
              [
                isSameMessageAs(
                  message.copyWith(state: MessageState.updated),
                  matchMessageState: true,
                ),
              ],
            ]),
          );

          final res = await channel.pinMessage(
            message,
            timeoutOrExpirationDate: timeoutOrExpirationDate,
          );

          expect(res.isSuccess, isTrue);
          expect(res.getOrNull()!.message!.pinned, isTrue);
          expect(res.getOrNull()!.message!.pinExpires, isNotNull);
          expect(res.getOrNull()!.message!.pinExpires, timeoutOrExpirationDate.toUtc());

          verify(
            () => client.updateMessagePartial(
              message.id,
              set: any(named: 'set'),
              unset: any(named: 'unset'),
            ),
          ).called(1);
        },
      );

      test(
        'should throw if invalid timeoutOrExpirationDate is passed',
        () async {
          final message = Message(id: 'test-message-id');
          const timeoutOrExpirationDate = 'invalid-value';

          // `pinMessage` validates in an `assert` before its first `await`, so
          // it throws synchronously and the call must stay in a closure.
          await expectLater(
            () => channel.pinMessage(
              message,
              timeoutOrExpirationDate: timeoutOrExpirationDate,
            ),
            throwsA(isA<ArgumentError>()),
          );
        },
      );
    });

    test('`.unpinMessage`', () async {
      final message = Message(id: 'test-message-id', pinned: true);

      when(
        () => client.updateMessagePartial(
          message.id,
          set: {'pinned': false},
        ),
      ).thenAnswer(
        (_) async =>
            Result.success(UpdateMessagePartialResponse(duration: '0.01ms', message: message.copyWith(pinned: false))),
      );

      expectLater(
        // skipping first seed message list -> [] messages
        channel.state?.messagesStream.skip(1),
        emitsInOrder([
          [
            isA<Message>().having((it) => it.state.isUpdating, 'isUpdating', isTrue),
          ],
          [
            isSameMessageAs(
              message.copyWith(state: MessageState.updated),
              matchMessageState: true,
            ),
          ],
        ]),
      );

      final res = await channel.unpinMessage(message);

      expect(res.isSuccess, isTrue);
      expect(res.getOrNull()!.message!.pinned, isFalse);

      verify(
        () => client.updateMessagePartial(
          message.id,
          set: {'pinned': false},
        ),
      ).called(1);
    });

    test('Channel.search searches this channel for the query', () async {
      final filter = ChannelFilter.in_(ChannelFilterField.cid, const [channelCid]);
      final sort = [MessageSearchSort.asc(MessageSearchSortField.custom('test-sort-field'))];
      const response = SearchMessagesResponse(duration: '0.01ms', results: [], next: 'later-cursor');

      when(
        () => client.search(
          any(that: isSameFilterAs(filter)),
          query: 'test-search-query',
          sort: sort,
          limit: 20,
          next: 'next-cursor',
        ),
      ).thenAnswer((_) async => const Result.success(response));

      final res = await channel.search(query: 'test-search-query', sort: sort, limit: 20, next: 'next-cursor');

      expect(res.getOrNull(), response);
      verify(
        () => client.search(
          any(that: isSameFilterAs(filter)),
          query: 'test-search-query',
          sort: sort,
          limit: 20,
          next: 'next-cursor',
        ),
      ).called(1);
    });

    test('Channel.search searches this channel for the message filters', () async {
      final filter = ChannelFilter.in_(ChannelFilterField.cid, const [channelCid]);
      final messageFilters = MessageSearchFilter.query(MessageSearchFilterField.text, 'text');
      const response = SearchMessagesResponse(duration: '0.01ms', results: []);

      when(
        () => client.search(any(that: isSameFilterAs(filter)), messageFilters: messageFilters, offset: 40),
      ).thenAnswer((_) async => const Result.success(response));

      final res = await channel.search(messageFilters: messageFilters, offset: 40);

      expect(res.getOrNull(), response);
      verify(
        () => client.search(any(that: isSameFilterAs(filter)), messageFilters: messageFilters, offset: 40),
      ).called(1);
    });

    test('`.deleteFile`', () async {
      const url = 'test-file-url';

      when(
        () => client.deleteFile(url, channelId, channelType, cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const Result.success(null));

      final res = await channel.deleteFile(url);

      expect(res, isNotNull);

      verify(
        () => client.deleteFile(url, channelId, channelType, cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });

    test('`.deleteImage`', () async {
      const url = 'test-image-url';

      when(
        () => client.deleteImage(url, channelId, channelType, cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const Result.success(null));

      final res = await channel.deleteImage(url);

      expect(res, isNotNull);

      verify(
        () => client.deleteImage(url, channelId, channelType, cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });

    test('Channel.stopAIResponse sends the AI indicator stop event and returns a success', () async {
      when(
        () => client.sendEvent(channelId, channelType, type: EventType.aiIndicatorStop),
      ).thenAnswer(
        (_) async => Result.success(
          EventResponse(
            duration: '0.01ms',
            event: UnknownEvent(type: 'test.event'),
          ),
        ),
      );

      final res = await channel.stopAIResponse();

      expect(res, isA<Success<void>>());
      verify(() => client.sendEvent(channelId, channelType, type: EventType.aiIndicatorStop)).called(1);
    });

    test('Channel.stopAIResponse returns the failure without throwing', () async {
      const error = StreamClientException(message: 'boom');
      when(
        () => client.sendEvent(channelId, channelType, type: EventType.aiIndicatorStop),
      ).thenAnswer((_) async => const Result.failure(error));

      final res = await channel.stopAIResponse();

      expect(res.exceptionOrNull(), error);
    });

    test('Channel.sendEvent sends the event to this channel and returns the response', () async {
      const custom = {'theme': 'disco'};
      final response = EventResponse(
        duration: '0.01ms',
        event: UnknownEvent(type: 'party_started'),
      );
      when(
        () => client.sendEvent(channelId, channelType, type: 'party_started', parentId: 'parent-id', custom: custom),
      ).thenAnswer((_) async => Result.success(response));

      final res = await channel.sendEvent(type: 'party_started', parentId: 'parent-id', custom: custom);

      expect(res.getOrNull(), response);
      verify(
        () => client.sendEvent(channelId, channelType, type: 'party_started', parentId: 'parent-id', custom: custom),
      ).called(1);
    });

    group('`.sendReaction`', () {
      test('should work fine', () async {
        final message = Message(
          id: 'test-message-id',
          state: MessageState.sent,
        );

        const type = 'like';
        const emojiCode = '👍';
        const score = 4;

        final reaction = Reaction(
          type: type,
          messageId: message.id,
          emojiCode: emojiCode,
          score: score,
          user: client.state.currentUser,
        );

        when(() => client.sendReaction(message.id, reaction)).thenAnswer(
          (_) async => Result.success(SendReactionResponse(duration: '0.01ms', message: message, reaction: reaction)),
        );

        expectLater(
          // skipping first seed message list -> [] messages
          channel.state?.messagesStream.skip(1),
          emitsInOrder([
            [
              isSameMessageAs(
                message.copyWith(
                  state: MessageState.sent,
                  reactionGroups: {type: ReactionGroup(count: 1, sumScores: 1)},
                  latestReactions: [reaction],
                  ownReactions: [reaction],
                ),
                matchReactions: true,
                matchMessageState: true,
              ),
            ],
          ]),
        );

        final res = await channel.sendReaction(message, reaction);

        final response = res.getOrNull()!;
        expect(response.reaction.type, type);
        expect(response.reaction.messageId, message.id);
        expect(response.reaction.emojiCode, emojiCode);
        expect(response.reaction.score, score);

        verify(() => client.sendReaction(message.id, reaction)).called(1);
      });

      test(
        'should restore previous message if `client.sendReaction` fails',
        () async {
          const type = 'test-reaction-type';
          final message = Message(
            id: 'test-message-id',
            state: MessageState.sent,
          );

          final reaction = Reaction(
            type: type,
            messageId: message.id,
            user: client.state.currentUser,
          );

          when(
            () => client.sendReaction(message.id, reaction),
          ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.inputError, statusCode: 400)));

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.messagesStream.skip(1),
            emitsInOrder([
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sent,
                    reactionGroups: {
                      type: ReactionGroup(
                        count: 1,
                        sumScores: 1,
                      ),
                    },
                    latestReactions: [reaction],
                    ownReactions: [reaction],
                  ),
                  matchReactions: true,
                  matchMessageState: true,
                ),
              ],
              [
                isSameMessageAs(
                  message,
                  matchReactions: true,
                  matchMessageState: true,
                ),
              ],
            ]),
          );

          final res = await channel.sendReaction(message, reaction);

          expect(res.exceptionOrNull(), isA<StreamApiException>());

          verify(() => client.sendReaction(message.id, reaction)).called(1);
        },
      );

      test(
        '''should override previous reaction if present and `enforceUnique` is true''',
        () async {
          const messageId = 'test-message-id';
          const prevType = 'test-reaction-type';
          final prevReaction = Reaction(
            type: prevType,
            messageId: messageId,
            user: client.state.currentUser,
          );
          final message = Message(
            id: messageId,
            ownReactions: [prevReaction],
            latestReactions: [prevReaction],
            reactionGroups: {
              prevType: ReactionGroup(
                count: 1,
                sumScores: 1,
              ),
            },
            state: MessageState.sent,
          );

          const type = 'test-reaction-type-2';
          final newReaction = Reaction(
            type: type,
            messageId: messageId,
            user: client.state.currentUser,
          );
          final newMessage = message.copyWith(
            ownReactions: [newReaction],
            latestReactions: [newReaction],
          );

          const enforceUnique = true;

          when(
            () => client.sendReaction(
              messageId,
              newReaction,
              enforceUnique: enforceUnique,
            ),
          ).thenAnswer(
            (_) async =>
                Result.success(SendReactionResponse(duration: '0.01ms', message: newMessage, reaction: newReaction)),
          );

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.messagesStream.skip(1),
            emitsInOrder([
              [
                isSameMessageAs(
                  newMessage,
                  matchReactions: true,
                  matchMessageState: true,
                ),
              ],
            ]),
          );

          final res = await channel.sendReaction(
            message,
            newReaction,
            enforceUnique: enforceUnique,
          );

          final response = res.getOrNull()!;
          expect(response.reaction.type, type);
          expect(response.reaction.messageId, messageId);

          verify(
            () => client.sendReaction(
              messageId,
              newReaction,
              enforceUnique: enforceUnique,
            ),
          ).called(1);
        },
      );
    });

    group('`.sendReaction in thread`', () {
      test('should work fine', () async {
        const type = 'test-reaction-type';
        final message = Message(
          id: 'test-message-id',
          parentId: 'test-parent-id', // is thread message
          state: MessageState.sent,
        );

        final reaction = Reaction(
          type: type,
          messageId: message.id,
          user: client.state.currentUser,
        );

        when(() => client.sendReaction(message.id, reaction)).thenAnswer(
          (_) async => Result.success(SendReactionResponse(duration: '0.01ms', message: message, reaction: reaction)),
        );

        expectLater(
          channel.state?.threadsStream
              // skipping first seed message list -> [] messages
              .skip(1)
              .map((event) => event['test-parent-id']),
          emitsInOrder([
            [
              isSameMessageAs(
                message.copyWith(
                  state: MessageState.sent,
                  reactionGroups: {
                    type: ReactionGroup(
                      count: 1,
                      sumScores: 1,
                    ),
                  },
                  latestReactions: [reaction],
                  ownReactions: [reaction],
                ),
                matchReactions: true,
                matchMessageState: true,
                matchParentId: true,
              ),
            ],
          ]),
        );

        final res = await channel.sendReaction(message, reaction);

        final response = res.getOrNull()!;
        expect(response.reaction.type, type);
        expect(response.reaction.messageId, message.id);

        verify(() => client.sendReaction(message.id, reaction)).called(1);
      });

      test(
        '''should restore previous thread message if `client.sendReaction` fails''',
        () async {
          const type = 'test-reaction-type';
          final message = Message(
            id: 'test-message-id',
            parentId: 'test-parent-id', // is thread message
            state: MessageState.sent,
            // `Message.createdAt` falls back to `DateTime.now()` per call
            // when not provided, which breaks merge/sort keyed on createdAt.
            createdAt: DateTime.now(),
          );

          final reaction = Reaction(
            type: type,
            messageId: message.id,
            user: client.state.currentUser,
          );

          when(
            () => client.sendReaction(message.id, reaction),
          ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.inputError, statusCode: 400)));

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.threadsStream.skip(1).map((event) => event['test-parent-id']),
            emitsInOrder([
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sent,
                    reactionGroups: {
                      type: ReactionGroup(
                        count: 1,
                        sumScores: 1,
                      ),
                    },
                    latestReactions: [reaction],
                    ownReactions: [reaction],
                  ),
                  matchReactions: true,
                  matchMessageState: true,
                  matchParentId: true,
                ),
              ],
              [
                isSameMessageAs(
                  message,
                  matchReactions: true,
                  matchMessageState: true,
                  matchParentId: true,
                ),
              ],
            ]),
          );

          final res = await channel.sendReaction(message, reaction);

          expect(res.exceptionOrNull(), isA<StreamApiException>());

          verify(() => client.sendReaction(message.id, reaction)).called(1);
        },
      );

      test(
        '''should override previous thread reaction if present and `enforceUnique` is true''',
        () async {
          const messageId = 'test-message-id';
          const parentId = 'test-parent-id';
          const prevType = 'test-reaction-type';
          final prevReaction = Reaction(
            type: prevType,
            messageId: messageId,
            user: client.state.currentUser,
          );
          final message = Message(
            id: messageId,
            parentId: parentId,
            ownReactions: [prevReaction],
            latestReactions: [prevReaction],
            reactionGroups: {
              prevType: ReactionGroup(
                count: 1,
                sumScores: 1,
              ),
            },
            state: MessageState.sent,
          );

          const type = 'test-reaction-type-2';
          final newReaction = Reaction(
            type: type,
            messageId: messageId,
            user: client.state.currentUser,
          );
          final newMessage = message.copyWith(
            ownReactions: [newReaction],
            latestReactions: [newReaction],
          );

          const enforceUnique = true;

          when(
            () => client.sendReaction(
              messageId,
              newReaction,
              enforceUnique: enforceUnique,
            ),
          ).thenAnswer(
            (_) async =>
                Result.success(SendReactionResponse(duration: '0.01ms', message: newMessage, reaction: newReaction)),
          );

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.threadsStream.skip(1).map((event) => event['test-parent-id']),
            emitsInOrder([
              [
                isSameMessageAs(
                  newMessage.copyWith(state: MessageState.sent),
                  matchReactions: true,
                  matchMessageState: true,
                  matchParentId: true,
                ),
              ],
            ]),
          );

          final res = await channel.sendReaction(
            message,
            newReaction,
            enforceUnique: enforceUnique,
          );

          final response = res.getOrNull()!;
          expect(response.reaction.type, type);
          expect(response.reaction.messageId, messageId);

          verify(
            () => client.sendReaction(
              messageId,
              newReaction,
              enforceUnique: enforceUnique,
            ),
          ).called(1);
        },
      );
    });

    group('`.deleteReaction`', () {
      test('should work fine', () async {
        const userId = 'test-user-id';
        const messageId = 'test-message-id';
        const type = 'test-reaction-type';
        final reaction = Reaction(
          type: type,
          messageId: messageId,
          userId: userId,
        );
        final message = Message(
          id: messageId,
          ownReactions: [reaction],
          latestReactions: [reaction],
          reactionGroups: {
            type: ReactionGroup(
              count: 1,
              sumScores: 1,
            ),
          },
          state: MessageState.sent,
        );

        when(() => client.deleteReaction(messageId, type)).thenAnswer(
          (_) async => Result.success(DeleteReactionResponse(duration: '0.01ms', message: message, reaction: reaction)),
        );

        expectLater(
          // skipping first seed message list -> [] messages
          channel.state?.messagesStream.skip(1),
          emitsInOrder([
            [
              isSameMessageAs(
                message.copyWith(
                  state: MessageState.sent,
                  latestReactions: [],
                  ownReactions: [],
                ),
                matchReactions: true,
                matchMessageState: true,
              ),
            ],
          ]),
        );

        final res = await channel.deleteReaction(message, reaction);

        expect(res.getOrNull(), isNotNull);

        verify(() => client.deleteReaction(messageId, type)).called(1);
      });

      test(
        'should restore prev message state if `client.deleteReaction` fails',
        () async {
          const userId = 'test-user-id';
          const messageId = 'test-message-id';
          const type = 'test-reaction-type';
          final reaction = Reaction(
            type: type,
            messageId: messageId,
            userId: userId,
          );
          final message = Message(
            id: messageId,
            ownReactions: [reaction],
            latestReactions: [reaction],
            reactionGroups: {
              type: ReactionGroup(
                count: 1,
                sumScores: 1,
              ),
            },
            state: MessageState.sent,
          );

          when(
            () => client.deleteReaction(messageId, type),
          ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.inputError, statusCode: 400)));

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.messagesStream.skip(1),
            emitsInOrder([
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sent,
                    latestReactions: [],
                    ownReactions: [],
                  ),
                  matchReactions: true,
                  matchMessageState: true,
                ),
              ],
              [
                isSameMessageAs(
                  message,
                  matchReactions: true,
                  matchMessageState: true,
                ),
              ],
            ]),
          );

          final res = await channel.deleteReaction(message, reaction);

          expect(res.exceptionOrNull(), isA<StreamApiException>());

          verify(() => client.deleteReaction(messageId, type)).called(1);
        },
      );
    });

    group('`.deleteReaction in thread`', () {
      test('should work fine', () async {
        const userId = 'test-user-id';
        const messageId = 'test-message-id';
        const parentId = 'test-parent-id';
        const type = 'test-reaction-type';
        final reaction = Reaction(
          type: type,
          messageId: messageId,
          userId: userId,
        );
        final message = Message(
          id: messageId,
          parentId: parentId,
          // is thread
          ownReactions: [reaction],
          latestReactions: [reaction],
          reactionGroups: {
            type: ReactionGroup(
              count: 1,
              sumScores: 1,
            ),
          },
          state: MessageState.sent,
          // `Message.createdAt` falls back to `DateTime.now()` per call when
          // not provided, which breaks merge/sort keyed on createdAt.
          createdAt: DateTime.now(),
        );

        when(() => client.deleteReaction(messageId, type)).thenAnswer(
          (_) async => Result.success(DeleteReactionResponse(duration: '0.01ms', message: message, reaction: reaction)),
        );

        expectLater(
          // skipping first seed message list -> [] messages
          channel.state?.threadsStream.skip(1).map((event) => event['test-parent-id']),
          emitsInOrder([
            [
              isSameMessageAs(
                message.copyWith(
                  state: MessageState.sent,
                  latestReactions: [],
                  ownReactions: [],
                ),
                matchReactions: true,
                matchMessageState: true,
                matchParentId: true,
              ),
            ],
          ]),
        );

        final res = await channel.deleteReaction(message, reaction);

        expect(res.getOrNull(), isNotNull);

        verify(() => client.deleteReaction(messageId, type)).called(1);
      });

      test(
        'should restore prev message state if `client.deleteReaction` fails',
        () async {
          const userId = 'test-user-id';
          const messageId = 'test-message-id';
          const parentId = 'test-parent-id';
          const type = 'test-reaction-type';
          final reaction = Reaction(
            type: type,
            messageId: messageId,
            userId: userId,
          );
          final message = Message(
            id: messageId,
            parentId: parentId,
            ownReactions: [reaction],
            latestReactions: [reaction],
            reactionGroups: {
              type: ReactionGroup(
                count: 1,
                sumScores: 1,
              ),
            },
            state: MessageState.sent,
            // `Message.createdAt` falls back to `DateTime.now()` per call
            // when not provided, which breaks merge/sort keyed on createdAt.
            createdAt: DateTime.now(),
          );

          when(
            () => client.deleteReaction(messageId, type),
          ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.inputError, statusCode: 400)));

          expectLater(
            // skipping first seed message list -> [] messages
            channel.state?.threadsStream.skip(1).map((event) => event['test-parent-id']),
            emitsInOrder([
              [
                isSameMessageAs(
                  message.copyWith(
                    state: MessageState.sent,
                    latestReactions: [],
                    ownReactions: [],
                  ),
                  matchReactions: true,
                  matchMessageState: true,
                  matchParentId: true,
                ),
              ],
              [
                isSameMessageAs(
                  message,
                  matchReactions: true,
                  matchMessageState: true,
                  matchParentId: true,
                ),
              ],
            ]),
          );

          final res = await channel.deleteReaction(message, reaction);

          expect(res.exceptionOrNull(), isA<StreamApiException>());

          verify(() => client.deleteReaction(messageId, type)).called(1);
        },
      );
    });

    test('`.update`', () async {
      const channelData = UpdateChannelData(
        custom: {'name': 'Stream Team', 'profile_image': 'test-profile-image'},
      );
      final updateMessage = Message(
        id: 'test-message-id',
        text: 'updated channel',
      );

      final channelModel = ChannelModel(
        cid: channelCid,
        custom: channelData.custom,
      );

      when(() => client.updateChannel(channelId, channelType, channelData, message: any(named: 'message'))).thenAnswer(
        (_) async => Result.success(
          UpdateChannelResponse(duration: '0.01ms', channel: channelModel, members: const [], message: updateMessage),
        ),
      );

      final res = await channel.update(
        channelData,
        updateMessage: updateMessage,
      );

      expect(res, isNotNull);
      expect(res.getOrNull()!.channel!.cid, channelModel.cid);
      expect(res.getOrNull()!.channel!.custom, channelData.custom);
      expect(res.getOrNull()!.message?.id, updateMessage.id);

      verify(() => client.updateChannel(channelId, channelType, channelData, message: any(named: 'message'))).called(1);
    });

    test('Channel.updateImage sets the image through a partial update', () async {
      const image = 'https://getstream.io/new-image';

      final response = UpdateChannelPartialResponse(
        duration: '0.01ms',
        channel: ChannelModel(cid: channelCid),
      );

      when(
        () => client.updateChannelPartial(
          channelId,
          channelType,
          set: {'image': image},
        ),
      ).thenAnswer((_) async => Result.success(response));

      final res = await channel.updateImage(image);

      expect(res.getOrNull(), response);

      verify(
        () => client.updateChannelPartial(
          channelId,
          channelType,
          set: {'image': image},
        ),
      ).called(1);
    });

    test('Channel.updateName sets the name through a partial update', () async {
      const name = 'Name';

      final response = UpdateChannelPartialResponse(
        duration: '0.01ms',
        channel: ChannelModel(cid: channelCid),
      );

      when(
        () => client.updateChannelPartial(
          channelId,
          channelType,
          set: {'name': name},
        ),
      ).thenAnswer((_) async => Result.success(response));

      final res = await channel.updateName(name);

      expect(res.getOrNull(), response);

      verify(
        () => client.updateChannelPartial(
          channelId,
          channelType,
          set: {'name': name},
        ),
      ).called(1);
    });

    test('Channel.updatePartial sends the set and unset fields for this channel', () async {
      const set = {
        'name': 'Stream Team',
        'profile_image': 'test-profile-image',
      };

      const unset = ['tag', 'last_name'];

      final response = UpdateChannelPartialResponse(
        duration: '0.01ms',
        channel: ChannelModel(cid: channelCid),
      );

      when(
        () => client.updateChannelPartial(
          channelId,
          channelType,
          set: set,
          unset: unset,
        ),
      ).thenAnswer((_) async => Result.success(response));

      final res = await channel.updatePartial(set: set, unset: unset);

      expect(res.getOrNull(), response);

      verify(
        () => client.updateChannelPartial(
          channelId,
          channelType,
          set: set,
          unset: unset,
        ),
      ).called(1);
    });

    test('Channel.delete deletes this channel and returns the deleted channel', () async {
      final response = DeleteChannelResponse(
        duration: '0.01ms',
        channel: ChannelModel(cid: channelCid),
      );
      when(() => client.deleteChannel(channelId, channelType)).thenAnswer((_) async => Result.success(response));

      final res = await channel.delete();

      expect(res.getOrNull(), response);

      verify(() => client.deleteChannel(channelId, channelType)).called(1);
    });

    test('`.truncate`', () async {
      when(
        () => client.truncateChannel(channelId, channelType),
      ).thenAnswer((_) async => const Result.success(TruncateChannelResponse(duration: '0.01ms')));

      final res = await channel.truncate();

      expect(res, isNotNull);

      verify(() => client.truncateChannel(channelId, channelType)).called(1);
    });

    test('`.acceptInvite`', () async {
      final message = Message(id: 'test-message-id', text: 'Invite Accepted');

      final channelModel = ChannelModel(cid: channelCid);

      when(() => client.acceptChannelInvite(channelId, channelType, message: any(named: 'message'))).thenAnswer(
        (_) async => Result.success(
          UpdateChannelResponse(duration: '0.01ms', channel: channelModel, members: const [], message: message),
        ),
      );

      final res = await channel.acceptInvite(message);

      expect(res, isNotNull);
      expect(res.getOrNull()!.channel!.cid, channelModel.cid);
      expect(res.getOrNull()!.message?.id, message.id);

      verify(() => client.acceptChannelInvite(channelId, channelType, message: any(named: 'message'))).called(1);
    });

    test('`.rejectInvite`', () async {
      final message = Message(id: 'test-message-id', text: 'Invite Rejected');

      final channelModel = ChannelModel(cid: channelCid);

      when(() => client.rejectChannelInvite(channelId, channelType, message: any(named: 'message'))).thenAnswer(
        (_) async => Result.success(
          UpdateChannelResponse(duration: '0.01ms', channel: channelModel, members: const [], message: message),
        ),
      );

      final res = await channel.rejectInvite(message);

      expect(res, isNotNull);
      expect(res.getOrNull()!.channel!.cid, channelModel.cid);
      expect(res.getOrNull()!.message?.id, message.id);

      verify(() => client.rejectChannelInvite(channelId, channelType, message: any(named: 'message'))).called(1);
    });

    test('`.addMembers`', () async {
      final members = List.generate(
        3,
        (index) => Member(userId: 'test-member-id-$index'),
      );
      final memberData = [for (final member in members) ChannelMemberData(userId: member.userId!)];
      final message = Message(id: 'test-message-id', text: 'Members Added');

      final channelModel = ChannelModel(cid: channelCid);

      when(
        () => client.addChannelMembers(channelId, channelType, memberData, message: any(named: 'message')),
      ).thenAnswer(
        (_) async => Result.success(
          UpdateChannelResponse(duration: '0.01ms', channel: channelModel, members: members, message: message),
        ),
      );

      final res = await channel.addMembers(memberData, message: message);

      expect(res, isNotNull);
      expect(res.getOrNull()!.channel!.cid, channelModel.cid);
      expect(res.getOrNull()!.members.length, members.length);
      expect(res.getOrNull()!.message?.id, message.id);

      verify(
        () => client.addChannelMembers(channelId, channelType, memberData, message: any(named: 'message')),
      ).called(1);
    });

    test('`.addMembers` with hideHistoryBefore', () async {
      final members = List.generate(
        3,
        (index) => Member(userId: 'test-member-id-$index'),
      );
      final memberData = [for (final member in members) ChannelMemberData(userId: member.userId!)];
      final message = Message(id: 'test-message-id', text: 'Members Added');
      final hideHistoryBefore = DateTime.parse('2024-01-01T00:00:00Z');

      final channelModel = ChannelModel(cid: channelCid);

      when(
        () => client.addChannelMembers(
          channelId,
          channelType,
          memberData,
          message: message,
          hideHistoryBefore: hideHistoryBefore,
        ),
      ).thenAnswer(
        (_) async => Result.success(
          UpdateChannelResponse(duration: '0.01ms', channel: channelModel, members: members, message: message),
        ),
      );

      final res = await channel.addMembers(
        memberData,
        message: message,
        hideHistoryBefore: hideHistoryBefore,
      );

      expect(res, isNotNull);
      expect(res.getOrNull()!.channel!.cid, channelModel.cid);
      expect(res.getOrNull()!.members.length, members.length);
      expect(res.getOrNull()!.message?.id, message.id);

      verify(
        () => client.addChannelMembers(
          channelId,
          channelType,
          memberData,
          message: message,
          hideHistoryBefore: hideHistoryBefore,
        ),
      ).called(1);
    });

    test('`.inviteMembers`', () async {
      final members = List.generate(
        3,
        (index) => Member(userId: 'test-member-id-$index'),
      );
      final memberData = [for (final member in members) ChannelMemberData(userId: member.userId!)];
      final message = Message(id: 'test-message-id', text: 'Members Invited');

      final channelModel = ChannelModel(cid: channelCid);

      when(
        () => client.inviteChannelMembers(channelId, channelType, memberData, message: any(named: 'message')),
      ).thenAnswer(
        (_) async => Result.success(
          UpdateChannelResponse(duration: '0.01ms', channel: channelModel, members: members, message: message),
        ),
      );

      final res = await channel.inviteMembers(memberData, message: message);

      expect(res, isNotNull);
      expect(res.getOrNull()!.channel!.cid, channelModel.cid);
      expect(res.getOrNull()!.members.length, members.length);
      expect(res.getOrNull()!.message?.id, message.id);

      verify(
        () => client.inviteChannelMembers(channelId, channelType, memberData, message: any(named: 'message')),
      ).called(1);
    });

    test('`.removeMembers`', () async {
      final members = List.generate(
        3,
        (index) => Member(userId: 'test-member-id-$index'),
      );
      final memberIds = members.map((it) => it.userId).whereType<String>().toList(growable: false);
      final message = Message(id: 'test-message-id', text: 'Members Removed');

      final channelModel = ChannelModel(cid: channelCid);

      when(
        () => client.removeChannelMembers(channelId, channelType, memberIds, message: any(named: 'message')),
      ).thenAnswer(
        (_) async => Result.success(
          UpdateChannelResponse(duration: '0.01ms', channel: channelModel, members: members, message: message),
        ),
      );

      final res = await channel.removeMembers(memberIds, message: message);

      expect(res, isNotNull);
      expect(res.getOrNull()!.channel!.cid, channelModel.cid);
      expect(res.getOrNull()!.members.length, members.length);
      expect(res.getOrNull()!.message?.id, message.id);

      verify(
        () => client.removeChannelMembers(channelId, channelType, memberIds, message: any(named: 'message')),
      ).called(1);
    });

    test('Channel.sendAction replaces the message with the one the action left', () async {
      final message = Message(id: 'test-message-id', text: '/giphy hello');
      channel.state!.updateMessage(message);
      const formData = {'image_action': 'send'};

      final sent = message.copyWith(text: 'hello');
      final response = SendActionResponse(duration: '0.01ms', message: sent);
      when(() => client.sendAction(message.id, formData)).thenAnswer((_) async => Result.success(response));

      final res = await channel.sendAction(message, formData);

      expect(res.getOrNull(), response);
      final stateMessage = channel.state!.messages.firstWhere((it) => it.id == message.id);
      expect(stateMessage.text, 'hello');
      verify(() => client.sendAction(message.id, formData)).called(1);
    });

    test('Channel.sendAction removes the message when the action leaves none', () async {
      final message = Message(id: 'test-message-id', text: '/giphy hello');
      channel.state!.updateMessage(message);
      const formData = {'image_action': 'cancel'};

      const response = SendActionResponse(duration: '0.01ms');
      when(() => client.sendAction(message.id, formData)).thenAnswer((_) async => const Result.success(response));

      final res = await channel.sendAction(message, formData);

      expect(res.getOrNull(), response);
      expect(channel.state!.messages.where((it) => it.id == message.id), isEmpty);
    });

    test('Channel.sendAction leaves the channel state untouched on a failure', () async {
      final message = Message(id: 'test-message-id', text: '/giphy hello');
      channel.state!.updateMessage(message);
      const formData = {'image_action': 'shuffle'};

      const error = StreamClientException(message: 'boom');
      when(() => client.sendAction(message.id, formData)).thenAnswer((_) async => const Result.failure(error));

      final res = await channel.sendAction(message, formData);

      expect(res.exceptionOrNull(), error);
      final stateMessage = channel.state!.messages.firstWhere((it) => it.id == message.id);
      expect(stateMessage.text, '/giphy hello');
    });

    group('`.watch`', () {
      test('should work fine', () async {
        when(
          () => client.queryChannel(
            channelType,
            channelId: channelId,
            watch: true,
            channelData: any(named: 'channelData'),
            messagesPagination: any(named: 'messagesPagination'),
            membersPagination: any(named: 'membersPagination'),
            watchersPagination: any(named: 'watchersPagination'),
            includeScheduledMessages: any(named: 'includeScheduledMessages'),
          ),
        ).thenAnswer(
          (_) async => Result.success(
            ChannelStateResponse(duration: '0.01ms', channelState: _generateChannelState(channelId, channelType)),
          ),
        );

        final res = await channel.watch();

        expect(res, isNotNull);
        expect(res.getOrNull()!.channelState.channel?.cid, channelCid);

        verify(
          () => client.queryChannel(
            channelType,
            channelId: channelId,
            watch: true,
            channelData: any(named: 'channelData'),
            messagesPagination: any(named: 'messagesPagination'),
            membersPagination: any(named: 'membersPagination'),
            watchersPagination: any(named: 'watchersPagination'),
            includeScheduledMessages: any(named: 'includeScheduledMessages'),
          ),
        ).called(1);
      });

      test('a successful retry after a failed init reconciles '
          '`initialized` and `state`', () async {
        final freshChannel = Channel(client, channelType, channelId);
        addTearDown(freshChannel.dispose);

        var attempts = 0;
        when(
          () => client.queryChannel(
            channelType,
            channelId: channelId,
            watch: true,
            channelData: any(named: 'channelData'),
            messagesPagination: any(named: 'messagesPagination'),
            membersPagination: any(named: 'membersPagination'),
            watchersPagination: any(named: 'watchersPagination'),
            includeScheduledMessages: any(named: 'includeScheduledMessages'),
          ),
        ).thenAnswer((_) async {
          if (++attempts == 1) {
            return Result.failure(apiException(code: StreamErrorCode.inputError, statusCode: 400));
          }
          return Result.success(
            ChannelStateResponse(duration: '0.01ms', channelState: _generateChannelState(channelId, channelType)),
          );
        });

        // First init fails: `initialized` errors and `state` stays null.
        // Attach the expectation before watch() so the error is handled.
        final firstInit = expectLater(
          freshChannel.initialized,
          throwsA(isA<StreamApiException>()),
        );
        expect((await freshChannel.watch()).exceptionOrNull(), isA<StreamApiException>());
        await firstInit;
        expect(freshChannel.state, isNull);

        // Retrying resets the completer; the successful watch initializes the
        // channel and `initialized`/`state` agree again.
        await freshChannel.watch();
        expect(freshChannel.state, isNotNull);
        await expectLater(freshChannel.initialized, completion(isTrue));
      });

      test('Channel.watch returns the failure of the query without throwing', () async {
        when(
          () => client.queryChannel(
            channelType,
            channelId: channelId,
            watch: true,
            channelData: any(named: 'channelData'),
            messagesPagination: any(named: 'messagesPagination'),
            membersPagination: any(named: 'membersPagination'),
            watchersPagination: any(named: 'watchersPagination'),
            includeScheduledMessages: any(named: 'includeScheduledMessages'),
          ),
        ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.inputError, statusCode: 400)));

        expect((await channel.watch()).exceptionOrNull(), isA<StreamApiException>());

        verify(
          () => client.queryChannel(
            channelType,
            channelId: channelId,
            watch: true,
            channelData: any(named: 'channelData'),
            messagesPagination: any(named: 'messagesPagination'),
            membersPagination: any(named: 'membersPagination'),
            watchersPagination: any(named: 'watchersPagination'),
            includeScheduledMessages: any(named: 'includeScheduledMessages'),
          ),
        ).called(1);
      });
    });

    test('`.stopWatching`', () async {
      when(() => client.stopChannelWatching(channelId, channelType)).thenAnswer((_) async => EmptyResponse());

      final res = await channel.stopWatching();

      expect(res, isNotNull);

      verify(() => client.stopChannelWatching(channelId, channelType)).called(1);
    });

    test('Channel.getReplies adds the fetched replies to the thread state', () async {
      const parentId = 'test-parent-id';

      final messages = List.generate(
        3,
        (index) => Message(
          id: 'test-message-id-$index',
          parentId: parentId,
        ),
      );
      final response = GetRepliesResponse(duration: '0.01ms', messages: messages);

      when(
        () => client.getReplies(parentId, limit: 30, idLt: 'older-id'),
      ).thenAnswer((_) async => Result.success(response));

      final res = await channel.getReplies(parentId, limit: 30, idLt: 'older-id');

      expect(res.getOrNull(), response);
      expect(channel.state!.threads[parentId]?.map((it) => it.id), messages.map((it) => it.id));
      verify(() => client.getReplies(parentId, limit: 30, idLt: 'older-id')).called(1);
    });

    test('Channel.getReplies fetches the replies when preferOffline is true but there is no offline storage', () async {
      const parentId = 'test-parent-id';
      final response = GetRepliesResponse(
        duration: '0.01ms',
        messages: [Message(id: 'fetched-reply-id', parentId: parentId)],
      );
      when(() => client.getReplies(parentId, limit: 30)).thenAnswer((_) async => Result.success(response));

      final res = await channel.getReplies(parentId, limit: 30, preferOffline: true);

      expect(res.getOrNull(), response);
      verify(() => client.getReplies(parentId, limit: 30)).called(1);
    });

    test('Channel.getReplies keeps the parent message out of the thread', () async {
      const parentId = 'test-parent-id';

      // Some backends return the parent as the first message of the oldest
      // page. It is rendered from its own copy, so it must not also become a
      // reply — otherwise the thread shows its root twice.
      final messages = [
        Message(id: parentId),
        ...List.generate(
          3,
          (index) => Message(id: 'test-message-id-$index', parentId: parentId),
        ),
      ];

      when(() => client.getReplies(parentId, limit: 30)).thenAnswer(
        (_) async => Result.success(GetRepliesResponse(duration: '0.01ms', messages: messages)),
      );

      await channel.getReplies(parentId, limit: 30);

      final threadMessages = channel.state!.threads[parentId];
      expect(threadMessages, isNotNull);
      expect(threadMessages!.length, messages.length - 1);
      expect(threadMessages.any((it) => it.id == parentId), isFalse);
    });

    test('Channel.getReplies replaces the thread state with a page around a reply', () async {
      const parentId = 'test-parent-id';
      channel.state!.updateThreadInfo(parentId, [Message(id: 'stale-reply-id', parentId: parentId)]);

      final messages = [Message(id: 'around-reply-id', parentId: parentId)];
      when(() => client.getReplies(parentId, limit: 30, idAround: 'around-reply-id')).thenAnswer(
        (_) async => Result.success(GetRepliesResponse(duration: '0.01ms', messages: messages)),
      );

      await channel.getReplies(parentId, limit: 30, idAround: 'around-reply-id');

      expect(channel.state!.threads[parentId]?.map((it) => it.id), ['around-reply-id']);
    });

    test('Channel.getReplies leaves the thread state untouched on a failure', () async {
      const parentId = 'test-parent-id';
      channel.state!.updateThreadInfo(parentId, [Message(id: 'existing-reply-id', parentId: parentId)]);

      const error = StreamClientException(message: 'boom');
      when(
        () => client.getReplies(parentId, limit: 30, idAround: 'around-reply-id'),
      ).thenAnswer((_) async => const Result.failure(error));

      final res = await channel.getReplies(parentId, limit: 30, idAround: 'around-reply-id');

      expect(res.exceptionOrNull(), error);
      expect(channel.state!.threads[parentId]?.map((it) => it.id), ['existing-reply-id']);
    });

    test('Channel.getReactions fetches one page of the reactions on the message', () async {
      const messageId = 'test-message-id';

      final reactions = List.generate(
        3,
        (index) => Reaction(
          type: 'test-reaction-type-$index',
          messageId: messageId,
        ),
      );

      when(() => client.getReactions(messageId, limit: 20, offset: 40)).thenAnswer(
        (_) async => Result.success(GetReactionsResponse(duration: '0.01ms', reactions: reactions)),
      );

      final res = await channel.getReactions(messageId, limit: 20, offset: 40);

      expect(res.getOrNull(), GetReactionsResponse(duration: '0.01ms', reactions: reactions));

      verify(() => client.getReactions(messageId, limit: 20, offset: 40)).called(1);
    });

    test('Channel.getManyMessages fetches the messages of this channel', () async {
      final messages = List.generate(
        3,
        (index) => Message(id: 'test-message-id-$index'),
      );
      final messageIds = messages.map((it) => it.id).toList(growable: false);
      final response = GetManyMessagesResponse(duration: '0.01ms', messages: messages);

      when(
        () => client.getManyMessages(channelId, channelType, messageIds),
      ).thenAnswer((_) async => Result.success(response));

      final res = await channel.getManyMessages(messageIds);

      expect(res.getOrNull(), response);
      verify(() => client.getManyMessages(channelId, channelType, messageIds)).called(1);
    });

    test('Channel.translateMessage merges the translated message into the channel state', () async {
      const messageId = 'test-message-id';
      const translatedMessageText = 'नमस्ते';

      final message = Message(id: messageId, text: 'Hello');
      channel.state!.updateMessage(message);

      final translatedMessage = message.copyWith(
        i18n: {'language': 'en', 'hi_text': translatedMessageText},
      );
      final response = TranslateMessageResponse(duration: '0.01ms', message: translatedMessage);

      when(
        () => client.translateMessage(messageId, TranslationLanguage.hi),
      ).thenAnswer((_) async => Result.success(response));

      final res = await channel.translateMessage(messageId, TranslationLanguage.hi);

      expect(res.getOrNull(), response);
      final stateMessage = channel.state!.messages.firstWhere((it) => it.id == messageId);
      expect(stateMessage.i18n, translatedMessage.i18n);
      verify(() => client.translateMessage(messageId, TranslationLanguage.hi)).called(1);
    });

    test('Channel.translateMessage leaves the channel state untouched on a failure', () async {
      const messageId = 'test-message-id';
      channel.state!.updateMessage(Message(id: messageId, text: 'Hello'));

      const error = StreamClientException(message: 'boom');
      when(
        () => client.translateMessage(messageId, TranslationLanguage.hi),
      ).thenAnswer((_) async => const Result.failure(error));

      final res = await channel.translateMessage(messageId, TranslationLanguage.hi);

      expect(res.exceptionOrNull(), error);
      final stateMessage = channel.state!.messages.firstWhere((it) => it.id == messageId);
      expect(stateMessage.i18n, isNull);
    });

    group('`.transcribeMessage`', () {
      const pending = AttachmentTranscript(status: .pending);
      const transcribed = AttachmentTranscript(
        status: .completed,
        text: 'Hi',
      );

      final message = Message(
        id: 'test-message-id',
        attachments: [
          Attachment(id: 'untranscribed', type: AttachmentType.voiceRecording),
          Attachment(
            id: 'transcribed',
            type: AttachmentType.voiceRecording,
            voiceTranscript: transcribed,
          ),
          Attachment(id: 'image', type: AttachmentType.image),
        ],
      );

      Message? storedMessage(String id) {
        final threadMessages = channel.state!.threads.values.expand((it) => it);
        return channel.state!.messages.followedBy(threadMessages).where((it) => it.id == id).firstOrNull;
      }

      List<AttachmentTranscript?> transcriptsInState(String id) {
        return [...?storedMessage(id)?.attachments.map((it) => it.voiceTranscript)];
      }

      // The message as the request returns it, with its recording without a
      // transcript now being transcribed.
      final requested = message.copyWith(
        attachments: [
          message.attachments[0].copyWith(voiceTranscript: pending),
          message.attachments[1],
          message.attachments[2],
        ],
      );

      test('marks the recordings without a transcript as pending', () async {
        channel.state!.updateMessage(message);
        final request = Completer<Result<TranscribeMessageResponse>>();
        when(() => client.transcribeMessage(message.id)).thenAnswer(
          (_) => request.future,
        );

        final response = channel.transcribeMessage(message);

        expect(transcriptsInState(message.id), [pending, transcribed, null]);

        request.complete(_transcribeResult(requested));
        await response;

        expect(transcriptsInState(message.id), [pending, transcribed, null]);
        verify(() => client.transcribeMessage(message.id)).called(1);
      });

      test('clears the pending transcripts if the request fails', () async {
        channel.state!.updateMessage(message);
        when(() => client.transcribeMessage(message.id)).thenAnswer(
          (_) async => Result.failure(apiException()),
        );

        final result = await channel.transcribeMessage(message);

        expect(result.exceptionOrNull(), isA<StreamApiException>());

        expect(transcriptsInState(message.id), [null, transcribed, null]);
      });

      test('marks the recordings of a loaded thread reply as pending', () async {
        final reply = message.copyWith(id: 'reply-id', parentId: 'parent-id');
        channel.state!.updateMessage(reply);
        final request = Completer<Result<TranscribeMessageResponse>>();
        when(() => client.transcribeMessage(reply.id)).thenAnswer(
          (_) => request.future,
        );

        final response = channel.transcribeMessage(reply);

        expect(transcriptsInState(reply.id), [pending, transcribed, null]);

        request.complete(
          _transcribeResult(
            requested.copyWith(id: 'reply-id', parentId: 'parent-id'),
          ),
        );
        await response;
      });

      test('clears the pending transcripts of a thread reply if the request fails', () async {
        final reply = message.copyWith(id: 'reply-id', parentId: 'parent-id');
        channel.state!.updateMessage(reply);
        when(() => client.transcribeMessage(reply.id)).thenAnswer(
          (_) async => Result.failure(apiException()),
        );

        final result = await channel.transcribeMessage(reply);

        expect(result.exceptionOrNull(), isA<StreamApiException>());

        expect(transcriptsInState(reply.id), [null, transcribed, null]);
      });

      test('does not add a message that is not loaded', () async {
        when(() => client.transcribeMessage(message.id)).thenAnswer(
          (_) async => _transcribeResult(requested),
        );

        await channel.transcribeMessage(message);

        expect(storedMessage(message.id), isNull);
        verify(() => client.transcribeMessage(message.id)).called(1);
      });

      test('does not add a message that is not loaded if the request fails', () async {
        when(() => client.transcribeMessage(message.id)).thenAnswer(
          (_) async => Result.failure(apiException()),
        );

        final result = await channel.transcribeMessage(message);

        expect(result.exceptionOrNull(), isA<StreamApiException>());

        expect(storedMessage(message.id), isNull);
      });

      test('leaves the state alone when every recording has a transcript', () async {
        final done = message.copyWith(attachments: [message.attachments[1]]);
        channel.state!.updateMessage(done);
        when(() => client.transcribeMessage(done.id)).thenAnswer(
          (_) async => _transcribeResult(done),
        );

        await channel.transcribeMessage(done);

        expect(transcriptsInState(done.id), [transcribed]);
        verify(() => client.transcribeMessage(done.id)).called(1);
      });

      test('applies a transcript the request returns that this device missed', () async {
        final missed = message.copyWith(
          attachments: [message.attachments.first],
        );
        channel.state!.updateMessage(missed);
        final returned = missed.copyWith(
          attachments: [
            missed.attachments.first.copyWith(voiceTranscript: transcribed),
          ],
        );
        when(() => client.transcribeMessage(missed.id)).thenAnswer(
          (_) async => _transcribeResult(returned),
        );

        await channel.transcribeMessage(missed);

        expect(transcriptsInState(missed.id), [transcribed]);
      });

      test('keeps a transcript that arrived before the request returned it pending', () async {
        final queued = message.copyWith(
          attachments: [message.attachments.first],
        );
        channel.state!.updateMessage(queued);
        final finished = queued.copyWith(
          attachments: [
            queued.attachments.first.copyWith(voiceTranscript: transcribed),
          ],
        );
        final returned = queued.copyWith(
          attachments: [
            queued.attachments.first.copyWith(voiceTranscript: pending),
          ],
        );
        when(() => client.transcribeMessage(queued.id)).thenAnswer((_) async {
          // The transcript arrives with message.updated before the response.
          channel.state!.updateMessage(finished);
          return _transcribeResult(returned);
        });

        await channel.transcribeMessage(queued);

        expect(transcriptsInState(queued.id), [transcribed]);
      });
    });

    group('`.query`', () {
      test('should work fine', () async {
        final channelState = _generateChannelState(channelId, channelType);

        when(
          () => client.queryChannel(
            channelType,
            channelId: channelId,
            channelData: any(named: 'channelData'),
            messagesPagination: any(named: 'messagesPagination'),
            membersPagination: any(named: 'membersPagination'),
            watchersPagination: any(named: 'watchersPagination'),
            includeScheduledMessages: any(named: 'includeScheduledMessages'),
          ),
        ).thenAnswer((_) async => Result.success(ChannelStateResponse(duration: '0.01ms', channelState: channelState)));

        final res = await channel.query();

        expect(res, isNotNull);

        verify(
          () => client.queryChannel(
            channelType,
            channelId: channelId,
            channelData: any(named: 'channelData'),
            messagesPagination: any(named: 'messagesPagination'),
            membersPagination: any(named: 'membersPagination'),
            watchersPagination: any(named: 'watchersPagination'),
            includeScheduledMessages: any(named: 'includeScheduledMessages'),
          ),
        ).called(1);
      });

      test('Channel.query returns the failure of the query without throwing', () async {
        when(
          () => client.queryChannel(
            channelType,
            channelId: channelId,
            channelData: any(named: 'channelData'),
            messagesPagination: any(named: 'messagesPagination'),
            membersPagination: any(named: 'membersPagination'),
            watchersPagination: any(named: 'watchersPagination'),
            includeScheduledMessages: any(named: 'includeScheduledMessages'),
          ),
        ).thenAnswer((_) async => Result.failure(apiException(code: StreamErrorCode.inputError, statusCode: 400)));

        expect((await channel.query()).exceptionOrNull(), isA<StreamApiException>());

        verify(
          () => client.queryChannel(
            channelType,
            channelId: channelId,
            channelData: any(named: 'channelData'),
            messagesPagination: any(named: 'messagesPagination'),
            membersPagination: any(named: 'membersPagination'),
            watchersPagination: any(named: 'watchersPagination'),
            includeScheduledMessages: any(named: 'includeScheduledMessages'),
          ),
        ).called(1);
      });

      test('should truncate state when querying around message id', () async {
        final initialMessages = [
          Message(id: 'msg1', text: 'Hello 1'),
          Message(id: 'msg2', text: 'Hello 2'),
          Message(id: 'msg3', text: 'Hello 3'),
        ];

        final stateWithMessages = _generateChannelState(
          channelId,
          channelType,
        ).copyWith(messages: initialMessages);

        channel.state!.updateChannelState(stateWithMessages);
        expect(channel.state!.messages, hasLength(3));

        final newState =
            _generateChannelState(
              channelId,
              channelType,
            ).copyWith(
              messages: [
                Message(id: 'msg-before-1', text: 'Message before 1'),
                Message(id: 'msg-before-2', text: 'Message before 2'),
                Message(id: 'target-message-id', text: 'Target message'),
                Message(id: 'msg-after-1', text: 'Message after 1'),
                Message(id: 'msg-after-2', text: 'Message after 2'),
              ],
            );

        when(
          () => client.queryChannel(
            channelType,
            channelId: channelId,
            channelData: any(named: 'channelData'),
            messagesPagination: any(named: 'messagesPagination'),
            membersPagination: any(named: 'membersPagination'),
            watchersPagination: any(named: 'watchersPagination'),
            includeScheduledMessages: any(named: 'includeScheduledMessages'),
          ),
        ).thenAnswer((_) async => Result.success(ChannelStateResponse(duration: '0.01ms', channelState: newState)));

        const pagination = PaginationParams(idAround: 'target-message-id');

        final res = await channel.query(messagesPagination: pagination);

        expect(res, isNotNull);
        expect(channel.state!.messages, hasLength(5));
        expect(channel.state!.messages[2].id, 'target-message-id');

        verify(
          () => client.queryChannel(
            channelType,
            channelId: channelId,
            channelData: any(named: 'channelData'),
            messagesPagination: pagination,
            membersPagination: any(named: 'membersPagination'),
            watchersPagination: any(named: 'watchersPagination'),
            includeScheduledMessages: any(named: 'includeScheduledMessages'),
          ),
        ).called(1);
      });

      test('should truncate state when querying around created date', () async {
        final initialMessages = [
          Message(id: 'msg1', text: 'Hello 1'),
          Message(id: 'msg2', text: 'Hello 2'),
          Message(id: 'msg3', text: 'Hello 3'),
        ];

        final stateWithMessages = _generateChannelState(
          channelId,
          channelType,
        ).copyWith(messages: initialMessages);

        channel.state!.updateChannelState(stateWithMessages);
        expect(channel.state!.messages, hasLength(3));

        final targetDate = DateTime.now();
        final newState =
            _generateChannelState(
              channelId,
              channelType,
            ).copyWith(
              messages: [
                Message(id: 'msg-before-1', text: 'Message before 1'),
                Message(id: 'msg-before-2', text: 'Message before 2'),
                Message(id: 'target-message', text: 'Target message'),
                Message(id: 'msg-after-1', text: 'Message after 1'),
                Message(id: 'msg-after-2', text: 'Message after 2'),
              ],
            );

        when(
          () => client.queryChannel(
            channelType,
            channelId: channelId,
            channelData: any(named: 'channelData'),
            messagesPagination: any(named: 'messagesPagination'),
            membersPagination: any(named: 'membersPagination'),
            watchersPagination: any(named: 'watchersPagination'),
            includeScheduledMessages: any(named: 'includeScheduledMessages'),
          ),
        ).thenAnswer((_) async => Result.success(ChannelStateResponse(duration: '0.01ms', channelState: newState)));

        final pagination = PaginationParams(createdAtAround: targetDate);

        final res = await channel.query(messagesPagination: pagination);

        expect(res, isNotNull);
        expect(channel.state!.messages, hasLength(5));
        expect(channel.state!.messages[2].id, 'target-message');

        verify(
          () => client.queryChannel(
            channelType,
            channelId: channelId,
            channelData: any(named: 'channelData'),
            messagesPagination: pagination,
            membersPagination: any(named: 'membersPagination'),
            watchersPagination: any(named: 'watchersPagination'),
            includeScheduledMessages: any(named: 'includeScheduledMessages'),
          ),
        ).called(1);
      });

      test(
        'should submit for delivery when querying latest messages (no pagination)',
        () async {
          final channelState = _generateChannelState(channelId, channelType);

          when(
            () => client.queryChannel(
              channelType,
              channelId: channelId,
              channelData: any(named: 'channelData'),
              messagesPagination: any(named: 'messagesPagination'),
              membersPagination: any(named: 'membersPagination'),
              watchersPagination: any(named: 'watchersPagination'),
              includeScheduledMessages: any(named: 'includeScheduledMessages'),
            ),
          ).thenAnswer(
            (_) async => Result.success(ChannelStateResponse(duration: '0.01ms', channelState: channelState)),
          );

          // Query without pagination params (fetching latest messages)
          await channel.query();

          // Verify submitForDelivery was called
          verify(
            () => client.channelDeliveryReporter.submitForDelivery([channel]),
          ).called(1);
        },
      );

      test(
        'should NOT submit for delivery when querying with pagination (older messages)',
        () async {
          final channelState = _generateChannelState(channelId, channelType);

          when(
            () => client.queryChannel(
              channelType,
              channelId: channelId,
              channelData: any(named: 'channelData'),
              messagesPagination: any(named: 'messagesPagination'),
              membersPagination: any(named: 'membersPagination'),
              watchersPagination: any(named: 'watchersPagination'),
              includeScheduledMessages: any(named: 'includeScheduledMessages'),
            ),
          ).thenAnswer(
            (_) async => Result.success(ChannelStateResponse(duration: '0.01ms', channelState: channelState)),
          );

          // Query with pagination params (fetching older messages)
          await channel.query(
            messagesPagination: const PaginationParams(
              limit: 20,
              lessThan: 'some-message-id',
            ),
          );

          // Verify submitForDelivery was NOT called
          verifyNever(
            () => client.channelDeliveryReporter.submitForDelivery([channel]),
          );
        },
      );
    });

    test('`.queryMembers`', () async {
      final filter = MemberFilter.in_(MemberFilterField.userId, const ['test-user-id-0']);

      final members = List.generate(
        3,
        (index) => Member(userId: 'test-user-id-$index'),
      );

      when(
        () => client.queryMembers(
          channelType,
          channelId: channelId,
          filter: filter,
          members: any(named: 'members'),
          sort: any(named: 'sort'),
          pagination: any(named: 'pagination'),
        ),
      ).thenAnswer((_) async => Result.success(QueryMembersResponse(duration: '0.01ms', members: members)));

      final res = await channel.queryMembers(filter: filter);

      expect(res.getOrNull()!.members.length, members.length);

      verify(
        () => client.queryMembers(
          channelType,
          channelId: channelId,
          filter: filter,
          members: any(named: 'members'),
          sort: any(named: 'sort'),
          pagination: any(named: 'pagination'),
        ),
      ).called(1);
    });

    test('`.queryBannedUsers`', () async {
      final filter = BannedUserFilter.equal(BannedUserFilterField.channelCid, channelCid);

      final bans = List.generate(
        3,
        (index) => BannedUser(
          user: User(id: 'test-user-id-$index'),
          bannedBy: User(id: 'test-user-id-${index + 1}'),
        ),
      );

      when(
        () => client.queryBannedUsers(
          filter: any(named: 'filter', that: isSameFilterAs(filter)),
          sort: any(named: 'sort'),
          pagination: any(named: 'pagination'),
        ),
      ).thenAnswer((_) async => QueryBannedUsersResponse()..bans = bans);

      final res = await channel.queryBannedUsers();

      expect(res, isNotNull);
      expect(res.bans.length, bans.length);

      verify(
        () => client.queryBannedUsers(
          filter: any(named: 'filter', that: isSameFilterAs(filter)),
          sort: any(named: 'sort'),
          pagination: any(named: 'pagination'),
        ),
      ).called(1);
    });

    test('`.mute` mutes the channel by cid', () async {
      when(
        () => moderationClient.muteChannel(
          channelCid,
          expiration: any(named: 'expiration'),
        ),
      ).thenAnswer((_) async => const Result.success(null));

      final res = await channel.mute();

      expect(res.isSuccess, isTrue);

      verify(
        () => moderationClient.muteChannel(
          channelCid,
          expiration: any(named: 'expiration'),
        ),
      ).called(1);
    });

    test('`.mute` unmutes the channel once the expiration elapses', () async {
      const expiration = Duration(seconds: 3);

      when(
        () => moderationClient.muteChannel(
          channelCid,
          expiration: expiration,
        ),
      ).thenAnswer((_) async => const Result.success(null));

      when(() => moderationClient.unmuteChannel(channelCid)).thenAnswer((_) async => const Result.success(null));

      final res = await channel.mute(expiration: expiration);

      expect(res.isSuccess, isTrue);

      verify(
        () => moderationClient.muteChannel(
          channelCid,
          expiration: expiration,
        ),
      ).called(1);

      // wait for expiration
      await Future.delayed(expiration);
      verify(() => moderationClient.unmuteChannel(channelCid)).called(1);
    });

    test('`.unmute` unmutes the channel by cid', () async {
      when(
        () => moderationClient.unmuteChannel(channelCid),
      ).thenAnswer((_) async => const Result.success(null));

      final res = await channel.unmute();

      expect(res.isSuccess, isTrue);

      verify(
        () => moderationClient.unmuteChannel(channelCid),
      ).called(1);
    });

    test('Channel.enableSlowMode enables slow mode on this channel and returns the updated channel', () async {
      const cooldown = 10;

      final channelModel = ChannelModel(
        cid: channelCid,
        cooldown: cooldown,
      );

      when(
        () => client.enableSlowMode(
          channelId,
          channelType,
          cooldown,
        ),
      ).thenAnswer(
        (_) async => Result.success(UpdateChannelPartialResponse(duration: '0.01ms', channel: channelModel)),
      );

      final res = await channel.enableSlowMode(cooldownInterval: 10);

      expect(res.getOrNull(), UpdateChannelPartialResponse(duration: '0.01ms', channel: channelModel));

      verify(
        () => client.enableSlowMode(
          channelId,
          channelType,
          cooldown,
        ),
      ).called(1);
    });

    test('Channel.disableSlowMode disables slow mode on this channel and returns the updated channel', () async {
      final channelModel = ChannelModel(
        cid: channelCid,
      );

      when(
        () => client.disableSlowMode(
          channelId,
          channelType,
        ),
      ).thenAnswer(
        (_) async => Result.success(UpdateChannelPartialResponse(duration: '0.01ms', channel: channelModel)),
      );

      final res = await channel.disableSlowMode();

      expect(res.getOrNull(), UpdateChannelPartialResponse(duration: '0.01ms', channel: channelModel));

      verify(() => client.disableSlowMode(channelId, channelType)).called(1);
    });

    test('`.banMember` scopes the ban to the channel cid', () async {
      const userId = 'test-user-id';

      when(
        () => moderationClient.banUser(userId, channelCid: channelCid, reason: 'spam'),
      ).thenAnswer((_) async => const Result.success(null));

      final res = await channel.banMember(userId, reason: 'spam');

      expect(res.isSuccess, isTrue);

      verify(
        () => moderationClient.banUser(userId, channelCid: channelCid, reason: 'spam'),
      ).called(1);
    });

    test('`.banMember` forwards every option to the client', () async {
      const userId = 'test-user-id';
      const timeout = Duration(minutes: 30);

      when(
        () => moderationClient.banUser(
          userId,
          channelCid: channelCid,
          timeout: timeout,
          reason: 'spam',
          shadow: true,
          deleteMessages: DeleteType.hard,
        ),
      ).thenAnswer((_) async => const Result.success(null));

      final res = await channel.banMember(
        userId,
        timeout: timeout,
        reason: 'spam',
        shadow: true,
        deleteMessages: DeleteType.hard,
      );

      expect(res.isSuccess, isTrue);

      verify(
        () => moderationClient.banUser(
          userId,
          channelCid: channelCid,
          timeout: timeout,
          reason: 'spam',
          shadow: true,
          deleteMessages: DeleteType.hard,
        ),
      ).called(1);
    });

    test('`.unbanMember` scopes the unban to the channel cid', () async {
      const userId = 'test-user-id';

      when(
        () => moderationClient.unbanUser(userId, channelCid: channelCid),
      ).thenAnswer((_) async => const Result.success(null));

      final res = await channel.unbanMember(userId);

      expect(res.isSuccess, isTrue);

      verify(() => moderationClient.unbanUser(userId, channelCid: channelCid)).called(1);
    });

    test('`.shadowBan` scopes the shadow ban to the channel cid', () async {
      const userId = 'test-user-id';

      when(
        () => moderationClient.shadowBan(userId, channelCid: channelCid),
      ).thenAnswer((_) async => const Result.success(null));

      final res = await channel.shadowBan(userId);

      expect(res.isSuccess, isTrue);

      verify(() => moderationClient.shadowBan(userId, channelCid: channelCid)).called(1);
    });

    test('Channel.hide hides this channel and clears its history when asked', () async {
      const clearHistory = true;
      const response = HideChannelResponse(duration: '0.01ms');

      when(
        () => client.hideChannel(
          channelId,
          channelType,
          clearHistory: clearHistory,
        ),
      ).thenAnswer((_) async => const Result.success(response));

      final res = await channel.hide(clearHistory: clearHistory);

      expect(res.getOrNull(), response);

      verify(
        () => client.hideChannel(
          channelId,
          channelType,
          clearHistory: clearHistory,
        ),
      ).called(1);
    });

    test('Channel.show shows this channel again', () async {
      const response = ShowChannelResponse(duration: '0.01ms');
      when(() => client.showChannel(channelId, channelType)).thenAnswer((_) async => const Result.success(response));

      final res = await channel.show();

      expect(res.getOrNull(), response);

      verify(() => client.showChannel(channelId, channelType)).called(1);
    });

    test('Channel.archive archives this channel and returns the updated membership', () async {
      final response = UpdateMemberPartialResponse(
        duration: '0.01ms',
        channelMember: Member(userId: 'test-user-id'),
      );
      when(() => client.archiveChannel(channelId: channelId, channelType: channelType)).thenAnswer(
        (_) async => Result.success(response),
      );

      final res = await channel.archive();

      expect(res.getOrNull(), response);

      verify(() => client.archiveChannel(channelId: channelId, channelType: channelType)).called(1);
    });

    test('Channel.unarchive unarchives this channel and returns the updated membership', () async {
      final response = UpdateMemberPartialResponse(
        duration: '0.01ms',
        channelMember: Member(userId: 'test-user-id'),
      );
      when(() => client.unarchiveChannel(channelId: channelId, channelType: channelType)).thenAnswer(
        (_) async => Result.success(response),
      );

      final res = await channel.unarchive();

      expect(res.getOrNull(), response);

      verify(() => client.unarchiveChannel(channelId: channelId, channelType: channelType)).called(1);
    });

    test('Channel.pin pins this channel and returns the updated membership', () async {
      final response = UpdateMemberPartialResponse(
        duration: '0.01ms',
        channelMember: Member(userId: 'test-user-id'),
      );
      when(
        () => client.pinChannel(channelId: channelId, channelType: channelType),
      ).thenAnswer(
        (_) async => Result.success(response),
      );

      final res = await channel.pin();

      expect(res.getOrNull(), response);

      verify(() => client.pinChannel(channelId: channelId, channelType: channelType)).called(1);
    });

    test('Channel.unpin unpins this channel and returns the updated membership', () async {
      final response = UpdateMemberPartialResponse(
        duration: '0.01ms',
        channelMember: Member(userId: 'test-user-id'),
      );
      when(
        () => client.unpinChannel(channelId: channelId, channelType: channelType),
      ).thenAnswer(
        (_) async => Result.success(response),
      );

      final res = await channel.unpin();

      expect(res.getOrNull(), response);

      verify(() => client.unpinChannel(channelId: channelId, channelType: channelType)).called(1);
    });

    test('Channel.on delivers only the events of its own channel', () async {
      const eventType = 'test.event';
      final event = UnknownEvent(type: eventType, rawData: const {'cid': channelCid});

      Future.microtask(() {
        client
          ..addEvent(UnknownEvent(type: eventType, rawData: const {'cid': 'messaging:other'}))
          ..addEvent(event);
      });

      return expectLater(channel.on(eventType), emits(event));
    });

    test('Channel.on with a type argument delivers only events of that class', () async {
      final event = MessageNewEvent(
        cid: channelCid,
        message: Message(id: 'message-id'),
        watcherCount: 1,
      );

      Future.microtask(() {
        client
          ..addEvent(UnknownEvent(type: EventType.messageNew, rawData: const {'cid': channelCid}))
          ..addEvent(event);
      });

      return expectLater(channel.on<MessageNewEvent>(), emits(event));
    });

    group('stale error message cleanup', () {
      final channelState = _generateChannelState(channelId, channelType);

      final errorMessage = Message(type: MessageType.error);
      final bouncedErrorMessage = Message(
        type: MessageType.error,
        moderation: const Moderation(
          action: ModerationAction.bounce,
          originalText: 'original text',
        ),
      );

      // Test case: sending a message cleans up stale error messages
      test('when sending a new message', () async {
        // Channel with 2 error messages
        final channel = Channel.fromState(
          client,
          channelState.copyWith(
            messages: [errorMessage, bouncedErrorMessage],
          ),
        );

        // Set up the mock response for sending message
        final newMessage = Message(text: 'New message');

        when(
          () => client.sendMessage(any(), channelId, channelType),
        ).thenAnswer(
          (_) async => Result.success(
            SendMessageResponse(
              duration: '0.01ms',
              message: newMessage.copyWith(state: MessageState.sent),
            ),
          ),
        );

        // Send a new message
        await channel.sendMessage(newMessage);
        final messages = channel.state!.messages;

        // Verify the cleanup
        expect(messages.length, 2);
        expect(messages.any((m) => m.id == errorMessage.id), false);
        expect(messages.any((m) => m.id == bouncedErrorMessage.id), true);
        expect(messages.any((m) => m.id == newMessage.id), true);

        verify(() => client.sendMessage(any(), channelId, channelType));
      });
    });

    group('`.state.pruneOldest`', () {
      List<Message> _generateMessages(int count) => List.generate(
        count,
        (i) => Message(
          id: 'msg-$i',
          text: 'Hello $i',
          createdAt: DateTime(2024).add(Duration(seconds: i)),
        ),
      );

      test('keeps only the [maxMessages] most recent messages', () {
        final initial = _generateMessages(10);
        channel.state!.updateChannelState(
          _generateChannelState(channelId, channelType).copyWith(messages: initial),
        );
        expect(channel.state!.messages, hasLength(10));

        channel.state!.pruneOldest(4);

        final pruned = channel.state!.messages;
        expect(pruned, hasLength(4));
        expect(pruned.map((m) => m.id), ['msg-6', 'msg-7', 'msg-8', 'msg-9']);
      });

      test('emits the pruned list on `messagesStream`', () async {
        final initial = _generateMessages(6);
        channel.state!.updateChannelState(
          _generateChannelState(channelId, channelType).copyWith(messages: initial),
        );

        final next = channel.state!.messagesStream.firstWhere((messages) => messages.length == 3);

        channel.state!.pruneOldest(3);

        final emitted = await next;
        expect(emitted.map((m) => m.id), ['msg-3', 'msg-4', 'msg-5']);
      });

      test('is a no-op when message count is within the limit', () {
        final initial = _generateMessages(3);
        channel.state!.updateChannelState(
          _generateChannelState(channelId, channelType).copyWith(messages: initial),
        );

        channel.state!.pruneOldest(5);
        expect(channel.state!.messages, hasLength(3));

        channel.state!.pruneOldest(3);
        expect(channel.state!.messages, hasLength(3));
      });

      test('is a no-op when [maxMessages] is zero or negative', () {
        final initial = _generateMessages(5);
        channel.state!.updateChannelState(
          _generateChannelState(channelId, channelType).copyWith(messages: initial),
        );

        channel.state!.pruneOldest(0);
        expect(channel.state!.messages, hasLength(5));

        channel.state!.pruneOldest(-1);
        expect(channel.state!.messages, hasLength(5));
      });

      test('is a no-op when `isUpToDate` is false', () {
        final initial = _generateMessages(10);
        channel.state!.updateChannelState(
          _generateChannelState(channelId, channelType).copyWith(messages: initial),
        );

        channel.state!.isUpToDate = false;
        channel.state!.pruneOldest(3);
        expect(channel.state!.messages, hasLength(10));
      });

      test('only mutates `messages`; other channel state fields untouched', () {
        final initial = _generateMessages(10);
        final pinned = [
          Message(
            id: 'pinned-1',
            text: 'pinned message',
            createdAt: DateTime(2024),
          ),
        ];

        channel.state!.updateChannelState(
          _generateChannelState(channelId, channelType).copyWith(
            messages: initial,
            pinnedMessages: pinned,
          ),
        );

        channel.state!.pruneOldest(3);

        expect(channel.state!.messages, hasLength(3));
        expect(channel.state!.pinnedMessages, equals(pinned));
      });

      test('does not emit on `messagesStream` for no-op calls', () async {
        final initial = _generateMessages(5);
        channel.state!.updateChannelState(
          _generateChannelState(channelId, channelType).copyWith(messages: initial),
        );

        // Skip the seeded emission from updateChannelState.
        await pumpEventQueue();

        final emissions = <List<Message>>[];
        final sub = channel.state!.messagesStream.skip(1).listen(emissions.add);
        addTearDown(sub.cancel);

        channel.state!.pruneOldest(0); // non-positive guard
        channel.state!.pruneOldest(-1); // non-positive guard
        channel.state!.pruneOldest(10); // within limit guard
        channel.state!.isUpToDate = false;
        channel.state!.pruneOldest(2); // !isUpToDate guard

        await pumpEventQueue();
        expect(emissions, isEmpty);
      });
    });
  });

  group('Channel State Validation and Cooldown', () {
    late final client = MockStreamChatClient();
    late final moderationClient = MockModerationClient();
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';

    setUpAll(() {
      final retryPolicy = RetryPolicy(
        shouldRetry: (_, __, ___) => false,
        delayFactor: Duration.zero,
      );
      when(() => client.retryPolicy).thenReturn(retryPolicy);

      // fake clientState
      final clientState = FakeClientState();
      when(() => client.state).thenReturn(clientState);

      // mock channel delivery reporter
      when(
        () => client.channelDeliveryReporter.submitForDelivery(any()),
      ).thenAnswer((_) async {});
    });

    group('Non-initialized channel state validation', () {
      test(
        'should throw StateError when accessing cooldown on non-initialized channel',
        () {
          final channel = Channel(client, channelType, channelId);
          expect(() => channel.cooldown, throwsA(isA<StateError>()));
        },
      );

      test(
        'should throw StateError when accessing getRemainingCooldown on non-initialized channel',
        () {
          final channel = Channel(client, channelType, channelId);
          expect(channel.getRemainingCooldown, throwsA(isA<StateError>()));
        },
      );

      test(
        'should throw StateError when accessing cooldownStream on non-initialized channel',
        () {
          final channel = Channel(client, channelType, channelId);
          expect(() => channel.cooldownStream, throwsA(isA<StateError>()));
        },
      );
    });

    group('Initialized channel cooldown functionality', () {
      late Channel channel;

      setUp(() {
        when(() => client.moderation).thenReturn(moderationClient);
        final channelState = _generateChannelState(channelId, channelType);
        channel = Channel.fromState(client, channelState);
      });

      tearDown(() => channel.dispose());

      test(
        'should return default cooldown value of 0 for initialized channel',
        () => expect(channel.cooldown, equals(0)),
      );

      test('should return custom cooldown value when set in channel model', () {
        final channelWithCooldown = ChannelModel(
          id: channelId,
          type: channelType,
          cooldown: 30,
        );

        final stateWithCooldown = ChannelState(channel: channelWithCooldown);
        final testChannel = Channel.fromState(client, stateWithCooldown);
        addTearDown(testChannel.dispose);

        expect(testChannel.cooldown, equals(30));
      });

      test('should return 0 remaining cooldown when no cooldown is set', () {
        expect(channel.getRemainingCooldown(), equals(0));
      });

      test('should return cooldown stream with default value', () {
        expectLater(channel.cooldownStream.take(1), emits(0));
      });
    });

    group('Thread reply cooldown', () {
      const currentUserId = 'test-user-id'; // matches FakeClientState default
      const cooldownDuration = 30; // seconds

      Channel _buildChannelWithCooldown() {
        final channelModel = ChannelModel(
          id: channelId,
          type: channelType,
          cooldown: cooldownDuration,
          ownCapabilities: [ChannelCapability.slowMode],
        );
        final state = ChannelState(channel: channelModel);
        final ch = Channel.fromState(client, state);
        // isUpToDate is seeded true by default
        return ch;
      }

      test(
        'should return positive cooldown after current user sends a thread reply',
        () {
          final ch = _buildChannelWithCooldown();
          addTearDown(ch.dispose);

          // Simulate a thread reply by the current user sent just now.
          final threadReply = Message(
            id: 'thread-reply-1',
            parentId: 'parent-msg-1',
            showInChannel: false,
            createdAt: DateTime.timestamp(),
            user: User(id: currentUserId),
          );
          ch.state!.updateThreadInfo('parent-msg-1', [threadReply]);

          expect(ch.getRemainingCooldown(), greaterThan(0));
        },
      );

      test(
        'should return 0 cooldown when thread reply was sent outside the cooldown window',
        () {
          final ch = _buildChannelWithCooldown();
          addTearDown(ch.dispose);

          // Reply sent cooldownDuration+5 seconds ago — outside the window.
          final oldReply = Message(
            id: 'thread-reply-old',
            parentId: 'parent-msg-1',
            showInChannel: false,
            createdAt: DateTime.timestamp().subtract(
              const Duration(seconds: cooldownDuration + 5),
            ),
            user: User(id: currentUserId),
          );
          ch.state!.updateThreadInfo('parent-msg-1', [oldReply]);

          expect(ch.getRemainingCooldown(), equals(0));
        },
      );

      test(
        'should not trigger cooldown for a thread reply from another user',
        () {
          final ch = _buildChannelWithCooldown();
          addTearDown(ch.dispose);

          final otherUserReply = Message(
            id: 'thread-reply-other',
            parentId: 'parent-msg-1',
            showInChannel: false,
            createdAt: DateTime.timestamp(),
            user: User(id: 'other-user-id'),
          );
          ch.state!.updateThreadInfo('parent-msg-1', [otherUserReply]);

          expect(ch.getRemainingCooldown(), equals(0));
        },
      );

      test(
        'should clear cooldown when the most-recent own message is hard-deleted',
        () {
          final ch = _buildChannelWithCooldown();
          addTearDown(ch.dispose);

          final ownMessage = Message(
            id: 'msg-1',
            createdAt: DateTime.timestamp(),
            user: User(id: currentUserId),
          );
          ch.state!.updateMessage(ownMessage);
          expect(ch.getRemainingCooldown(), greaterThan(0));

          ch.state!.deleteMessage(ownMessage, hardDelete: true);
          expect(ch.getRemainingCooldown(), equals(0));
        },
      );

      test(
        'currentUserLastMessageAtStream emits a new timestamp when own message is added',
        () async {
          final ch = _buildChannelWithCooldown();
          addTearDown(ch.dispose);

          final emissions = <DateTime?>[];
          final sub = ch.currentUserLastMessageAtStream.listen(emissions.add);
          addTearDown(sub.cancel);

          // Let the seed emission settle.
          await Future<void>.delayed(Duration.zero);
          final seededLast = emissions.last;

          ch.state!.updateMessage(
            Message(
              id: 'msg-1',
              createdAt: DateTime.timestamp(),
              user: User(id: currentUserId),
            ),
          );
          await Future<void>.delayed(Duration.zero);

          expect(emissions.last, isNotNull);
          expect(emissions.last, isNot(equals(seededLast)));
        },
      );

      test(
        'getRemainingCooldown uses the explicit [lastMessageAt] override',
        () {
          final ch = _buildChannelWithCooldown();
          addTearDown(ch.dispose);

          // No messages in state, so the default path returns 0.
          expect(ch.getRemainingCooldown(), equals(0));

          // Override pointing inside the cooldown window → positive remaining.
          final recent = DateTime.timestamp().subtract(const Duration(seconds: 5));
          expect(ch.getRemainingCooldown(lastMessageAt: recent), greaterThan(0));

          // Override pointing outside the window → 0.
          final old = DateTime.timestamp().subtract(
            const Duration(seconds: cooldownDuration + 5),
          );
          expect(ch.getRemainingCooldown(lastMessageAt: old), equals(0));
        },
      );

      test(
        'currentUserLastMessageAt picks the latest across channel messages and threads',
        () {
          final ch = _buildChannelWithCooldown();
          addTearDown(ch.dispose);

          final older = DateTime.timestamp().subtract(const Duration(seconds: 20));
          final newer = DateTime.timestamp().subtract(const Duration(seconds: 5));

          // Older message in the main channel.
          ch.state!.updateMessage(
            Message(
              id: 'msg-1',
              createdAt: older,
              user: User(id: currentUserId),
            ),
          );
          // Newer reply in a thread.
          ch.state!.updateThreadInfo('parent-msg-1', [
            Message(
              id: 'thread-reply-1',
              parentId: 'parent-msg-1',
              showInChannel: false,
              createdAt: newer,
              user: User(id: currentUserId),
            ),
          ]);

          // Should pick the newer thread reply, not the older channel message.
          final result = ch.currentUserLastMessageAt;
          expect(result, isNotNull);
          expect(result!.isAtSameMomentAs(newer), isTrue);
        },
      );
    });

    group('Disposed channel state validation', () {
      late Channel channel;

      setUp(() {
        final channelState = _generateChannelState(channelId, channelType);
        channel = Channel.fromState(client, channelState);
      });

      test(
        'should throw StateError when accessing cooldown after disposal',
        () {
          // First verify it works when initialized
          expect(channel.cooldown, equals(0));

          // Dispose the channel
          channel.dispose();

          // Now accessing cooldown should throw
          expect(() => channel.cooldown, throwsA(isA<StateError>()));
        },
      );

      test(
        'should throw StateError when accessing getRemainingCooldown after disposal',
        () {
          // First verify it works when initialized
          expect(channel.getRemainingCooldown(), equals(0));

          // Dispose the channel
          channel.dispose();

          // Now accessing getRemainingCooldown should throw
          expect(channel.getRemainingCooldown, throwsA(isA<StateError>()));
        },
      );

      test(
        'should throw StateError when accessing cooldownStream after disposal',
        () {
          // First verify it works when initialized
          expectLater(channel.cooldownStream.take(1), emits(0));

          // Dispose the channel
          channel.dispose();

          // Now accessing cooldownStream should throw
          expect(() => channel.cooldownStream, throwsA(isA<StateError>()));
        },
      );

      test(
        'should handle race condition scenario - initialization then quick disposal',
        () {
          // This test simulates the race condition that was causing the production crash
          final channelState = _generateChannelState(channelId, channelType);
          final raceChannel = Channel.fromState(client, channelState);

          // Verify it works initially
          expect(raceChannel.cooldown, equals(0));

          // Simulate quick disposal (like what happens with rapid navigation)
          raceChannel.dispose();

          // This should throw StateError instead of crashing with null check operator
          expect(() => raceChannel.cooldown, throwsA(isA<StateError>()));

          expect(raceChannel.getRemainingCooldown, throwsA(isA<StateError>()));
        },
      );
    });

    group('Channel message count events', () {
      const channelId = 'test-channel-id';
      const channelType = 'test-channel-type';
      late Channel channel;

      setUp(() {
        final channelState = _generateChannelState(channelId, channelType);
        channel = Channel.fromState(client, channelState);
      });

      tearDown(() {
        channel.dispose();
      });

      test(
        'should update channel messageCount from any event carrying channelMessageCount',
        () async {
          // Verify initial state - no messageCount
          expect(channel.messageCount, isNull);

          // Any event carrying the channel's counts updates them
          final messageCountEvent = MessageDeliveredEvent(cid: channel.cid, channelMessageCount: 42);

          // Dispatch event
          client.addEvent(messageCountEvent);

          // Wait for the event to be processed
          await Future.delayed(Duration.zero);

          // Verify channel messageCount was updated
          expect(channel.messageCount, equals(42));
        },
      );

      test(
        'should update channel messageCount from message.new and message.deleted events',
        () async {
          // Test with message.new event - count increases
          final messageNewEvent = MessageNewEvent(
            cid: channel.cid,
            message: Message(
              id: 'new-message-1',
              text: 'Hello world!',
              user: User(id: 'user-1'),
            ),
            watcherCount: 1,
            channelMessageCount: 1,
          );

          client.addEvent(messageNewEvent);
          await Future.delayed(Duration.zero);
          expect(channel.messageCount, equals(1));

          // Test with another message.new event - count increases
          final messageNewEvent2 = MessageNewEvent(
            cid: channel.cid,
            message: Message(
              id: 'new-message-2',
              text: 'Second message',
              user: User(id: 'user-2'),
            ),
            watcherCount: 1,
            channelMessageCount: 2,
          );

          client.addEvent(messageNewEvent2);
          await Future.delayed(Duration.zero);
          expect(channel.messageCount, equals(2));

          // Test with message.deleted event - count decreases
          final messageDeletedEvent = MessageDeletedEvent(
            cid: channel.cid,
            message: Message(
              id: 'new-message-1',
              text: 'Hello world!',
              user: User(id: 'user-1'),
            ),
            hardDelete: false,
            channelMessageCount: 1,
          );

          client.addEvent(messageDeletedEvent);
          await Future.delayed(Duration.zero);
          expect(channel.messageCount, equals(1));
        },
      );

      test(
        'should preserve other channel properties when updating messageCount',
        () async {
          // Set initial channel state with some properties
          final initialChannel = channel.state?.channelState.channel?.copyWith(
            custom: {'name': 'Test Channel'},
            memberCount: 5,
            frozen: true,
          );

          if (initialChannel != null) {
            channel.state?.updateChannelState(
              channel.state!.channelState.copyWith(channel: initialChannel),
            );
          }

          // Verify initial state
          expect(channel.name, 'Test Channel');
          expect(channel.memberCount, equals(5));
          expect(channel.frozen, equals(true));
          expect(channel.messageCount, isNull);

          // Update messageCount via event
          final messageCountEvent = MessageDeliveredEvent(cid: channel.cid, channelMessageCount: 100);

          client.addEvent(messageCountEvent);
          await Future.delayed(Duration.zero);

          // Verify messageCount was updated while preserving other properties
          expect(channel.messageCount, equals(100));
          expect(channel.name, 'Test Channel');
          expect(channel.memberCount, equals(5));
          expect(channel.frozen, equals(true));
        },
      );

      test(
        'should provide messageCountStream for reactive updates',
        () async {
          final emitted = <int?>[];
          final subscription = channel.messageCountStream.listen(emitted.add);
          addTearDown(subscription.cancel);
          await Future.delayed(Duration.zero);

          // Update messageCount multiple times, repeating one of the counts.
          final counts = [1, 5, 5, 10];
          for (final (index, count) in counts.indexed) {
            final event = MessageNewEvent(
              cid: channel.cid,
              message: Message(
                id: 'msg-$index',
                text: 'Message $count',
                user: User(id: 'user-1'),
              ),
              watcherCount: 1,
              channelMessageCount: count,
            );

            client.addEvent(event);
            await Future.delayed(Duration.zero);
          }

          // The repeated count should not be emitted twice.
          expect(emitted, equals([null, 1, 5, 10]));
        },
      );
    });

    test('a channel update without an active member count keeps the last one', () async {
      const channelId = 'test-channel-id';
      const channelType = 'test-channel-type';
      final channelState = _generateChannelState(channelId, channelType);
      final channel = Channel.fromState(
        client,
        channelState.copyWith(
          channel: channelState.channel!.copyWith(activeMemberCount: 3),
        ),
      );
      addTearDown(channel.dispose);

      final emitted = <int?>[];
      final subscription = channel.activeMemberCountStream.listen(emitted.add);
      addTearDown(subscription.cancel);
      await Future.delayed(Duration.zero);

      client.addEvent(
        ChannelUpdatedEvent(
          cid: channel.cid,
          channel: ChannelModel(id: channelId, type: channelType),
        ),
      );
      await Future.delayed(Duration.zero);

      expect(emitted, [3]);
    });

    test('activeMemberCountStream emits the new count when the channel state updates', () async {
      final channelState = _generateChannelState('test-channel-id', 'test-channel-type');
      final channel = Channel.fromState(
        client,
        channelState.copyWith(
          channel: channelState.channel!.copyWith(activeMemberCount: 3),
        ),
      );
      addTearDown(channel.dispose);

      final emitted = <int?>[];
      final subscription = channel.activeMemberCountStream.listen(emitted.add);
      addTearDown(subscription.cancel);
      await Future.delayed(Duration.zero);

      final state = channel.state!;
      state.updateChannelState(
        state.channelState.copyWith(
          channel: state.channelState.channel!.copyWith(activeMemberCount: 5),
        ),
      );
      await Future.delayed(Duration.zero);

      expect(emitted, [3, 5]);
    });

    test('activeMemberCount reads the count the channel was loaded with', () {
      final channelState = _generateChannelState('test-channel-id', 'test-channel-type');
      final channel = Channel.fromState(
        client,
        channelState.copyWith(
          channel: channelState.channel!.copyWith(activeMemberCount: 3),
        ),
      );
      addTearDown(channel.dispose);

      expect(channel.activeMemberCount, 3);
    });

    group('Channel member count events', () {
      const channelId = 'test-channel-id';
      const channelType = 'test-channel-type';
      late Channel channel;

      setUp(() {
        final channelState = _generateChannelState(channelId, channelType);
        channel = Channel.fromState(client, channelState);
      });

      tearDown(() {
        channel.dispose();
      });

      test(
        'should update channel memberCount from any event carrying channelMemberCount',
        () async {
          // Verify initial state - default memberCount
          expect(channel.memberCount, equals(0));

          // Any event carrying the channel's counts updates them
          final memberCountEvent = MessageDeliveredEvent(cid: channel.cid, channelMemberCount: 42);

          // Dispatch event
          client.addEvent(memberCountEvent);

          // Wait for the event to be processed
          await Future.delayed(Duration.zero);

          // Verify channel memberCount was updated
          expect(channel.memberCount, equals(42));
        },
      );

      test(
        'should update channel memberCount from member.added and member.removed events',
        () async {
          // Test with member.added event - count increases
          final memberAddedEvent = MemberAddedEvent(
            cid: channel.cid,
            channel: ChannelModel(cid: channel.cid),
            member: Member(
              userId: 'user-1',
              user: User(id: 'user-1'),
            ),
            channelMemberCount: 1,
          );

          client.addEvent(memberAddedEvent);
          await Future.delayed(Duration.zero);
          expect(channel.memberCount, equals(1));
          expect(channel.state?.channelState.members?.map((it) => it.userId), equals(['user-1']));

          // Test with another member.added event - count increases
          final memberAddedEvent2 = MemberAddedEvent(
            cid: channel.cid,
            channel: ChannelModel(cid: channel.cid),
            member: Member(
              userId: 'user-2',
              user: User(id: 'user-2'),
            ),
            channelMemberCount: 2,
          );

          client.addEvent(memberAddedEvent2);
          await Future.delayed(Duration.zero);
          expect(channel.memberCount, equals(2));
          expect(
            channel.state?.channelState.members?.map((it) => it.userId),
            equals(['user-1', 'user-2']),
          );

          // Test with member.removed event - count decreases
          final memberRemovedEvent = MemberRemovedEvent(
            cid: channel.cid,
            channel: ChannelModel(cid: channel.cid),
            member: Member(
              userId: 'user-1',
              user: User(id: 'user-1'),
            ),
            user: User(id: 'user-1'),
            channelMemberCount: 1,
          );

          client.addEvent(memberRemovedEvent);
          await Future.delayed(Duration.zero);
          expect(channel.memberCount, equals(1));
          expect(channel.state?.channelState.members?.map((it) => it.userId), equals(['user-2']));
        },
      );

      test(
        'should preserve other channel properties when updating memberCount',
        () async {
          // Set initial channel state with some properties
          final initialChannel = channel.state?.channelState.channel?.copyWith(
            custom: {'name': 'Test Channel'},
            messageCount: 7,
            frozen: true,
          );

          if (initialChannel != null) {
            channel.state?.updateChannelState(
              channel.state!.channelState.copyWith(channel: initialChannel),
            );
          }

          // Verify initial state
          expect(channel.name, 'Test Channel');
          expect(channel.messageCount, equals(7));
          expect(channel.frozen, equals(true));
          expect(channel.memberCount, equals(0));

          // Update memberCount via event
          final memberCountEvent = MessageDeliveredEvent(cid: channel.cid, channelMemberCount: 100);

          client.addEvent(memberCountEvent);
          await Future.delayed(Duration.zero);

          // Verify memberCount was updated while preserving other properties
          expect(channel.memberCount, equals(100));
          expect(channel.name, 'Test Channel');
          expect(channel.messageCount, equals(7));
          expect(channel.frozen, equals(true));
        },
      );

      test(
        'should not update memberCount when the event omits channelMemberCount',
        () async {
          // Seed a known member count.
          client.addEvent(
            MemberAddedEvent(
              cid: channel.cid,
              channel: ChannelModel(cid: channel.cid),
              member: Member(
                userId: 'user-1',
                user: User(id: 'user-1'),
              ),
              channelMemberCount: 5,
            ),
          );

          await Future.delayed(Duration.zero);
          expect(channel.memberCount, equals(5));

          // An event without the field should leave the count untouched.
          client.addEvent(
            MemberAddedEvent(
              cid: channel.cid,
              channel: ChannelModel(cid: channel.cid),
              member: Member(
                userId: 'user-2',
                user: User(id: 'user-2'),
              ),
            ),
          );

          await Future.delayed(Duration.zero);
          expect(channel.memberCount, equals(5));
        },
      );

      test(
        'should provide memberCountStream for reactive updates',
        () async {
          final emitted = <int?>[];
          final subscription = channel.memberCountStream.listen(emitted.add);
          addTearDown(subscription.cancel);
          await Future.delayed(Duration.zero);

          // Update memberCount multiple times, repeating one of the counts.
          final counts = [1, 5, 5, 10];
          for (final (index, count) in counts.indexed) {
            final event = MemberAddedEvent(
              cid: channel.cid,
              channel: ChannelModel(cid: channel.cid),
              member: Member(
                userId: 'user-$index',
                user: User(id: 'user-$index'),
              ),
              channelMemberCount: count,
            );

            client.addEvent(event);
            await Future.delayed(Duration.zero);
          }

          // The repeated count should not be emitted twice.
          expect(emitted, equals([0, 1, 5, 10]));
        },
      );
    });
  });

  group('Channel filterTags', () {
    late final client = MockStreamChatClient();
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';

    setUpAll(() {
      final retryPolicy = RetryPolicy(
        shouldRetry: (_, __, ___) => false,
        delayFactor: Duration.zero,
      );
      when(() => client.retryPolicy).thenReturn(retryPolicy);

      // fake clientState
      final clientState = FakeClientState();
      when(() => client.state).thenReturn(clientState);
    });

    test('should return filterTags from channel state', () {
      final channelModel = ChannelModel(
        id: channelId,
        type: channelType,
        filterTags: ['tag1', 'tag2'],
      );

      final channelState = ChannelState(channel: channelModel);
      final testChannel = Channel.fromState(client, channelState);
      addTearDown(testChannel.dispose);

      expect(testChannel.filterTags, equals(['tag1', 'tag2']));
    });

    test('should update filterTags when channel state is updated', () {
      final channelModel = ChannelModel(
        id: channelId,
        type: channelType,
        filterTags: ['tag1', 'tag2'],
      );

      final channelState = ChannelState(channel: channelModel);
      final testChannel = Channel.fromState(client, channelState);
      addTearDown(testChannel.dispose);

      expect(testChannel.filterTags, equals(['tag1', 'tag2']));

      final updatedChannel = channelModel.copyWith(
        filterTags: ['tag3', 'tag4', 'tag5'],
      );

      testChannel.state?.updateChannelState(
        testChannel.state!.channelState.copyWith(channel: updatedChannel),
      );

      expect(testChannel.filterTags, equals(['tag3', 'tag4', 'tag5']));
    });
  });

  group('Typing Indicator', () {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    late final client = MockStreamChatClient();

    setUpAll(() {
      // Fallback values
      registerFallbackValue(FakeMessage());
      registerFallbackValue(FakeAttachmentFile());

      final retryPolicy = RetryPolicy(
        shouldRetry: (_, __, ___) => false,
        delayFactor: Duration.zero,
      );
      when(() => client.retryPolicy).thenReturn(retryPolicy);

      // fake clientState
      final clientState = FakeClientState();
      when(() => client.state).thenReturn(clientState);
    });

    test(
      ".keystore should return if we don't have the capability",
      () async {
        final channelState = _generateChannelState(
          channelId,
          channelType,
          ownCapabilities: [], // no typingEvents capability
        );

        final channel = Channel.fromState(client, channelState);
        addTearDown(channel.dispose);

        await expectLater(channel.keyStroke(), completion(isA<Success<void>>()));

        verifyNever(
          () => client.sendEvent(channelId, channelType, type: EventType.typingStart),
        );
      },
    );

    test(
      '.keystore should return when user privacy settings is disabled',
      () async {
        final currentUser = client.state.currentUser;
        final updatedUser = currentUser?.copyWith(
          privacySettings: const PrivacySettings(
            typingIndicators: TypingIndicators(enabled: false),
          ),
        );

        client.state.updateUser(updatedUser);
        addTearDown(() => client.state.updateUser(currentUser));

        final channelState = _generateChannelState(
          channelId,
          channelType,
          ownCapabilities: [ChannelCapability.typingEvents],
        );

        final channel = Channel.fromState(client, channelState);
        addTearDown(channel.dispose);

        await expectLater(channel.keyStroke(), completion(isA<Success<void>>()));

        verifyNever(
          () => client.sendEvent(channelId, channelType, type: EventType.typingStart),
        );
      },
    );

    test(
      ".keystore should send 'typingStart' event if there is not already a typingEvent or the difference between the two is > 3 seconds",
      () async {
        final channelState = _generateChannelState(
          channelId,
          channelType,
          ownCapabilities: [ChannelCapability.typingEvents],
        );

        final channel = Channel.fromState(client, channelState);
        addTearDown(channel.dispose);

        when(
          () => client.sendEvent(channelId, channelType, type: EventType.typingStart),
        ).thenAnswer(
          (_) async => Result.success(
            EventResponse(
              duration: '0.01ms',
              event: UnknownEvent(type: 'test.event'),
            ),
          ),
        );

        when(
          () => client.sendEvent(channelId, channelType, type: EventType.typingStop),
        ).thenAnswer(
          (_) async => Result.success(
            EventResponse(
              duration: '0.01ms',
              event: UnknownEvent(type: 'test.event'),
            ),
          ),
        );

        await expectLater(channel.keyStroke(), completion(isA<Success<void>>()));

        verify(
          () => client.sendEvent(channelId, channelType, type: EventType.typingStart),
        ).called(1);

        verify(
          () => client.sendEvent(channelId, channelType, type: EventType.typingStop),
        ).called(1);
      },
    );

    test('.sendMessage stops typing when the user is typing', () async {
      // The group shares one client mock.
      addTearDown(() => clearInteractions(client));

      final channelState = _generateChannelState(
        channelId,
        channelType,
        ownCapabilities: [ChannelCapability.typingEvents, ChannelCapability.sendMessage],
      );

      final channel = Channel.fromState(client, channelState);
      addTearDown(channel.dispose);

      final message = Message(id: 'test-message-id', text: 'Hello world!');

      when(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStart),
      ).thenAnswer(
        (_) async => Result.success(
          EventResponse(
            duration: '0ms',
            event: UnknownEvent(type: 'test.event'),
          ),
        ),
      );
      when(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStop),
      ).thenAnswer(
        (_) async => Result.success(
          EventResponse(
            duration: '0ms',
            event: UnknownEvent(type: 'test.event'),
          ),
        ),
      );
      when(
        () => client.sendMessage(any(that: isSameMessageAs(message)), channelId, channelType),
      ).thenAnswer((_) async => Result.success(SendMessageResponse(duration: '0ms', message: message)));

      channel.keyStroke().ignore();
      await channel.sendMessage(message);

      verify(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStop),
      ).called(1);
    });

    test('.updateMessage stops typing when the user is typing', () async {
      // The group shares one client mock.
      addTearDown(() => clearInteractions(client));

      final channelState = _generateChannelState(
        channelId,
        channelType,
        ownCapabilities: [ChannelCapability.typingEvents, ChannelCapability.updateOwnMessage],
      );

      final channel = Channel.fromState(client, channelState);
      addTearDown(channel.dispose);

      final message = Message(id: 'test-message-id', text: 'Edited');

      when(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStart),
      ).thenAnswer(
        (_) async => Result.success(
          EventResponse(
            duration: '0ms',
            event: UnknownEvent(type: 'test.event'),
          ),
        ),
      );
      when(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStop),
      ).thenAnswer(
        (_) async => Result.success(
          EventResponse(
            duration: '0ms',
            event: UnknownEvent(type: 'test.event'),
          ),
        ),
      );
      when(
        () => client.updateMessage(any(that: isSameMessageAs(message))),
      ).thenAnswer((_) async => Result.success(UpdateMessageResponse(duration: '0ms', message: message)));

      channel.keyStroke().ignore();
      await channel.updateMessage(message);

      verify(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStop),
      ).called(1);
    });

    test('.scheduleMessage stops typing when the user is typing', () async {
      // The group shares one client mock.
      addTearDown(() => clearInteractions(client));

      final channelState = _generateChannelState(
        channelId,
        channelType,
        ownCapabilities: [ChannelCapability.typingEvents, ChannelCapability.sendMessage],
      );

      final channel = Channel.fromState(client, channelState);
      addTearDown(channel.dispose);

      final message = Message(id: 'test-message-id', text: 'Good morning');
      final scheduledAt = DateTime.utc(2026, 11, 2, 9);

      when(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStart),
      ).thenAnswer(
        (_) async => Result.success(
          EventResponse(
            duration: '0ms',
            event: UnknownEvent(type: 'test.event'),
          ),
        ),
      );
      when(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStop),
      ).thenAnswer(
        (_) async => Result.success(
          EventResponse(
            duration: '0ms',
            event: UnknownEvent(type: 'test.event'),
          ),
        ),
      );
      when(
        () => client.scheduleMessage(
          any(that: isSameMessageAs(message)),
          channelId,
          channelType,
          scheduledAt: scheduledAt,
        ),
      ).thenAnswer((_) async => Result.success(ScheduleMessageResponse(duration: '0ms', message: message)));

      channel.keyStroke().ignore();
      await channel.scheduleMessage(message, scheduledAt: scheduledAt);

      verify(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStop),
      ).called(1);
    });

    test('.sendMessage does not send a typing stop when the user is not typing', () async {
      // The group shares one client mock.
      addTearDown(() => clearInteractions(client));

      final channelState = _generateChannelState(
        channelId,
        channelType,
        ownCapabilities: [ChannelCapability.typingEvents, ChannelCapability.sendMessage],
      );

      final channel = Channel.fromState(client, channelState);
      addTearDown(channel.dispose);

      final message = Message(id: 'test-message-id', text: 'Hello world!');

      when(
        () => client.sendMessage(any(that: isSameMessageAs(message)), channelId, channelType),
      ).thenAnswer((_) async => Result.success(SendMessageResponse(duration: '0ms', message: message)));

      await channel.sendMessage(message);

      verifyNever(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStop),
      );
    });

    test(
      ".startTyping should return if we don't have the capability",
      () async {
        final channelState = _generateChannelState(
          channelId,
          channelType,
          ownCapabilities: [], // no typingEvents capability
        );

        final channel = Channel.fromState(client, channelState);
        addTearDown(channel.dispose);

        await expectLater(channel.startTyping(), completion(isA<Success<void>>()));

        verifyNever(
          () => client.sendEvent(channelId, channelType, type: EventType.typingStart),
        );
      },
    );

    test(
      '.startTyping should return when user privacy settings is disabled',
      () async {
        final currentUser = client.state.currentUser;
        final updatedUser = currentUser?.copyWith(
          privacySettings: const PrivacySettings(
            typingIndicators: TypingIndicators(enabled: false),
          ),
        );

        client.state.updateUser(updatedUser);
        addTearDown(() => client.state.updateUser(currentUser));

        final channelState = _generateChannelState(
          channelId,
          channelType,
          ownCapabilities: [ChannelCapability.typingEvents],
        );

        final channel = Channel.fromState(client, channelState);
        addTearDown(channel.dispose);

        await expectLater(channel.startTyping(), completion(isA<Success<void>>()));

        verifyNever(
          () => client.sendEvent(channelId, channelType, type: EventType.typingStart),
        );
      },
    );

    test(".startTyping should send 'typingStart' successfully", () async {
      final channelState = _generateChannelState(
        channelId,
        channelType,
        ownCapabilities: [ChannelCapability.typingEvents],
      );

      final channel = Channel.fromState(client, channelState);
      addTearDown(channel.dispose);

      when(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStart),
      ).thenAnswer(
        (_) async => Result.success(
          EventResponse(
            duration: '0.01ms',
            event: UnknownEvent(type: 'test.event'),
          ),
        ),
      );

      await expectLater(channel.startTyping(), completion(isA<Success<void>>()));

      verify(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStart),
      ).called(1);
    });

    test(".stopTyping should return if we don't have the capability", () async {
      final channelState = _generateChannelState(
        channelId,
        channelType,
        ownCapabilities: [], // no typingEvents capability
      );

      final channel = Channel.fromState(client, channelState);
      addTearDown(channel.dispose);

      await expectLater(channel.stopTyping(), completion(isA<Success<void>>()));

      verifyNever(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStop),
      );
    });

    test(
      '.stopTyping should return when user privacy settings is disabled',
      () async {
        final currentUser = client.state.currentUser;
        final updatedUser = currentUser?.copyWith(
          privacySettings: const PrivacySettings(
            typingIndicators: TypingIndicators(enabled: false),
          ),
        );

        client.state.updateUser(updatedUser);
        addTearDown(() => client.state.updateUser(currentUser));

        final channelState = _generateChannelState(
          channelId,
          channelType,
          ownCapabilities: [ChannelCapability.typingEvents],
        );

        final channel = Channel.fromState(client, channelState);
        addTearDown(channel.dispose);

        await expectLater(channel.stopTyping(), completion(isA<Success<void>>()));

        verifyNever(
          () => client.sendEvent(channelId, channelType, type: EventType.typingStop),
        );
      },
    );

    test(".stopTyping should send 'typingStop' successfully", () async {
      final channelState = _generateChannelState(
        channelId,
        channelType,
        ownCapabilities: [ChannelCapability.typingEvents],
      );

      final channel = Channel.fromState(client, channelState);
      addTearDown(channel.dispose);

      when(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStop),
      ).thenAnswer(
        (_) async => Result.success(
          EventResponse(
            duration: '0.01ms',
            event: UnknownEvent(type: 'test.event'),
          ),
        ),
      );

      await expectLater(channel.stopTyping(), completion(isA<Success<void>>()));

      verify(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStop),
      ).called(1);
    });

    test('Channel.startTyping returns the failure without throwing', () async {
      const error = StreamClientException(message: 'boom');
      final channel = Channel.fromState(
        client,
        _generateChannelState(channelId, channelType, ownCapabilities: [ChannelCapability.typingEvents]),
      );
      addTearDown(channel.dispose);
      when(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStart),
      ).thenAnswer((_) async => const Result.failure(error));

      final res = await channel.startTyping();

      expect(res.exceptionOrNull(), error);
    });

    test('Channel.stopTyping returns the failure without throwing', () async {
      const error = StreamClientException(message: 'boom');
      final channel = Channel.fromState(
        client,
        _generateChannelState(channelId, channelType, ownCapabilities: [ChannelCapability.typingEvents]),
      );
      addTearDown(channel.dispose);
      when(
        () => client.sendEvent(channelId, channelType, type: EventType.typingStop),
      ).thenAnswer((_) async => const Result.failure(error));

      final res = await channel.stopTyping();

      expect(res.exceptionOrNull(), error);
    });

    test('Channel.dispose sends the typing stop event while the user is typing', () async {
      clearInteractions(client);
      final channelState = _generateChannelState(
        channelId,
        channelType,
        ownCapabilities: [ChannelCapability.typingEvents],
      );
      final channel = Channel.fromState(client, channelState);
      when(
        () => client.sendEvent(channelId, channelType, type: any(named: 'type')),
      ).thenAnswer(
        (_) async => Result.success(
          EventResponse(
            duration: '0.01ms',
            event: UnknownEvent(type: 'test.event'),
          ),
        ),
      );

      unawaited(channel.keyStroke());
      channel.dispose();

      verify(() => client.sendEvent(channelId, channelType, type: EventType.typingStop)).called(1);
    });
  });

  group('Read Receipts', () {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    late final client = MockStreamChatClient();

    setUpAll(() {
      final retryPolicy = RetryPolicy(
        shouldRetry: (_, __, ___) => false,
        delayFactor: Duration.zero,
      );
      when(() => client.retryPolicy).thenReturn(retryPolicy);

      // fake clientState
      final clientState = FakeClientState();
      when(() => client.state).thenReturn(clientState);
    });

    Channel channelWith(List<ChannelCapability> ownCapabilities) {
      final channel = Channel.fromState(
        client,
        _generateChannelState(channelId, channelType, ownCapabilities: ownCapabilities),
      );
      addTearDown(channel.dispose);
      return channel;
    }

    test('Channel.markRead returns a failure when the current user cannot send read events', () async {
      final channel = channelWith([]);

      final res = await channel.markRead(messageId: 'message-id-123');

      expect(res.exceptionOrNull(), isA<StreamClientException>());
      verifyNever(() => client.markChannelRead(channelId, channelType, messageId: 'message-id-123'));
    });

    test('Channel.markRead marks this channel read up to the given message', () async {
      const response = MarkReadResponse(duration: '0.01ms');
      final channel = channelWith([ChannelCapability.readEvents]);
      when(
        () => client.markChannelRead(channelId, channelType, messageId: 'message-id-123'),
      ).thenAnswer((_) async => const Result.success(response));

      final res = await channel.markRead(messageId: 'message-id-123');

      expect(res.getOrNull(), response);
      verify(() => client.markChannelRead(channelId, channelType, messageId: 'message-id-123')).called(1);
    });

    test('Channel.markUnread returns a failure when the current user cannot send read events', () async {
      final channel = channelWith([]);

      final res = await channel.markUnread('message-id-123');

      expect(res.exceptionOrNull(), isA<StreamClientException>());
      verifyNever(() => client.markChannelUnread(channelId, channelType, 'message-id-123'));
    });

    test('Channel.markUnread marks this channel unread from the given message', () async {
      final channel = channelWith([ChannelCapability.readEvents]);
      when(
        () => client.markChannelUnread(channelId, channelType, 'message-id-123'),
      ).thenAnswer((_) async => const Result.success(null));

      final res = await channel.markUnread('message-id-123');

      expect(res, const Result<void>.success(null));
      verify(() => client.markChannelUnread(channelId, channelType, 'message-id-123')).called(1);
    });

    test('Channel.markUnreadByTimestamp returns a failure when the current user cannot send read events', () async {
      final timestamp = DateTime.utc(2024);
      final channel = channelWith([]);

      final res = await channel.markUnreadByTimestamp(timestamp);

      expect(res.exceptionOrNull(), isA<StreamClientException>());
      verifyNever(() => client.markChannelUnreadByTimestamp(channelId, channelType, timestamp));
    });

    test('Channel.markUnreadByTimestamp marks the messages after the given time unread', () async {
      final timestamp = DateTime.utc(2024);
      final channel = channelWith([ChannelCapability.readEvents]);
      when(
        () => client.markChannelUnreadByTimestamp(channelId, channelType, timestamp),
      ).thenAnswer((_) async => const Result.success(null));

      final res = await channel.markUnreadByTimestamp(timestamp);

      expect(res, const Result<void>.success(null));
      verify(() => client.markChannelUnreadByTimestamp(channelId, channelType, timestamp)).called(1);
    });

    test('Channel.markThreadRead returns a failure when the current user cannot send read events', () async {
      final channel = channelWith([]);

      final res = await channel.markThreadRead('thread-id-123');

      expect(res.exceptionOrNull(), isA<StreamClientException>());
      verifyNever(() => client.markThreadRead(channelId, channelType, 'thread-id-123'));
    });

    test('Channel.markThreadRead marks the given thread read', () async {
      const response = MarkReadResponse(duration: '0.01ms');
      final channel = channelWith([ChannelCapability.readEvents]);
      when(
        () => client.markThreadRead(channelId, channelType, 'thread-id-123'),
      ).thenAnswer((_) async => const Result.success(response));

      final res = await channel.markThreadRead('thread-id-123');

      expect(res.getOrNull(), response);
      verify(() => client.markThreadRead(channelId, channelType, 'thread-id-123')).called(1);
    });

    test('Channel.markThreadUnread returns a failure when the current user cannot send read events', () async {
      final channel = channelWith([]);

      final res = await channel.markThreadUnread('thread-id-123');

      expect(res.exceptionOrNull(), isA<StreamClientException>());
      verifyNever(() => client.markThreadUnread(channelId, channelType, 'thread-id-123'));
    });

    test('Channel.markThreadUnread marks the given thread unread', () async {
      final channel = channelWith([ChannelCapability.readEvents]);
      when(
        () => client.markThreadUnread(channelId, channelType, 'thread-id-123'),
      ).thenAnswer((_) async => const Result.success(null));

      final res = await channel.markThreadUnread('thread-id-123');

      expect(res, const Result<void>.success(null));
      verify(() => client.markThreadUnread(channelId, channelType, 'thread-id-123')).called(1);
    });
  });

  group('Retry functionality with parameter preservation', () {
    late final client = MockStreamChatClient();
    late final moderationClient = MockModerationClient();
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    late Channel channel;

    setUpAll(() {
      registerFallbackValue(FakeMessage());
      registerFallbackValue(<Message>[]);
      registerFallbackValue(FakeAttachmentFile());

      final clientState = FakeClientState();
      when(() => client.state).thenReturn(clientState);

      final retryPolicy = RetryPolicy(
        shouldRetry: (_, __, error) => error?.isRetriable ?? false,
      );
      when(() => client.retryPolicy).thenReturn(retryPolicy);
    });

    setUp(() {
      when(() => client.moderation).thenReturn(moderationClient);
      final channelState = _generateChannelState(channelId, channelType);
      channel = Channel.fromState(client, channelState);
    });

    tearDown(() {
      channel.dispose();
    });

    group('retryMessage method', () {
      test('should call sendMessage with preserved skipPush and skipEnrichUrl parameters', () async {
        final message = Message(
          id: 'test-message-id',
          text: 'Hello, World!',
          state: MessageState.sendingFailed(
            skipPush: true,
            skipEnrichUrl: true,
          ),
        );

        final sendMessageResponse = SendMessageResponse(
          duration: '0.01ms',
          message: message.copyWith(state: MessageState.sent),
        );

        when(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
            skipPush: true,
            skipEnrichUrl: true,
          ),
        ).thenAnswer((_) async => Result.success(sendMessageResponse));

        final result = await channel.retryMessage(message);

        expect(result.isSuccess, isTrue);
        expect(result.getOrNull(), isA<SendMessageResponse>());

        verify(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
            skipPush: true,
            skipEnrichUrl: true,
          ),
        ).called(1);
      });

      test('should call sendMessage with preserved skipPush parameter', () async {
        final message = Message(
          id: 'test-message-id',
          text: 'Hello, World!',
          state: MessageState.sendingFailed(
            skipPush: true,
            skipEnrichUrl: false,
          ),
        );

        final sendMessageResponse = SendMessageResponse(
          duration: '0.01ms',
          message: message.copyWith(state: MessageState.sent),
        );

        when(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
            skipPush: true,
          ),
        ).thenAnswer((_) async => Result.success(sendMessageResponse));

        final result = await channel.retryMessage(message);

        expect(result.isSuccess, isTrue);
        expect(result.getOrNull(), isA<SendMessageResponse>());

        verify(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
            skipPush: true,
          ),
        ).called(1);
      });

      test('should call sendMessage with preserved skipEnrichUrl parameter', () async {
        final message = Message(
          id: 'test-message-id',
          text: 'Hello, World!',
          state: MessageState.sendingFailed(
            skipPush: false,
            skipEnrichUrl: true,
          ),
        );

        final sendMessageResponse = SendMessageResponse(
          duration: '0.01ms',
          message: message.copyWith(state: MessageState.sent),
        );

        when(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
            skipEnrichUrl: true,
          ),
        ).thenAnswer((_) async => Result.success(sendMessageResponse));

        final result = await channel.retryMessage(message);

        expect(result.isSuccess, isTrue);
        expect(result.getOrNull(), isA<SendMessageResponse>());

        verify(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
            skipEnrichUrl: true,
          ),
        ).called(1);
      });

      test('should call sendMessage with preserved false skipPush and skipEnrichUrl parameters', () async {
        final message = Message(
          id: 'test-message-id',
          text: 'Hello, World!',
          state: MessageState.sendingFailed(
            skipPush: false,
            skipEnrichUrl: false,
          ),
        );

        final sendMessageResponse = SendMessageResponse(
          duration: '0.01ms',
          message: message.copyWith(state: MessageState.sent),
        );

        when(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
          ),
        ).thenAnswer((_) async => Result.success(sendMessageResponse));

        final result = await channel.retryMessage(message);

        expect(result.isSuccess, isTrue);
        expect(result.getOrNull(), isA<SendMessageResponse>());

        verify(
          () => client.sendMessage(
            any(that: isSameMessageAs(message)),
            channelId,
            channelType,
          ),
        ).called(1);
      });

      test('should call updateMessage with preserved skipPush, skipEnrichUrl parameter', () async {
        final message = Message(
          id: 'test-message-id',
          text: 'Hello, World!',
          state: MessageState.updatingFailed(
            skipPush: true,
            skipEnrichUrl: true,
          ),
        );

        final updateMessageResponse = UpdateMessageResponse(
          duration: '0.01ms',
          message: message.copyWith(state: MessageState.updated),
        );

        when(
          () => client.updateMessage(
            any(that: isSameMessageAs(message)),
            skipPush: true,
            skipEnrichUrl: true,
          ),
        ).thenAnswer((_) async => Result.success(updateMessageResponse));

        final result = await channel.retryMessage(message);

        expect(result.isSuccess, isTrue);
        expect(result.getOrNull(), isA<UpdateMessageResponse>());

        verify(
          () => client.updateMessage(
            any(that: isSameMessageAs(message)),
            skipPush: true,
            skipEnrichUrl: true,
          ),
        ).called(1);
      });

      test('should call updateMessage with preserved false skipPush, skipEnrichUrl parameter', () async {
        final message = Message(
          id: 'test-message-id',
          state: MessageState.updatingFailed(
            skipPush: false,
            skipEnrichUrl: false,
          ),
        );

        final updateMessageResponse = UpdateMessageResponse(
          duration: '0.01ms',
          message: message.copyWith(state: MessageState.updated),
        );

        when(
          () => client.updateMessage(
            any(that: isSameMessageAs(message)),
          ),
        ).thenAnswer((_) async => Result.success(updateMessageResponse));

        final result = await channel.retryMessage(message);

        expect(result.isSuccess, isTrue);
        expect(result.getOrNull(), isA<UpdateMessageResponse>());

        verify(
          () => client.updateMessage(
            any(that: isSameMessageAs(message)),
          ),
        ).called(1);
      });

      test('should call updateMessagePartial with preserved set, unset and skipEnrichUrl parameters', () async {
        final message = Message(
          id: 'test-message-id',
          state: MessageState.partialUpdatingFailed(
            set: {'text': 'x'},
            unset: ['pin_expires'],
            skipEnrichUrl: true,
          ),
        );

        when(
          () => client.updateMessagePartial(
            message.id,
            set: {'text': 'x'},
            unset: ['pin_expires'],
            skipEnrichUrl: true,
          ),
        ).thenAnswer(
          (_) async => Result.success(UpdateMessagePartialResponse(duration: '0.01ms', message: message)),
        );

        final result = await channel.retryMessage(message);

        expect(result.getOrNull(), isA<UpdateMessagePartialResponse>());

        verify(
          () => client.updateMessagePartial(
            message.id,
            set: {'text': 'x'},
            unset: ['pin_expires'],
            skipEnrichUrl: true,
          ),
        ).called(1);
      });

      test('should call deleteMessage with preserved hard parameter', () async {
        final message = Message(
          id: 'test-message-id',
          createdAt: DateTime.now(),
          state: MessageState.hardDeletingFailed,
        );

        when(
          () => client.deleteMessage(
            message.id,
            hard: true,
          ),
        ).thenAnswer((_) async => Result.success(DeleteMessageResponse(duration: '0.01ms', message: message)));

        final result = await channel.retryMessage(message);

        expect(result.isSuccess, isTrue);
        expect(result.getOrNull(), isA<DeleteMessageResponse>());

        verify(
          () => client.deleteMessage(
            message.id,
            hard: true,
          ),
        ).called(1);
      });

      test('should call deleteMessage with preserved false hard parameter', () async {
        final message = Message(
          id: 'test-message-id',
          createdAt: DateTime.now(),
          state: MessageState.softDeletingFailed,
        );

        when(
          () => client.deleteMessage(
            message.id,
          ),
        ).thenAnswer((_) async => Result.success(DeleteMessageResponse(duration: '0.01ms', message: message)));

        final result = await channel.retryMessage(message);

        expect(result.isSuccess, isTrue);
        expect(result.getOrNull(), isA<DeleteMessageResponse>());

        verify(
          () => client.deleteMessage(
            message.id,
          ),
        ).called(1);
      });

      test('should call deleteMessageForMe for deletingForMeFailed state', () async {
        final message = Message(
          id: 'test-message-id',
          createdAt: DateTime.now(),
          state: MessageState.deletingForMeFailed,
        );

        when(
          () => client.deleteMessageForMe(message.id),
        ).thenAnswer((_) async => Result.success(DeleteMessageResponse(duration: '0.01ms', message: message)));

        final result = await channel.retryMessage(message);

        expect(result.isSuccess, isTrue);
        expect(result.getOrNull(), isA<DeleteMessageResponse>());

        verify(() => client.deleteMessageForMe(message.id)).called(1);
      });

      test('should throw AssertionError when message state is not failed', () async {
        final message = Message(
          id: 'test-message-id',
          state: MessageState.sent,
        );

        expect(() => channel.retryMessage(message), throwsA(isA<AssertionError>()));
      });
    });
  });
}

Result<TranscribeMessageResponse> _transcribeResult(Message message) {
  return Result.success(
    TranscribeMessageResponse(duration: '0.01ms', message: message),
  );
}

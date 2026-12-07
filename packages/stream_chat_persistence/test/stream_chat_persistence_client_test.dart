// ignore_for_file: avoid_redundant_argument_values, deprecated_member_use

import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_chat_persistence/src/db/drift_chat_database.dart';
import 'package:stream_chat_persistence/src/stream_chat_persistence_client.dart';

import 'mock_chat_database.dart';
import 'src/utils/date_matcher.dart';

DriftChatDatabase testDatabaseProvider(String userId, [ConnectionMode? mode]) =>
    DriftChatDatabase(userId, NativeDatabase.memory());

void main() {
  group('connect', () {
    const userId = 'testUserId';
    test('successfully connects with the Database', () async {
      final client = StreamChatPersistenceClient();
      expect(client.isConnected, false);
      await client.connect(userId, databaseProvider: testDatabaseProvider);
      expect(client.isConnected, true);
      expect(client.db, isA<DriftChatDatabase>());
      expect(client.userId, userId);

      addTearDown(() async {
        await client.disconnect();
      });
    });

    test('throws if already connected', () async {
      final client = StreamChatPersistenceClient();
      expect(client.isConnected, false);
      await client.connect(userId, databaseProvider: testDatabaseProvider);
      expect(client.isConnected, true);
      expect(client.db, isA<DriftChatDatabase>());
      expect(client.userId, userId);
      expect(
        () => client.connect(userId, databaseProvider: testDatabaseProvider),
        throwsException,
      );

      addTearDown(() async {
        await client.disconnect();
      });
    });
  });

  test('StreamChatPersistenceClient keeps the data of two prefixes apart', () async {
    final syncedAt = DateTime.utc(2026, 11, 20);
    final beta = await _connectedClient(databaseNamePrefix: 'beta');
    await beta.updateLastSyncAt(syncedAt);

    final prod = await _connectedClient(databaseNamePrefix: 'prod');

    expect(await prod.getLastSyncAt(), isNull);
    expect(await beta.getLastSyncAt(), syncedAt);
  });

  test('StreamChatPersistenceClient accepts a databaseNamePrefix with inner _ and -', () {
    expect(
      () => StreamChatPersistenceClient(databaseNamePrefix: 'chat_beta-2'),
      returnsNormally,
    );
  });

  test('StreamChatPersistenceClient rejects a databaseNamePrefix starting with _', () {
    expect(
      () => StreamChatPersistenceClient(databaseNamePrefix: '_beta'),
      throwsAssertionError,
    );
  });

  test('StreamChatPersistenceClient rejects a databaseNamePrefix ending in _', () {
    expect(
      () => StreamChatPersistenceClient(databaseNamePrefix: 'beta_'),
      throwsAssertionError,
    );
  });

  test('StreamChatPersistenceClient rejects a databaseNamePrefix with a path separator', () {
    expect(
      () => StreamChatPersistenceClient(databaseNamePrefix: '../chat'),
      throwsAssertionError,
    );
  });

  test('disconnect', () async {
    const userId = 'testUserId';
    final client = StreamChatPersistenceClient();
    await client.connect(userId, databaseProvider: testDatabaseProvider);
    expect(client.isConnected, true);
    await client.disconnect(flush: true);
    expect(client.isConnected, false);
  });

  test('flush', () async {
    const userId = 'testUserId';
    final client = StreamChatPersistenceClient();

    await client.connect(userId, databaseProvider: testDatabaseProvider);
    addTearDown(() async => client.disconnect());

    final connectionEvent = HealthCheckEvent(
      connectionId: 'test-connection-id',
      createdAt: DateTime.timestamp(),
      me: OwnUser(id: userId, name: 'Test User'),
    );

    await client.updateConnectionInfo(connectionEvent);

    // Add some test data
    final testDate = DateTime.now();
    await client.updateLastSyncAt(testDate);

    // Verify data exists
    final lastSyncAtBeforeFlush = await client.getLastSyncAt();
    expect(lastSyncAtBeforeFlush, isNotNull);

    // Flush the database
    await client.flush();

    // Verify data is cleared
    final lastSyncAtAfterFlush = await client.getLastSyncAt();
    expect(lastSyncAtAfterFlush, isNull);
  });

  test('client function throws stateError if db is not yet connected', () {
    final client = StreamChatPersistenceClient();
    expect(
      // Running a function that requires db connection.
      () => client.getReplies('testParentId'),
      throwsA(isA<StateError>()),
    );
  });

  group('client functions', () {
    const userId = 'testUserId';
    final mockDatabase = MockChatDatabase();
    DriftChatDatabase _mockDatabaseProvider(_, __) => mockDatabase;
    late StreamChatPersistenceClient client;

    setUpAll(() {
      registerFallbackValue(<String>[]);
      registerFallbackValue(const ChannelFilter.raw({}));
      registerFallbackValue([]);
    });

    setUp(() async {
      client = StreamChatPersistenceClient();
      await client.connect(userId, databaseProvider: _mockDatabaseProvider);
    });

    tearDown(() async {
      await client.disconnect();
    });

    test('getReplies', () async {
      const parentId = 'testParentId';
      final replies = List.generate(3, (index) => Message(id: 'testId$index'));

      when(() => mockDatabase.messageDao.getThreadMessagesByParentId(parentId)).thenAnswer((_) async => replies);

      final fetchedReplies = await client.getReplies(parentId);
      expect(fetchedReplies.length, replies.length);
      verify(() => mockDatabase.messageDao.getThreadMessagesByParentId(parentId)).called(1);
    });

    test('getConnectionInfo', () async {
      final user = OwnUser(id: userId);
      when(() => mockDatabase.connectionEventDao.connectedUser).thenAnswer((_) async => user);

      final fetchedUser = await client.getConnectionInfo();
      expect(fetchedUser, isNotNull);
      expect(fetchedUser!.id, user.id);
      verify(() => mockDatabase.connectionEventDao.connectedUser).called(1);
    });

    test('getLastSyncAt', () async {
      final lastSync = DateTime.now();
      when(() => mockDatabase.connectionEventDao.lastSyncAt).thenAnswer((_) async => lastSync);

      final fetchedLastSync = await client.getLastSyncAt();
      expect(fetchedLastSync, isSameDateAs(lastSync));
      verify(() => mockDatabase.connectionEventDao.lastSyncAt).called(1);
    });

    test('updateConnectionInfo', () async {
      final event = HealthCheckEvent(
        connectionId: 'test-connection-id',
        me: OwnUser(id: userId),
      );
      when(() => mockDatabase.connectionEventDao.updateConnectionEvent(event)).thenAnswer((_) async => 1);

      await client.updateConnectionInfo(event);
      verify(() => mockDatabase.connectionEventDao.updateConnectionEvent(event)).called(1);
    });

    test('updateLastSyncAt', () async {
      final lastSync = DateTime.now();
      when(() => mockDatabase.connectionEventDao.updateLastSyncAt(lastSync)).thenAnswer((_) async => 1);

      await client.updateLastSyncAt(lastSync);
      verify(() => mockDatabase.connectionEventDao.updateLastSyncAt(lastSync)).called(1);
    });

    test('getChannelCids', () async {
      final channelCids = List.generate(3, (index) => 'testCid$index');
      when(() => mockDatabase.channelDao.cids).thenAnswer((_) async => channelCids);

      final fetchedChannelCids = await client.getChannelCids();
      expect(fetchedChannelCids.length, channelCids.length);
      verify(() => mockDatabase.channelDao.cids).called(1);
    });

    test('getChannelByCid', () async {
      const cid = 'testType:testId';
      final channelModel = ChannelModel(cid: cid);
      when(() => mockDatabase.channelDao.getChannelByCid(cid)).thenAnswer((_) async => channelModel);

      final fetchedChannelModel = await client.getChannelByCid(cid);
      expect(fetchedChannelModel, isNotNull);
      expect(fetchedChannelModel!.cid, channelModel.cid);
      verify(() => mockDatabase.channelDao.getChannelByCid(cid)).called(1);
    });

    test('getMembersByCid', () async {
      const cid = 'testCid';
      final members = List.generate(3, (index) => Member());
      when(() => mockDatabase.memberDao.getMembersByCid(cid)).thenAnswer((_) async => members);

      final fetchedMembers = await client.getMembersByCid(cid);
      expect(fetchedMembers.length, members.length);
      verify(() => mockDatabase.memberDao.getMembersByCid(cid)).called(1);
    });

    test('getReadsByCid', () async {
      const cid = 'testCid';
      final reads = List.generate(
        3,
        (index) => Read(
          user: User(id: 'testUserId$index'),
          lastRead: DateTime.now(),
          lastReadMessageId: 'lastMessageId$index',
        ),
      );
      when(() => mockDatabase.readDao.getReadsByCid(cid)).thenAnswer((_) async => reads);

      final fetchedReads = await client.getReadsByCid(cid);
      expect(fetchedReads.length, reads.length);
      verify(() => mockDatabase.readDao.getReadsByCid(cid)).called(1);
    });

    test('getMessagesByCid', () async {
      const cid = 'testCid';
      final messages = List.generate(3, (index) => Message());
      when(() => mockDatabase.messageDao.getMessagesByCid(cid)).thenAnswer((_) async => messages);

      final fetchedMessages = await client.getMessagesByCid(cid);
      expect(fetchedMessages.length, messages.length);
      verify(() => mockDatabase.messageDao.getMessagesByCid(cid)).called(1);
    });

    test('getPinnedMessagesByCid', () async {
      const cid = 'testCid';
      final messages = List.generate(3, (index) => Message());
      when(() => mockDatabase.pinnedMessageDao.getMessagesByCid(cid)).thenAnswer((_) async => messages);

      final fetchedMessages = await client.getPinnedMessagesByCid(cid);
      expect(fetchedMessages.length, messages.length);
      verify(() => mockDatabase.pinnedMessageDao.getMessagesByCid(cid)).called(1);
    });

    test('getChannelStateByCid', () async {
      const cid = 'testType:testId';
      final messages = List.generate(3, (index) => Message());
      final members = List.generate(3, (index) => Member());
      final reads = List.generate(
        3,
        (index) => Read(
          user: User(id: 'testUserId$index'),
          lastRead: DateTime.now(),
          lastReadMessageId: 'lastMessageId$index',
        ),
      );
      final channel = ChannelModel(cid: cid);
      final draft = Draft(
        channelCid: cid,
        createdAt: DateTime.now(),
        message: DraftMessage(
          id: 'testDraftId',
          text: 'Test draft message',
        ),
      );

      when(() => mockDatabase.draftMessageDao.getDraftMessageByCid(cid)).thenAnswer((_) async => draft);

      when(() => mockDatabase.memberDao.getMembersByCid(cid)).thenAnswer((_) async => members);
      when(() => mockDatabase.readDao.getReadsByCid(cid)).thenAnswer((_) async => reads);
      when(() => mockDatabase.channelDao.getChannelByCid(cid)).thenAnswer((_) async => channel);
      when(() => mockDatabase.messageDao.getMessagesByCid(cid)).thenAnswer((_) async => messages);
      when(() => mockDatabase.pinnedMessageDao.getMessagesByCid(cid)).thenAnswer((_) async => messages);
      when(() => mockDatabase.draftMessageDao.getDraftMessageByCid(cid)).thenAnswer((_) async => draft);

      final fetchedChannelState = await client.getChannelStateByCid(cid);
      expect(fetchedChannelState.messages?.length, messages.length);
      expect(fetchedChannelState.pinnedMessages?.length, messages.length);
      expect(fetchedChannelState.members?.length, members.length);
      expect(fetchedChannelState.read?.length, reads.length);
      expect(fetchedChannelState.channel!.cid, channel.cid);
      expect(fetchedChannelState.draft?.message.id, draft.message.id);

      verify(() => mockDatabase.memberDao.getMembersByCid(cid)).called(1);
      verify(() => mockDatabase.readDao.getReadsByCid(cid)).called(1);
      verify(() => mockDatabase.channelDao.getChannelByCid(cid)).called(1);
      verify(() => mockDatabase.messageDao.getMessagesByCid(cid)).called(1);
      verify(() => mockDatabase.pinnedMessageDao.getMessagesByCid(cid)).called(1);
      verify(() => mockDatabase.draftMessageDao.getDraftMessageByCid(cid)).called(1);
    });

    group('getChannelStates', () {
      test('forwards filter, attaches memberships, sorts and paginates', () async {
        // Three channel models with distinct cids so sort + pagination are
        // observable in which cid gets hydrated.
        final c0 = ChannelModel(cid: 'messaging:c0');
        final c1 = ChannelModel(cid: 'messaging:c1');
        final c2 = ChannelModel(cid: 'messaging:c2');
        final channels = [c0, c1, c2];
        const cids = ['messaging:c0', 'messaging:c1', 'messaging:c2'];

        const currentUserId = 'test-user-id';
        final filter = ChannelFilter.in_(ChannelFilterField.members, const [currentUserId]);

        // pinnedAt values chosen so descending order is [c1, c2, c0]. With
        // offset 1 / limit 1 the only paged cid is c2.
        final baseDate = DateTime.utc(2025);
        final memberships = <String, Member>{
          'messaging:c0': Member(
            userId: currentUserId,
            pinnedAt: baseDate.add(const Duration(days: 1)),
          ),
          'messaging:c1': Member(
            userId: currentUserId,
            pinnedAt: baseDate.add(const Duration(days: 3)),
          ),
          'messaging:c2': Member(
            userId: currentUserId,
            pinnedAt: baseDate.add(const Duration(days: 2)),
          ),
        };

        when(() => mockDatabase.channelQueryDao.getChannels(filter: filter)).thenAnswer((_) async => channels);
        // Lists compare by identity in Dart, so use any() matchers and verify
        // the captured args afterwards.
        when(() => mockDatabase.memberDao.getMembershipsForChannels(any(), any())).thenAnswer((_) async => memberships);

        // Only c2 should be hydrated — stub every per-cid DAO call.
        const pagedCid = 'messaging:c2';
        final messages = List.generate(3, (i) => Message());
        final members = List.generate(3, (i) => Member());
        final reads = List.generate(
          3,
          (i) => Read(
            user: User(id: 'testUserId$i'),
            lastRead: DateTime.now(),
            lastReadMessageId: 'lastMessageId$i',
          ),
        );
        const messageLimit = 25;
        const messagePagination = PaginationParams(limit: messageLimit);
        when(() => mockDatabase.channelDao.getChannelByCid(pagedCid)).thenAnswer((_) async => c2);
        when(() => mockDatabase.memberDao.getMembersByCid(pagedCid)).thenAnswer((_) async => members);
        when(() => mockDatabase.readDao.getReadsByCid(pagedCid)).thenAnswer((_) async => reads);
        when(
          () => mockDatabase.messageDao.getMessagesByCid(pagedCid, messagePagination: messagePagination),
        ).thenAnswer((_) async => messages);
        when(() => mockDatabase.pinnedMessageDao.getMessagesByCid(pagedCid)).thenAnswer((_) async => messages);
        when(() => mockDatabase.draftMessageDao.getDraftMessageByCid(pagedCid)).thenAnswer((_) async => null);

        final result = await client.getChannelStates(
          filter: filter,
          channelStateSort: [
            ChannelSort.desc(ChannelSortField.pinnedAt),
          ],
          messageLimit: messageLimit,
          paginationParams: const PaginationParams(offset: 1, limit: 1),
        );

        // Sort + offset + limit applied: only c2 is returned.
        expect(result, hasLength(1));
        expect(result.single.channel!.cid, pagedCid);

        // Filter forwarded to the channels query.
        verify(() => mockDatabase.channelQueryDao.getChannels(filter: filter)).called(1);

        // Memberships batched in a single query for all cids + connected user.
        final capturedMembershipArgs = verify(
          () => mockDatabase.memberDao.getMembershipsForChannels(captureAny(), captureAny()),
        ).captured;
        expect(capturedMembershipArgs, hasLength(2));
        expect(capturedMembershipArgs.first, equals(cids));
        expect(capturedMembershipArgs.last, equals(currentUserId));

        // Only the paged cid was hydrated — c0 and c1 were skipped.
        verify(() => mockDatabase.channelDao.getChannelByCid(pagedCid)).called(1);
        verifyNever(() => mockDatabase.channelDao.getChannelByCid('messaging:c0'));
        verifyNever(() => mockDatabase.channelDao.getChannelByCid('messaging:c1'));

        // messageLimit forwarded as PaginationParams to the message DAO.
        verify(
          () => mockDatabase.messageDao.getMessagesByCid(pagedCid, messagePagination: messagePagination),
        ).called(1);
      });

      test('returns empty list and skips hydration when no channels match', () async {
        final filter = ChannelFilter.in_(ChannelFilterField.members, const ['unknown_user']);

        when(() => mockDatabase.channelQueryDao.getChannels(filter: filter)).thenAnswer((_) async => <ChannelModel>[]);

        final result = await client.getChannelStates(filter: filter);

        expect(result, isEmpty);
        verify(() => mockDatabase.channelQueryDao.getChannels(filter: filter)).called(1);
        // No channels → no per-cid hydration calls at all.
        verifyNever(() => mockDatabase.channelDao.getChannelByCid(any()));
      });

      test('clamps offset above total to an empty page', () async {
        // Unique cid prefix so verifyNever doesn't collide with calls from
        // earlier tests in the same group (mocktail records across tests).
        final channels = List.generate(
          3,
          (i) => ChannelModel(cid: 'messaging:clamp_$i'),
        );

        when(() => mockDatabase.channelQueryDao.getChannels()).thenAnswer((_) async => channels);

        final result = await client.getChannelStates(
          paginationParams: const PaginationParams(offset: 100),
        );

        expect(result, isEmpty);
        for (var i = 0; i < 3; i++) {
          verifyNever(
            () => mockDatabase.channelDao.getChannelByCid('messaging:clamp_$i'),
          );
        }
      });
    });

    test('updateChannelQueries', () async {
      final filter = ChannelFilter.in_(ChannelFilterField.members, const ['testUserId']);
      const cids = <String>[];
      when(() => mockDatabase.channelQueryDao.updateChannelQueries(filter, cids)).thenAnswer((_) => Future.value());

      await client.updateChannelQueries(filter, cids);
      verify(() => mockDatabase.channelQueryDao.updateChannelQueries(filter, cids)).called(1);
    });

    group('queryChannelStates', () {
      test('standard mode forwards filter and applies sort + pagination', () async {
        // Three channel models with distinct cids so sort + pagination are
        // observable in which cid gets hydrated.
        final c0 = ChannelModel(cid: 'messaging:c0');
        final c1 = ChannelModel(cid: 'messaging:c1');
        final c2 = ChannelModel(cid: 'messaging:c2');
        final channels = [c0, c1, c2];
        const cids = ['messaging:c0', 'messaging:c1', 'messaging:c2'];

        const currentUserId = 'test-user-id';
        final filter = ChannelFilter.in_(ChannelFilterField.members, const [currentUserId]);

        // pinnedAt values chosen so descending order is [c1, c2, c0]. With
        // offset 1 / limit 1 the only paged cid is c2.
        final baseDate = DateTime.utc(2025);
        final memberships = <String, Member>{
          'messaging:c0': Member(
            userId: currentUserId,
            pinnedAt: baseDate.add(const Duration(days: 1)),
          ),
          'messaging:c1': Member(
            userId: currentUserId,
            pinnedAt: baseDate.add(const Duration(days: 3)),
          ),
          'messaging:c2': Member(
            userId: currentUserId,
            pinnedAt: baseDate.add(const Duration(days: 2)),
          ),
        };

        when(() => mockDatabase.channelQueryDao.getChannels(filter: filter)).thenAnswer((_) async => channels);
        // Lists compare by identity in Dart, so use any() matchers and verify
        // the captured args afterwards.
        when(() => mockDatabase.memberDao.getMembershipsForChannels(any(), any())).thenAnswer((_) async => memberships);

        // Only c2 should be hydrated — stub every per-cid DAO call.
        const pagedCid = 'messaging:c2';
        final messages = List.generate(3, (i) => Message());
        final members = List.generate(3, (i) => Member());
        final reads = List.generate(
          3,
          (i) => Read(
            user: User(id: 'testUserId$i'),
            lastRead: DateTime.now(),
            lastReadMessageId: 'lastMessageId$i',
          ),
        );
        const messageLimit = 25;
        const messagePagination = PaginationParams(limit: messageLimit);
        when(() => mockDatabase.channelDao.getChannelByCid(pagedCid)).thenAnswer((_) async => c2);
        when(() => mockDatabase.memberDao.getMembersByCid(pagedCid)).thenAnswer((_) async => members);
        when(() => mockDatabase.readDao.getReadsByCid(pagedCid)).thenAnswer((_) async => reads);
        when(
          () => mockDatabase.messageDao.getMessagesByCid(pagedCid, messagePagination: messagePagination),
        ).thenAnswer((_) async => messages);
        when(() => mockDatabase.pinnedMessageDao.getMessagesByCid(pagedCid)).thenAnswer((_) async => messages);
        when(() => mockDatabase.draftMessageDao.getDraftMessageByCid(pagedCid)).thenAnswer((_) async => null);

        final result = await client.queryChannelStates(
          filter: filter,
          sort: [
            ChannelSort.desc(ChannelSortField.pinnedAt),
          ],
          messageLimit: messageLimit,
          paginationParams: const PaginationParams(offset: 1, limit: 1),
        );

        // Sort + offset + limit applied: only c2 is returned.
        expect(result.channels, hasLength(1));
        expect(result.channels.single.channel!.cid, pagedCid);
        expect(result.predefinedFilter, isNull);

        // Filter forwarded to the channels query.
        verify(() => mockDatabase.channelQueryDao.getChannels(filter: filter)).called(1);

        // Memberships batched in a single query for all cids + connected user.
        final capturedMembershipArgs = verify(
          () => mockDatabase.memberDao.getMembershipsForChannels(captureAny(), captureAny()),
        ).captured;
        expect(capturedMembershipArgs, hasLength(2));
        expect(capturedMembershipArgs.first, equals(cids));
        expect(capturedMembershipArgs.last, equals(currentUserId));

        // Only the paged cid was hydrated — c0 and c1 were skipped.
        verify(() => mockDatabase.channelDao.getChannelByCid(pagedCid)).called(1);
        verifyNever(() => mockDatabase.channelDao.getChannelByCid('messaging:c0'));
        verifyNever(() => mockDatabase.channelDao.getChannelByCid('messaging:c1'));

        // messageLimit forwarded as PaginationParams to the message DAO.
        verify(
          () => mockDatabase.messageDao.getMessagesByCid(pagedCid, messagePagination: messagePagination),
        ).called(1);
      });

      test('standard mode returns empty response when no channels match', () async {
        final filter = ChannelFilter.in_(ChannelFilterField.members, const ['unknown_user']);

        when(() => mockDatabase.channelQueryDao.getChannels(filter: filter)).thenAnswer((_) async => <ChannelModel>[]);

        final result = await client.queryChannelStates(filter: filter);

        expect(result.channels, isEmpty);
        expect(result.predefinedFilter, isNull);
        verify(() => mockDatabase.channelQueryDao.getChannels(filter: filter)).called(1);
        verifyNever(() => mockDatabase.channelDao.getChannelByCid(any()));
      });

      test('standard mode clamps offset above total to an empty page', () async {
        // Unique cid prefix so verifyNever doesn't collide with calls from
        // earlier tests in the same group (mocktail records across tests).
        final channels = List.generate(
          3,
          (i) => ChannelModel(cid: 'messaging:clamp_$i'),
        );

        when(() => mockDatabase.channelQueryDao.getChannels()).thenAnswer((_) async => channels);

        final result = await client.queryChannelStates(
          paginationParams: const PaginationParams(offset: 100),
        );

        expect(result.channels, isEmpty);
        expect(result.predefinedFilter, isNull);
        for (var i = 0; i < 3; i++) {
          verifyNever(
            () => mockDatabase.channelDao.getChannelByCid('messaging:clamp_$i'),
          );
        }
      });

      test('predefined mode applies persisted sort, paginates, and surfaces the resolved spec', () async {
        const filterName = 'sample-app-list';
        const filterValues = {'user_id': 'test-user-id'};
        const sortValues = {'pinned_at': true};
        const currentUserId = 'test-user-id';

        // Three channel models with distinct cids so sort + pagination are
        // observable in which cid gets hydrated.
        final c0 = ChannelModel(cid: 'messaging:p0');
        final c1 = ChannelModel(cid: 'messaging:p1');
        final c2 = ChannelModel(cid: 'messaging:p2');
        final channels = [c0, c1, c2];
        const cids = ['messaging:p0', 'messaging:p1', 'messaging:p2'];

        // Persisted sort uses `pinnedAt` so membership preload kicks in.
        final persistedSort = [
          ChannelSort.desc(ChannelSortField.pinnedAt),
        ];

        // pinnedAt values chosen so descending order is [p1, p2, p0]. With
        // offset 1 / limit 1 the only paged cid is p2.
        final baseDate = DateTime.utc(2025);
        final memberships = <String, Member>{
          'messaging:p0': Member(
            userId: currentUserId,
            pinnedAt: baseDate.add(const Duration(days: 1)),
          ),
          'messaging:p1': Member(
            userId: currentUserId,
            pinnedAt: baseDate.add(const Duration(days: 3)),
          ),
          'messaging:p2': Member(
            userId: currentUserId,
            pinnedAt: baseDate.add(const Duration(days: 2)),
          ),
        };

        final persistedFilter = ChannelFilter.equal(ChannelFilterField.type, 'messaging');

        when(
          () => mockDatabase.channelQueryDao.getChannelsAndSpecByPredefinedFilter(
            filterName,
            filterValues: filterValues,
            sortValues: sortValues,
          ),
        ).thenAnswer((_) async => (channels, persistedFilter, persistedSort));
        // Lists compare by identity in Dart, so use any() matchers and verify
        // the captured args afterwards.
        when(() => mockDatabase.memberDao.getMembershipsForChannels(any(), any())).thenAnswer((_) async => memberships);

        // Only p2 should be hydrated — stub every per-cid DAO call.
        const pagedCid = 'messaging:p2';
        final messages = List.generate(3, (i) => Message());
        final members = List.generate(3, (i) => Member());
        final reads = List.generate(
          3,
          (i) => Read(
            user: User(id: 'testUserId$i'),
            lastRead: DateTime.now(),
            lastReadMessageId: 'lastMessageId$i',
          ),
        );
        const messageLimit = 25;
        const messagePagination = PaginationParams(limit: messageLimit);
        when(() => mockDatabase.channelDao.getChannelByCid(pagedCid)).thenAnswer((_) async => c2);
        when(() => mockDatabase.memberDao.getMembersByCid(pagedCid)).thenAnswer((_) async => members);
        when(() => mockDatabase.readDao.getReadsByCid(pagedCid)).thenAnswer((_) async => reads);
        when(
          () => mockDatabase.messageDao.getMessagesByCid(pagedCid, messagePagination: messagePagination),
        ).thenAnswer((_) async => messages);
        when(() => mockDatabase.pinnedMessageDao.getMessagesByCid(pagedCid)).thenAnswer((_) async => messages);
        when(() => mockDatabase.draftMessageDao.getDraftMessageByCid(pagedCid)).thenAnswer((_) async => null);

        final result = await client.queryChannelStates(
          predefinedFilter: filterName,
          filterValues: filterValues,
          sortValues: sortValues,
          messageLimit: messageLimit,
          paginationParams: const PaginationParams(offset: 1, limit: 1),
        );

        // Persisted sort + offset + limit applied: only p2 is returned.
        expect(result.channels, hasLength(1));
        expect(result.channels.single.channel!.cid, pagedCid);

        // Persisted predefined-filter spec surfaced on the response.
        expect(result.predefinedFilter, isNotNull);
        expect(result.predefinedFilter!.name, filterName);
        expect(result.predefinedFilter!.filter.toJson(), persistedFilter.toJson());
        expect(result.predefinedFilter!.sort, persistedSort);

        // DAO called with the predefined keys.
        verify(
          () => mockDatabase.channelQueryDao.getChannelsAndSpecByPredefinedFilter(
            filterName,
            filterValues: filterValues,
            sortValues: sortValues,
          ),
        ).called(1);

        // Memberships batched in a single query for all cids + connected user.
        final capturedMembershipArgs = verify(
          () => mockDatabase.memberDao.getMembershipsForChannels(captureAny(), captureAny()),
        ).captured;
        expect(capturedMembershipArgs, hasLength(2));
        expect(capturedMembershipArgs.first, equals(cids));
        expect(capturedMembershipArgs.last, equals(currentUserId));

        // Only the paged cid was hydrated — p0 and p1 were skipped.
        verify(() => mockDatabase.channelDao.getChannelByCid(pagedCid)).called(1);
        verifyNever(() => mockDatabase.channelDao.getChannelByCid('messaging:p0'));
        verifyNever(() => mockDatabase.channelDao.getChannelByCid('messaging:p1'));

        // messageLimit forwarded as PaginationParams to the message DAO.
        verify(
          () => mockDatabase.messageDao.getMessagesByCid(pagedCid, messagePagination: messagePagination),
        ).called(1);
      });

      test('predefined mode with no persisted spec returns null predefinedFilter', () async {
        const filterName = 'sample-app-list';

        when(
          () => mockDatabase.channelQueryDao.getChannelsAndSpecByPredefinedFilter(
            filterName,
            filterValues: any(named: 'filterValues'),
            sortValues: any(named: 'sortValues'),
          ),
        ).thenAnswer((_) async => (const <ChannelModel>[], null, null));

        final result = await client.queryChannelStates(predefinedFilter: filterName);

        expect(result.channels, isEmpty);
        expect(result.predefinedFilter, isNull);
      });

      test('predefined mode clamps offset above total to an empty page', () async {
        // Unique cid prefix so verifyNever doesn't collide with calls from
        // earlier tests in the same group (mocktail records across tests).
        const filterName = 'sample-app-list';
        final channels = List.generate(
          3,
          (i) => ChannelModel(cid: 'messaging:clamp_p$i'),
        );

        when(
          () => mockDatabase.channelQueryDao.getChannelsAndSpecByPredefinedFilter(
            filterName,
            filterValues: any(named: 'filterValues'),
            sortValues: any(named: 'sortValues'),
          ),
        ).thenAnswer((_) async => (channels, null, null));

        final result = await client.queryChannelStates(
          predefinedFilter: filterName,
          paginationParams: const PaginationParams(offset: 100),
        );

        expect(result.channels, isEmpty);
        expect(result.predefinedFilter, isNull);
        for (var i = 0; i < 3; i++) {
          verifyNever(
            () => mockDatabase.channelDao.getChannelByCid('messaging:clamp_p$i'),
          );
        }
      });

      test('standard mode orders a cached page by the default sort when given none', () async {
        // Cached rows arrive in whatever order the cid lookup returned, so the
        // oldest is first here. The default sort is newest-first, which makes
        // `oldest` the only cid a one-channel page should hydrate if it is
        // applied, and the wrong one if it is not.
        final baseDate = DateTime.utc(2025);
        final oldest = ChannelModel(cid: 'messaging:oldest', lastMessageAt: baseDate);
        final newest = ChannelModel(
          cid: 'messaging:newest',
          lastMessageAt: baseDate.add(const Duration(days: 1)),
        );

        when(() => mockDatabase.channelQueryDao.getChannels()).thenAnswer((_) async => [oldest, newest]);

        const pagedCid = 'messaging:newest';
        const messagePagination = PaginationParams(limit: 25);
        when(() => mockDatabase.channelDao.getChannelByCid(pagedCid)).thenAnswer((_) async => newest);
        when(() => mockDatabase.memberDao.getMembersByCid(pagedCid)).thenAnswer((_) async => <Member>[]);
        when(() => mockDatabase.readDao.getReadsByCid(pagedCid)).thenAnswer((_) async => <Read>[]);
        when(
          () => mockDatabase.messageDao.getMessagesByCid(pagedCid, messagePagination: messagePagination),
        ).thenAnswer((_) async => <Message>[]);
        when(() => mockDatabase.pinnedMessageDao.getMessagesByCid(pagedCid)).thenAnswer((_) async => <Message>[]);
        when(() => mockDatabase.draftMessageDao.getDraftMessageByCid(pagedCid)).thenAnswer((_) async => null);

        final result = await client.queryChannelStates(
          paginationParams: const PaginationParams(limit: 1),
        );

        expect(result.channels.single.channel!.cid, pagedCid);
      });
    });

    group('saveChannelQueries', () {
      test('standard mode forwards to channelQueryDao.updateChannelQueries', () async {
        final filter = ChannelFilter.in_(ChannelFilterField.members, const ['testUserId']);
        const cids = <String>[];
        when(() => mockDatabase.channelQueryDao.updateChannelQueries(filter, cids)).thenAnswer((_) => Future.value());

        await client.saveChannelQueries(cids: cids, filter: filter);

        verify(() => mockDatabase.channelQueryDao.updateChannelQueries(filter, cids)).called(1);
      });

      test('standard mode ignores resolvedFilter and resolvedSort', () async {
        final filter = ChannelFilter.in_(ChannelFilterField.members, const ['testUserId']);
        const cids = <String>['messaging:c0'];
        final resolvedFilter = ChannelFilter.equal(ChannelFilterField.type, 'messaging');
        final resolvedSort = [
          ChannelSort.desc(ChannelSortField.lastMessageAt),
        ];

        when(
          () => mockDatabase.channelQueryDao.updateChannelQueries(
            filter,
            cids,
            clearQueryCache: false,
          ),
        ).thenAnswer((_) => Future.value());

        await client.saveChannelQueries(
          cids: cids,
          filter: filter,
          sort: resolvedSort,
          resolvedFilter: resolvedFilter,
          resolvedSort: resolvedSort,
        );

        verify(
          () => mockDatabase.channelQueryDao.updateChannelQueries(
            filter,
            cids,
            clearQueryCache: false,
          ),
        ).called(1);
        verifyNever(
          () => mockDatabase.channelQueryDao.updateChannelQueriesByPredefinedFilter(
            any(),
            any(),
            filter: any(named: 'filter'),
            sort: any(named: 'sort'),
            filterValues: any(named: 'filterValues'),
            sortValues: any(named: 'sortValues'),
            clearQueryCache: any(named: 'clearQueryCache'),
          ),
        );
      });

      test('predefined mode forwards all args to channelQueryDao.updateChannelQueriesByPredefinedFilter', () async {
        const filterName = 'sample-app-list';
        const filterValues = {'user_id': 'testUserId'};
        const sortValues = {'pinned_at': true};
        const cids = <String>['messaging:c0'];
        final resolvedFilter = ChannelFilter.equal(ChannelFilterField.type, 'messaging');
        final resolvedSort = [
          ChannelSort.desc(ChannelSortField.lastMessageAt),
        ];

        when(
          () => mockDatabase.channelQueryDao.updateChannelQueriesByPredefinedFilter(
            filterName,
            cids,
            filter: resolvedFilter,
            sort: resolvedSort,
            filterValues: filterValues,
            sortValues: sortValues,
            clearQueryCache: true,
          ),
        ).thenAnswer((_) => Future.value());

        await client.saveChannelQueries(
          cids: cids,
          predefinedFilter: filterName,
          resolvedFilter: resolvedFilter,
          resolvedSort: resolvedSort,
          filterValues: filterValues,
          sortValues: sortValues,
          clearQueryCache: true,
        );

        verify(
          () => mockDatabase.channelQueryDao.updateChannelQueriesByPredefinedFilter(
            filterName,
            cids,
            filter: resolvedFilter,
            sort: resolvedSort,
            filterValues: filterValues,
            sortValues: sortValues,
            clearQueryCache: true,
          ),
        ).called(1);
      });

      test('predefined mode passes a null filter and empty-sort fallback when resolved values are null', () async {
        const filterName = 'sample-app-list';
        const cids = <String>['messaging:c0'];

        when(
          () => mockDatabase.channelQueryDao.updateChannelQueriesByPredefinedFilter(
            filterName,
            cids,
            filter: null,
            sort: [],
            filterValues: null,
            sortValues: null,
            clearQueryCache: false,
          ),
        ).thenAnswer((_) => Future.value());

        await client.saveChannelQueries(cids: cids, predefinedFilter: filterName);

        verify(
          () => mockDatabase.channelQueryDao.updateChannelQueriesByPredefinedFilter(
            filterName,
            cids,
            filter: null,
            sort: [],
            filterValues: null,
            sortValues: null,
            clearQueryCache: false,
          ),
        ).called(1);
      });
    });

    test('deleteMessageById', () async {
      const messageId = 'testMessageId';
      when(() => mockDatabase.messageDao.deleteMessageByIds([messageId])).thenAnswer((_) async => 1);

      await client.deleteMessageById(messageId);
      verify(() => mockDatabase.messageDao.deleteMessageByIds([messageId])).called(1);
    });

    test('deletePinnedMessageById', () async {
      const messageId = 'testMessageId';
      when(() => mockDatabase.pinnedMessageDao.deleteMessageByIds([messageId])).thenAnswer((_) async => 1);

      await client.deletePinnedMessageById(messageId);
      verify(() => mockDatabase.pinnedMessageDao.deleteMessageByIds([messageId])).called(1);
    });

    test('deleteMessageByIds', () async {
      const messageIds = <String>[];
      when(() => mockDatabase.messageDao.deleteMessageByIds(messageIds)).thenAnswer((_) async => 1);

      await client.deleteMessageByIds(messageIds);
      verify(() => mockDatabase.messageDao.deleteMessageByIds(messageIds)).called(1);
    });

    test('deletePinnedMessageByIds', () async {
      const messageIds = <String>[];
      when(() => mockDatabase.pinnedMessageDao.deleteMessageByIds(messageIds)).thenAnswer((_) async => 1);

      await client.deletePinnedMessageByIds(messageIds);
      verify(() => mockDatabase.pinnedMessageDao.deleteMessageByIds(messageIds)).called(1);
    });

    test('deleteMessageByCid', () async {
      const cid = 'testCid';
      when(() => mockDatabase.messageDao.deleteMessageByCids([cid])).thenAnswer((_) async => 1);

      await client.deleteMessageByCid(cid);
      verify(() => mockDatabase.messageDao.deleteMessageByCids([cid])).called(1);
    });

    test('deletePinnedMessageByCid', () async {
      const cid = 'testCid';
      when(() => mockDatabase.pinnedMessageDao.deleteMessageByCids([cid])).thenAnswer((_) async => 1);

      await client.deletePinnedMessageByCid(cid);
      verify(() => mockDatabase.pinnedMessageDao.deleteMessageByCids([cid])).called(1);
    });

    test('deleteMessageByCids', () async {
      const cids = <String>[];
      when(() => mockDatabase.messageDao.deleteMessageByCids(cids)).thenAnswer((_) async => 1);

      await client.deleteMessageByCids(cids);
      verify(() => mockDatabase.messageDao.deleteMessageByCids(cids)).called(1);
    });

    test('deletePinnedMessageByCids', () async {
      const cids = <String>[];
      when(() => mockDatabase.pinnedMessageDao.deleteMessageByCids(cids)).thenAnswer((_) async => 1);

      await client.deletePinnedMessageByCids(cids);
      verify(() => mockDatabase.pinnedMessageDao.deleteMessageByCids(cids)).called(1);
    });

    test('deleteChannels', () async {
      const cids = <String>[];
      when(() => mockDatabase.channelDao.deleteChannelByCids(cids)).thenAnswer((_) async => 1);

      await client.deleteChannels(cids);
      verify(() => mockDatabase.channelDao.deleteChannelByCids(cids)).called(1);
    });

    test('updateMessages', () async {
      const cid = 'testCid';
      final messages = List.generate(3, (index) => Message());

      when(() => mockDatabase.messageDao.bulkUpdateMessages({cid: messages})).thenAnswer((_) => Future.value());

      await client.updateMessages(cid, messages);
      verify(() => mockDatabase.messageDao.bulkUpdateMessages({cid: messages})).called(1);
    });

    test('updatePinnedMessages', () async {
      const cid = 'testCid';
      final messages = List.generate(3, (index) => Message());
      when(
        () => mockDatabase.pinnedMessageDao.bulkUpdateMessages({cid: messages}),
      ).thenAnswer((_) => Future.value());

      await client.updatePinnedMessages(cid, messages);
      verify(
        () => mockDatabase.pinnedMessageDao.bulkUpdateMessages({cid: messages}),
      ).called(1);
    });

    test('getChannelThreads', () async {
      const cid = 'testCid';
      final messages = List.generate(3, (index) => Message(parentId: 'testParentId$index'));
      final threads = messages.fold<Map<String, List<Message>>>(
        {},
        (prev, curr) => prev
          ..update(
            curr.parentId!,
            (value) => [...value, curr],
            ifAbsent: () => [],
          ),
      );
      when(() => mockDatabase.messageDao.getThreadMessages(cid)).thenAnswer((realInvocation) async => messages);

      final fetchedThreads = await client.getChannelThreads(cid);
      expect(fetchedThreads.length, threads.length);
      for (var i = 0; i < fetchedThreads.length; i++) {
        final original = threads.entries.elementAt(i);
        final fetched = fetchedThreads.entries.elementAt(i);
        expect(fetched.key, original.key);
      }

      verify(() => mockDatabase.messageDao.getThreadMessages(cid)).called(1);
    });

    test('updateChannels', () async {
      const cid = 'testType:testId';
      final channels = List.generate(3, (index) => ChannelModel(cid: cid));
      when(() => mockDatabase.channelDao.updateChannels(channels)).thenAnswer((_) => Future.value());

      await client.updateChannels(channels);
      verify(() => mockDatabase.channelDao.updateChannels(channels)).called(1);
    });

    test('updatePolls', () async {
      const name = 'testPollName';
      final options = List.generate(3, (index) => PollOption(text: '$index'));
      final polls = List.generate(3, (index) => Poll(name: name, options: options));
      when(() => mockDatabase.pollDao.updatePolls(polls)).thenAnswer((_) => Future.value());

      await client.updatePolls(polls);
      verify(() => mockDatabase.pollDao.updatePolls(polls)).called(1);
    });

    test('deletePollsByIds', () async {
      final pollIds = <String>['testPollId'];
      when(() => mockDatabase.pollDao.deletePollsByIds(pollIds)).thenAnswer((_) => Future.value());

      await client.deletePollsByIds(pollIds);
      verify(() => mockDatabase.pollDao.deletePollsByIds(pollIds)).called(1);
    });

    test('updatePollVotes', () async {
      final pollVotes = List.generate(3, (index) => PollVote(id: '$index', optionId: 'testOptionId$index'));
      when(() => mockDatabase.pollVoteDao.updatePollVotes(pollVotes)).thenAnswer((_) => Future.value());

      await client.updatePollVotes(pollVotes);
      verify(() => mockDatabase.pollVoteDao.updatePollVotes(pollVotes)).called(1);
    });

    test('deletePollVotesByPollIds', () async {
      final pollIds = <String>['testPollId'];
      when(() => mockDatabase.pollVoteDao.deletePollVotesByPollIds(pollIds)).thenAnswer((_) => Future.value());

      await client.deletePollVotesByPollIds(pollIds);
      verify(() => mockDatabase.pollVoteDao.deletePollVotesByPollIds(pollIds)).called(1);
    });

    test('updateMembers', () async {
      const cid = 'testCid';
      final members = List.generate(3, (index) => Member());
      when(() => mockDatabase.memberDao.bulkUpdateMembers({cid: members})).thenAnswer((_) => Future.value());

      await client.updateMembers(cid, members);
      verify(() => mockDatabase.memberDao.bulkUpdateMembers({cid: members})).called(1);
    });

    test('updateReads', () async {
      const cid = 'testCid';
      final reads = List.generate(
        3,
        (index) => Read(
          user: User(id: 'testUserId$index'),
          lastRead: DateTime.now(),
          lastReadMessageId: 'lastMessageId$index',
        ),
      );
      when(() => mockDatabase.readDao.bulkUpdateReads({cid: reads})).thenAnswer((_) => Future.value());

      await client.updateReads(cid, reads);
      verify(() => mockDatabase.readDao.bulkUpdateReads({cid: reads})).called(1);
    });

    test('updateUsers', () async {
      final users = List.generate(3, (index) => User(id: 'testUserId$index'));
      when(() => mockDatabase.userDao.updateUsers(users)).thenAnswer((_) => Future.value());

      await client.updateUsers(users);
      verify(() => mockDatabase.userDao.updateUsers(users)).called(1);
    });

    test('updateReactions', () async {
      final reactions = List.generate(
        3,
        (index) => Reaction(type: 'testType$index'),
      );
      when(() => mockDatabase.reactionDao.updateReactions(reactions)).thenAnswer((_) => Future.value());

      await client.updateReactions(reactions);
      verify(() => mockDatabase.reactionDao.updateReactions(reactions)).called(1);
    });

    test('updatePinnedMessageReactions', () async {
      final reactions = List.generate(
        3,
        (index) => Reaction(type: 'testType$index'),
      );
      when(() => mockDatabase.pinnedMessageReactionDao.updateReactions(reactions)).thenAnswer((_) => Future.value());

      await client.updatePinnedMessageReactions(reactions);
      verify(() => mockDatabase.pinnedMessageReactionDao.updateReactions(reactions)).called(1);
    });

    test('deleteReactionsByMessageId', () async {
      final messageIds = <String>[];
      when(() => mockDatabase.reactionDao.deleteReactionsByMessageIds(messageIds)).thenAnswer((_) => Future.value());

      await client.deleteReactionsByMessageId(messageIds);
      verify(() => mockDatabase.reactionDao.deleteReactionsByMessageIds(messageIds)).called(1);
    });

    test('deletePinnedMessageReactionsByMessageId', () async {
      final messageIds = <String>[];
      when(
        () => mockDatabase.pinnedMessageReactionDao.deleteReactionsByMessageIds(messageIds),
      ).thenAnswer((_) => Future.value());

      await client.deletePinnedMessageReactionsByMessageId(messageIds);
      verify(() => mockDatabase.pinnedMessageReactionDao.deleteReactionsByMessageIds(messageIds)).called(1);
    });

    test('deleteMembersByCids', () async {
      final cids = <String>[];
      when(() => mockDatabase.memberDao.deleteMemberByCids(cids)).thenAnswer((_) => Future.value());

      await client.deleteMembersByCids(cids);
      verify(() => mockDatabase.memberDao.deleteMemberByCids(cids)).called(1);
    });

    test('deleteDraftMessagesByCids', () async {
      final cids = <String>[];
      when(() => mockDatabase.draftMessageDao.deleteDraftMessagesByCids(cids)).thenAnswer((_) => Future.value());

      await client.deleteDraftMessagesByCids(cids);
      verify(() => mockDatabase.draftMessageDao.deleteDraftMessagesByCids(cids)).called(1);
    });

    test('getDraftMessageByCid', () async {
      const cid = 'testCid';
      const parentId = 'testParentId';
      final draft = Draft(
        channelCid: cid,
        parentId: parentId,
        createdAt: DateTime.now(),
        message: DraftMessage(
          id: 'testDraftId',
          text: 'Test draft message',
        ),
      );

      when(() => mockDatabase.draftMessageDao.getDraftMessageByCid(cid)).thenAnswer((_) async => draft);

      final fetchedDraft = await client.getDraftMessageByCid(cid);
      expect(fetchedDraft, isNotNull);
      expect(fetchedDraft!.channelCid, cid);
      expect(fetchedDraft.message.id, draft.message.id);
      expect(fetchedDraft.message.text, draft.message.text);
      verify(() => mockDatabase.draftMessageDao.getDraftMessageByCid(cid)).called(1);
    });

    test('updateDraftMessages', () async {
      final drafts = List.generate(
        3,
        (index) => Draft(
          channelCid: 'testCid',
          createdAt: DateTime.now(),
          message: DraftMessage(
            id: 'testDraftId$index',
            text: 'Test draft message $index',
          ),
        ),
      );

      when(() => mockDatabase.draftMessageDao.updateDraftMessages(drafts)).thenAnswer((_) async {});

      await client.updateDraftMessages(drafts);
      verify(() => mockDatabase.draftMessageDao.updateDraftMessages(drafts)).called(1);
    });

    test('deleteDraftMessageByCid', () async {
      const cid = 'testCid';
      const parentId = 'testParentId';

      when(
        () => mockDatabase.draftMessageDao.deleteDraftMessageByCid(cid, parentId: parentId),
      ).thenAnswer((_) async {});

      await client.deleteDraftMessageByCid(cid, parentId: parentId);
      verify(() => mockDatabase.draftMessageDao.deleteDraftMessageByCid(cid, parentId: parentId)).called(1);
    });

    test('getLocationsByCid', () async {
      const cid = 'testCid';
      final locations = List.generate(
        3,
        (index) => Location(
          channelCid: cid,
          messageId: 'testMessageId$index',
          userId: 'testUserId$index',
          latitude: 37.7749 + index * 0.001,
          longitude: -122.4194 + index * 0.001,
          createdByDeviceId: 'testDevice$index',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      );

      when(() => mockDatabase.locationDao.getLocationsByCid(cid)).thenAnswer((_) async => locations);

      final fetchedLocations = await client.getLocationsByCid(cid);
      expect(fetchedLocations.length, locations.length);
      verify(() => mockDatabase.locationDao.getLocationsByCid(cid)).called(1);
    });

    test('getLocationByMessageId', () async {
      const messageId = 'testMessageId';
      final location = Location(
        channelCid: 'testCid',
        messageId: messageId,
        userId: 'testUserId',
        latitude: 37.7749,
        longitude: -122.4194,
        createdByDeviceId: 'testDevice',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      when(() => mockDatabase.locationDao.getLocationByMessageId(messageId)).thenAnswer((_) async => location);

      final fetchedLocation = await client.getLocationByMessageId(messageId);
      expect(fetchedLocation, isNotNull);
      expect(fetchedLocation!.messageId, messageId);
      verify(() => mockDatabase.locationDao.getLocationByMessageId(messageId)).called(1);
    });

    test('updateLocations', () async {
      final locations = List.generate(
        3,
        (index) => Location(
          channelCid: 'testCid$index',
          messageId: 'testMessageId$index',
          userId: 'testUserId$index',
          latitude: 37.7749 + index * 0.001,
          longitude: -122.4194 + index * 0.001,
          createdByDeviceId: 'testDevice$index',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      );

      when(() => mockDatabase.locationDao.updateLocations(locations)).thenAnswer((_) async {});

      await client.updateLocations(locations);
      verify(() => mockDatabase.locationDao.updateLocations(locations)).called(1);
    });

    test('deleteLocationsByCid', () async {
      const cid = 'testCid';
      when(() => mockDatabase.locationDao.deleteLocationsByCid(cid)).thenAnswer((_) async {});

      await client.deleteLocationsByCid(cid);
      verify(() => mockDatabase.locationDao.deleteLocationsByCid(cid)).called(1);
    });

    test('deleteLocationsByMessageIds', () async {
      final messageIds = <String>['testMessageId1', 'testMessageId2'];
      when(
        () => mockDatabase.locationDao.deleteLocationsByMessageIds(messageIds),
      ).thenAnswer((_) async {});

      await client.deleteLocationsByMessageIds(messageIds);
      verify(
        () => mockDatabase.locationDao.deleteLocationsByMessageIds(messageIds),
      ).called(1);
    });

    group('deleteMessagesFromUser', () {
      const userId = 'testUserId';
      const cid = 'testCid';

      test('calls deleteMessagesByUser on both DAOs with hard delete', () async {
        when(
          () => mockDatabase.messageDao.deleteMessagesByUser(
            cid: cid,
            userId: userId,
            hardDelete: true,
            deletedAt: any(named: 'deletedAt'),
          ),
        ).thenAnswer((_) async => 1);

        when(
          () => mockDatabase.pinnedMessageDao.deleteMessagesByUser(
            cid: cid,
            userId: userId,
            hardDelete: true,
            deletedAt: any(named: 'deletedAt'),
          ),
        ).thenAnswer((_) async => 1);

        await client.deleteMessagesFromUser(
          cid: cid,
          userId: userId,
          hardDelete: true,
        );

        verify(
          () => mockDatabase.messageDao.deleteMessagesByUser(
            cid: cid,
            userId: userId,
            hardDelete: true,
            deletedAt: any(named: 'deletedAt'),
          ),
        ).called(1);

        verify(
          () => mockDatabase.pinnedMessageDao.deleteMessagesByUser(
            cid: cid,
            userId: userId,
            hardDelete: true,
            deletedAt: any(named: 'deletedAt'),
          ),
        ).called(1);
      });

      test('calls deleteMessagesByUser on both DAOs with soft delete', () async {
        final deletedAt = DateTime.now();

        when(
          () => mockDatabase.messageDao.deleteMessagesByUser(
            cid: cid,
            userId: userId,
            hardDelete: false,
            deletedAt: deletedAt,
          ),
        ).thenAnswer((_) async => 1);

        when(
          () => mockDatabase.pinnedMessageDao.deleteMessagesByUser(
            cid: cid,
            userId: userId,
            hardDelete: false,
            deletedAt: deletedAt,
          ),
        ).thenAnswer((_) async => 1);

        await client.deleteMessagesFromUser(
          cid: cid,
          userId: userId,
          hardDelete: false,
          deletedAt: deletedAt,
        );

        verify(
          () => mockDatabase.messageDao.deleteMessagesByUser(
            cid: cid,
            userId: userId,
            hardDelete: false,
            deletedAt: deletedAt,
          ),
        ).called(1);

        verify(
          () => mockDatabase.pinnedMessageDao.deleteMessagesByUser(
            cid: cid,
            userId: userId,
            hardDelete: false,
            deletedAt: deletedAt,
          ),
        ).called(1);
      });

      test('calls deleteMessagesByUser without cid when cid is null', () async {
        when(
          () => mockDatabase.messageDao.deleteMessagesByUser(
            userId: userId,
            hardDelete: true,
            deletedAt: any(named: 'deletedAt'),
          ),
        ).thenAnswer((_) async => 1);

        when(
          () => mockDatabase.pinnedMessageDao.deleteMessagesByUser(
            userId: userId,
            hardDelete: true,
            deletedAt: any(named: 'deletedAt'),
          ),
        ).thenAnswer((_) async => 1);

        await client.deleteMessagesFromUser(
          userId: userId,
          hardDelete: true,
        );

        verify(
          () => mockDatabase.messageDao.deleteMessagesByUser(
            userId: userId,
            hardDelete: true,
            deletedAt: any(named: 'deletedAt'),
          ),
        ).called(1);

        verify(
          () => mockDatabase.pinnedMessageDao.deleteMessagesByUser(
            userId: userId,
            hardDelete: true,
            deletedAt: any(named: 'deletedAt'),
          ),
        ).called(1);
      });
    });

    tearDown(() async {
      await client.disconnect(flush: true);
    });
  });
}

Future<StreamChatPersistenceClient> _connectedClient({
  required String databaseNamePrefix,
}) async {
  const userId = 'prefixTestUser';
  final client = StreamChatPersistenceClient(databaseNamePrefix: databaseNamePrefix);
  await client.connect(userId);
  addTearDown(() async {
    await client.disconnect();
    // On macOS and Linux the database is a file in the working directory.
    final file = File('${databaseNamePrefix}_db_$userId.sqlite');
    if (file.existsSync()) file.deleteSync();
  });
  return client;
}

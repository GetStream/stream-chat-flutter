import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/src/core/api/general_api.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../../mocks.dart';
import '../../utils.dart';

void main() {
  Response successResponse(String path, {Object? data}) => Response(
    data: data,
    requestOptions: RequestOptions(path: path),
    statusCode: 200,
  );

  late final client = MockHttpClient();
  late GeneralApi generalApi;

  setUp(() {
    generalApi = GeneralApi(client);
  });

  test('sync', () async {
    const cids = ['test-cid-1', 'test-cid-2', 'test-cid-3'];
    final lastSyncAt = DateTime.now();

    const path = '/sync';

    final events = List.generate(3, (index) => Event(type: 'test-event-type-$index'));

    final data = {
      'channel_cids': cids,
      'last_sync_at': lastSyncAt.toUtc().toIso8601String(),
    };

    when(
      () => client.post(
        path,
        data: data,
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'events': [...events.map((it) => it.toJson())],
        },
      ),
    );

    final res = await generalApi.sync(cids, lastSyncAt);

    expect(res, isNotNull);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('searchAll sends only the query when no options are given', () async {
    const path = '/search/all';

    when(
      () => client.post(
        path,
        data: {'query': 'mateo'},
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => successResponse(path, data: <String, Object?>{}));

    await generalApi.searchAll(const SearchAllQuery(text: 'mateo'));

    verify(
      () => client.post(
        path,
        data: {'query': 'mateo'},
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    verifyNoMoreInteractions(client);
  });

  test('searchAll sends every option it is given', () async {
    const path = '/search/all';
    final cancelToken = CancelToken();

    final data = {
      'query': 'mateo',
      'entities': ['users'],
      'limit': 30,
      'next': {'users': 'page-2'},
      'channels_match_member_names': true,
      'messages_include_members': true,
    };

    when(
      () => client.post(path, data: data, cancelToken: cancelToken),
    ).thenAnswer((_) async => successResponse(path, data: <String, Object?>{}));

    await generalApi.searchAll(
      const SearchAllQuery(
        text: 'mateo',
        entities: {SearchAllEntity.users},
        limit: 30,
        next: {SearchAllEntity.users: 'page-2'},
        channelsMatchMemberNames: true,
        messagesIncludeMembers: true,
      ),
      cancelToken: cancelToken,
    );

    verify(
      () => client.post(path, data: data, cancelToken: cancelToken),
    ).called(1);
    verifyNoMoreInteractions(client);
  });

  test('searchAll sends channelsMatchMemberNames', () async {
    const path = '/search/all';
    final data = {'query': 'mateo', 'channels_match_member_names': true};

    when(
      () => client.post(path, data: data),
    ).thenAnswer((_) async => successResponse(path, data: <String, Object?>{}));

    await generalApi.searchAll(const SearchAllQuery(text: 'mateo', channelsMatchMemberNames: true));

    verify(() => client.post(path, data: data)).called(1);
    verifyNoMoreInteractions(client);
  });

  test('searchAll sends messagesIncludeMembers', () async {
    const path = '/search/all';
    final data = {'query': 'mateo', 'messages_include_members': true};

    when(
      () => client.post(path, data: data),
    ).thenAnswer((_) async => successResponse(path, data: <String, Object?>{}));

    await generalApi.searchAll(const SearchAllQuery(text: 'mateo', messagesIncludeMembers: true));

    verify(() => client.post(path, data: data)).called(1);
    verifyNoMoreInteractions(client);
  });

  group('searchMessages', () {
    test(
      'should throw if `query` and `messageFilters` is not provided',
      () async {
        final filter = Filter.in_('cid', const ['test-cid-1', 'test-cid-2']);
        await expectLater(
          generalApi.searchMessages(filter),
          throwsA(isA<ArgumentError>()),
        );
      },
    );

    test(
      'should throw if `query` and `messageFilters` both are provided',
      () async {
        final filter = Filter.in_('cid', const ['test-cid-1', 'test-cid-2']);
        const query = 'test-query';
        final messageFilter = Filter.query('key', 'text');
        await expectLater(
          generalApi.searchMessages(
            filter,
            query: query,
            messageFilters: messageFilter,
          ),
          throwsA(isA<ArgumentError>()),
        );
      },
    );

    test(
      'should throw if `pagination.offset` and `sort` both are provided',
      () async {
        final filter = Filter.in_('cid', const ['test-cid-1', 'test-cid-2']);
        const sort = [SortOption.desc('test-field')];
        const pagination = PaginationParams(offset: 10);
        await expectLater(
          generalApi.searchMessages(
            filter,
            sort: sort,
            pagination: pagination,
          ),
          throwsA(isA<AssertionError>()),
        );
      },
    );

    test('should run successfully with `query`', () async {
      final filter = Filter.in_('cid', const ['test-cid-1', 'test-cid-2']);
      const query = 'test-query';
      const sort = [SortOption.desc('test-field')];
      const pagination = PaginationParams();

      const path = '/search';

      final payload = jsonEncode({
        'filter_conditions': filter,
        'sort': sort,
        'query': query,
        ...pagination.toJson(),
      });

      when(
        () => client.get(
          path,
          queryParameters: {
            'payload': payload,
          },
        ),
      ).thenAnswer((_) async => successResponse(path, data: {'results': []}));

      final res = await generalApi.searchMessages(
        filter,
        query: query,
        sort: sort,
        pagination: pagination,
      );

      expect(res, isNotNull);
      expect(res.results, isEmpty);

      verify(
        () => client.get(path, queryParameters: any(named: 'queryParameters')),
      ).called(1);
      verifyNoMoreInteractions(client);
    });

    test('should run successfully with `messageFilter`', () async {
      final filter = Filter.in_('cid', const ['test-cid-1', 'test-cid-2']);
      const sort = [SortOption.desc('test-field')];
      final messageFilter = Filter.query('key', 'text');
      const pagination = PaginationParams();

      const path = '/search';

      final payload = jsonEncode({
        'filter_conditions': filter,
        'sort': sort,
        'message_filter_conditions': messageFilter,
        ...pagination.toJson(),
      });

      when(
        () => client.get(
          path,
          queryParameters: {
            'payload': payload,
          },
        ),
      ).thenAnswer((_) async => successResponse(path, data: {'results': []}));

      final res = await generalApi.searchMessages(
        filter,
        messageFilters: messageFilter,
        sort: sort,
        pagination: pagination,
      );

      expect(res, isNotNull);
      expect(res.results, isEmpty);

      verify(
        () => client.get(path, queryParameters: any(named: 'queryParameters')),
      ).called(1);
      verifyNoMoreInteractions(client);
    });
  });

  group('queryMembers', () {
    test('with `channelId`', () async {
      const channelType = 'test-channel-type';
      const channelId = 'test-channel-id';
      final filter = Filter.in_('cid', const ['test-cid-1', 'test-cid-2']);
      const pagination = PaginationParams();
      const sort = [SortOption<Member>.desc('test-field')];

      const path = '/members';

      final members = List.generate(
        3,
        (index) => Member(userId: 'test-user-id=$index'),
      );

      final payload = jsonEncode({
        'type': channelType,
        'filter_conditions': filter,
        'id': channelId,
        'sort': sort,
        ...pagination.toJson(),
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
            'members': [...members.map((it) => it.toJson())],
          },
        ),
      );

      final res = await generalApi.queryMembers(
        channelType,
        channelId: channelId,
        filter: filter,
        pagination: pagination,
        sort: sort,
      );

      expect(res, isNotNull);
      expect(res.members.length, members.length);

      verify(
        () => client.get(path, queryParameters: any(named: 'queryParameters')),
      ).called(1);
      verifyNoMoreInteractions(client);
    });

    test('with `members`', () async {
      const channelType = 'test-channel-type';
      final filter = Filter.in_('cid', const ['test-cid-1', 'test-cid-2']);
      const pagination = PaginationParams();
      const sort = [SortOption<Member>.desc('test-field')];

      const path = '/members';

      final members = List.generate(
        3,
        (index) => Member(userId: 'test-user-id=$index'),
      );

      final payload = jsonEncode({
        'type': channelType,
        'filter_conditions': filter,
        'members': members,
        'sort': sort,
        ...pagination.toJson(),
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
            'members': [...members.map((it) => it.toJson())],
          },
        ),
      );

      final res = await generalApi.queryMembers(
        channelType,
        filter: filter,
        pagination: pagination,
        sort: sort,
        members: members,
      );

      expect(res, isNotNull);
      expect(res.members.length, members.length);

      verify(
        () => client.get(path, queryParameters: any(named: 'queryParameters')),
      ).called(1);
      verifyNoMoreInteractions(client);
    });
  });

  test('enrichUrl', () async {
    const path = '/og';
    const url = 'https://www.techyourchance.com/finite-state-machine-with-unit-tests-real-world-example';

    when(
      () => client.get(
        path,
        queryParameters: {'url': url},
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'type': 'image',
          'og_scrape_url': url,
          'author_name': 'TechYourChance',
          'title': 'Finite State Machine with Unit Tests: Real World Example',
        },
      ),
    );

    final res = await generalApi.enrichUrl(url);

    expect(res, isNotNull);
    expect(res.type, 'image');
    expect(res.ogScrapeUrl, url);
    expect(res.authorName, 'TechYourChance');
    expect(
      res.title,
      'Finite State Machine with Unit Tests: Real World Example',
    );

    verify(
      () => client.get(
        path,
        queryParameters: {'url': url},
      ),
    ).called(1);
    verifyNoMoreInteractions(client);
  });

  test('getAppSettings calls GET /app and parses response', () async {
    const path = '/app';
    final fixture = jsonFixture('app_settings.json');

    when(() => client.get(path)).thenAnswer(
      (_) async => successResponse(path, data: fixture),
    );

    final res = await generalApi.getAppSettings();

    expect(res, isNotNull);
    expect(res.app.name, 'test-app');
    expect(res.app.fileUploadConfig.sizeLimit, 10485760);
    expect(res.app.imageUploadConfig.sizeLimit, 5242880);
    expect(res.app.fileUploadConfig.allowedFileExtensions, ['.csv', '.pdf']);

    verify(() => client.get(path)).called(1);
    verifyNoMoreInteractions(client);
  });
}

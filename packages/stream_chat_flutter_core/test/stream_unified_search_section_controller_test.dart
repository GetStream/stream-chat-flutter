// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'mocks.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(const SearchAllQuery(text: 'fallback'));
  });

  test('starts from the results the search already has', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));

      final users = search.createUsersController();
      addTearDown(users.dispose);

      expect(users.value.asSuccess.items.map((it) => it.id), ['mateo']);
      expect(users.value.asSuccess.nextPageKey, 'page-2');
    });
  });

  test('does not search again on its first load', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));
      final queries = recordQueries(client, (_) async => response(users: usersPage(['matthew'])));
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.doInitialLoad());
      async.flushMicrotasks();

      expect(queries, isEmpty);
    });
  });

  test('loads the first page when created before the search returned', () {
    fakeAsync((async) {
      final client = MockClient();
      recordQueries(client, (_) async => response(users: usersPage(['mateo'])));
      final search = StreamUnifiedSearchController(
        client: client,
        options: const StreamUnifiedSearchOptions(sections: {.users}),
      );
      addTearDown(search.dispose);
      search.search('mateo');
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.doInitialLoad());
      async.flushMicrotasks();

      expect(users.value.asSuccess.items.map((it) => it.id), ['mateo']);
    });
  });

  test('loads the first page again when the section had failed', () {
    fakeAsync((async) {
      final client = MockClient();
      const timeout = SearchAllSectionError(code: .backendTimeout);
      final search = searchFor(client, async, firstPage: const SearchAllSection(error: timeout));
      final queries = recordQueries(client, (_) async => response(users: usersPage(['mateo'])));
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.doInitialLoad());
      async.flushMicrotasks();

      expect(queries, hasLength(1));
    });
  });

  test('a messages controller starts from the messages the search found', () {
    fakeAsync((async) {
      final client = MockClient();
      final message = SearchMessageResult(
        message: Message(id: 'message-1', text: 'hi mateo'),
      );
      recordQueries(client, (_) async => SearchAllResponse()..messages = SearchAllSection(items: [message]));
      final search = StreamUnifiedSearchController(client: client);
      addTearDown(search.dispose);
      search.search('mateo');
      async.elapse(const Duration(milliseconds: 300));

      final messages = search.createMessagesController();
      addTearDown(messages.dispose);

      expect(messages.value.asSuccess.items.single.message.id, 'message-1');
    });
  });

  test('a channels controller starts from the channels the search found', () {
    fakeAsync((async) {
      final client = MockClient();
      final channel = ChannelState(channel: ChannelModel(cid: 'messaging:farewell'));
      recordQueries(client, (_) async => SearchAllResponse()..channels = SearchAllSection(items: [channel]));
      final search = StreamUnifiedSearchController(client: client);
      addTearDown(search.dispose);
      search.search('mateo');
      async.elapse(const Duration(milliseconds: 300));

      final channels = search.createChannelsController();
      addTearDown(channels.dispose);

      expect(channels.value.asSuccess.items.single.channel?.cid, 'messaging:farewell');
    });
  });

  test('createSectionController pages through the section it is given', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));
      final queries = recordQueries(client, (_) async => response(users: usersPage(['matthew'])));

      final users = search.createSectionController(.users);
      addTearDown(users.dispose);
      unawaited(users.loadMore('page-2'));
      async.flushMicrotasks();

      expect(queries.single.entities, {SearchAllEntity.users});
      expect(users.value.asSuccess.items, hasLength(2));
    });
  });

  test('createSectionController throws for a section it cannot page through', () {
    fakeAsync((async) {
      final search = searchFor(MockClient(), async, firstPage: usersPage(['mateo']));

      expect(() => search.createSectionController(const SearchAllEntity('files')), throwsArgumentError);
    });
  });

  test('loadMore asks for the next page of its section alone', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(
        client,
        async,
        firstPage: usersPage(['mateo'], next: 'page-2'),
        options: const StreamUnifiedSearchOptions(sections: {.users}, pageSize: 20),
      );
      final queries = recordQueries(client, (_) async => response(users: usersPage(['matthew'])));
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.loadMore('page-2'));
      async.flushMicrotasks();

      expect(queries.single.text, 'mateo');
      expect(queries.single.entities, {SearchAllEntity.users});
      expect(queries.single.limit, 20);
      expect(queries.single.next, {SearchAllEntity.users: 'page-2'});
    });
  });

  test('loadMore adds the next page after the loaded results', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));
      recordQueries(client, (_) async => response(users: usersPage(['matthew'])));
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.loadMore('page-2'));
      async.flushMicrotasks();

      expect(users.value.asSuccess.items.map((it) => it.id), ['mateo', 'matthew']);
    });
  });

  test('loadMore drops results that are already loaded', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));
      recordQueries(client, (_) async => response(users: usersPage(['mateo', 'matthew'])));
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.loadMore('page-2'));
      async.flushMicrotasks();

      expect(users.value.asSuccess.items.map((it) => it.id), ['mateo', 'matthew']);
    });
  });

  test('loadMore has no next page after the last one', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));
      recordQueries(client, (_) async => response(users: usersPage(['matthew'])));
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.loadMore('page-2'));
      async.flushMicrotasks();

      expect(users.value.hasNextPage, isFalse);
    });
  });

  test('loadMore keeps the loaded results when the page fails', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));
      recordQueries(client, (_) => Future.error(StreamChatNetworkError(ChatErrorCode.internalSystemError)));
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.loadMore('page-2'));
      async.flushMicrotasks();

      expect(users.value.asSuccess.items.map((it) => it.id), ['mateo']);
    });
  });

  test('loadMore holds the error when the page fails', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));
      final error = StreamChatNetworkError(ChatErrorCode.internalSystemError);
      recordQueries(client, (_) => Future.error(error));
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.loadMore('page-2'));
      async.flushMicrotasks();

      expect(users.value.asSuccess.error, error);
    });
  });

  test('loadMore holds an error when the section of the page failed', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));
      recordQueries(client, (_) async {
        const timeout = SearchAllSectionError(code: .backendTimeout, message: 'timed out');
        return response(users: const SearchAllSection(error: timeout));
      });
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.loadMore('page-2'));
      async.flushMicrotasks();

      expect(
        users.value.asSuccess.error,
        const SearchAllSectionError(code: .backendTimeout, message: 'timed out'),
      );
    });
  });

  test('loadMore starts over when its cursor was rejected', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));
      recordQueries(client, (_) async {
        return response(
          users: SearchAllSection(items: [User(id: 'matthew')], isCursorRejected: true),
        );
      });
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.loadMore('page-2'));
      async.flushMicrotasks();

      expect(users.value.asSuccess.items.map((it) => it.id), ['matthew']);
    });
  });

  test('retry loads the failed page again', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));
      var attempt = 0;
      final queries = recordQueries(client, (_) {
        attempt += 1;
        if (attempt == 1) return Future.error(StreamChatNetworkError(ChatErrorCode.internalSystemError));
        return Future.value(response(users: usersPage(['matthew'])));
      });
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.loadMore('page-2'));
      async.flushMicrotasks();
      unawaited(users.retry());
      async.flushMicrotasks();

      expect(queries.last.next, {SearchAllEntity.users: 'page-2'});
      expect(users.value.asSuccess.items.map((it) => it.id), ['mateo', 'matthew']);
    });
  });

  test('refresh loads the first page of its section again', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));
      final queries = recordQueries(client, (_) async => response(users: usersPage(['matthew'])));
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.refresh());
      async.flushMicrotasks();

      expect(queries.single.next, isNull);
      expect(users.value.asSuccess.items.map((it) => it.id), ['matthew']);
    });
  });

  test('dispose cancels the page being loaded', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));
      final tokens = <CancelToken?>[];
      when(
        () => client.searchAll(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((invocation) {
        tokens.add(invocation.namedArguments[#cancelToken] as CancelToken?);
        return Completer<SearchAllResponse>().future;
      });
      final users = search.createUsersController();

      unawaited(users.loadMore('page-2'));
      users.dispose();

      expect(tokens.single?.isCancelled, isTrue);
    });
  });

  test('holds the error when its first load fails as a whole', () {
    fakeAsync((async) {
      final client = MockClient();
      const timeout = SearchAllSectionError(code: .backendTimeout);
      final search = searchFor(client, async, firstPage: const SearchAllSection(error: timeout));
      final error = StreamChatNetworkError(ChatErrorCode.internalSystemError);
      when(
        () => client.searchAll(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) => Future.error(error));
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.doInitialLoad());
      async.flushMicrotasks();

      expect(users.value, PagedValue<String, User>.error(error));
    });
  });

  test('holds an error when the section of its first load failed', () {
    fakeAsync((async) {
      final client = MockClient();
      const timeout = SearchAllSectionError(code: .backendTimeout, message: 'timed out');
      final search = searchFor(client, async, firstPage: const SearchAllSection(error: timeout));
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.doInitialLoad());
      async.flushMicrotasks();

      expect(users.value, const PagedValue<String, User>.error(timeout));
    });
  });

  test('holds an error when its first load throws something unexpected', () {
    fakeAsync((async) {
      final client = MockClient();
      const timeout = SearchAllSectionError(code: .backendTimeout);
      final search = searchFor(client, async, firstPage: const SearchAllSection(error: timeout));
      recordQueries(client, (_) async => throw const FormatException('unreadable'));
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.doInitialLoad());
      async.flushMicrotasks();

      const error = StreamChatError('FormatException: unreadable');
      expect(users.value, const PagedValue<String, User>.error(error));
    });
  });

  test('loadMore keeps the results when it throws something unexpected', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));
      recordQueries(client, (_) async => throw const FormatException('unreadable'));
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.loadMore('page-2'));
      async.flushMicrotasks();

      expect(users.value.asSuccess.items.map((it) => it.id), ['mateo']);
      expect(users.value.asSuccess.error, isA<StreamChatError>());
    });
  });

  test('keeps to its query after the searched query changes', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));
      final users = search.createUsersController();
      addTearDown(users.dispose);

      search.search('marco');
      final queries = recordQueries(client, (_) async => response(users: usersPage(['matthew'])));
      unawaited(users.loadMore('page-2'));
      async.flushMicrotasks();

      expect(queries.single.text, 'mateo');
    });
  });

  test('refresh drops a page requested before it', () {
    fakeAsync((async) {
      final client = MockClient();
      final search = searchFor(client, async, firstPage: usersPage(['mateo'], next: 'page-2'));
      final page = Completer<SearchAllResponse>();
      recordQueries(client, (query) {
        if (query.next != null) return page.future;
        return Future.value(response(users: usersPage(['matthew'])));
      });
      final users = search.createUsersController();
      addTearDown(users.dispose);

      unawaited(users.loadMore('page-2'));
      unawaited(users.refresh());
      async.flushMicrotasks();
      page.complete(response(users: usersPage(['marco'])));
      async.flushMicrotasks();

      expect(users.value.asSuccess.items.map((it) => it.id), ['matthew']);
    });
  });
}

// A search for 'mateo' whose first page of users is [firstPage].
StreamUnifiedSearchController searchFor(
  MockClient client,
  FakeAsync async, {
  required SearchAllSection<User> firstPage,
  StreamUnifiedSearchOptions options = const StreamUnifiedSearchOptions(sections: {.users}),
}) {
  recordQueries(client, (_) async => response(users: firstPage));
  final search = StreamUnifiedSearchController(client: client, options: options);
  addTearDown(search.dispose);

  search.search('mateo');
  async.elapse(const Duration(milliseconds: 300));
  return search;
}

// Answers every search with [answer], and records each query it was asked.
List<SearchAllQuery> recordQueries(
  MockClient client,
  Future<SearchAllResponse> Function(SearchAllQuery query) answer,
) {
  final queries = <SearchAllQuery>[];
  when(
    () => client.searchAll(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((invocation) {
    final query = invocation.positionalArguments.single as SearchAllQuery;
    queries.add(query);
    return answer(query);
  });
  return queries;
}

SearchAllSection<User> usersPage(
  List<String> ids, {
  String? next,
}) {
  return SearchAllSection(
    items: [for (final id in ids) User(id: id)],
    next: next,
  );
}

SearchAllResponse response({SearchAllSection<User>? users}) => SearchAllResponse()..users = users;

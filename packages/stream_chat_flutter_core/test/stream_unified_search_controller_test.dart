// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'mocks.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(const SearchAllQuery(text: 'fallback'));
  });

  // Answers every search with [answer], and records each query it was asked.
  List<SearchAllQuery> stubSearch(
    MockClient client,
    Future<SearchAllResponse> Function(SearchAllQuery query, CancelToken? cancelToken) answer,
  ) {
    final queries = <SearchAllQuery>[];
    when(
      () => client.searchAll(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((invocation) {
      final query = invocation.positionalArguments.single as SearchAllQuery;
      queries.add(query);
      return answer(query, invocation.namedArguments[#cancelToken] as CancelToken?);
    });
    return queries;
  }

  SearchAllResponse response({
    SearchAllSection<GetMessageResponse>? messages,
    SearchAllSection<User>? users,
    SearchAllSection<ChannelState>? channels,
  }) {
    return SearchAllResponse()
      ..messages = messages
      ..users = users
      ..channels = channels;
  }

  StreamUnifiedSearchController buildController(
    MockClient client, {
    StreamUnifiedSearchOptions options = const StreamUnifiedSearchOptions(
      sections: {.users, .channels},
    ),
  }) {
    final controller = StreamUnifiedSearchController(client: client, options: options);
    addTearDown(controller.dispose);
    return controller;
  }

  test('searches for the text after a 300 ms pause', () {
    fakeAsync((async) {
      final client = MockClient();
      final queries = stubSearch(client, (_, _) async => response());
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 299));
      expect(queries, isEmpty);

      async.elapse(const Duration(milliseconds: 1));
      expect(queries.single.text, 'mateo');
    });
  });

  test('searches for what is typed into the text editing controller', () {
    fakeAsync((async) {
      final client = MockClient();
      final queries = stubSearch(client, (_, _) async => response());
      final controller = buildController(client);

      controller.textEditingController.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));

      expect(queries.single.text, 'mateo');
    });
  });

  test('waits 500 ms before searching for a text of two characters', () {
    fakeAsync((async) {
      final client = MockClient();
      final queries = stubSearch(client, (_, _) async => response());
      final controller = buildController(client);

      controller.text = 'ma';
      async.elapse(const Duration(milliseconds: 499));
      expect(queries, isEmpty);

      async.elapse(const Duration(milliseconds: 1));
      expect(queries.single.text, 'ma');
    });
  });

  test('searches the sections and settings of its options', () {
    fakeAsync((async) {
      final client = MockClient();
      final queries = stubSearch(client, (_, _) async => response());
      final controller = buildController(
        client,
        options: const StreamUnifiedSearchOptions(
          sections: {.users},
          channelsMatchMemberNames: true,
        ),
      );

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));

      expect(
        queries.single,
        const SearchAllQuery(
          text: 'mateo',
          entities: {.users},
          channelsMatchMemberNames: true,
          messagesIncludeMembers: true,
        ),
      );
    });
  });

  test('is loading as soon as the text changes', () {
    fakeAsync((async) {
      final client = MockClient();
      stubSearch(client, (_, _) async => response());
      final controller = buildController(client);

      controller.text = 'mateo';

      expect(controller.value, const StreamUnifiedSearchValue(text: 'mateo', isLoading: true));
    });
  });

  test('holds the sections the search returned', () {
    fakeAsync((async) {
      final client = MockClient();
      final users = SearchAllSection(
        items: [User(id: 'mateo')],
        next: 'page-2',
      );
      stubSearch(client, (_, _) async => response(users: users));
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));

      expect(
        controller.value.users,
        StreamUnifiedSearchSection(
          items: [User(id: 'mateo')],
          next: 'page-2',
        ),
      );
    });
  });

  test('searches for the trimmed text', () {
    fakeAsync((async) {
      final client = MockClient();
      final queries = stubSearch(client, (_, _) async => response());
      final controller = buildController(client);

      controller.text = '  mateo  ';
      async.elapse(const Duration(milliseconds: 300));

      expect(queries.single.text, 'mateo');
    });
  });

  test('does not search again when only surrounding spaces change', () {
    fakeAsync((async) {
      final client = MockClient();
      final queries = stubSearch(client, (_, _) async => response());
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));
      controller.text = 'mateo ';
      async.elapse(const Duration(milliseconds: 300));

      expect(queries, hasLength(1));
    });
  });

  test('searches for the first 80 characters of a longer text', () {
    fakeAsync((async) {
      final client = MockClient();
      final queries = stubSearch(client, (_, _) async => response());
      final controller = buildController(client);

      controller.text = 'a' * 81;
      async.elapse(const Duration(milliseconds: 300));

      expect(queries.single.text, 'a' * 80);
    });
  });

  test('clears the results when the text is cleared', () {
    fakeAsync((async) {
      final client = MockClient();
      stubSearch(client, (_, _) async => response());
      final controller = buildController(client);

      controller.text = 'mateo';
      controller.text = '';

      expect(controller.value, const StreamUnifiedSearchValue());
    });
  });

  test('does not search for a cleared text', () {
    fakeAsync((async) {
      final client = MockClient();
      final queries = stubSearch(client, (_, _) async => response());
      final controller = buildController(client);

      controller.text = 'mateo';
      controller.text = '';
      async.elapse(const Duration(milliseconds: 500));

      expect(queries, isEmpty);
    });
  });

  test('cancels the running search when the text changes', () {
    fakeAsync((async) {
      final client = MockClient();
      final tokens = <CancelToken?>[];
      stubSearch(client, (_, cancelToken) {
        tokens.add(cancelToken);
        return Completer<SearchAllResponse>().future;
      });
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));
      controller.text = 'mat';

      expect(tokens.single?.isCancelled, isTrue);
    });
  });

  test('ignores the results of a search the text has moved on from', () {
    fakeAsync((async) {
      final client = MockClient();
      final first = Completer<SearchAllResponse>();
      stubSearch(client, (query, _) {
        if (query.text == 'mateo') return first.future;
        return Future.value(
          response(
            users: SearchAllSection(items: [User(id: 'matthew')]),
          ),
        );
      });
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));
      controller.text = 'matt';
      async.elapse(const Duration(milliseconds: 300));
      first.complete(
        response(
          users: SearchAllSection(items: [User(id: 'mateo')]),
        ),
      );
      async.flushMicrotasks();

      expect(controller.value.users?.items.single.id, 'matthew');
    });
  });

  test('holds the error when the search fails as a whole', () {
    fakeAsync((async) {
      final client = MockClient();
      final error = StreamChatNetworkError(ChatErrorCode.internalSystemError);
      stubSearch(client, (_, _) => Future.error(error));
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));

      expect(controller.value, StreamUnifiedSearchValue(text: 'mateo', error: error));
    });
  });

  test('retry searches again right away', () {
    fakeAsync((async) {
      final client = MockClient();
      final queries = stubSearch(client, (_, _) async => response());
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));
      unawaited(controller.retry());
      async.flushMicrotasks();

      expect(queries, hasLength(2));
    });
  });

  test('retrySection searches that section alone from its first page', () {
    fakeAsync((async) {
      final client = MockClient();
      final queries = stubSearch(client, (_, _) async {
        const timeout = SearchAllSectionError(code: .backendTimeout);
        return response(users: const SearchAllSection(error: timeout));
      });
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));
      unawaited(controller.retrySection(SearchAllEntity.users));
      async.flushMicrotasks();

      expect(queries.last.entities, {SearchAllEntity.users});
      expect(queries.last.next, isNull);
    });
  });

  test('retrySection replaces the failed section', () {
    fakeAsync((async) {
      final client = MockClient();
      const timeout = SearchAllSectionError(code: .backendTimeout);
      final channels = SearchAllSection(
        items: [ChannelState(channel: ChannelModel(cid: 'messaging:general'))],
      );
      stubSearch(client, (query, _) async {
        if (query.entities?.length == 1) {
          return response(
            users: SearchAllSection(items: [User(id: 'mateo')]),
          );
        }
        return response(
          users: const SearchAllSection(error: timeout),
          channels: channels,
        );
      });
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));
      unawaited(controller.retrySection(SearchAllEntity.users));
      async.flushMicrotasks();

      expect(controller.value.users?.items.single.id, 'mateo');
    });
  });

  test('retrySection keeps the other sections', () {
    fakeAsync((async) {
      final client = MockClient();
      const timeout = SearchAllSectionError(code: .backendTimeout);
      final channels = SearchAllSection(
        items: [ChannelState(channel: ChannelModel(cid: 'messaging:general'))],
      );
      stubSearch(client, (query, _) async {
        if (query.entities?.length == 1) {
          return response(
            users: SearchAllSection(items: [User(id: 'mateo')]),
          );
        }
        return response(
          users: const SearchAllSection(error: timeout),
          channels: channels,
        );
      });
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));
      unawaited(controller.retrySection(SearchAllEntity.users));
      async.flushMicrotasks();

      expect(controller.value.channels?.items, hasLength(1));
    });
  });

  test('retrySection stops reloading when the retry fails as a whole', () {
    fakeAsync((async) {
      final client = MockClient();
      const timeout = SearchAllSectionError(code: .backendTimeout);
      stubSearch(client, (query, _) async {
        if (query.entities?.length == 1) throw StreamChatNetworkError(ChatErrorCode.internalSystemError);
        return response(users: const SearchAllSection(error: timeout));
      });
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));
      unawaited(controller.retrySection(SearchAllEntity.users));
      async.flushMicrotasks();

      expect(controller.value.users, const StreamUnifiedSearchSection<User>(error: timeout));
    });
  });

  test('dispose cancels the running search', () {
    fakeAsync((async) {
      final client = MockClient();
      final tokens = <CancelToken?>[];
      stubSearch(client, (_, cancelToken) {
        tokens.add(cancelToken);
        return Completer<SearchAllResponse>().future;
      });
      final controller = StreamUnifiedSearchController(client: client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));
      controller.dispose();

      expect(tokens.single?.isCancelled, isTrue);
    });
  });

  test('a section with results is visible', () {
    final section = StreamUnifiedSearchSection(items: [User(id: 'mateo')]);

    expect(section.isVisible, isTrue);
  });

  test('a section that failed with a retryable error is visible', () {
    const section = StreamUnifiedSearchSection<User>(
      error: SearchAllSectionError(code: .backendTimeout),
    );

    expect(section.isVisible, isTrue);
  });

  test('a section that cannot be searched in the app is not visible', () {
    const section = StreamUnifiedSearchSection<User>(
      error: SearchAllSectionError(code: .unsupported),
    );

    expect(section.isVisible, isFalse);
  });

  test('a search without a visible section has no results', () {
    const value = StreamUnifiedSearchValue(
      text: 'mateo',
      users: StreamUnifiedSearchSection(),
      channels: StreamUnifiedSearchSection(
        error: SearchAllSectionError(code: .unsupported),
      ),
    );

    expect(value.hasNoResults, isTrue);
  });

  test('a running search does not count as having no results', () {
    const value = StreamUnifiedSearchValue(text: 'mateo', isLoading: true);

    expect(value.hasNoResults, isFalse);
  });

  test('searches for the text it is created with', () {
    fakeAsync((async) {
      final client = MockClient();
      final queries = stubSearch(client, (_, _) async => response());
      final controller = StreamUnifiedSearchController(client: client, text: 'mateo');
      addTearDown(controller.dispose);

      async.elapse(const Duration(milliseconds: 300));

      expect(queries.single.text, 'mateo');
    });
  });

  test('counts the code points of an emoji towards the longest text', () {
    fakeAsync((async) {
      final client = MockClient();
      final queries = stubSearch(client, (_, _) async => response());
      final controller = buildController(client);

      controller.text = '👋🏽' * 41;
      async.elapse(const Duration(milliseconds: 300));

      expect(queries.single.text, '👋🏽' * 40);
    });
  });

  test('leaves out an emoji that only fits in part', () {
    fakeAsync((async) {
      final client = MockClient();
      final queries = stubSearch(client, (_, _) async => response());
      final controller = buildController(client);

      controller.text = '${'a' * 79}👋🏽';
      async.elapse(const Duration(milliseconds: 300));

      expect(queries.single.text, 'a' * 79);
    });
  });

  test('fails when the search throws something unexpected', () {
    fakeAsync((async) {
      final client = MockClient();
      stubSearch(client, (_, _) async => throw const FormatException('unreadable'));
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));

      expect(controller.value.isLoading, isFalse);
      expect(controller.value.error, isA<StreamChatError>());
    });
  });

  test('retrySection stops reloading when the search throws something unexpected', () {
    fakeAsync((async) {
      final client = MockClient();
      const timeout = SearchAllSectionError(code: .backendTimeout);
      stubSearch(client, (query, _) async {
        if (query.entities?.length == 1) throw const FormatException('unreadable');
        return response(users: const SearchAllSection(error: timeout));
      });
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));
      unawaited(controller.retrySection(SearchAllEntity.users));
      async.flushMicrotasks();

      expect(controller.value.users?.isReloading, isFalse);
    });
  });

  test('searches channels and messages unless told otherwise', () {
    fakeAsync((async) {
      final client = MockClient();
      final queries = stubSearch(client, (_, _) async => response());
      final controller = buildController(client, options: const StreamUnifiedSearchOptions());

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));

      expect(queries.single.entities, {SearchAllEntity.channels, SearchAllEntity.messages});
    });
  });

  test('puts the caret after a text that is set', () {
    final controller = buildController(MockClient());

    controller.text = 'mateo';

    expect(controller.textEditingController.selection, const TextSelection.collapsed(offset: 5));
  });

  test('cannot page through the results of an empty search', () {
    final controller = buildController(MockClient());

    expect(controller.createUsersController, throwsAssertionError);
  });

  test('retry does nothing while the text is empty', () {
    fakeAsync((async) {
      final client = MockClient();
      final queries = stubSearch(client, (_, _) async => response());
      final controller = buildController(client);

      unawaited(controller.retry());
      async.flushMicrotasks();

      expect(queries, isEmpty);
    });
  });

  test('retrySection marks the section as reloading while it runs', () {
    fakeAsync((async) {
      final client = MockClient();
      const timeout = SearchAllSectionError(code: .backendTimeout);
      stubSearch(client, (query, _) {
        if (query.entities?.length == 1) return Completer<SearchAllResponse>().future;
        return Future.value(response(users: const SearchAllSection(error: timeout)));
      });
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));
      unawaited(controller.retrySection(SearchAllEntity.users));
      async.flushMicrotasks();

      expect(controller.value.users?.isReloading, isTrue);
    });
  });

  test('retrySection does nothing while the section is reloading', () {
    fakeAsync((async) {
      final client = MockClient();
      const timeout = SearchAllSectionError(code: .backendTimeout);
      final queries = stubSearch(client, (query, _) {
        if (query.entities?.length == 1) return Completer<SearchAllResponse>().future;
        return Future.value(response(users: const SearchAllSection(error: timeout)));
      });
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));
      unawaited(controller.retrySection(SearchAllEntity.users));
      unawaited(controller.retrySection(SearchAllEntity.users));
      async.flushMicrotasks();

      expect(queries, hasLength(2));
    });
  });

  test('retrySection drops its results once the text has changed', () {
    fakeAsync((async) {
      final client = MockClient();
      const timeout = SearchAllSectionError(code: .backendTimeout);
      final retried = Completer<SearchAllResponse>();
      stubSearch(client, (query, _) {
        if (query.entities?.length == 1) return retried.future;
        return Future.value(response(users: const SearchAllSection(error: timeout)));
      });
      final controller = buildController(client);

      controller.text = 'mateo';
      async.elapse(const Duration(milliseconds: 300));
      unawaited(controller.retrySection(SearchAllEntity.users));
      controller.text = 'marco';
      retried.complete(
        response(
          users: SearchAllSection(items: [User(id: 'mateo')]),
        ),
      );
      async.flushMicrotasks();

      expect(controller.value.users, isNull);
    });
  });

  test('a search that failed as a whole does not count as having no results', () {
    final value = StreamUnifiedSearchValue(
      text: 'mateo',
      error: StreamChatNetworkError(ChatErrorCode.internalSystemError),
    );

    expect(value.hasNoResults, isFalse);
  });
}

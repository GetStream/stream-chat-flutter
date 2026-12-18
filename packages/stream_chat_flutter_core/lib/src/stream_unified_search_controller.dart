import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:stream_chat/stream_chat.dart';

import 'search_debouncer.dart';

/// Settings of a unified search, fixed for the life of its controller.
///
/// See also:
///
///  * [StreamUnifiedSearchController], which runs the search with these.
@immutable
final class StreamUnifiedSearchOptions extends Equatable {
  /// Creates options for a unified search.
  const StreamUnifiedSearchOptions({
    this.sections = const [SearchAllEntity.channels, SearchAllEntity.messages],
    this.pageSize = 30,
    this.channelsMatchMemberNames = false,
    this.messagesIncludeMembers = true,
  });

  /// The kinds of result to search for, in the order to list them.
  ///
  /// Users are searched only when [SearchAllEntity.users] is included.
  final List<SearchAllEntity> sections;

  /// The number of results asked for each time a section loads more.
  ///
  /// Must be from 1 to 30. The first page of each section holds 10.
  final int pageSize;

  /// Whether channels also match by the names of their members.
  ///
  /// A channel matches when one of its members' names starts with the search
  /// text, the current user's included. This finds channels that have no
  /// name, such as a direct conversation.
  final bool channelsMatchMemberNames;

  /// Whether the channel of each matching message comes with its members.
  ///
  /// At most four of them are included, enough to draw the channel's avatar.
  final bool messagesIncludeMembers;

  /// Returns a copy with the given fields replaced.
  StreamUnifiedSearchOptions copyWith({
    List<SearchAllEntity>? sections,
    int? pageSize,
    bool? channelsMatchMemberNames,
    bool? messagesIncludeMembers,
  }) {
    return StreamUnifiedSearchOptions(
      sections: sections ?? this.sections,
      pageSize: pageSize ?? this.pageSize,
      channelsMatchMemberNames: channelsMatchMemberNames ?? this.channelsMatchMemberNames,
      messagesIncludeMembers: messagesIncludeMembers ?? this.messagesIncludeMembers,
    );
  }

  @override
  List<Object?> get props => [sections, pageSize, channelsMatchMemberNames, messagesIncludeMembers];
}

/// The current state of a unified search for one text.
///
/// Each section is null until the search returns, and stays null for a kind
/// of result that is not in [StreamUnifiedSearchOptions.sections].
///
/// See also:
///
///  * [StreamUnifiedSearchController.results], which holds the current value.
///  * [StreamUnifiedSearchSection], which holds the results of one kind.
@immutable
final class StreamUnifiedSearchValue extends Equatable {
  /// Creates the results of a unified search.
  const StreamUnifiedSearchValue({
    this.text = '',
    this.isLoading = false,
    this.error,
    this.messages,
    this.users,
    this.channels,
  });

  /// The searched text, or empty when nothing is searched.
  ///
  /// This is the controller's text, trimmed and cut to
  /// [StreamUnifiedSearchController.maxTextLength] characters.
  final String text;

  /// Whether the search for [text] is running.
  final bool isLoading;

  /// Why the search for [text] failed as a whole, or null when it did not.
  ///
  /// A failure of one section is held by that section instead.
  final StreamChatError? error;

  /// The messages that matched, each with the channel it was sent in.
  final StreamUnifiedSearchSection<GetMessageResponse>? messages;

  /// The users that matched.
  final StreamUnifiedSearchSection<User>? users;

  /// The channels that matched.
  final StreamUnifiedSearchSection<ChannelState>? channels;

  /// The section holding the results of [entity], or null if there is none.
  StreamUnifiedSearchSection<Object?>? section(SearchAllEntity entity) {
    return switch (entity) {
      SearchAllEntity.messages => messages,
      SearchAllEntity.users => users,
      SearchAllEntity.channels => channels,
      _ => null,
    };
  }

  /// Whether the search for [text] returned and no section is visible.
  ///
  /// False while the search runs and when it failed as a whole.
  bool get hasNoResults {
    if (text.isEmpty || isLoading || error != null) return false;
    if (messages?.isVisible ?? false) return false;
    if (users?.isVisible ?? false) return false;
    return !(channels?.isVisible ?? false);
  }

  StreamUnifiedSearchValue _copyWith({
    StreamUnifiedSearchSection<GetMessageResponse>? messages,
    StreamUnifiedSearchSection<User>? users,
    StreamUnifiedSearchSection<ChannelState>? channels,
  }) {
    return StreamUnifiedSearchValue(
      text: text,
      isLoading: isLoading,
      error: error,
      messages: messages ?? this.messages,
      users: users ?? this.users,
      channels: channels ?? this.channels,
    );
  }

  @override
  List<Object?> get props => [text, isLoading, error, messages, users, channels];
}

/// One kind of result in a [StreamUnifiedSearchValue], with its paging state.
@immutable
final class StreamUnifiedSearchSection<T> extends Equatable {
  /// Creates a section of unified search results.
  const StreamUnifiedSearchSection({
    this.items = const [],
    this.next,
    this.error,
    this.isReloading = false,
    this.isLoadingMore = false,
    this.isLoadMoreFailed = false,
  });

  /// The results loaded so far, in the order the search ranked them.
  final List<T> items;

  /// The cursor of the next page, or null when every result is loaded.
  final String? next;

  /// Why this section failed, or null when it did not.
  final SearchAllSectionError? error;

  /// Whether this section alone is being searched again.
  final bool isReloading;

  /// Whether the next page of this section is loading.
  final bool isLoadingMore;

  /// Whether the last attempt to load the next page failed.
  ///
  /// The results loaded before it are kept.
  final bool isLoadMoreFailed;

  /// Whether more results can be loaded.
  bool get hasMore => next != null;

  /// Whether this section has results or an error worth showing.
  ///
  /// A section with [SearchAllErrorCode.unsupported] can't be searched in this
  /// app and is never visible.
  bool get isVisible {
    if (items.isNotEmpty) return true;
    final error = this.error;
    return error != null && error.code != SearchAllErrorCode.unsupported;
  }

  StreamUnifiedSearchSection<T> _copyWith({
    List<T>? items,
    String? Function()? next,
    SearchAllSectionError? Function()? error,
    bool? isReloading,
    bool? isLoadingMore,
    bool? isLoadMoreFailed,
  }) {
    return StreamUnifiedSearchSection(
      items: items ?? this.items,
      next: next != null ? next() : this.next,
      error: error != null ? error() : this.error,
      isReloading: isReloading ?? this.isReloading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isLoadMoreFailed: isLoadMoreFailed ?? this.isLoadMoreFailed,
    );
  }

  @override
  List<Object?> get props => [items, next, error, isReloading, isLoadingMore, isLoadMoreFailed];
}

/// A controller for a unified search over messages, users and channels.
///
/// The controller is the search text: changing [text] searches for it after a
/// short pause, so a text field driven by this controller searches as the user
/// types. The results are in [results].
///
/// Only the latest search counts. Changing the text abandons the search still
/// running, and its results never replace newer ones.
///
/// ```dart
/// final controller = StreamUnifiedSearchController(client: client);
///
/// TextField(controller: controller);
///
/// ValueListenableBuilder(
///   valueListenable: controller.results,
///   builder: (context, results, _) => …,
/// );
/// ```
///
/// The controller belongs to whoever creates it, who is responsible for
/// calling [dispose]. Disposing it abandons any running search and disposes
/// [results].
///
/// See also:
///
///  * [StreamUnifiedSearchOptions], which shapes every search it runs.
///  * [StreamUnifiedSearchValue], which holds the results.
class StreamUnifiedSearchController extends TextEditingController {
  /// Creates a controller that searches with [client].
  ///
  /// A non-empty initial [text] is searched for as if it had just been typed.
  StreamUnifiedSearchController({
    required this.client,
    this.options = const StreamUnifiedSearchOptions(),
    super.text,
  }) : assert(options.sections.isNotEmpty, 'StreamUnifiedSearchOptions.sections must not be empty.'),
       assert(
         options.pageSize >= 1 && options.pageSize <= 30,
         'StreamUnifiedSearchOptions.pageSize must be between 1 and 30, got ${options.pageSize}.',
       ) {
    _debouncer = SearchDebouncer(_search);
    addListener(_onTextChanged);
    _onTextChanged();
  }

  /// The longest text, in characters, that is searched for.
  ///
  /// Anything past it is left out of the search.
  static const int maxTextLength = 80;

  /// The client the search runs with.
  final StreamChatClient client;

  /// The settings every search of this controller runs with.
  final StreamUnifiedSearchOptions options;

  /// The results of the search for the current [text].
  ///
  /// Marked as loading as soon as the text changes, and updated again when
  /// the search returns or fails.
  ValueListenable<StreamUnifiedSearchValue> get results => _results;
  final _results = ValueNotifier(const StreamUnifiedSearchValue());

  late final SearchDebouncer _debouncer;

  // Bumped whenever the searched text changes, so work started for an older
  // text can tell its results are no longer wanted.
  int _generation = 0;

  // The text the current results are for, or about to be.
  String _searchedText = '';

  final _cancelTokens = <CancelToken>{};

  /// Searches for the current [text] again, right away.
  ///
  /// Meant for when the search failed as a whole; every section starts over
  /// from its first page. Does nothing while the text is empty.
  Future<void> retry() {
    if (_searchedText.isEmpty) return Future.value();

    _restart();
    _debouncer.cancel();
    return _search();
  }

  /// Searches the [section] alone again, from its first page.
  ///
  /// Meant for when that section failed; the other sections are kept as they
  /// are. Does nothing while the section is already reloading, and leaves it
  /// unchanged if the retry fails as a whole.
  Future<void> retrySection(SearchAllEntity section) async {
    final current = _results.value.section(section);
    if (current == null || current.isReloading) return;

    final generation = _generation;
    _setSectionState(section, isReloading: true);

    final response = await _runQuery(_queryFor({section}));
    if (generation != _generation) return;

    if (response == null) return _setSectionState(section, isReloading: false);
    if (response.section(section) == null) return _setSectionState(section, isReloading: false);

    final value = _results.value;
    _results.value = switch (section) {
      SearchAllEntity.messages => value._copyWith(messages: response.messages?.toSearchSection()),
      SearchAllEntity.users => value._copyWith(users: response.users?.toSearchSection()),
      SearchAllEntity.channels => value._copyWith(channels: response.channels?.toSearchSection()),
      _ => value,
    };
  }

  /// Loads the next page of [section] and adds it after the loaded results.
  ///
  /// Does nothing when the section has no more results or is already loading
  /// or reloading. If the page fails, the loaded results are kept and
  /// [StreamUnifiedSearchSection.isLoadMoreFailed] is set.
  Future<void> loadMore(SearchAllEntity section) async {
    final current = _results.value.section(section);
    if (current == null || current.isLoadingMore || current.isReloading) return;

    final next = current.next;
    if (next == null) return;

    final generation = _generation;
    _setSectionState(section, isLoadingMore: true, isLoadMoreFailed: false);

    final query = _queryFor({section}, limit: options.pageSize, next: {section: next});
    final response = await _runQuery(query);
    if (generation != _generation) return;

    final failed = response == null || response.sectionError(section) != null;
    if (failed) return _setSectionState(section, isLoadingMore: false, isLoadMoreFailed: true);

    final value = _results.value;
    _results.value = switch (section) {
      SearchAllEntity.messages => value._copyWith(
        messages: value.messages?.withPage(response.messages, keyOf: (it) => it.message.id),
      ),
      SearchAllEntity.users => value._copyWith(
        users: value.users?.withPage(response.users, keyOf: (it) => it.id),
      ),
      SearchAllEntity.channels => value._copyWith(
        channels: value.channels?.withPage(response.channels, keyOf: (it) => it.channel?.cid),
      ),
      _ => value,
    };
  }

  /// Finds the current user's existing direct conversation with [user].
  ///
  /// Returns null when the two have no direct conversation yet, or when no
  /// user is connected. Throws a [StreamChatError] when the lookup fails, for
  /// example while offline.
  Future<Channel?> findDirectChannel(User user) async {
    final currentUserId = client.state.currentUser?.id;
    if (currentUserId == null) return null;

    final channels = await client.queryChannelsOnline(
      filter: Filter.raw(
        value: {
          'distinct': true,
          'members': [currentUserId, user.id],
        },
      ),
      paginationParams: const PaginationParams(limit: 1),
      messageLimit: 0,
      watch: false,
      presence: false,
    );

    return channels.firstOrNull;
  }

  void _onTextChanged() {
    final searchedText = _normalize(text);
    if (searchedText == _searchedText) return;

    _searchedText = searchedText;
    _restart();

    if (searchedText.isEmpty) {
      _debouncer.cancel();
      _results.value = const StreamUnifiedSearchValue();
      return;
    }

    _results.value = StreamUnifiedSearchValue(text: searchedText, isLoading: true);
    _debouncer(searchedText.length);
  }

  // Abandons everything started for the previous text.
  void _restart() {
    _generation += 1;
    for (final token in _cancelTokens) {
      token.cancel();
    }
    _cancelTokens.clear();
  }

  Future<void> _search() async {
    final generation = _generation;
    final searchedText = _searchedText;
    _results.value = StreamUnifiedSearchValue(text: searchedText, isLoading: true);

    final query = _queryFor(options.sections.toSet());

    final cancelToken = CancelToken();
    _cancelTokens.add(cancelToken);

    try {
      final response = await client.searchAll(query, cancelToken: cancelToken);
      if (generation != _generation) return;

      _results.value = StreamUnifiedSearchValue(
        text: searchedText,
        messages: response.messages?.toSearchSection(),
        users: response.users?.toSearchSection(),
        channels: response.channels?.toSearchSection(),
      );
    } on StreamChatError catch (error) {
      if (generation != _generation) return;
      _results.value = StreamUnifiedSearchValue(text: searchedText, error: error);
    } finally {
      _cancelTokens.remove(cancelToken);
    }
  }

  SearchAllQuery _queryFor(
    Set<SearchAllEntity> entities, {
    int? limit,
    Map<SearchAllEntity, String>? next,
  }) {
    return SearchAllQuery(
      text: _searchedText,
      entities: entities,
      limit: limit,
      next: next,
      channelsMatchMemberNames: options.channelsMatchMemberNames,
      messagesIncludeMembers: options.messagesIncludeMembers,
    );
  }

  // Runs a search for one section, or returns null when it failed as a whole.
  Future<SearchAllResponse?> _runQuery(SearchAllQuery query) async {
    final cancelToken = CancelToken();
    _cancelTokens.add(cancelToken);

    try {
      return await client.searchAll(query, cancelToken: cancelToken);
    } on StreamChatError {
      return null;
    } finally {
      _cancelTokens.remove(cancelToken);
    }
  }

  void _setSectionState(
    SearchAllEntity section, {
    bool? isReloading,
    bool? isLoadingMore,
    bool? isLoadMoreFailed,
  }) {
    StreamUnifiedSearchSection<T>? update<T>(StreamUnifiedSearchSection<T>? it) {
      return it?._copyWith(
        isReloading: isReloading,
        isLoadingMore: isLoadingMore,
        isLoadMoreFailed: isLoadMoreFailed,
      );
    }

    final value = _results.value;
    _results.value = switch (section) {
      SearchAllEntity.messages => value._copyWith(messages: update(value.messages)),
      SearchAllEntity.users => value._copyWith(users: update(value.users)),
      SearchAllEntity.channels => value._copyWith(channels: update(value.channels)),
      _ => value,
    };
  }

  @override
  void dispose() {
    removeListener(_onTextChanged);
    _debouncer.cancel();
    _restart();
    _results.dispose();
    super.dispose();
  }
}

String _normalize(String text) {
  final trimmed = text.trim();
  final runes = trimmed.runes;
  if (runes.length <= StreamUnifiedSearchController.maxTextLength) return trimmed;
  return String.fromCharCodes(runes.take(StreamUnifiedSearchController.maxTextLength)).trimRight();
}

extension on SearchAllResponse {
  /// The section holding the results of [entity], or null if there is none.
  SearchAllSection<Object?>? section(SearchAllEntity entity) {
    return switch (entity) {
      SearchAllEntity.messages => messages,
      SearchAllEntity.users => users,
      SearchAllEntity.channels => channels,
      _ => null,
    };
  }

  /// Why the section holding the results of [entity] failed, or null.
  SearchAllSectionError? sectionError(SearchAllEntity entity) => section(entity)?.error;
}

extension<T> on SearchAllSection<T> {
  /// This section as the controller holds it, before anything is loaded on.
  StreamUnifiedSearchSection<T> toSearchSection() {
    return StreamUnifiedSearchSection(items: items, next: next, error: error);
  }
}

extension<T> on StreamUnifiedSearchSection<T> {
  /// Adds the next [page] after the loaded results.
  ///
  /// Drops any result that is already loaded. A page whose cursor was rejected
  /// starts the section over instead.
  StreamUnifiedSearchSection<T> withPage(
    SearchAllSection<T>? page, {
    required Object? Function(T item) keyOf,
  }) {
    if (page == null) return _copyWith(isLoadingMore: false);
    if (page.isCursorRejected) return page.toSearchSection();

    final seen = {...items.map(keyOf)};
    return _copyWith(
      items: [...items, ...page.items.where((it) => seen.add(keyOf(it)))],
      next: () => page.next,
      isLoadingMore: false,
      isLoadMoreFailed: false,
    );
  }
}

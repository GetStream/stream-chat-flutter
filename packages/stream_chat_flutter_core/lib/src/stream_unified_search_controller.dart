import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:stream_chat/stream_chat.dart';

import 'paged_value_notifier.dart';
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
    this.sections = const {SearchAllEntity.channels, SearchAllEntity.messages},
    this.pageSize = 30,
    this.channelsMatchMemberNames = false,
    this.messagesIncludeMembers = true,
  });

  /// The kinds of result to search for.
  ///
  /// Must not be empty. Defaults to channels and messages.
  final Set<SearchAllEntity> sections;

  /// The number of results in each page a section controller loads.
  ///
  /// Must be from 1 to 30, and defaults to 30. The first results in a
  /// [StreamUnifiedSearchValue] are not affected. There are at most 10 of them
  /// per section.
  final int pageSize;

  /// Whether channels also match by the names of their members.
  ///
  /// A channel matches when one of its members' names starts with the search
  /// text, the current user's included. This finds channels that have no
  /// name, such as a direct conversation. Defaults to false.
  final bool channelsMatchMemberNames;

  /// Whether the channel of each matching message comes with its members.
  ///
  /// At most four members are included per channel. Defaults to true.
  final bool messagesIncludeMembers;

  /// Returns a copy with the given fields replaced.
  StreamUnifiedSearchOptions copyWith({
    Set<SearchAllEntity>? sections,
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
///  * [StreamUnifiedSearchController], whose value this is.
///  * [StreamUnifiedSearchSection], which holds the results of one kind.
@immutable
final class StreamUnifiedSearchValue extends Equatable {
  /// Creates the state of a unified search.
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
  /// [StreamUnifiedSearchController.maxTextLength].
  final String text;

  /// Whether the search for [text] has yet to return.
  ///
  /// True from the moment the text changes, including the pause before the
  /// search runs.
  final bool isLoading;

  /// The error that failed the whole search for [text], or null if none did.
  ///
  /// A failure of one section is held by that section instead.
  final StreamChatError? error;

  /// The first messages that matched, each with the channel it was sent in.
  final StreamUnifiedSearchSection<GetMessageResponse>? messages;

  /// The first users that matched.
  final StreamUnifiedSearchSection<User>? users;

  /// The first channels that matched.
  final StreamUnifiedSearchSection<ChannelState>? channels;

  /// The section holding the results of [entity], or null if there is none.
  StreamUnifiedSearchSection<Object?>? section(SearchAllEntity entity) {
    return switch (entity) {
      .messages => messages,
      .users => users,
      .channels => channels,
      _ => null,
    };
  }

  /// Whether the search for [text] returned and no section is visible.
  ///
  /// False while the text is empty, while the search runs and when it failed
  /// as a whole.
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

/// The first results of one [SearchAllEntity] in a [StreamUnifiedSearchValue].
///
/// See also:
///
///  * [StreamUnifiedSearchSectionController], which loads the rest.
@immutable
final class StreamUnifiedSearchSection<T> extends Equatable {
  /// Creates the first results of one kind.
  const StreamUnifiedSearchSection({
    this.items = const [],
    this.next,
    this.error,
    this.isReloading = false,
  });

  /// The results, in the order the search ranked them.
  final List<T> items;

  /// The cursor of the next page, or null when every result is here.
  final String? next;

  /// The error that failed this section, or null if it did not fail.
  final SearchAllSectionError? error;

  /// Whether this section alone is being searched again.
  final bool isReloading;

  /// Whether there are more results than [items].
  bool get hasMore => next != null;

  /// Whether this section has results or an error worth showing.
  ///
  /// A section with [SearchAllErrorCode.unsupported] can't be searched in this
  /// app and is never visible.
  bool get isVisible {
    if (items.isNotEmpty) return true;
    final error = this.error;
    return error != null && error.code != .unsupported;
  }

  @override
  List<Object?> get props => [items, next, error, isReloading];
}

/// A controller for a unified search over messages, users and channels.
///
/// The search follows the text of [textEditingController] and runs after a
/// short pause each time it changes. Only the latest text counts: a search
/// still running is abandoned, and its results never replace newer ones.
///
/// The first results of each section are in [value]; the rest of a section
/// loads through a [StreamUnifiedSearchSectionController].
///
/// ```dart
/// final controller = StreamUnifiedSearchController(client: client);
///
/// TextField(controller: controller.textEditingController);
///
/// ValueListenableBuilder(
///   valueListenable: controller,
///   builder: (context, search, _) {
///     return Text('${search.channels?.items.length ?? 0} channels');
///   },
/// );
/// ```
///
/// The caller that creates it calls [dispose], which also abandons any
/// running search and disposes [textEditingController].
///
/// See also:
///
///  * [StreamUnifiedSearchOptions], which shapes every search it runs.
///  * [StreamUnifiedSearchValue], which holds the results.
final class StreamUnifiedSearchController extends ValueNotifier<StreamUnifiedSearchValue>
    with DisposeAwareValueNotifier<StreamUnifiedSearchValue> {
  /// Creates a controller that searches with [client].
  ///
  /// A non-empty initial [text] is searched for as if it had just been typed.
  StreamUnifiedSearchController({
    required this.client,
    this.options = const StreamUnifiedSearchOptions(),
    String? text,
  }) : assert(options.sections.isNotEmpty, 'StreamUnifiedSearchOptions.sections must not be empty.'),
       assert(
         options.pageSize >= 1 && options.pageSize <= 30,
         'StreamUnifiedSearchOptions.pageSize must be between 1 and 30, got ${options.pageSize}.',
       ),
       _textEditingController = TextEditingController(text: text),
       super(const StreamUnifiedSearchValue()) {
    _debouncer = SearchDebouncer(_search);
    _textEditingController.addListener(_onTextChanged);
    _onTextChanged();
  }

  /// The longest text, in Unicode code points, that is searched for.
  ///
  /// Anything past it is left out of the search. An emoji can take several
  /// code points, and is left out whole when it does not fit.
  static const int maxTextLength = 80;

  /// The client the search runs with.
  final StreamChatClient client;

  /// The settings every search of this controller runs with.
  final StreamUnifiedSearchOptions options;

  /// The controller of the text that is searched for.
  ///
  /// Meant for the text field the user types the search into.
  TextEditingController get textEditingController => _textEditingController;
  final TextEditingController _textEditingController;

  /// The text of [textEditingController], as it was typed.
  ///
  /// [StreamUnifiedSearchValue.text] is the part of it that is searched for.
  /// Setting this replaces the whole text and puts the caret after it.
  String get text => _textEditingController.text;
  set text(String value) {
    _textEditingController.value = TextEditingValue(
      text: value,
      selection: .collapsed(offset: value.length),
    );
  }

  late final SearchDebouncer _debouncer;

  // Bumped when running searches are abandoned, so their results are dropped.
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

  /// Searches [section] alone again, from its first page.
  ///
  /// Meant for when that section failed. The other sections are kept as they
  /// are. Does nothing if [value] has no such section or it is already
  /// reloading, and leaves it unchanged if the retry fails as a whole.
  Future<void> retrySection(SearchAllEntity section) async {
    final current = value.section(section);
    if (current == null || current.isReloading) return;

    final generation = _generation;
    _setReloading(section, isReloading: true);

    final response = await _runQuery(_queryFor({section}));
    if (generation != _generation) return;

    if (response == null) return _setReloading(section, isReloading: false);
    if (response.section(section) == null) return _setReloading(section, isReloading: false);

    value = switch (section) {
      .messages => value._copyWith(messages: response.messages?.toSearchSection()),
      .users => value._copyWith(users: response.users?.toSearchSection()),
      .channels => value._copyWith(channels: response.channels?.toSearchSection()),
      _ => value,
    };
  }

  /// Creates a controller that pages through every matching message.
  ///
  /// It keeps to the text of [value], even after the text changes, and starts
  /// from the messages already there. Its first load fetches them when the
  /// search has not returned yet or the messages failed to load.
  ///
  /// The text must not be empty. The caller is responsible for disposing the
  /// new controller.
  StreamUnifiedSearchSectionController<GetMessageResponse> createMessagesController() {
    return StreamUnifiedSearchSectionController._(
      client: client,
      section: .messages,
      query: _queryFor({SearchAllEntity.messages}, limit: options.pageSize),
      initial: value.messages,
      sectionOf: (response) => response.messages,
      keyOf: (it) => it.message.id,
    );
  }

  /// Creates a controller that pages through every matching user.
  ///
  /// It keeps to the text of [value], even after the text changes, and starts
  /// from the users already there. Its first load fetches them when the
  /// search has not returned yet or the users failed to load.
  ///
  /// The text must not be empty. The caller is responsible for disposing the
  /// new controller.
  StreamUnifiedSearchSectionController<User> createUsersController() {
    return StreamUnifiedSearchSectionController._(
      client: client,
      section: .users,
      query: _queryFor({SearchAllEntity.users}, limit: options.pageSize),
      initial: value.users,
      sectionOf: (response) => response.users,
      keyOf: (it) => it.id,
    );
  }

  /// Creates a controller that pages through every matching channel.
  ///
  /// It keeps to the text of [value], even after the text changes, and starts
  /// from the channels already there. Its first load fetches them when the
  /// search has not returned yet or the channels failed to load.
  ///
  /// The text must not be empty. The caller is responsible for disposing the
  /// new controller.
  StreamUnifiedSearchSectionController<ChannelState> createChannelsController() {
    return StreamUnifiedSearchSectionController._(
      client: client,
      section: .channels,
      query: _queryFor({SearchAllEntity.channels}, limit: options.pageSize),
      initial: value.channels,
      sectionOf: (response) => response.channels,
      keyOf: (it) => it.channel?.cid,
    );
  }

  /// Creates a controller that pages through every result of [section].
  ///
  /// Meant for a section picked at run time. For typed results, consider
  /// [createMessagesController], [createUsersController] or
  /// [createChannelsController].
  ///
  /// It keeps to the text of [value], even after the text changes. The text
  /// must not be empty, and the caller is responsible for disposing the new
  /// controller.
  ///
  /// Throws an [ArgumentError] if [section] is not messages, users or
  /// channels.
  StreamUnifiedSearchSectionController<Object?> createSectionController(
    SearchAllEntity section,
  ) => switch (section) {
    .messages => createMessagesController(),
    .users => createUsersController(),
    .channels => createChannelsController(),
    _ => throw ArgumentError.value(section, 'section', 'Must be messages, users or channels'),
  };

  void _onTextChanged() {
    final searchedText = _normalize(text);
    if (searchedText == _searchedText) return;

    _searchedText = searchedText;
    _restart();

    if (searchedText.isEmpty) {
      _debouncer.cancel();
      value = const StreamUnifiedSearchValue();
      return;
    }

    value = StreamUnifiedSearchValue(text: searchedText, isLoading: true);
    _debouncer(searchedText.length);
  }

  // Abandons every search started so far.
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
    value = StreamUnifiedSearchValue(text: searchedText, isLoading: true);

    final cancelToken = CancelToken();
    _cancelTokens.add(cancelToken);

    try {
      final query = _queryFor(options.sections);
      final response = await client.searchAll(query, cancelToken: cancelToken);
      if (generation != _generation) return;

      value = StreamUnifiedSearchValue(
        text: searchedText,
        messages: response.messages?.toSearchSection(),
        users: response.users?.toSearchSection(),
        channels: response.channels?.toSearchSection(),
      );
    } on StreamChatError catch (error) {
      if (generation != _generation) return;
      value = StreamUnifiedSearchValue(text: searchedText, error: error);
    } catch (error) {
      if (generation != _generation) return;
      final chatError = StreamChatError(error.toString());
      value = StreamUnifiedSearchValue(text: searchedText, error: chatError);
    } finally {
      _cancelTokens.remove(cancelToken);
    }
  }

  SearchAllQuery _queryFor(
    Set<SearchAllEntity> entities, {
    int? limit,
  }) {
    return SearchAllQuery(
      text: _searchedText,
      entities: entities,
      limit: limit,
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
    } catch (_) {
      return null;
    } finally {
      _cancelTokens.remove(cancelToken);
    }
  }

  void _setReloading(
    SearchAllEntity section, {
    required bool isReloading,
  }) {
    StreamUnifiedSearchSection<T>? update<T>(StreamUnifiedSearchSection<T>? it) {
      if (it == null) return null;
      return StreamUnifiedSearchSection(
        items: it.items,
        next: it.next,
        error: it.error,
        isReloading: isReloading,
      );
    }

    value = switch (section) {
      .messages => value._copyWith(messages: update(value.messages)),
      .users => value._copyWith(users: update(value.users)),
      .channels => value._copyWith(channels: update(value.channels)),
      _ => value,
    };
  }

  @override
  void dispose() {
    _textEditingController.removeListener(_onTextChanged);
    _debouncer.cancel();
    _restart();
    _textEditingController.dispose();
    super.dispose();
  }
}

/// A controller that pages through one kind of unified search result.
///
/// It starts from the first page its [StreamUnifiedSearchController] already
/// has. If there is none, or it failed, the first load fetches it.
///
/// [loadMore] adds the next page, or starts over from the first page if the
/// next one is no longer available. If a page fails, the loaded results are
/// kept and [retry] loads it again. If the first load fails, [refresh] does.
///
/// The caller that creates it is responsible for calling [dispose].
///
/// See also:
///
///  * [StreamUnifiedSearchController.createMessagesController], which creates
///    one for messages, and its siblings for users and channels.
final class StreamUnifiedSearchSectionController<T> extends PagedValueNotifier<String, T> {
  StreamUnifiedSearchSectionController._({
    required this.client,
    required this.section,
    required this._query,
    required StreamUnifiedSearchSection<T>? initial,
    required this._sectionOf,
    required this._keyOf,
  }) : assert(_query.text.isNotEmpty, 'Cannot page through the results of an empty search.'),
       _hasFirstPage = initial != null && initial.error == null,
       super(
         initial == null || initial.error != null
             ? const PagedValue.loading()
             : PagedValue(items: initial.items, nextPageKey: initial.next),
       );

  /// The client the search runs with.
  final StreamChatClient client;

  /// The kind of result this controller pages through.
  final SearchAllEntity section;

  final SearchAllQuery _query;
  final SearchAllSection<T>? Function(SearchAllResponse response) _sectionOf;
  final Object? Function(T item) _keyOf;

  final _cancelTokens = <CancelToken>{};

  // Whether the first page came from the search, so the first load has
  // nothing to fetch.
  bool _hasFirstPage;

  // Bumped on refresh, so a page requested before it is dropped.
  int _generation = 0;

  /// The text whose results this controller pages through.
  String get text => _query.text;

  @override
  Future<void> refresh({bool resetValue = true}) {
    _hasFirstPage = false;
    _generation += 1;
    return super.refresh(resetValue: resetValue);
  }

  @override
  Future<void> doInitialLoad() async {
    if (_hasFirstPage) {
      _hasFirstPage = false;
      return;
    }

    final generation = _generation;
    final cancelToken = CancelToken();
    _cancelTokens.add(cancelToken);

    try {
      final response = await client.searchAll(_query, cancelToken: cancelToken);
      if (generation != _generation) return;

      final page = _sectionOf(response);
      if (page == null) {
        value = const PagedValue(items: []);
        return;
      }

      if (page.error case final error?) {
        value = PagedValue.error(error);
        return;
      }

      value = PagedValue(items: page.items, nextPageKey: page.next);
    } on StreamChatError catch (error) {
      if (generation != _generation) return;
      value = PagedValue.error(error);
    } catch (error) {
      if (generation != _generation) return;
      final chatError = StreamChatError(error.toString());
      value = PagedValue.error(chatError);
    } finally {
      _cancelTokens.remove(cancelToken);
    }
  }

  @override
  Future<void> loadMore(String nextPageKey) async {
    if (value.isNotSuccess) return;
    final previous = value.asSuccess;
    final generation = _generation;

    final cancelToken = CancelToken();
    _cancelTokens.add(cancelToken);

    try {
      final query = _query.copyWith(next: {section: nextPageKey});
      final response = await client.searchAll(query, cancelToken: cancelToken);
      if (generation != _generation) return;

      final page = _sectionOf(response);
      if (page == null) return;

      if (page.error case final error?) {
        value = previous.copyWith(error: error);
        return;
      }

      if (page.isCursorRejected) {
        value = PagedValue(items: page.items, nextPageKey: page.next);
        return;
      }

      final seen = {...previous.items.map(_keyOf)};
      final newItems = page.items.where((it) => seen.add(_keyOf(it)));
      value = PagedValue(items: [...previous.items, ...newItems], nextPageKey: page.next);
    } on StreamChatError catch (error) {
      if (generation != _generation) return;
      value = previous.copyWith(error: error);
    } catch (error) {
      if (generation != _generation) return;
      final chatError = StreamChatError(error.toString());
      value = previous.copyWith(error: chatError);
    } finally {
      _cancelTokens.remove(cancelToken);
    }
  }

  @override
  void dispose() {
    for (final token in _cancelTokens) {
      token.cancel();
    }
    _cancelTokens.clear();
    super.dispose();
  }
}

// [text] trimmed and cut to the longest text that is searched for, never
// inside an emoji or an accented letter.
String _normalize(String text) {
  const maxLength = StreamUnifiedSearchController.maxTextLength;
  final trimmed = text.trim();
  if (trimmed.runes.length <= maxLength) return trimmed;

  final searched = StringBuffer();
  var length = 0;
  for (final character in trimmed.characters) {
    length += character.runes.length;
    if (length > maxLength) break;
    searched.write(character);
  }
  return searched.toString().trimRight();
}

extension on SearchAllResponse {
  // The section holding the results of [entity], or null if there is none.
  SearchAllSection<Object?>? section(SearchAllEntity entity) {
    return switch (entity) {
      .messages => messages,
      .users => users,
      .channels => channels,
      _ => null,
    };
  }
}

extension<T> on SearchAllSection<T> {
  // This section as the first results of a unified search.
  StreamUnifiedSearchSection<T> toSearchSection() {
    return StreamUnifiedSearchSection(items: items, next: next, error: error);
  }
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';
import 'unified_search_view_harness.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(const SearchAllQuery(text: 'fallback'));
  });

  testWidgets('asks to start typing before anything is searched', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    expect(find.text('Start typing to search'), findsOneWidget);
  });

  testWidgets('shows each section that has results under its title', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()
        ..channels = SearchAllSection(items: [channelResult('general', 'General')])
        ..messages = SearchAllSection(items: [messageResult('Mateo shared the deck')]),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo');

    expect(find.text('Channels'), findsOneWidget);
    expect(find.text('General'), findsOneWidget);
    expect(find.text('Messages'), findsOneWidget);
  });

  testWidgets('shows people, channels and messages in that order', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()
        ..messages = SearchAllSection(items: [messageResult('Mateo shared the deck')])
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        )
        ..channels = SearchAllSection(items: [channelResult('general', 'General')]),
    );
    const options = StreamUnifiedSearchOptions(
      sections: {.messages, .channels, .users},
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client, options: options)));

    await search(tester, 'mateo');

    final people = tester.getTopLeft(find.text('People')).dy;
    final channels = tester.getTopLeft(find.text('Channels')).dy;
    final messages = tester.getTopLeft(find.text('Messages')).dy;
    expect(people, lessThan(channels));
    expect(channels, lessThan(messages));
  });

  testWidgets('offers to see all of a section that has more results', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()..channels = SearchAllSection(items: [channelResult('a', 'A')], next: 'page-2'),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client, onSeeAllTap: (_, _) {})));

    await search(tester, 'mateo');

    expect(find.text('See all'), findsOneWidget);
  });

  testWidgets('does not offer to see all of a section without more results', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()..channels = SearchAllSection(items: [channelResult('a', 'A')]),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client, onSeeAllTap: (_, _) {})));

    await search(tester, 'mateo');

    expect(find.text('See all'), findsNothing);
  });

  testWidgets('hides a section that cannot be searched in the app', (tester) async {
    const unsupported = SearchAllSectionError(code: .unsupported);
    final client = searchClient(
      (_) async => SearchAllResponse()
        ..channels = SearchAllSection(items: [channelResult('a', 'A')])
        ..messages = const SearchAllSection(error: unsupported),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo');

    expect(find.text('Messages'), findsNothing);
  });

  testWidgets('tells which section failed', (tester) async {
    const timeout = SearchAllSectionError(code: .backendTimeout);
    final client = searchClient(
      (_) async => SearchAllResponse()
        ..channels = SearchAllSection(items: [channelResult('a', 'A')])
        ..messages = const SearchAllSection(error: timeout),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo');

    expect(find.text("Couldn't load messages"), findsOneWidget);
  });

  testWidgets('keeps the results of the sections that did not fail', (tester) async {
    const timeout = SearchAllSectionError(code: .backendTimeout);
    final client = searchClient(
      (_) async => SearchAllResponse()
        ..channels = SearchAllSection(items: [channelResult('a', 'A')])
        ..messages = const SearchAllSection(error: timeout),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo');

    expect(find.text('A'), findsOneWidget);
  });

  testWidgets('shows placeholders for a section while it is searched again', (tester) async {
    const timeout = SearchAllSectionError(code: .backendTimeout);
    final retried = Completer<SearchAllResponse>();
    final client = searchClient((query) {
      if (query.entities?.length == 1) return retried.future;
      return Future.value(
        SearchAllResponse()
          ..channels = SearchAllSection(items: [channelResult('a', 'A')])
          ..messages = const SearchAllSection(error: timeout),
      );
    });
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo');
    await tester.tap(find.text('Try Again'));
    await tester.pump();

    expect(find.text("Couldn't load messages"), findsNothing);
    expect(find.byType(StreamSkeletonLoading), findsWidgets);
  });

  testWidgets('says the search failed when every section fails', (tester) async {
    const timeout = SearchAllSectionError(code: .backendTimeout);
    final client = searchClient(
      (_) async => SearchAllResponse()
        ..channels = const SearchAllSection(error: timeout)
        ..messages = const SearchAllSection(error: timeout),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo');

    expect(find.text("Couldn't load results"), findsOneWidget);
  });

  testWidgets('says nothing matched when no section has results', (tester) async {
    final client = searchClient((_) async => SearchAllResponse()..channels = const SearchAllSection());
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'zzz');

    expect(find.text('No results for "zzz"'), findsOneWidget);
  });

  testWidgets('says the search failed when it fails as a whole', (tester) async {
    final client = searchClient((_) => Future.error(StreamChatNetworkError(ChatErrorCode.internalSystemError)));
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo');

    expect(find.text("Couldn't load results"), findsOneWidget);
  });

  testWidgets('stops the text at 80 characters', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'a' * 81);

    expect(find.widgetWithText(TextField, 'a' * 80), findsOneWidget);
  });

  testWidgets('warns when the emoji of the search take more than 80 code points', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, '👋🏽' * 41);

    expect(find.text('Searches can be up to 80 characters'), findsOneWidget);
  });

  testWidgets('warns when the search reaches 80 characters', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'a' * 80);

    expect(find.text('Searches can be up to 80 characters'), findsOneWidget);
  });

  testWidgets('warns when the search reaches 80 characters with a trailing space', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, '${'a' * 79} ');

    expect(find.text('Searches can be up to 80 characters'), findsOneWidget);
  });

  testWidgets('does not warn when the search is shorter than 80 characters', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'a' * 79);

    expect(find.text('Searches can be up to 80 characters'), findsNothing);
  });

  testWidgets('does not warn when the emoji of the search take fewer than 80 code points', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, '😀' * 41);

    expect(find.text('Searches can be up to 80 characters'), findsNothing);
  });

  testWidgets('names its section in the see all link for screen readers', (tester) async {
    final client = searchClient((_) async => SearchAllResponse()..channels = _fourChannels());
    await tester.pumpWidget(wrapSearch(client, searchView(client, onSeeAllTap: (_, _) {})));

    await search(tester, 'mateo');

    expect(find.bySemanticsLabel('See all Channels'), findsOneWidget);
  });

  testWidgets('does not offer to try a section again when that cannot succeed', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()
        ..channels = _fourChannels()
        ..messages = const SearchAllSection(error: SearchAllSectionError(code: .internalError)),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo');

    expect(find.text("Couldn't load messages"), findsOneWidget);
    expect(find.text('Try Again'), findsNothing);
  });

  testWidgets('shows only the first few results of each section', (tester) async {
    final client = searchClient((_) async => SearchAllResponse()..channels = _fourChannels());
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo');

    expect(find.text('C'), findsOneWidget);
    expect(find.text('D'), findsNothing);
  });

  testWidgets('searches a failed section again when trying again', (tester) async {
    const timeout = SearchAllSectionError(code: .backendTimeout);
    final queries = <SearchAllQuery>[];
    final client = searchClient((query) async {
      queries.add(query);
      return SearchAllResponse()
        ..channels = SearchAllSection(items: [channelResult('a', 'A')])
        ..messages = const SearchAllSection(error: timeout);
    });
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo');
    await tester.tap(find.text('Try Again'));
    await tester.pump();

    expect(queries.last.entities, {SearchAllEntity.messages});
  });

  testWidgets('searches everything again when trying again after the search failed', (tester) async {
    var searches = 0;
    final client = searchClient((_) {
      searches += 1;
      return Future.error(StreamChatNetworkError(ChatErrorCode.internalSystemError));
    });
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo');
    await tester.tap(find.text('Try Again'));
    await tester.pump();

    expect(searches, 2);
  });

  testWidgets('keeps the title of a section in view while its results scroll', (tester) async {
    tester.view.physicalSize = const Size(400, 400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final client = searchClient(
      (_) async => SearchAllResponse()
        ..channels = SearchAllSection(
          items: [
            for (final name in ['A', 'B', 'C']) channelResult(name, name),
          ],
        )
        ..messages = SearchAllSection(items: [messageResult('one'), messageResult('two'), messageResult('three')]),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo');
    final titleTop = tester.getTopLeft(find.text('Channels')).dy;
    final rowTop = tester.getTopLeft(find.text('A')).dy;
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -60));
    await tester.pump();

    expect(tester.getTopLeft(find.text('A')).dy, lessThan(rowTop));
    expect(tester.getTopLeft(find.text('Channels')).dy, titleTop);
  });

  testWidgets('shows the section titles while searching', (tester) async {
    final response = Completer<SearchAllResponse>();
    final client = searchClient((_) => response.future);
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo');

    expect(find.text('Channels'), findsOneWidget);
  });

  testWidgets('passes a tapped see all to onSeeAllTap', (tester) async {
    final client = searchClient((_) async => SearchAllResponse()..channels = _fourChannels());
    StreamUnifiedSearchSeeAllTapDetails? tapped;
    await tester.pumpWidget(wrapSearch(client, searchView(client, onSeeAllTap: (_, details) => tapped = details)));

    await search(tester, 'mateo');
    await tester.tap(find.text('See all'));

    expect(tapped?.section, SearchAllEntity.channels);
  });

  testWidgets('disables see all without onSeeAllTap', (tester) async {
    final client = searchClient((_) async => SearchAllResponse()..channels = _fourChannels());
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo');

    final link = tester.widget<StreamInlineLink>(find.widgetWithText(StreamInlineLink, 'See all'));
    expect(link.props.onPressed, isNull);
  });

  testWidgets('keeps a space typed after the query in the search field', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo ');

    expect(find.widgetWithText(TextField, 'mateo '), findsOneWidget);
  });

  testWidgets('keeps the typed text when rebuilt with the same controller', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    await tester.pumpWidget(wrapSearch(client, searchView(client)));
    await search(tester, 'mateo ');

    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    expect(find.widgetWithText(TextField, 'mateo '), findsOneWidget);
  });

  testWidgets('clears the search when the search field is cleared', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    final controller = _controller(client);
    await tester.pumpWidget(wrapSearch(client, StreamUnifiedSearchView(controller: controller)));
    await search(tester, 'mateo');

    await tester.tap(find.byTooltip('Clear text'));
    await tester.pump();

    expect(controller.value, const StreamUnifiedSearchValue());
  });

  testWidgets('shows the results of a search its controller runs', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    final controller = _controller(client);
    await tester.pumpWidget(wrapSearch(client, StreamUnifiedSearchView(controller: controller)));

    controller.search('sofia');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();

    expect(find.text('No results for "sofia"'), findsOneWidget);
  });

  testWidgets('keeps the typed text when its controller runs another search', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    final controller = _controller(client);
    await tester.pumpWidget(wrapSearch(client, StreamUnifiedSearchView(controller: controller)));
    await search(tester, 'mateo');

    controller.search('sofia');
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.widgetWithText(TextField, 'mateo'), findsOneWidget);
  });

  testWidgets('keeps the search of its controller when the caret moves', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    final controller = _controller(client);
    await tester.pumpWidget(wrapSearch(client, StreamUnifiedSearchView(controller: controller)));
    await search(tester, 'mateo');
    controller.search('sofia');
    await tester.pump(const Duration(milliseconds: 500));

    tester.testTextInput.updateEditingValue(
      const TextEditingValue(text: 'mateo', selection: .collapsed(offset: 0)),
    );
    await tester.pump(const Duration(milliseconds: 500));

    expect(controller.value.query, 'sofia');
  });

  testWidgets('shows the query of a new controller in the search field', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    final first = _controller(client)..search('mateo');
    final second = _controller(client)..search('sofia');
    await tester.pumpWidget(wrapSearch(client, StreamUnifiedSearchView(controller: first)));

    await tester.pumpWidget(wrapSearch(client, StreamUnifiedSearchView(controller: second)));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.widgetWithText(TextField, 'sofia'), findsOneWidget);
  });

  testWidgets('keeps the search of the old controller when given a new one', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    final first = _controller(client)..search('mateo');
    final second = _controller(client)..search('sofia');
    await tester.pumpWidget(wrapSearch(client, StreamUnifiedSearchView(controller: first)));

    await tester.pumpWidget(wrapSearch(client, StreamUnifiedSearchView(controller: second)));
    await tester.pump(const Duration(milliseconds: 500));

    expect(first.value.query, 'mateo');
  });

  testWidgets('puts the caret after the query of a new controller', (tester) async {
    const query = 'elena ruiz';
    final client = searchClient((_) async => SearchAllResponse());
    final first = _controller(client);
    final second = _controller(client)..search(query);
    await tester.pumpWidget(wrapSearch(client, StreamUnifiedSearchView(controller: first)));
    await search(tester, 'mateo');

    await tester.pumpWidget(wrapSearch(client, StreamUnifiedSearchView(controller: second)));
    await tester.pump(const Duration(milliseconds: 500));

    final field = tester.state<EditableTextState>(find.byType(EditableText));
    expect(field.textEditingValue.selection, const TextSelection.collapsed(offset: query.length));
  });

  testWidgets('keeps the focus on the search field when given a new controller', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    final first = _controller(client);
    final second = _controller(client);
    await tester.pumpWidget(wrapSearch(client, StreamUnifiedSearchView(controller: first)));
    await search(tester, 'mateo');

    await tester.pumpWidget(wrapSearch(client, StreamUnifiedSearchView(controller: second)));

    final field = tester.widget<EditableText>(find.byType(EditableText));
    expect(field.focusNode.hasFocus, isTrue);
  });

  testWidgets('searches with a new controller once it is given one', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    final first = _controller(client);
    final second = _controller(client);
    await tester.pumpWidget(wrapSearch(client, StreamUnifiedSearchView(controller: first)));
    await tester.pumpWidget(wrapSearch(client, StreamUnifiedSearchView(controller: second)));

    await search(tester, 'elena');

    expect(second.value.query, 'elena');
    expect(first.value.query, isEmpty);
  });
}

// A search controller that is disposed when the test ends.
StreamUnifiedSearchController _controller(MockClient client) {
  final controller = StreamUnifiedSearchController(client: client);
  addTearDown(controller.dispose);
  return controller;
}

// Four channel results, one more than a section shows before "see all".
SearchAllSection<ChannelState> _fourChannels() {
  return SearchAllSection(
    items: [
      for (final name in ['A', 'B', 'C', 'D']) channelResult(name, name),
    ],
  );
}

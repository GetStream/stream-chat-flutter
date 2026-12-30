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

  testWidgets('shows a matched word in bold whatever its accents', (tester) async {
    final client = searchClient(
      (_) async =>
          SearchAllResponse()..messages = SearchAllSection(items: [messageResult('Je vais éditer ce message')]),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'Editer');

    expect(_boldSpan('éditer'), findsOneWidget);
  });

  testWidgets('shows only the searched start of an accented word in bold', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [messageResult('Je vais éditer')]),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, '@edit');

    expect(_boldSpan('édit'), findsOneWidget);
  });

  testWidgets('keeps a combining accent in the bold part of a word', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [messageResult('Je vais e\u0301diter')]),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'e');

    expect(_boldSpan('e\u0301'), findsOneWidget);
  });

  testWidgets('shows a matched word in bold when the search has punctuation', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [messageResult('Ask Mateo today')]),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, '@mateo');

    expect(_boldSpan('Mateo'), findsOneWidget);
  });

  testWidgets('does not bold a word for the end of a contraction', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [messageResult("I don't have time today")]),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, "don't");

    expect(_boldSpan('don'), findsOneWidget);
    expect(_boldSpan('t'), findsNothing);
  });

  testWidgets('passes a tapped channel to onChannelTap', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()..channels = SearchAllSection(items: [channelResult('general', 'General')]),
    );
    final general = MockChannel();
    when(() => client.channel('messaging', id: 'general')).thenReturn(general);
    StreamUnifiedSearchChannelTapDetails? opened;
    await tester.pumpWidget(wrapSearch(client, searchView(client, onChannelTap: (_, details) => opened = details)));

    await search(tester, 'gen');
    await tester.tap(find.text('General'));

    expect(opened?.channel, general);
  });

  testWidgets('passes a tapped message to onMessageTap', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [messageResult('Mateo shared the deck')]),
    );
    StreamUnifiedSearchMessageTapDetails? opened;
    await tester.pumpWidget(wrapSearch(client, searchView(client, onMessageTap: (_, details) => opened = details)));

    await search(tester, 'mateo');
    await tester.tap(find.textContaining('shared the deck', findRichText: true));

    expect(opened?.message.text, 'Mateo shared the deck');
    verify(() => client.channel('messaging', id: 'general')).called(1);
  });

  testWidgets('passes a tapped person to onUserTap', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    StreamUnifiedSearchUserTapDetails? picked;
    const options = StreamUnifiedSearchOptions(sections: {.users});
    await tester.pumpWidget(
      wrapSearch(client, searchView(client, options: options, onUserTap: (_, details) => picked = details)),
    );

    await search(tester, 'mateo');
    await tester.tap(find.text('Mateo'));

    expect(picked?.user.id, 'mateo');
  });

  testWidgets('cannot pick a channel without onChannelTap', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()..channels = SearchAllSection(items: [channelResult('general', 'General')]),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'gen');

    final tile = tester.widget<StreamChannelListTile>(find.widgetWithText(StreamChannelListTile, 'General'));
    expect(tile.onTap, isNull);
  });

  testWidgets('cannot pick a message without onMessageTap', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [messageResult('Mateo shared the deck')]),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'mateo');

    final row = find.ancestor(
      of: find.textContaining('shared the deck', findRichText: true),
      matching: find.byType(StreamUnifiedSearchMessageItem),
    );
    expect(tester.widget<StreamUnifiedSearchMessageItem>(row).props.onTap, isNull);
  });

  testWidgets('gives a message row the words that matched', (tester) async {
    final result = SearchMessageResult(
      message: Message(id: 'party', text: 'Big party tonight'),
      matchedTerms: const ['party'],
    );
    final client = searchClient(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [result]),
    );
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    await search(tester, 'parties');

    final row = tester.widget<StreamUnifiedSearchMessageItem>(find.byType(StreamUnifiedSearchMessageItem));
    expect(row.props.matchedTerms, ['party']);
  });

  testWidgets('cannot pick a message whose channel is unknown', (tester) async {
    final result = SearchMessageResult(
      message: Message(
        id: 'deck',
        text: 'The deck',
        user: User(id: 'mateo', name: 'Mateo'),
      ),
    );
    final client = searchClient(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [result]),
    );
    StreamUnifiedSearchMessageTapDetails? opened;
    await tester.pumpWidget(wrapSearch(client, searchView(client, onMessageTap: (_, details) => opened = details)));

    await search(tester, 'mateo');
    await tester.tap(find.text('The deck', findRichText: true));

    expect(opened, isNull);
  });

  testWidgets('cannot pick a person without onUserTap', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    const options = StreamUnifiedSearchOptions(sections: {.users});
    await tester.pumpWidget(wrapSearch(client, searchView(client, options: options)));

    await search(tester, 'mateo');

    final tile = tester.widget<StreamListTile>(find.widgetWithText(StreamListTile, 'Mateo'));
    expect(tile.props.onTap, isNull);
  });

  testWidgets('cannot pick the current user', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'me', name: 'Me')],
        ),
    );
    StreamUnifiedSearchUserTapDetails? picked;
    const options = StreamUnifiedSearchOptions(sections: {.users});
    await tester.pumpWidget(
      wrapSearch(client, searchView(client, options: options, onUserTap: (_, details) => picked = details)),
    );

    await search(tester, 'me');
    await tester.tap(find.text('Me'));

    expect(picked, isNull);
  });

  testWidgets('draws user rows with a registered builder', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    const options = StreamUnifiedSearchOptions(sections: {.users});
    await tester.pumpWidget(
      wrapSearch(
        client,
        searchView(client, options: options),
        builders: streamChatComponentBuilders(
          unifiedSearchUserItem: (context, props) => Text('User ${props.user.id}'),
        ),
      ),
    );

    await search(tester, 'mateo');

    expect(find.text('User mateo'), findsOneWidget);
  });

  testWidgets('draws channel rows with a registered builder', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()..channels = SearchAllSection(items: [channelResult('general', 'General')]),
    );
    await tester.pumpWidget(
      wrapSearch(
        client,
        searchView(client),
        builders: streamChatComponentBuilders(
          unifiedSearchChannelItem: (context, props) => Text('Channel ${props.channel.channel?.id}'),
        ),
      ),
    );

    await search(tester, 'gen');

    expect(find.text('Channel general'), findsOneWidget);
  });

  testWidgets('draws message rows with a registered builder', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()..messages = SearchAllSection(items: [messageResult('Mateo shared the deck')]),
    );
    await tester.pumpWidget(
      wrapSearch(
        client,
        searchView(client),
        builders: streamChatComponentBuilders(
          unifiedSearchMessageItem: (context, props) => Text('Message ${props.message.text}'),
        ),
      ),
    );

    await search(tester, 'mateo');

    expect(find.text('Message Mateo shared the deck'), findsOneWidget);
  });

  testWidgets('keeps the tap of a row drawn by a registered builder', (tester) async {
    final client = searchClient(
      (_) async => SearchAllResponse()
        ..users = SearchAllSection(
          items: [User(id: 'mateo', name: 'Mateo')],
        ),
    );
    StreamUnifiedSearchUserTapDetails? picked;
    const options = StreamUnifiedSearchOptions(sections: {.users});
    await tester.pumpWidget(
      wrapSearch(
        client,
        searchView(client, options: options, onUserTap: (_, details) => picked = details),
        builders: streamChatComponentBuilders(
          unifiedSearchUserItem: (context, props) => TextButton(
            onPressed: props.onTap,
            child: Text('User ${props.user.id}'),
          ),
        ),
      ),
    );

    await search(tester, 'mateo');
    await tester.tap(find.text('User mateo'));

    expect(picked?.user.id, 'mateo');
  });
}

// A text that shows [text] as one of its spans, in the weight of a match.
Finder _boldSpan(String text) {
  return find.byWidgetPredicate((widget) {
    if (widget is! RichText) return false;
    var found = false;
    widget.text.visitChildren((span) {
      found = span is TextSpan && span.text == text && span.style?.fontWeight == .w600;
      return !found;
    });
    return found;
  });
}

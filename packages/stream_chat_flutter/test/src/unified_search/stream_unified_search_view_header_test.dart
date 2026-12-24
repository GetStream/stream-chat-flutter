import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import 'unified_search_view_harness.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(const SearchAllQuery(text: 'fallback'));
  });

  testWidgets('shows a back button when there is a screen to go back to', (tester) async {
    await _pushView(tester);

    expect(find.byTooltip('Back'), findsOneWidget);
    expect(find.byTooltip('Close'), findsNothing);
  });

  testWidgets('leaves the search when its back button is tapped', (tester) async {
    await _pushView(tester);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    expect(find.byType(StreamUnifiedSearchView), findsNothing);
  });

  testWidgets('calls onBackPressed instead of leaving the search', (tester) async {
    var presses = 0;
    await _pushView(tester, onBackPressed: () => presses += 1);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    expect(presses, 1);
    expect(find.byType(StreamUnifiedSearchView), findsOneWidget);
  });

  testWidgets('shows no back button when automaticallyImplyLeading is false', (tester) async {
    await _pushView(tester, automaticallyImplyLeading: false);

    expect(find.byType(StreamUnifiedSearchView), findsOneWidget);
    expect(find.byTooltip('Back'), findsNothing);
  });

  testWidgets('shows no back button when there is nothing to go back to', (tester) async {
    final client = searchClient((_) async => SearchAllResponse());
    await tester.pumpWidget(wrapSearch(client, searchView(client)));

    expect(find.byTooltip('Back'), findsNothing);
  });

  testWidgets('shows a close button in a full-screen dialog', (tester) async {
    await _pushView(tester, fullscreenDialog: true);

    expect(find.byTooltip('Close'), findsOneWidget);
    expect(find.byTooltip('Back'), findsNothing);
  });

  testWidgets('paints the background color of the app bar theme', (tester) async {
    const color = Color(0xFF123456);
    await _pumpThemedView(tester, const StreamAppBarStyle(backgroundColor: color));

    expect(find.byType(StreamUnifiedSearchView), paints..rect(color: color));
  });

  testWidgets('paints no background color when app bars float', (tester) async {
    const color = Color(0xFF123456);
    await _pumpThemedView(
      tester,
      const StreamAppBarStyle(backgroundColor: color, surfaceStyle: .floating),
    );

    expect(find.byType(StreamUnifiedSearchView), isNot(paints..rect(color: color)));
  });

  testWidgets('keeps the length warning below the search field when app bars float', (tester) async {
    await _pumpThemedView(tester, const StreamAppBarStyle(surfaceStyle: .floating));

    await search(tester, 'a' * 81);

    final field = tester.getRect(find.byType(StreamSearchInput));
    final warning = tester.getRect(find.text('Searches can be up to 80 characters'));
    expect(warning.top, greaterThanOrEqualTo(field.bottom));
  });
}

// Shows the view in an app whose app bars have [style].
Future<void> _pumpThemedView(WidgetTester tester, StreamAppBarStyle style) async {
  final client = searchClient((_) async => SearchAllResponse());
  await tester.pumpWidget(
    wrapSearch(
      client,
      StreamAppBarTheme(
        data: StreamAppBarThemeData(style: style),
        child: searchView(client),
      ),
    ),
  );
}

// Opens the view, with a way back, on a route of its own.
Future<void> _pushView(
  WidgetTester tester, {
  bool fullscreenDialog = false,
  bool automaticallyImplyLeading = true,
  VoidCallback? onBackPressed,
}) async {
  final client = searchClient((_) async => SearchAllResponse());
  await tester.pumpWidget(wrapSearch(client, const SizedBox()));

  final navigator = tester.state<NavigatorState>(find.byType(Navigator));
  unawaited(
    navigator.push(
      MaterialPageRoute<void>(
        fullscreenDialog: fullscreenDialog,
        builder: (_) => SearchControllerHost(
          client: client,
          options: const StreamUnifiedSearchOptions(),
          builder: (controller) => StreamUnifiedSearchView(
            controller: controller,
            automaticallyImplyLeading: automaticallyImplyLeading,
            onBackPressed: onBackPressed,
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

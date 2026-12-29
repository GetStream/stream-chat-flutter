import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

// Loads one item per page, up to [pageCount] pages.
class _TestController extends PagedValueNotifier<int, String> {
  _TestController({required this.pageCount}) : super(const PagedValue(items: ['item-0'], nextPageKey: 1));

  final int pageCount;

  @override
  Future<void> doInitialLoad() async {}

  @override
  Future<void> loadMore(int nextPageKey) async {
    final next = nextPageKey + 1;
    value = PagedValue(
      items: [...value.asSuccess.items, 'item-$nextPageKey'],
      nextPageKey: next < pageCount ? next : null,
    );
  }
}

void main() {
  testWidgets('PagedValueListView loads every page when each has a single item', (tester) async {
    final controller = _TestController(pageCount: 5);
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PagedValueListView<int, String>(
            controller: controller,
            itemBuilder: (_, items, index) => Text(items[index]),
            separatorBuilder: (_, __, ___) => const Divider(),
            emptyBuilder: (_) => const Text('empty'),
            loadMoreErrorBuilder: (_, __) => const Text('load-more-error'),
            loadMoreIndicatorBuilder: (_) => const Text('load-more-indicator'),
            loadingBuilder: (_) => const Text('loading'),
            errorBuilder: (_, __) => const Text('error'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('item-4'), findsOneWidget);
    expect(find.text('load-more-indicator'), findsNothing);
  });
}

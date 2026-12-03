import 'package:flutter/material.dart';
import 'package:flutter_portal/flutter_portal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../composer_controller.dart';

void main() {
  test('triggerOnlyAfterSpace starts a query after a new line, but not mid-word', () {
    final trigger = StreamAutocompleteTrigger(
      trigger: '@',
      triggerOnlyAfterSpace: true,
      optionsViewBuilder: (_, _, _) => const SizedBox(),
    );
    String? queryIn(String text) {
      final value = TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
      return trigger.invokingTrigger(value)?.query;
    }

    expect(queryIn('hi\n@jo'), 'jo');
    expect(queryIn('hi@jo'), isNull);
  });

  testWidgets('follows a controller given in place of the first', (tester) async {
    final first = mockComposerController();
    final second = mockComposerController();

    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);
    await _pumpAutocomplete(tester, controller: first, focusNode: focusNode);
    await _pumpAutocomplete(tester, controller: second, focusNode: focusNode);

    await _type(tester, second, ':fi');
    expect(find.text('options for fi'), findsOneWidget);

    await _type(tester, first, ':fo');
    expect(find.text('options for fo'), findsNothing);
  });

  testWidgets('follows a controller and focus node given in place of the first', (tester) async {
    final controller = mockComposerController();
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);
    await _pumpAutocomplete(tester);
    await _pumpAutocomplete(tester, controller: controller, focusNode: focusNode);

    await _type(tester, controller, ':fi');
    expect(find.text('options for fi'), findsOneWidget);

    focusNode.unfocus();
    await tester.pumpAndSettle();
    expect(find.text('options for fi'), findsNothing);
  });

  testWidgets('completes the text of the field it builds', (tester) async {
    await _pumpAutocomplete(tester);

    await tester.enterText(find.byType(TextField), ':fi');
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();

    expect(find.text('options for fi'), findsOneWidget);
  });

  testWidgets('keeps the options while the query stays the same', (tester) async {
    var builds = 0;
    final controller = mockComposerController();
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);
    await _pumpAutocomplete(
      tester,
      controller: controller,
      focusNode: focusNode,
      onOptionsBuilt: () => builds += 1,
    );
    await _type(tester, controller, ':fi');
    final afterFirst = builds;

    // Text after the cursor changes, so the field changes but the query does
    // not.
    controller.textEditingController.value = const TextEditingValue(
      text: ':fi!',
      selection: TextSelection.collapsed(offset: 3),
    );
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();

    expect(find.text('options for fi'), findsOneWidget);
    expect(builds, afterFirst);
  });

  testWidgets('removes a trigger of several characters with the query', (tester) async {
    final controller = mockComposerController();
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);
    await _pumpAutocomplete(tester, controller: controller, focusNode: focusNode, trigger: '::');
    await _type(tester, controller, 'hi ::fi');

    final context = tester.element(find.text('options for fi'));
    StreamAutocomplete.of(context).acceptAutocompleteOption('fire', keepTrigger: false);
    // Lets the timers the edit starts in the composer run out.
    await tester.pump(const Duration(seconds: 5));

    expect(controller.textEditingController.text, 'hi fire ');
  });

  testWidgets('ignores a pick that arrives after it is gone', (tester) async {
    await _pumpAutocomplete(tester);
    await tester.enterText(find.byType(TextField), ':fi');
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    final autocomplete = StreamAutocomplete.of(tester.element(find.text('options for fi')));

    await tester.pumpWidget(const SizedBox());

    expect(() => autocomplete.acceptAutocompleteOption('fire'), returnsNormally);
  });

  testWidgets('builds the options with the trigger it is given now', (tester) async {
    final controller = mockComposerController();
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);
    await _pumpAutocomplete(tester, controller: controller, focusNode: focusNode);
    await _type(tester, controller, ':fi');

    await _pumpAutocomplete(tester, controller: controller, focusNode: focusNode, label: 'new options for');

    expect(find.text('new options for fi'), findsOneWidget);
  });

  testWidgets('leaves a focus node it was given undisposed', (tester) async {
    final controller = mockComposerController();
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);
    await _pumpAutocomplete(tester, controller: controller, focusNode: focusNode);

    await tester.pumpWidget(const SizedBox());

    expect(() => focusNode.addListener(() {}), returnsNormally);
  });
}

Future<void> _type(WidgetTester tester, StreamMessageComposerController controller, String text) async {
  controller.textEditingController.value = TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: text.length),
  );
  await tester.pump(const Duration(milliseconds: 350));
  await tester.pumpAndSettle();
}

// Pumps a StreamAutocomplete on [controller], or a new one, whose [trigger]
// lists [label] and what was typed, and focuses its field.
Future<void> _pumpAutocomplete(
  WidgetTester tester, {
  StreamMessageComposerController? controller,
  FocusNode? focusNode,
  String trigger = ':',
  String label = 'options for',
  VoidCallback? onOptionsBuilt,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      builder: (context, child) => Portal(child: child!),
      home: StreamChatTheme(
        data: StreamChatThemeData(),
        child: Scaffold(
          body: Center(
            child: StreamAutocomplete(
              controller: controller ?? mockComposerController(),
              focusNode: focusNode,
              autocompleteTriggers: [
                StreamAutocompleteTrigger(
                  trigger: trigger,
                  optionsViewBuilder: (context, query, _) {
                    onOptionsBuilt?.call();
                    return Text('$label ${query.query}');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.byType(TextField));
  await tester.pumpAndSettle();
}

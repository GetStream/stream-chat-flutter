import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

void main() {
  final poll = Poll(
    name: 'Lunch?',
    options: const [
      PollOption(text: 'Pizza'),
      PollOption(text: 'Salad'),
    ],
  );

  testWidgets('confirming closes the sheet with the poll', (tester) async {
    final result = await _openSheet(tester, poll: poll);

    await _confirm(tester);
    await tester.pumpAndSettle();

    expect(find.byType(StreamPollCreatorSheet), findsNothing);
    expect((await result.future)?.name, 'Lunch?');
  });
}

Future<Completer<Poll?>> _openSheet(
  WidgetTester tester, {
  required Poll poll,
}) async {
  final result = Completer<Poll?>();
  await tester.pumpWidget(
    MaterialApp(
      home: StreamChatConfiguration(
        data: StreamChatConfigurationData(),
        child: StreamChatTheme(
          data: StreamChatThemeData(),
          child: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => showStreamPollCreatorSheet<Poll>(
                  context: context,
                  poll: poll,
                ).then(result.complete),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return result;
}

Future<void> _confirm(WidgetTester tester) async {
  final icons = tester.element(find.byType(StreamPollCreatorSheet)).streamIcons;
  await tester.tap(find.byIcon(icons.checkmark), warnIfMissed: false);
  await tester.pump();
}

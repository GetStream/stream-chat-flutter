import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

void main() {
  final poll = Poll(
    name: 'Lunch?',
    options: const [
      PollOption(text: 'Pizza'),
      PollOption(text: 'Salad'),
    ],
  );

  testWidgets('a poll that is not created keeps the sheet open', (tester) async {
    final result = await _openSheet(tester, poll: poll, onCreate: (_) async => false);

    await _confirm(tester);

    expect(find.byType(StreamPollCreatorSheet), findsOneWidget);
    expect(result.isCompleted, isFalse);
  });

  testWidgets('a poll that is created closes the sheet with it', (tester) async {
    final result = await _openSheet(tester, poll: poll, onCreate: (_) async => true);

    await _confirm(tester);
    await tester.pumpAndSettle();

    expect(find.byType(StreamPollCreatorSheet), findsNothing);
    expect((await result.future)?.name, 'Lunch?');
  });

  testWidgets('confirming twice while the poll is created creates it once', (tester) async {
    final creating = Completer<bool>();
    var calls = 0;
    await _openSheet(
      tester,
      poll: poll,
      onCreate: (_) {
        calls += 1;
        return creating.future;
      },
    );

    await _confirm(tester);
    await _confirm(tester);
    creating.complete(true);
    await tester.pumpAndSettle();

    expect(calls, 1);
  });
}

Future<Completer<Poll?>> _openSheet(
  WidgetTester tester, {
  required Poll poll,
  required Future<bool> Function(Poll poll) onCreate,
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
                  onCreate: onCreate,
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

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter/src/poll/creator/poll_option_reorderable_list_view.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../message_input/schedule_message/schedule_message_harness.dart';

const _shadowColor = Color(0xFF123456);

void main() {
  testWidgets('StreamAutocompleteOptions casts its shadow in StreamColorScheme.shadowColor', (tester) async {
    await _pumpWithShadowColor(
      tester,
      StreamAutocompleteOptions<String>(options: const ['one'], optionBuilder: (_, option) => Text(option)),
    );

    expect(_castShadowColors(tester), {_shadowColor});
  });

  testWidgets('SwipeToLockButton casts its shadow in StreamColorScheme.shadowColor', (tester) async {
    await _pumpWithShadowColor(tester, const SwipeToLockButton());

    expect(_castShadowColors(tester), {_shadowColor});
  });

  testWidgets("SwipeToLockButton's border does not add to its size", (tester) async {
    await _pumpWithShadowColor(tester, const SwipeToLockButton());

    expect(tester.getSize(find.byType(SwipeToLockButton)), const Size(40, 64));
  });

  testWidgets('a dragged poll option casts its shadow in StreamColorScheme.shadowColor', (tester) async {
    await _pumpWithShadowColor(
      tester,
      PollOptionReorderableListView(
        initialOptions: [
          PollOptionItem(text: 'Option 1'),
          PollOptionItem(text: 'Option 2'),
        ],
      ),
    );
    final gesture = await tester.startGesture(tester.getCenter(find.byIcon(StreamIconData.reorder).first));
    await tester.pump(kLongPressTimeout);
    await gesture.moveBy(const Offset(0, 20));
    await tester.pump();

    expect(_castShadowColors(tester), {_shadowColor});

    await gesture.up();
    await tester.pumpAndSettle();
  });

  testWidgets('StreamScheduledMessagesBanner casts its shadow in StreamColorScheme.shadowColor', (tester) async {
    await _pumpWithShadowColor(tester, _banner());

    expect(_castShadowColors(tester), {_shadowColor});
  });

  testWidgets('StreamScheduledMessagesBanner prefers the shadow color of its theme', (tester) async {
    const themeShadowColor = Color(0xFF654321);

    await _pumpWithShadowColor(
      tester,
      StreamScheduledMessagesBannerTheme(
        data: const StreamScheduledMessagesBannerThemeData(shadowColor: themeShadowColor),
        child: _banner(),
      ),
    );

    expect(_castShadowColors(tester), {themeShadowColor});
  });
}

Widget _banner() => StreamChannel(
  channel: scheduleChannel(scheduledMessages: [scheduledMessage('a')]),
  child: StreamScheduledMessagesBanner(),
);

Future<void> _pumpWithShadowColor(WidgetTester tester, Widget child) async {
  final channel = scheduleChannel();

  await tester.pumpWidget(
    MaterialApp(
      theme: ThemeData(
        extensions: [StreamTheme(colorScheme: StreamColorScheme.light(shadowColor: _shadowColor))],
      ),
      builder: (context, child) => StreamChat(
        client: channel.client,
        connectivityStream: Stream.value([ConnectivityResult.wifi]),
        child: child,
      ),
      home: Scaffold(body: Center(child: child)),
    ),
  );
  await tester.pumpAndSettle();
}

// The colors of every shadow painted at a non-zero elevation.
Set<Color> _castShadowColors(WidgetTester tester) => {
  for (final shape in tester.widgetList<PhysicalShape>(find.byType(PhysicalShape)))
    if (shape.elevation > 0) shape.shadowColor,
  for (final model in tester.widgetList<PhysicalModel>(find.byType(PhysicalModel)))
    if (model.elevation > 0) model.shadowColor,
};

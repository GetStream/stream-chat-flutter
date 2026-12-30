import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

void main() {
  final currentUser = OwnUser(id: 'current-user');

  // A message the moderation bounced, which opens the moderation dialog on a
  // long press.
  final bounced = Message(
    id: 'bounced',
    text: 'bad word',
    type: MessageType.error,
    createdAt: DateTime(2026),
    user: currentUser,
    state: MessageState.sent,
    moderation: const Moderation(action: ModerationAction.bounce, originalText: 'bad word'),
  );

  Widget buildScene(FocusNode composerFocus) {
    final client = MockClient();
    final clientState = MockClientState();
    final channel = MockChannel();
    final channelState = MockChannelState();

    when(() => client.state).thenReturn(clientState);
    when(() => clientState.currentUser).thenReturn(currentUser);
    when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(currentUser));
    when(() => channel.client).thenReturn(client);
    when(() => channel.state).thenReturn(channelState);
    when(() => channelState.read).thenReturn(const []);
    when(() => channelState.readStream).thenAnswer((_) => Stream.value(const []));

    return MaterialApp(
      builder: (context, child) => StreamChat(
        client: client,
        connectivityStream: Stream.value(const [ConnectivityResult.mobile]),
        child: StreamChannel(channel: channel, child: child!),
      ),
      home: Scaffold(
        body: Column(
          children: [
            Expanded(child: StreamMessageItem(message: bounced)),
            TextField(focusNode: composerFocus),
          ],
        ),
      ),
    );
  }

  testWidgets(
    'a long press on a message does not hand focus back to the composer',
    (tester) async {
      final composerFocus = FocusNode();
      addTearDown(composerFocus.dispose);
      await tester.pumpWidget(buildScene(composerFocus));
      composerFocus.requestFocus();
      await tester.pumpAndSettle();
      expect(composerFocus.hasFocus, isTrue);

      await tester.longPress(find.byType(StreamMessageItem));
      await tester.pumpAndSettle();
      expect(find.byType(ModeratedMessageActionsModal), findsOneWidget);

      // Dismisses the dialog without picking an action.
      await tester.tapAt(const Offset(4, 4));
      await tester.pumpAndSettle();

      expect(find.byType(ModeratedMessageActionsModal), findsNothing);
      expect(composerFocus.hasFocus, isFalse);
      // Touch screens open the menu with a long press; desktop uses a context menu.
    },
    variant: TargetPlatformVariant.only(TargetPlatform.android),
  );
}

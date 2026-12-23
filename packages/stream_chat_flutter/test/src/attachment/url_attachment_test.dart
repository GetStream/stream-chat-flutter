import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

void main() {
  testWidgets(
    'Shows the attachment title',
    (WidgetTester tester) async {
      final channel = MockChannel();
      final channelState = MockChannelState();

      when(() => channel.state).thenReturn(channelState);

      await tester.pumpWidget(
        MaterialApp(
          home: StreamChatTheme(
            data: StreamChatThemeData(),
            child: StreamChannel(
              channel: channel,
              child: SizedBox(
                child: StreamLinkPreviewAttachment(
                  message: Message(),
                  urlAttachment: Attachment(
                    title: 'Flutter',
                    titleLink: 'https://flutter.dev',
                  ),
                ),
              ),
            ),
          ),
        ),
      );

      // wait for the initial state to be rendered.
      await tester.pumpAndSettle();

      expect(find.text('Flutter'), findsOneWidget);
    },
  );

  testWidgets(
    'Shows the scraped url when the attachment has no title link',
    (WidgetTester tester) async {
      final channel = MockChannel();
      final channelState = MockChannelState();

      when(() => channel.state).thenReturn(channelState);

      const imageUrl = 'https://upload.wikimedia.org/flower.jpg';
      await tester.pumpWidget(
        MaterialApp(
          home: StreamChatTheme(
            data: StreamChatThemeData(),
            child: StreamChannel(
              channel: channel,
              child: SizedBox(
                child: StreamLinkPreviewAttachment(
                  message: Message(),
                  urlAttachment: Attachment(
                    type: 'image',
                    imageUrl: imageUrl,
                    ogScrapeUrl: imageUrl,
                  ),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text(imageUrl), findsOneWidget);
    },
  );
}

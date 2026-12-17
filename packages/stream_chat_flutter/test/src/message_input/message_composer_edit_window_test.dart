import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import 'message_composer_harness.dart';

void main() {
  testWidgets('shows a snackbar and reports an edit refused past its window', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    when(
      () => channel.updateMessage(any(), skipEnrichUrl: any(named: 'skipEnrichUrl')),
    ).thenThrow(_error(code: 142));
    Object? reported;

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        messageComposerController: _editing(),
        enableVoiceRecording: false,
        onError: (error, _) => reported = error,
      ),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    expect(find.text('You can no longer edit this message'), findsOneWidget);
    expect(
      reported,
      isA<StreamChatNetworkError>().having((it) => it.isMessageWindowExpired, 'isMessageWindowExpired', isTrue),
    );
  });

  testWidgets('reports any other refused edit to onError', (tester) async {
    useFakeRecordPlatform();
    final channel = composerChannel();
    when(
      () => channel.updateMessage(any(), skipEnrichUrl: any(named: 'skipEnrichUrl')),
    ).thenThrow(_error(code: ChatErrorCode.notAllowed.code));
    Object? reported;

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        messageComposerController: _editing(),
        enableVoiceRecording: false,
        onError: (error, _) => reported = error,
      ),
    );
    await tester.tap(find.byKey(const ValueKey('send_key')));
    await tester.pump();

    expect(find.text('You can no longer edit this message'), findsNothing);
    expect(reported, isA<StreamChatNetworkError>());
  });
}

// A composer controller editing a message the server already stores.
StreamMessageComposerController _editing() {
  final controller = StreamMessageComposerController(
    message: Message(
      id: 'message-id',
      text: 'Hello, edited',
      createdAt: DateTime.utc(2026, 12, 16, 12),
      user: User(id: 'user-id'),
    ),
  );
  addTearDown(controller.dispose);
  return controller;
}

StreamChatNetworkError _error({required int code}) {
  return StreamChatNetworkError.raw(
    code: code,
    message: 'Refused',
    statusCode: 403,
    data: ErrorResponse()
      ..code = code
      ..message = 'Refused'
      ..statusCode = 403,
  );
}

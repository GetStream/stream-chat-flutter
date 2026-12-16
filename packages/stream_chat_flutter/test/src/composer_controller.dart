import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import 'mocks.dart';

/// A composer controller on a channel with nothing in it, disposed when the
/// test ends.
///
/// Its attachments are checked against [validator] when one is given.
StreamMessageComposerController mockComposerController({StreamAttachmentValidator? validator}) {
  final client = MockClient();
  final channel = MockChannel();
  final channelState = MockChannelState();
  when(() => client.state.currentUser).thenReturn(OwnUser(id: 'me'));
  when(() => channel.client).thenReturn(client);
  when(() => channel.state).thenReturn(channelState);
  when(() => channelState.draft).thenReturn(null);

  final controller = StreamMessageComposerController(
    channel: channel,
    config: StreamMessageComposerConfig(attachmentValidator: validator),
  );
  addTearDown(controller.dispose);
  return controller;
}

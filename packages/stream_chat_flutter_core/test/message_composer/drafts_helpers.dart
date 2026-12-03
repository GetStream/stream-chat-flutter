import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

/// A draft of [text] saved for the fake channel.
Draft savedDraft(String text) {
  return Draft(
    channelCid: 'messaging:test',
    createdAt: DateTime(2026),
    message: DraftMessage(text: text),
  );
}

/// A composer on [channel] holding [text], disposed when the test ends.
StreamMessageComposerController draftsComposer(FakeChannel channel, {String? parentId, String? text}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    parentId: parentId,
    value: MessageComposerValue(text: text ?? ''),
  );
  addTearDown(composer.dispose);
  return composer;
}

/// A composer whose sends wait for [hook] before they are let through.
StreamMessageComposerController slowSendComposer(
  FakeChannel channel,
  Completer<void> hook, {
  String text = '',
  String? parentId,
}) {
  return StreamMessageComposerController(
    channel: channel,
    parentId: parentId,
    value: MessageComposerValue(text: text),
    config: StreamMessageComposerConfig(
      interceptors: [
        HookInterceptor(
          send: (details) async {
            await hook.future;
            return details.message;
          },
        ),
      ],
    ),
  );
}

/// A composer whose draft saves wait for [hook] before they go on.
StreamMessageComposerController slowDraftComposer(
  FakeChannel channel,
  Completer<void> hook, {
  MessageComposerValue value = const MessageComposerValue(),
}) {
  return StreamMessageComposerController(
    channel: channel,
    value: value,
    config: StreamMessageComposerConfig(
      interceptors: [
        HookInterceptor(
          saveDraft: (details) async {
            await hook.future;
            return details.message;
          },
        ),
      ],
    ),
  );
}

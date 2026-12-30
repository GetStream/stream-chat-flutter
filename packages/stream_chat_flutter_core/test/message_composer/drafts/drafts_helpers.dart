import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';

/// A draft of [text] saved for the fake channel.
Draft savedDraft(String text) {
  return Draft(
    channelCid: 'messaging:test',
    createdAt: DateTime(2026),
    message: DraftMessage(text: text),
  );
}

/// A composer on [channel] holding [text].
///
/// It is disposed when the test ends, unless [dispose] is false for a test
/// that disposes it itself.
StreamMessageComposerController draftsComposer(
  FakeChannel channel, {
  String? parentId,
  String? text,
  bool dispose = true,
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    parentId: parentId,
    value: MessageComposerValue(text: text ?? ''),
  );
  if (dispose) addTearDown(composer.dispose);
  return composer;
}

/// A composer whose sends and updates wait for [gate] before they reach
/// [channel].
///
/// It is disposed when the test ends, unless [dispose] is false for a test
/// that disposes it itself.
StreamMessageComposerController slowSendComposer(
  FakeChannel channel,
  Completer<void> gate, {
  String text = '',
  String? parentId,
  bool dispose = true,
}) {
  channel.sendGate = gate;
  final composer = StreamMessageComposerController(
    channel: channel,
    parentId: parentId,
    value: MessageComposerValue(text: text),
  );
  if (dispose) addTearDown(composer.dispose);
  return composer;
}

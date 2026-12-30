// ignore_for_file: cascade_invocations

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('text is the text of the field', () {
    final composer = _composer(FakeChannel(), text: 'hello');

    expect(composer.text, 'hello');
  });

  test('setting text writes it into the message', () {
    final composer = _composer(FakeChannel());

    composer.text = 'hello';

    expect(composer.value.text, 'hello');
  });

  test('setting textEditingValue writes its text into the message', () {
    final composer = _composer(FakeChannel());

    composer.textEditingValue = const TextEditingValue(text: 'hi', selection: TextSelection.collapsed(offset: 1));

    expect(composer.value.text, 'hi');
  });

  test('setting textEditingValue sets the cursor', () {
    final composer = _composer(FakeChannel());

    composer.textEditingValue = const TextEditingValue(text: 'hi', selection: TextSelection.collapsed(offset: 1));

    expect(composer.textEditingController.selection.baseOffset, 1);
  });
}

StreamMessageComposerController _composer(
  FakeChannel channel, {
  String? text,
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    value: MessageComposerValue(text: text ?? ''),
  );
  addTearDown(composer.dispose);
  return composer;
}

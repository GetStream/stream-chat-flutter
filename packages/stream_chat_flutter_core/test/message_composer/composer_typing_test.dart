// ignore_for_file: cascade_invocations

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('typing reports a keystroke', () {
    final channel = FakeChannel();
    final composer = _composer(channel);

    composer.textEditingController.text = 'h';

    expect(channel.keyStrokes, [null]);
  });

  test('typing in a thread reports the keystroke for the thread', () {
    final channel = FakeChannel();
    final composer = _composer(channel, parentId: 'parent');

    composer.textEditingController.text = 'h';

    expect(channel.keyStrokes, ['parent']);
  });

  test('setting the value reports no keystroke', () {
    final channel = FakeChannel();
    final composer = _composer(channel);

    composer.value = const MessageComposerValue(text: 'set, not typed');

    expect(channel.keyStrokes, isEmpty);
  });

  test('moving the cursor reports no keystroke', () {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hello');

    composer.textEditingController.selection = const TextSelection.collapsed(offset: 2);

    expect(channel.keyStrokes, isEmpty);
  });

  test('clearing the text reports no keystroke', () {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hello');

    composer.textEditingController.text = '';

    expect(channel.keyStrokes, isEmpty);
  });

  test('sendMessage leaves stopping typing to the channel, which does it as it sends', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'hi');

    await composer.sendMessage();

    expect(channel.stoppedTyping, isEmpty);
  });

  test('dispose stops typing after a keystroke was reported', () {
    final channel = FakeChannel();
    final composer = StreamMessageComposerController(channel: channel);
    composer.text = 'hi';

    composer.dispose();

    expect(channel.stoppedTyping, [null]);
  });

  test('dispose sends no stop typing when nothing was typed', () {
    final channel = FakeChannel();

    StreamMessageComposerController(
      channel: channel,
      value: const MessageComposerValue(text: 'hi'),
    ).dispose();

    expect(channel.stoppedTyping, isEmpty);
  });

  test('dispose sends no stop typing after the typed message is scheduled', () async {
    final channel = FakeChannel();
    final composer = StreamMessageComposerController(channel: channel);
    composer.text = 'hi';
    await composer.scheduleMessage(scheduledAt: DateTime.now().add(const Duration(days: 1)));

    composer.dispose();

    expect(channel.stoppedTyping, isEmpty);
  });

  test('dispose sends no stop typing after the edit is saved', () async {
    final channel = FakeChannel();
    final composer = StreamMessageComposerController(channel: channel)..edit(sentMessage());
    composer.text = 'fixed';
    await composer.updateMessage();

    composer.dispose();

    expect(channel.stoppedTyping, isEmpty);
  });

  test('dispose sends no stop typing after the typed message is sent', () async {
    final channel = FakeChannel();
    final composer = StreamMessageComposerController(channel: channel);
    composer.text = 'hi';
    await composer.sendMessage();

    composer.dispose();

    expect(channel.stoppedTyping, isEmpty);
  });

  test('typingEventsEnabled false sends no keystroke while typing', () {
    final channel = FakeChannel();
    final composer = StreamMessageComposerController(
      channel: channel,
      config: const StreamMessageComposerConfig(typingEventsEnabled: false),
    );
    addTearDown(composer.dispose);

    composer.textEditingController.text = 'hi';

    expect(channel.keyStrokes, isEmpty);
  });

  test('typingEventsEnabled false sends no stop-typing on dispose', () {
    final channel = FakeChannel();
    final composer = StreamMessageComposerController(
      channel: channel,
      config: const StreamMessageComposerConfig(typingEventsEnabled: false),
      value: const MessageComposerValue(text: 'hi'),
    );

    composer.dispose();

    expect(channel.stoppedTyping, isEmpty);
  });
}

StreamMessageComposerController _composer(
  FakeChannel channel, {
  String? parentId,
  String? text,
}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    parentId: parentId,
    value: MessageComposerValue(text: text ?? ''),
  );
  addTearDown(composer.dispose);
  return composer;
}

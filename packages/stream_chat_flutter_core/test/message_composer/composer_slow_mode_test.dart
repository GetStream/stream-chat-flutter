// ignore_for_file: cascade_invocations

import 'package:clock/clock.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('a send in slow mode starts the cooldown', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(cooldown: 10), text: 'first');

      composer.sendMessage();
      async.flushMicrotasks();

      expect(composer.cooldown.value, const Duration(seconds: 10));
    });
  });

  test('the cooldown counts whole seconds and never ends before the wait does', () {
    fakeAsync((async) {
      final channel = FakeChannel(cooldown: 5)
        ..lastMessageAt = clock.now().subtract(const Duration(milliseconds: 2500));
      final composer = _composer(channel, text: 'hi');
      async.flushMicrotasks();
      expect(composer.cooldown.value, const Duration(seconds: 3));

      async.elapse(const Duration(milliseconds: 2500));
      expect(composer.canSend, isFalse);
      async.elapse(const Duration(milliseconds: 500));
      expect((composer.cooldown.value, composer.canSend), (Duration.zero, true));
    });
  });

  test("a reply sent in a thread starts the cooldown of the channel's composer", () {
    fakeAsync((async) {
      final channel = FakeChannel(cooldown: 10);
      final composer = _composer(channel);
      final thread = StreamMessageComposerController(
        channel: channel,
        parentId: 'parent',
        value: const MessageComposerValue(text: 'reply'),
      );
      addTearDown(thread.dispose);

      thread.sendMessage();
      async.flushMicrotasks();

      expect(composer.cooldown.value, const Duration(seconds: 10));
    });
  });

  test('the cooldown counts down every second', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(cooldown: 10), text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();

      async.elapse(const Duration(seconds: 3));

      expect(composer.cooldown.value, const Duration(seconds: 7));
    });
  });

  test('a cooldown raised during the wait counts from the new cooldown', () {
    fakeAsync((async) {
      final channel = FakeChannel(cooldown: 10);
      final composer = _composer(channel, text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();
      async.elapse(const Duration(seconds: 3));

      channel.changeSettings(cooldown: 30);
      async.flushMicrotasks();

      expect(composer.cooldown.value, const Duration(seconds: 27));
    });
  });

  test('a message sent elsewhere during the wait starts the wait again', () {
    fakeAsync((async) {
      final channel = FakeChannel(cooldown: 10);
      final composer = _composer(channel, text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();
      async.elapse(const Duration(seconds: 4));

      // A thread reply sent without this composer, as from another device.
      channel.sendMessage(Message(text: 'reply', parentId: 'parent'));
      async.flushMicrotasks();

      expect(composer.cooldown.value, const Duration(seconds: 10));
    });
  });

  test('status reports slow mode while the cooldown runs', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(cooldown: 10), text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();

      composer.textEditingController.text = 'second';

      expect(composer.isSlowModeActive, isTrue);
    });
  });

  test('sendMessage during the cooldown is blocked', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(cooldown: 10), text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();
      composer.textEditingController.text = 'second';

      MessageComposerSendResult? result;
      composer.sendMessage().then((it) => result = it);
      async.flushMicrotasks();

      expect(result, const SendBlocked(SendBlockedReason.slowModeActive));
    });
  });

  test('sending is allowed again once the cooldown ends', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(cooldown: 10), text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();
      composer.textEditingController.text = 'second';

      async.elapse(const Duration(seconds: 10));

      expect(composer.canSend, isTrue);
    });
  });

  test('slow mode turned on while writing starts the cooldown from the last message', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = _composer(channel, text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();

      channel.changeSettings(cooldown: 10);
      async.flushMicrotasks();

      expect(composer.cooldown.value, const Duration(seconds: 10));
    });
  });

  test('gaining the right to skip slow mode ends the cooldown', () {
    fakeAsync((async) {
      final channel = FakeChannel(cooldown: 10);
      final composer = _composer(channel, text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();

      channel.capabilities = [...allCapabilities, ChannelCapability.skipSlowMode];
      async.flushMicrotasks();

      expect(composer.cooldown.value, Duration.zero);
    });
  });

  test('losing the right to skip slow mode starts the wait left from the last message', () {
    fakeAsync((async) {
      final channel = FakeChannel(
        cooldown: 10,
        capabilities: [...allCapabilities, ChannelCapability.skipSlowMode],
      );
      final composer = _composer(channel, text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();
      expect(composer.cooldown.value, Duration.zero);

      async.elapse(const Duration(seconds: 3));
      composer.textEditingController.text = 'second';
      channel.capabilities = allCapabilities;
      async.flushMicrotasks();

      expect((composer.cooldown.value, composer.canSend), (const Duration(seconds: 7), false));
    });
  });

  test('the cooldown does not notify the listeners while it ticks', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(cooldown: 10), text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();
      composer.textEditingController.text = 'second';
      var notified = 0;
      composer.addListener(() => notified += 1);

      async.elapse(const Duration(seconds: 3));

      expect(notified, 0);
    });
  });

  test('cooldown counts down after a message', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(cooldown: 10), text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();
      composer.textEditingController.text = 'second';

      expect(composer.cooldown.value, greaterThan(Duration.zero));
    });
  });

  test('cooldown is zero without slow mode', () {
    final composer = _composer(FakeChannel(), text: 'hi');

    expect(composer.cooldown.value, Duration.zero);
  });

  test('the cooldown keeps running on a channel frozen during it', () {
    fakeAsync((async) {
      final channel = FakeChannel(cooldown: 10);
      final composer = _composer(channel, text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();

      channel.changeSettings(frozen: true);
      async.flushMicrotasks();

      expect(composer.cooldown.value, greaterThan(Duration.zero));
      expect(composer.capabilities.value.isFrozen, isTrue);
    });
  });

  test('canSend is false during slow mode, true for an edit', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(cooldown: 10), text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();
      composer.text = 'second';
      final duringCooldown = composer.canSend;

      composer.edit(sentMessage(text: 'typo'));

      expect((duringCooldown, composer.canSend), (false, true));
    });
  });

  test('an edit during the cooldown is not blocked by slow mode', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(cooldown: 10), text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();

      composer.edit(sentMessage(text: 'typo'));

      expect(composer.cooldown.value, greaterThan(Duration.zero));
      expect(composer.canSend, isTrue);
    });
  });

  test('status reports slow mode for a new message during the cooldown', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(cooldown: 10), text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();

      expect(composer.isSlowModeActive, isTrue);
    });
  });
}

StreamMessageComposerController _composer(FakeChannel channel, {String? text}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    value: MessageComposerValue(text: text ?? ''),
  );
  addTearDown(composer.dispose);
  return composer;
}

// ignore_for_file: cascade_invocations

import 'package:clock/clock.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';

void main() {
  test('a send in slow mode starts the cooldown', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(cooldown: 10), text: 'first');

      composer.sendMessage();
      async.flushMicrotasks();

      expect(composer.cooldown.value, const Duration(seconds: 10));
    });
  });

  test('the cooldown rounds the wait left up to whole seconds', () {
    fakeAsync((async) {
      final channel = FakeChannel(cooldown: 5)
        ..lastMessageAt = clock.now().subtract(const Duration(milliseconds: 2500));
      final composer = _composer(channel, text: 'hi');

      async.flushMicrotasks();

      expect(composer.cooldown.value, const Duration(seconds: 3));
    });
  });

  test('canSend stays false until the wait is over', () {
    fakeAsync((async) {
      final channel = FakeChannel(cooldown: 5)
        ..lastMessageAt = clock.now().subtract(const Duration(milliseconds: 2500));
      final composer = _composer(channel, text: 'hi');
      async.flushMicrotasks();

      async.elapse(const Duration(milliseconds: 2500));

      expect(composer.canSend, isFalse);
    });
  });

  test('the cooldown ends with the wait', () {
    fakeAsync((async) {
      final channel = FakeChannel(cooldown: 5)
        ..lastMessageAt = clock.now().subtract(const Duration(milliseconds: 2500));
      final composer = _composer(channel, text: 'hi');
      async.flushMicrotasks();

      async.elapse(const Duration(seconds: 3));

      expect(composer.cooldown.value, Duration.zero);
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
      async.elapse(const Duration(seconds: 3));

      channel.capabilities = allCapabilities;
      async.flushMicrotasks();

      expect(composer.cooldown.value, const Duration(seconds: 7));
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

      expect(composer.cooldown.value, const Duration(seconds: 10));
    });
  });

  test('canSend allows an edit during the cooldown', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(cooldown: 10), text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();

      composer.edit(sentMessage(text: 'typo'));

      expect(composer.canSend, isTrue);
    });
  });

  test('starts the cooldown once a message is sent', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(cooldown: 10), text: 'first');
      composer.sendMessage();
      async.flushMicrotasks();

      expect(composer.cooldown.value, greaterThan(Duration.zero));
    });
  });

  group('isHeldBySlowMode', () {
    // A composer just after the current user sent a message, on a channel
    // whose slow mode waits [cooldown] seconds, or none for 0.
    StreamMessageComposerController composerAfterSend(
      FakeAsync async, {
      int cooldown = 10,
    }) {
      final channel = FakeChannel(cooldown: cooldown)..lastMessageAt = clock.now();
      final composer = _composer(channel, text: 'next');
      async.flushMicrotasks();
      return composer;
    }

    test('holds back a new message during the cooldown', () {
      fakeAsync((async) {
        final composer = composerAfterSend(async);

        expect(composer.isHeldBySlowMode, isTrue);
      });
    });

    test('holds back nothing without slow mode', () {
      fakeAsync((async) {
        final composer = composerAfterSend(async, cooldown: 0);

        expect(composer.isHeldBySlowMode, isFalse);
      });
    });

    test("doesn't hold back an edit of a sent message", () {
      fakeAsync((async) {
        final composer = composerAfterSend(async)..edit(sentMessage());

        expect(composer.cooldown.value, greaterThan(Duration.zero));
        expect(composer.isHeldBySlowMode, isFalse);
      });
    });

    test('holds back an edit of a message whose send failed', () {
      fakeAsync((async) {
        final unsent = Message(id: 'local-1', text: 'typo', user: signedInUser).copyWith(
          state: MessageState.sendingFailed(skipPush: false, skipEnrichUrl: false),
        );
        final composer = composerAfterSend(async)..edit(unsent);

        expect(composer.isHeldBySlowMode, isTrue);
      });
    });

    test('holds back an edit of a bounced message', () {
      fakeAsync((async) {
        final bounced = Message(
          id: 'bounced-1',
          text: 'bad word',
          type: MessageType.error,
          user: signedInUser,
          moderation: const Moderation(action: ModerationAction.bounce, originalText: 'bad word'),
        );
        final composer = composerAfterSend(async)..edit(bounced);

        expect(composer.isHeldBySlowMode, isTrue);
      });
    });

    test("doesn't hold back an edit of a scheduled message", () {
      fakeAsync((async) {
        final channel = FakeChannel(cooldown: 10)..lastMessageAt = clock.now();
        final composer = _composer(channel, text: 'next');
        async.flushMicrotasks();
        final scheduled = ScheduledMessage(
          cid: channel.cid,
          user: signedInUser,
          message: Message(id: 'scheduled-1', text: 'good morning'),
          scheduledAt: clock.now().add(const Duration(days: 1)),
          status: ScheduledMessageStatus.scheduled,
        );
        channel.client.listScheduled(scheduled);

        composer.editScheduled(scheduled);

        expect(composer.cooldown.value, greaterThan(Duration.zero));
        expect(composer.isHeldBySlowMode, isFalse);
      });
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

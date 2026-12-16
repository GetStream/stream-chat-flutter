import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';

void main() {
  final later = DateTime.now().add(const Duration(days: 1));

  final cases = <(String, _Mode, Future<MessageComposerSendResult> Function(StreamMessageComposerController))>[
    ('sendMessage', _Mode.editing, (it) => it.sendMessage()),
    ('sendMessage', _Mode.editingScheduled, (it) => it.sendMessage()),
    ('scheduleMessage', _Mode.editing, (it) => it.scheduleMessage(scheduledAt: later)),
    ('scheduleMessage', _Mode.editingScheduled, (it) => it.scheduleMessage(scheduledAt: later)),
    ('updateMessage', _Mode.composing, (it) => it.updateMessage()),
    ('updateMessage', _Mode.editingScheduled, (it) => it.updateMessage()),
    ('updateScheduledMessage', _Mode.composing, (it) => it.updateScheduledMessage()),
    ('updateScheduledMessage', _Mode.editing, (it) => it.updateScheduledMessage()),
    ('rescheduleMessage', _Mode.composing, (it) => it.rescheduleMessage(scheduledAt: later)),
    ('rescheduleMessage', _Mode.editing, (it) => it.rescheduleMessage(scheduledAt: later)),
  ];

  for (final (method, mode, send) in cases) {
    test('$method while ${mode.label} is refused as unavailable', () async {
      final composer = await _composerIn(FakeChannel(), mode);

      final result = await send(composer);

      expect(result, const SendBlocked(SendBlockedReason.unavailable));
    });

    test('$method while ${mode.label} leaves the composer alone', () async {
      final composer = await _composerIn(FakeChannel(), mode);
      final before = composer.value;

      await send(composer);
      await pumpEventQueue();

      expect(composer.value, before);
    });

    test('$method while ${mode.label} reaches nothing in the channel', () async {
      final channel = FakeChannel();
      final composer = await _composerIn(channel, mode);

      await send(composer);
      await pumpEventQueue();

      expect(channel.sent, isEmpty);
      expect(channel.updated, isEmpty);
      expect(channel.scheduled, isEmpty);
      expect(channel.client.scheduledEdits, isEmpty);
      expect(channel.deletedDrafts, isEmpty);
    });
  }
}

// A composer on [channel] holding a draft, in [mode].
Future<StreamMessageComposerController> _composerIn(FakeChannel channel, _Mode mode) async {
  final composer = StreamMessageComposerController(
    channel: channel,
    value: const MessageComposerValue(text: 'my draft'),
  );
  addTearDown(composer.dispose);
  switch (mode) {
    case _Mode.composing:
      break;
    case _Mode.editing:
      composer.edit(sentMessage(text: 'sent'));
    case _Mode.editingScheduled:
      composer.editScheduled(_scheduled(channel));
  }
  await pumpEventQueue();
  return composer;
}

enum _Mode {
  composing('writing a new message'),
  editing('editing a sent message'),
  editingScheduled('editing a scheduled message');

  const _Mode(this.label);

  final String label;
}

ScheduledMessage _scheduled(FakeChannel channel) {
  return ScheduledMessage(
    cid: channel.cid,
    user: signedInUser,
    message: Message(id: 'scheduled-1', text: 'good morning'),
    scheduledAt: DateTime.now().add(const Duration(days: 1)),
    status: ScheduledMessageStatus.scheduled,
  );
}

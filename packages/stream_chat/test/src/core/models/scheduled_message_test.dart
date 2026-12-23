import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

void main() {
  test('ScheduledMessageFailure equals a failure of the same kind and values, with the same hash code', () {
    const updating = ScheduledMessageFailure.updatingFailed(isRetriable: true);
    const sending = ScheduledMessageFailure.sendingFailed();

    expect(updating, const ScheduledMessageFailure.updatingFailed(isRetriable: true));
    expect(updating.hashCode, const ScheduledMessageFailure.updatingFailed(isRetriable: true).hashCode);
    expect(updating, isNot(const ScheduledMessageFailure.updatingFailed(isRetriable: false)));
    expect(const ScheduledMessageFailure.schedulingFailed(), const ScheduledMessageFailure.schedulingFailed());
    expect(sending, isNot(const ScheduledMessageFailure.schedulingFailed()));
  });

  test('ScheduledMessage tells apart a renamed channel', () {
    ScheduledMessage inChannel(String name) => ScheduledMessage(
      cid: 'messaging:general',
      channel: ChannelModel(cid: 'messaging:general', custom: {'name': name}),
      user: User(id: 'alice'),
      message: Message(id: 'scheduled-id', text: 'Good morning'),
      scheduledAt: DateTime.utc(2026, 11, 2, 9),
      status: ScheduledMessageStatus.scheduled,
    );

    final scheduledMessage = inChannel('General');
    final renamed = inChannel('Renamed');

    expect(renamed, isNot(scheduledMessage));
  });

  test('ScheduledMessage equals one with another summary of the same channel', () {
    ScheduledMessage withSummary() => ScheduledMessage(
      cid: 'messaging:general',
      // Each summary is dated when it is built, so two never compare equal.
      channel: ChannelModel(cid: 'messaging:general', custom: const {'name': 'General'}),
      user: User(id: 'alice'),
      message: Message(id: 'scheduled-id', text: 'Good morning'),
      scheduledAt: DateTime.utc(2026, 11, 2, 9),
      status: ScheduledMessageStatus.scheduled,
    );

    final first = withSummary();
    final second = withSummary();

    expect(second, first);
    expect(second.hashCode, first.hashCode);
  });

  test('ScheduledMessage takes its dates from the server', () {
    final scheduledMessage = ScheduledMessage(
      cid: 'messaging:general',
      user: User(id: 'alice'),
      message: Message(id: 'scheduled-id', text: 'Good morning'),
      scheduledAt: DateTime.utc(2026, 11, 2, 9),
      status: ScheduledMessageStatus.scheduled,
      createdAt: DateTime.utc(2026, 10, 29, 10),
      updatedAt: DateTime.utc(2026, 10, 29, 10, 5),
    );

    expect(scheduledMessage.remoteCreatedAt, DateTime.utc(2026, 10, 29, 10));
    expect(scheduledMessage.remoteUpdatedAt, DateTime.utc(2026, 10, 29, 10, 5));
    expect(scheduledMessage.localCreatedAt, isNull);
    expect(scheduledMessage.localUpdatedAt, isNull);
  });

  test('ScheduledMessage takes the ID of its message when given none', () {
    final scheduledMessage = ScheduledMessage(
      cid: 'messaging:general',
      user: User(id: 'alice'),
      message: Message(id: 'message-id', text: 'Good morning'),
      scheduledAt: DateTime.utc(2026, 11, 2, 9),
      status: ScheduledMessageStatus.preparingToSchedule,
    );

    expect(scheduledMessage.id, 'message-id');
  });

  test('ScheduledMessage not on the server yet is dated on this device', () {
    final scheduledMessage = ScheduledMessage(
      cid: 'messaging:general',
      user: User(id: 'alice'),
      message: Message(id: 'message-id', text: 'Good morning'),
      scheduledAt: DateTime.utc(2026, 11, 2, 9),
      status: ScheduledMessageStatus.preparingToSchedule,
      localCreatedAt: DateTime.utc(2026, 10, 29, 10),
      localUpdatedAt: DateTime.utc(2026, 10, 29, 10, 5),
    );

    expect(scheduledMessage.createdAt, DateTime.utc(2026, 10, 29, 10));
    expect(scheduledMessage.updatedAt, DateTime.utc(2026, 10, 29, 10, 5));
  });

  test('ScheduledMessageStatus.isPending is true until the message is sent or fails', () {
    expect(ScheduledMessageStatus.preparingToSchedule.isPending, isTrue);
    expect(ScheduledMessageStatus.scheduled.isPending, isTrue);
    expect(ScheduledMessageStatus.sending.isPending, isTrue);
    expect(ScheduledMessageStatus.failed.isPending, isFalse);
    expect(ScheduledMessageStatus.canceled.isPending, isFalse);
    expect(ScheduledMessageStatus.sent.isPending, isFalse);
  });

  test('ScheduledMessage.copyWith clears the failure reason only when told to', () {
    final failed = ScheduledMessage(
      cid: 'messaging:general',
      user: User(id: 'alice'),
      message: Message(id: 'message-id', text: 'Good morning'),
      scheduledAt: DateTime.utc(2026, 11, 2, 9),
      status: ScheduledMessageStatus.failed,
      failure: const ScheduledMessageUpdatingFailed(isRetriable: true),
    );

    expect(failed.copyWith().failure, const ScheduledMessageUpdatingFailed(isRetriable: true));
    expect(failed.copyWith(failure: null).failure, isNull);
  });
}

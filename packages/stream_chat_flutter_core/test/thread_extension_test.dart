import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

void main() {
  test("Thread.deleteReply keeps the thread's dates when it removes the last reply", () {
    final reply = Message(id: 'reply-id', parentId: 'parent-id', createdAt: DateTime.utc(2026, 1, 3));
    final thread = Thread(
      channelCid: 'messaging:general',
      parentMessageId: 'parent-id',
      createdByUserId: 'creator',
      replyCount: 1,
      participantCount: 1,
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026, 1, 5),
      lastMessageAt: DateTime.utc(2026, 1, 4),
      latestReplies: [reply],
    );

    final updated = thread.deleteReply(reply);

    expect((updated.updatedAt, updated.lastMessageAt), (DateTime.utc(2026, 1, 5), DateTime.utc(2026, 1, 4)));
  });

  test("Thread.updateParent keeps the thread's deletion date when the parent is not deleted", () {
    final thread = Thread(
      channelCid: 'messaging:general',
      parentMessageId: 'parent-id',
      createdByUserId: 'creator',
      replyCount: 1,
      participantCount: 1,
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
      deletedAt: DateTime.utc(2026, 1, 2),
    );

    final updated = thread.updateParent(Message(id: 'parent-id', text: 'Edited'));

    expect(updated.deletedAt, DateTime.utc(2026, 1, 2));
  });

  test('Thread.deleteReply moves lastMessageAt to the reply before the deleted one', () {
    final firstReplyAt = DateTime(2026, 10, 20, 10);
    final thread = _threadWithReplies(
      latestReplies: [
        Message(id: 'first', parentId: 'parent', createdAt: firstReplyAt),
        Message(id: 'last', parentId: 'parent', createdAt: DateTime(2026, 10, 20, 11)),
      ],
    );

    final updated = thread.deleteReply(Message(id: 'last', parentId: 'parent'));

    expect(updated.lastMessageAt, firstReplyAt);
  });

  test('Thread.deleteReply leaves the thread unchanged for a reply it does not hold', () {
    final thread = _threadWithReplies(
      latestReplies: [
        Message(id: 'first', parentId: 'parent', createdAt: DateTime(2026, 10, 20, 10)),
      ],
    );

    final updated = thread.deleteReply(Message(id: 'unsent', parentId: 'parent'));

    expect(updated, same(thread));
  });
}

// A thread under the 'parent' message whose latest replies are [latestReplies].
Thread _threadWithReplies({required List<Message> latestReplies}) {
  final lastReplyAt = latestReplies.last.createdAt;
  return Thread(
    channelCid: 'messaging:general',
    parentMessageId: 'parent',
    createdByUserId: 'user',
    replyCount: latestReplies.length,
    participantCount: 1,
    lastMessageAt: lastReplyAt,
    updatedAt: lastReplyAt,
    latestReplies: latestReplies,
  );
}

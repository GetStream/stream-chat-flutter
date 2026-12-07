import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

void main() {
  test('Event.fromJson reads every thread field from its v1 keys, with custom data in custom', () {
    const channelJson = {'id': 'general', 'type': 'messaging', 'cid': 'messaging:general'};
    const parentJson = {'id': 'parent-id', 'text': 'Where do we meet?'};
    const replyJson = {'id': 'reply-id', 'text': 'At the station', 'parent_id': 'parent-id'};
    const creatorJson = {'id': 'creator-id'};
    const participantJson = {'id': 'participant-id'};
    const readerJson = {'id': 'reader-id'};
    const draftJson = {
      'channel_cid': 'messaging:general',
      'created_at': '2024-06-05T10:00:00.000Z',
      'parent_id': 'parent-id',
      'message': {'id': 'draft-id', 'text': 'Maybe at noon'},
    };

    final event = Event.fromJson(const {
      'type': 'thread.updated',
      'thread': {
        'active_participant_count': 2,
        'channel_cid': 'messaging:general',
        'channel': channelJson,
        'created_at': '2024-06-01T10:00:00.000Z',
        'updated_at': '2024-06-02T10:00:00.000Z',
        'deleted_at': '2024-06-03T10:00:00.000Z',
        'created_by_user_id': 'creator-id',
        'created_by': creatorJson,
        'title': 'Meeting point',
        'parent_message_id': 'parent-id',
        'parent_message': parentJson,
        'reply_count': 4,
        'participant_count': 3,
        'thread_participants': [
          {
            'channel_cid': 'messaging:general',
            'created_at': '2024-06-01T11:00:00.000Z',
            'last_read_at': '2024-06-02T11:00:00.000Z',
            'last_thread_message_at': '2024-06-02T12:00:00.000Z',
            'left_thread_at': '2024-06-03T12:00:00.000Z',
            'thread_id': 'parent-id',
            'user_id': 'participant-id',
            'user': participantJson,
          },
        ],
        'last_message_at': '2024-06-02T09:00:00.000Z',
        'latest_replies': [replyJson],
        'read': [
          {
            'user': readerJson,
            'last_read': '2024-06-02T13:00:00.000Z',
            'unread_messages': 1,
            'last_read_message_id': 'reply-id',
          },
        ],
        'draft': draftJson,
        'priority': 'high',
      },
    });

    final thread = event.thread!;
    // A channel compares by identity, so it is checked on its own.
    expect(thread.channel?.cid, 'messaging:general');
    expect(
      thread,
      Thread(
        activeParticipantCount: 2,
        channelCid: 'messaging:general',
        channel: thread.channel,
        createdAt: DateTime.utc(2024, 6, 1, 10),
        updatedAt: DateTime.utc(2024, 6, 2, 10),
        deletedAt: DateTime.utc(2024, 6, 3, 10),
        createdByUserId: 'creator-id',
        createdBy: User.fromJson(const {...creatorJson}),
        title: 'Meeting point',
        parentMessageId: 'parent-id',
        parentMessage: Message.fromJson(const {...parentJson}),
        replyCount: 4,
        participantCount: 3,
        threadParticipants: [
          ThreadParticipant(
            channelCid: 'messaging:general',
            createdAt: DateTime.utc(2024, 6, 1, 11),
            lastReadAt: DateTime.utc(2024, 6, 2, 11),
            lastThreadMessageAt: DateTime.utc(2024, 6, 2, 12),
            leftThreadAt: DateTime.utc(2024, 6, 3, 12),
            threadId: 'parent-id',
            userId: 'participant-id',
            user: User.fromJson(const {...participantJson}),
          ),
        ],
        lastMessageAt: DateTime.utc(2024, 6, 2, 9),
        latestReplies: [
          Message.fromJson(const {...replyJson}),
        ],
        read: [
          Read(
            user: User.fromJson(const {...readerJson}),
            lastRead: DateTime.utc(2024, 6, 2, 13),
            unreadMessages: 1,
            lastReadMessageId: 'reply-id',
          ),
        ],
        draft: Draft.fromJson(const {...draftJson}),
        custom: const {'priority': 'high'},
      ),
    );
  });

  test('Event.fromJson reads a thread sent without participants, replies, reads or a draft', () {
    final event = Event.fromJson(const {
      'type': 'message.read',
      'thread': {
        'active_participant_count': 0,
        'channel_cid': 'messaging:general',
        'created_at': '2024-06-01T10:00:00.000Z',
        'updated_at': '2024-06-02T10:00:00.000Z',
        'created_by_user_id': 'creator-id',
        'title': '',
        'parent_message_id': 'parent-id',
        'reply_count': 0,
        'participant_count': 1,
        'last_message_at': '2024-06-02T09:00:00.000Z',
      },
    });

    expect(
      event.thread,
      Thread(
        activeParticipantCount: 0,
        channelCid: 'messaging:general',
        createdAt: DateTime.utc(2024, 6, 1, 10),
        updatedAt: DateTime.utc(2024, 6, 2, 10),
        createdByUserId: 'creator-id',
        title: '',
        parentMessageId: 'parent-id',
        replyCount: 0,
        participantCount: 1,
        lastMessageAt: DateTime.utc(2024, 6, 2, 9),
      ),
    );
  });
}

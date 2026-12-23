import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_chat_persistence/src/codec/attachment_codec.dart';
import 'package:stream_chat_persistence/src/codec/message_state_codec.dart';
import 'package:stream_chat_persistence/src/db/drift_chat_database.dart';
import 'package:stream_chat_persistence/src/mapper/pinned_message_mapper.dart';

import '../utils/date_matcher.dart';

void main() {
  test('toMessage should map the entity into Message', () {
    final user = User(id: 'testUserId');
    final quotedMessage = Message(id: 'testQuotedMessageId');
    final reactions = List.generate(
      3,
      (index) => Reaction(
        messageId: 'testMessageId',
        createdAt: DateTime.now(),
        type: 'testType$index',
        user: user,
        score: math.Random().nextInt(50),
      ),
    );
    final attachments = List.generate(
      3,
      (index) => Attachment(
        id: 'testAttachmentId',
        type: 'testAttachmentType',
        assetUrl: 'testAssetUrl',
      ),
    );
    final poll = Poll(
      id: 'testPollId',
      name: 'testQuestion',
      options: const [
        PollOption(
          id: 'testOptionId',
          text: 'testOptionText',
        ),
      ],
    );
    final entity = PinnedMessageEntity(
      id: 'testMessageId',
      attachments: attachments.map((it) => jsonEncode(it.toData())).toList(),
      channelCid: 'testCid',
      type: 'testType',
      parentId: 'testParentId',
      quotedMessageId: quotedMessage.id,
      pollId: poll.id,
      command: 'testCommand',
      localCreatedAt: DateTime.now(),
      remoteCreatedAt: DateTime.now().add(const Duration(seconds: 1)),
      shadowed: math.Random().nextBool(),
      silent: true,
      showInChannel: math.Random().nextBool(),
      replyCount: 33,
      reactionGroups: reactions.fold(
        {},
        (prev, curr) => prev
          ?..update(
            curr.type,
            (value) => value.copyWith(
              count: value.count + 1,
              sumScores: value.sumScores + curr.score,
            ),
            ifAbsent: () => ReactionGroup(
              count: 1,
              sumScores: curr.score,
            ),
          ),
      ),
      mentionedChannel: true,
      mentionedGroupIds: const ['testGroupId1', 'testGroupId2'],
      mentionedGroups: [
        jsonEncode({
          'created_at': '2024-01-02T00:00:00.000Z',
          'description': 'The engineers',
          'id': 'testGroupId1',
          'members': [
            {'created_at': '2024-01-03T00:00:00.000Z', 'group_id': 'testGroupId1', 'is_admin': true, 'user_id': 'u1'},
          ],
          'name': 'Engineering',
          'updated_at': '2024-01-04T00:00:00.000Z',
        }),
      ],
      mentionedHere: false,
      mentionedRoles: const ['admin', 'moderator'],
      mentionedUsers: [
        jsonEncode(User(id: 'testuser')),
      ],
      state: jsonEncode(MessageState.sent.toData()),
      localUpdatedAt: DateTime.now(),
      remoteUpdatedAt: DateTime.now().add(const Duration(seconds: 1)),
      messageTextUpdatedAt: DateTime.now().add(const Duration(minutes: 5)),
      custom: {'extra_test_data': 'custom'},
      userId: user.id,
      channelRole: 'channel_member',
      localDeletedAt: DateTime.now(),
      remoteDeletedAt: DateTime.now().add(const Duration(seconds: 1)),
      deletedForMe: false,
      messageText: 'Hello',
      pinned: true,
      pinExpires: DateTime.now().toUtc(),
      pinnedAt: DateTime.now(),
      pinnedByUserId: user.id,
      i18n: const {
        'en_text': 'Hello',
        'hi_text': 'नमस्ते',
        'language': 'en',
      },
      restrictedVisibility: const ['user-id-2'],
      html: '<p>Hello</p>',
      mml: '<mml>Hello</mml>',
      deletedReplyCount: 2,
    );
    final message = entity.toMessage(
      user: user,
      pinnedBy: user,
      latestReactions: reactions,
      ownReactions: reactions,
      quotedMessage: quotedMessage,
      poll: poll,
    );

    expect(message, isA<Message>());
    expect(message.id, entity.id);
    expect(message.type, entity.type);
    expect(message.parentId, entity.parentId);
    expect(message.quotedMessageId, entity.quotedMessageId);
    expect(message.pollId, entity.pollId);
    expect(message.command, entity.command);
    expect(message.localCreatedAt, isSameDateAs(entity.localCreatedAt));
    expect(message.remoteCreatedAt, isSameDateAs(entity.remoteCreatedAt));
    expect(message.shadowed, entity.shadowed);
    expect(message.silent, isTrue);
    expect(message.showInChannel, entity.showInChannel);
    expect(message.mentionedChannel, entity.mentionedChannel);
    expect(message.mentionedGroupIds, entity.mentionedGroupIds);
    expect(message.mentionedGroups, [
      UserGroup(
        createdAt: DateTime.utc(2024, 1, 2),
        description: 'The engineers',
        id: 'testGroupId1',
        members: [
          UserGroupMember(createdAt: DateTime.utc(2024, 1, 3), groupId: 'testGroupId1', isAdmin: true, userId: 'u1'),
        ],
        name: 'Engineering',
        updatedAt: DateTime.utc(2024, 1, 4),
      ),
    ]);
    expect(message.mentionedHere, entity.mentionedHere);
    expect(message.mentionedRoles, entity.mentionedRoles);
    for (var i = 0; i < message.mentionedUsers.length; i++) {
      final entityMentionedUser = User.fromJson(jsonDecode(entity.mentionedUsers[i]));
      expect(message.mentionedUsers[i].id, entityMentionedUser.id);
    }
    expect(message.replyCount, entity.replyCount);
    expect(message.reactionGroups, entity.reactionGroups);
    expect(message.state, messageStateFromData(jsonDecode(entity.state)));
    expect(message.localUpdatedAt, isSameDateAs(entity.localUpdatedAt));
    expect(message.remoteUpdatedAt, isSameDateAs(entity.remoteUpdatedAt));
    expect(
      message.messageTextUpdatedAt,
      isSameDateAs(entity.messageTextUpdatedAt),
    );
    expect(message.custom, entity.custom);
    expect(message.user!.id, entity.userId);
    expect(message.localDeletedAt, isSameDateAs(entity.localDeletedAt));
    expect(message.remoteDeletedAt, isSameDateAs(entity.remoteDeletedAt));
    expect(message.deletedForMe, entity.deletedForMe);
    expect(message.text, entity.messageText);
    expect(message.channelRole, entity.channelRole);
    expect(message.pinned, entity.pinned);
    expect(message.pinExpires, isSameDateAs(entity.pinExpires));
    expect(message.pinnedAt, isSameDateAs(entity.pinnedAt));
    expect(message.pinnedBy!.id, entity.pinnedByUserId);
    expect(message.reactionGroups, entity.reactionGroups);
    expect(message.i18n, entity.i18n);
    for (var i = 0; i < message.attachments.length; i++) {
      final messageAttachment = message.attachments[i];
      final entityAttachmentData = jsonDecode(entity.attachments[i]);
      final entityAttachment = attachmentFromData(entityAttachmentData);
      expect(messageAttachment.id, entityAttachment.id);
      expect(messageAttachment.type, entityAttachment.type);
      expect(messageAttachment.assetUrl, entityAttachment.assetUrl);
    }
    expect(message.restrictedVisibility, entity.restrictedVisibility);
    expect(message.cid, entity.channelCid);
    expect(message.html, entity.html);
    expect(message.mml, entity.mml);
    expect(message.deletedReplyCount, entity.deletedReplyCount);
  });

  test('toEntity should map message into MessageEntity', () {
    const cid = 'testCid';
    final user = User(id: 'testUserId');
    final quotedMessage = Message(id: 'testQuotedMessageId');
    final reactions = List.generate(
      3,
      (index) => Reaction(
        messageId: 'testMessageId',
        createdAt: DateTime.now(),
        type: 'testType$index',
        user: user,
        score: math.Random().nextInt(50),
      ),
    );
    final attachments = List.generate(
      3,
      (index) => Attachment(
        id: 'testAttachmentId',
        type: 'testAttachmentType',
        assetUrl: 'testAssetUrl',
      ),
    );
    final poll = Poll(
      id: 'testPollId',
      name: 'testQuestion',
      options: const [
        PollOption(
          id: 'testOptionId',
          text: 'testOptionText',
        ),
      ],
    );
    final message = Message(
      id: 'testMessageId',
      attachments: attachments,
      type: 'testType',
      parentId: 'testParentId',
      quotedMessageId: quotedMessage.id,
      pollId: poll.id,
      command: 'testCommand',
      localCreatedAt: DateTime.now(),
      createdAt: DateTime.now().add(const Duration(seconds: 1)),
      shadowed: math.Random().nextBool(),
      silent: true,
      showInChannel: math.Random().nextBool(),
      replyCount: 33,
      mentionedChannel: true,
      mentionedGroupIds: const ['testGroupId1', 'testGroupId2'],
      mentionedGroups: [
        UserGroup(
          createdAt: DateTime.utc(2024, 1, 2),
          description: 'The engineers',
          id: 'testGroupId1',
          members: [
            UserGroupMember(createdAt: DateTime.utc(2024, 1, 3), groupId: 'testGroupId1', isAdmin: true, userId: 'u1'),
          ],
          name: 'Engineering',
          updatedAt: DateTime.utc(2024, 1, 4),
        ),
      ],
      mentionedHere: false,
      mentionedRoles: const ['admin', 'moderator'],
      mentionedUsers: [
        User(id: 'testuser'),
      ],
      reactionGroups: reactions.fold(
        {},
        (prev, curr) => prev
          ?..update(
            curr.type,
            (value) => value.copyWith(
              count: value.count + 1,
              sumScores: value.sumScores + curr.score,
            ),
            ifAbsent: () => ReactionGroup(
              count: 1,
              sumScores: curr.score,
            ),
          ),
      ),
      localUpdatedAt: DateTime.now(),
      updatedAt: DateTime.now().add(const Duration(seconds: 1)),
      messageTextUpdatedAt: DateTime.now().add(const Duration(minutes: 5)),
      custom: const {'extra_test_data': 'custom'},
      user: user,
      channelRole: 'channel_member',
      localDeletedAt: DateTime.now(),
      deletedAt: DateTime.now().add(const Duration(seconds: 1)),
      deletedForMe: true,
      text: 'Hello',
      pinned: true,
      pinExpires: DateTime.now(),
      pinnedAt: DateTime.now(),
      pinnedBy: user,
      i18n: const {
        'en_text': 'Hello',
        'hi_text': 'नमस्ते',
        'language': 'en',
      },
      restrictedVisibility: const ['user-id-2'],
      html: '<p>Hello</p>',
      mml: '<mml>Hello</mml>',
      deletedReplyCount: 2,
    );
    final entity = message.toPinnedEntity(cid: cid);
    expect(entity, isA<PinnedMessageEntity>());
    expect(entity.id, message.id);
    expect(entity.type, message.type);
    expect(entity.parentId, message.parentId);
    expect(entity.quotedMessageId, message.quotedMessageId);
    expect(entity.pollId, message.pollId);
    expect(entity.command, message.command);
    expect(entity.localCreatedAt, isSameDateAs(message.localCreatedAt));
    expect(entity.remoteCreatedAt, isSameDateAs(message.remoteCreatedAt));
    expect(entity.shadowed, message.shadowed);
    expect(entity.silent, isTrue);
    expect(entity.showInChannel, message.showInChannel);
    expect(entity.replyCount, message.replyCount);
    expect(entity.mentionedChannel, message.mentionedChannel);
    expect(entity.mentionedGroupIds, message.mentionedGroupIds);
    expect(entity.mentionedGroups?.map(jsonDecode), [
      {
        'created_at': '2024-01-02T00:00:00.000Z',
        'description': 'The engineers',
        'id': 'testGroupId1',
        'members': [
          {'created_at': '2024-01-03T00:00:00.000Z', 'group_id': 'testGroupId1', 'is_admin': true, 'user_id': 'u1'},
        ],
        'name': 'Engineering',
        'updated_at': '2024-01-04T00:00:00.000Z',
      },
    ]);
    expect(entity.mentionedHere, message.mentionedHere);
    expect(entity.mentionedRoles, message.mentionedRoles);
    expect(entity.mentionedUsers, message.mentionedUsers.map(jsonEncode).toList());
    expect(entity.state, jsonEncode(message.state.toData()));
    expect(entity.localUpdatedAt, isSameDateAs(message.localUpdatedAt));
    expect(entity.remoteUpdatedAt, isSameDateAs(message.remoteUpdatedAt));
    expect(
      message.messageTextUpdatedAt,
      isSameDateAs(entity.messageTextUpdatedAt),
    );
    expect(entity.custom, message.custom);
    expect(entity.userId, message.user!.id);
    expect(entity.localDeletedAt, isSameDateAs(message.localDeletedAt));
    expect(entity.remoteDeletedAt, isSameDateAs(message.remoteDeletedAt));
    expect(entity.deletedForMe, message.deletedForMe);
    expect(entity.messageText, message.text);
    expect(entity.channelRole, message.channelRole);
    expect(entity.pinned, message.pinned);
    expect(entity.pinExpires, isSameDateAs(message.pinExpires));
    expect(entity.pinnedAt, isSameDateAs(message.pinnedAt));
    expect(entity.pinnedByUserId, message.pinnedBy!.id);
    expect(entity.reactionGroups, message.reactionGroups);
    expect(
      entity.attachments,
      message.attachments.map((it) => jsonEncode(it.toData())).toList(),
    );
    expect(entity.i18n, message.i18n);
    expect(entity.restrictedVisibility, message.restrictedVisibility);
    expect(entity.html, message.html);
    expect(entity.mml, message.mml);
    expect(entity.deletedReplyCount, message.deletedReplyCount);
  });
}

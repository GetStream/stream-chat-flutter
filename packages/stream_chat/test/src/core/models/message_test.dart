import 'package:stream_chat/src/core/models/attachment.dart';
// ignore_for_file: avoid_redundant_argument_values, lines_longer_than_80_chars, deprecated_member_use_from_same_package

import 'package:stream_chat/src/core/models/message.dart';
import 'package:stream_chat/src/core/models/message_state.dart';
import 'package:stream_chat/src/core/models/moderation.dart';
import 'package:stream_chat/src/core/models/poll.dart';
import 'package:stream_chat/src/core/models/poll_option.dart';
import 'package:stream_chat/src/core/models/reaction_group.dart';
import 'package:stream_chat/src/core/models/user.dart';
import 'package:stream_chat/src/core/models/user_group.dart';
import 'package:stream_chat/src/core/util/message_decoding.dart';
import 'package:stream_chat/src/core/util/message_mentions.dart';
import 'package:test/test.dart';

import '../../utils.dart';

void main() {
  Message message({Map<String, Object?> mood = const {'mood': 'happy'}}) => Message(
    id: 'm1',
    text: 'Hi',
    createdAt: DateTime.utc(2026),
    attachments: [
      Attachment(id: 'a1', type: 'image', custom: const {'caption': 'A cat'}),
    ],
    mentionedUsers: [User(id: 'bob')],
    custom: {'nested': mood},
  );

  test('Message equals another built from the same values, with the same hash code', () {
    expect(message(), message());
    expect(message().hashCode, message().hashCode);
  });

  test('Message differs from one whose nested custom data differs', () {
    expect(message(), isNot(message(mood: const {'mood': 'sad'})));
  });

  group('src/models/message', () {
    group('Message.removeMentionsIfNotIncluded', () {
      test('drops user mentions whose @id and @name are absent', () {
        final user1 = User(id: 'user1', name: 'User One');
        final user2 = User(id: 'user2', name: 'User Two');
        final user3 = User(id: 'user3', name: 'User Three');

        final message = Message(
          id: 'message-id',
          text: 'Hello @user1 and @User Two',
          mentionedUsers: [user1, user2, user3],
        );

        final mentionedUserIds = message.removeMentionsIfNotIncluded().mentionedUsers.map((it) => it.id).toList();

        // user1 survives via @id, user2 via @name, user3 is dropped.
        expect(mentionedUserIds, containsAll(['user1', 'user2']));
        expect(mentionedUserIds, isNot(contains('user3')));
        expect(mentionedUserIds.length, equals(2));
      });

      test('drops channel mention when @channel is absent', () {
        final withToken = Message(
          id: 'with-token',
          text: 'Heads up @channel',
          mentionedChannel: true,
        );
        final withoutToken = Message(
          id: 'without-token',
          text: 'Heads up everyone',
          mentionedChannel: true,
        );

        expect(withToken.removeMentionsIfNotIncluded().mentionedChannel, isTrue);
        expect(withoutToken.removeMentionsIfNotIncluded().mentionedChannel, isFalse);
      });

      test('drops here mention when @here is absent', () {
        final withToken = Message(
          id: 'with-token',
          text: 'Anyone around @here?',
          mentionedHere: true,
        );
        final withoutToken = Message(
          id: 'without-token',
          text: 'Anyone around?',
          mentionedHere: true,
        );

        expect(withToken.removeMentionsIfNotIncluded().mentionedHere, isTrue);
        expect(withoutToken.removeMentionsIfNotIncluded().mentionedHere, isFalse);
      });

      test('drops role mentions whose @role token is absent', () {
        final message = Message(
          id: 'message-id',
          text: 'Calling @admin for help',
          mentionedRoles: const ['admin', 'moderator'],
        );

        expect(message.removeMentionsIfNotIncluded().mentionedRoles, equals(['admin']));
      });

      test('drops group mentions whose @name is absent and re-derives ids', () {
        final stayingGroup = UserGroup(
          id: 'group-1',
          name: 'Engineering',
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        );
        final droppedGroup = UserGroup(
          id: 'group-2',
          name: 'Design',
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        );

        final message = Message(
          id: 'message-id',
          text: 'Ping @Engineering',
          mentionedGroupIds: const ['group-1', 'group-2'],
          mentionedGroups: [stayingGroup, droppedGroup],
        );

        final pruned = message.removeMentionsIfNotIncluded();

        // Only Engineering survives; ids are re-derived from remaining groups.
        expect(pruned.mentionedGroupIds, equals(['group-1']));
      });

      test('handles every mention kind together', () {
        final user1 = User(id: 'user1', name: 'User One');
        final user2 = User(id: 'user2', name: 'User Two');
        final user3 = User(id: 'user3', name: 'User Three');

        final stayingGroup = UserGroup(
          id: 'group-1',
          name: 'Engineering',
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        );
        final droppedGroup = UserGroup(
          id: 'group-2',
          name: 'Design',
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        );

        final message = Message(
          id: 'message-id',
          text: 'Hello @user1 and @User Two — heads up @channel @admin @Engineering',
          mentionedUsers: [user1, user2, user3],
          mentionedChannel: true,
          mentionedHere: true,
          mentionedRoles: const ['admin', 'moderator'],
          mentionedGroupIds: const ['group-1', 'group-2'],
          mentionedGroups: [stayingGroup, droppedGroup],
        );

        final pruned = message.removeMentionsIfNotIncluded();

        final mentionedUserIds = pruned.mentionedUsers.map((it) => it.id).toList();
        expect(mentionedUserIds, containsAll(['user1', 'user2']));
        expect(mentionedUserIds, isNot(contains('user3')));
        expect(mentionedUserIds.length, equals(2));

        expect(pruned.mentionedChannel, isTrue);
        expect(pruned.mentionedHere, isFalse);
        expect(pruned.mentionedRoles, equals(['admin']));
        expect(pruned.mentionedGroupIds, equals(['group-1']));
      });

      group('respects @token word boundaries', () {
        test('drops role admin when text only has @administrator', () {
          final message = Message(
            id: 'message-id',
            text: 'Calling @administrator urgently',
            mentionedRoles: const ['admin'],
          );

          expect(message.removeMentionsIfNotIncluded().mentionedRoles, isEmpty);
        });

        test('drops mentionedChannel when text only has @channels', () {
          final message = Message(
            id: 'message-id',
            text: '@channels are useful',
            mentionedChannel: true,
          );

          expect(message.removeMentionsIfNotIncluded().mentionedChannel, isFalse);
        });

        test('drops mentionedHere when text only has @hereafter', () {
          final message = Message(
            id: 'message-id',
            text: '@hereafter please ignore',
            mentionedHere: true,
          );

          expect(message.removeMentionsIfNotIncluded().mentionedHere, isFalse);
        });

        test('drops user mention when text only has a longer @id match', () {
          final admin = User(id: 'admin', name: 'Admin');

          final message = Message(
            id: 'message-id',
            text: 'Calling @administrator urgently',
            mentionedUsers: [admin],
          );

          final mentionedUserIds = message.removeMentionsIfNotIncluded().mentionedUsers.map((it) => it.id).toList();
          expect(mentionedUserIds, isEmpty);
        });

        test('drops user mention when text only has a longer @name match', () {
          final adminUser = User(id: 'u-1', name: 'admin');

          final message = Message(
            id: 'message-id',
            text: 'Calling @administrator urgently',
            mentionedUsers: [adminUser],
          );

          final mentionedUserIds = message.removeMentionsIfNotIncluded().mentionedUsers.map((it) => it.id).toList();
          expect(mentionedUserIds, isEmpty);
        });

        test('drops group eng when text only has @engineering', () {
          final engGroup = UserGroup(
            id: 'group-eng',
            name: 'eng',
            createdAt: DateTime(2024),
            updatedAt: DateTime(2024),
          );

          final message = Message(
            id: 'message-id',
            text: 'Ping @engineering for review',
            mentionedGroupIds: const ['group-eng'],
            mentionedGroups: [engGroup],
          );

          final pruned = message.removeMentionsIfNotIncluded();
          expect(pruned.mentionedGroupIds, isEmpty);
        });
      });
    });

    group('MessageSearchSortField', () {
      test('id orders alphabetically', () {
        expectOrders(
          MessageSearchSortField.id,
          createTestMessage(id: 'a-message'),
          createTestMessage(id: 'b-message'),
        );
      });

      test('createdAt orders older messages first', () {
        expectOrders(
          MessageSearchSortField.createdAt,
          createTestMessage(id: 'older', createdAt: DateTime(2023, 6, 10)),
          createTestMessage(id: 'newer', createdAt: DateTime(2023, 6, 15)),
        );
      });

      test('updatedAt orders older messages first', () {
        expectOrders(
          MessageSearchSortField.updatedAt,
          createTestMessage(id: 'older', updatedAt: DateTime(2023, 6, 10)),
          createTestMessage(id: 'newer', updatedAt: DateTime(2023, 6, 15)),
        );
      });

      test('text orders alphabetically', () {
        expectOrders(
          MessageSearchSortField.text,
          createTestMessage(id: 'a', text: 'Aardvark'),
          createTestMessage(id: 'b', text: 'Zebra'),
        );
      });

      test('replyCount orders fewer replies first', () {
        expectOrders(
          MessageSearchSortField.replyCount,
          createTestMessage(id: 'a', replyCount: 1),
          createTestMessage(id: 'b', replyCount: 9),
        );
      });

      test('a custom field orders by the message custom data', () {
        expectOrders(
          MessageSearchSortField.custom('priority'),
          createTestMessage(id: 'a', custom: const {'priority': 1}),
          createTestMessage(id: 'b', custom: const {'priority': 10}),
        );
      });

      test('a custom field the message does not carry orders nothing', () {
        expectOrdersNothing(
          MessageSearchSortField.custom('non_existent_key'),
          createTestMessage(id: 'plain'),
        );
      });

      test('relevance orders nothing locally', () {
        expectOrdersNothing(
          MessageSearchSortField.relevance,
          createTestMessage(id: 'plain'),
        );
      });
    });

    group('reactionGroups', () {
      final reactionGroupLike = ReactionGroup(
        count: 1,
        sumScores: 1,
        firstReactionAt: DateTime.now(),
        lastReactionAt: DateTime.now(),
      );

      final reactionGroupLove = ReactionGroup(
        count: 2,
        sumScores: 5,
        firstReactionAt: DateTime.now(),
        lastReactionAt: DateTime.now(),
      );

      test('is populated directly if provided in constructor', () {
        final message = Message(
          reactionGroups: {
            'like': reactionGroupLike,
            'love': reactionGroupLove,
          },
        );

        expect(message.reactionGroups, isNotNull);
        expect(message.reactionGroups!['like'], reactionGroupLike);
        expect(message.reactionGroups!['love'], reactionGroupLove);
      });

      test(
        'uses reactionGroups when provided directly in constructor',
        () {
          final message = Message(
            reactionGroups: {
              'like': ReactionGroup(
                count: 1,
                sumScores: 1,
                firstReactionAt: DateTime.now(),
                lastReactionAt: DateTime.now(),
              ),
              'love': ReactionGroup(
                count: 2,
                sumScores: 5,
                firstReactionAt: DateTime.now(),
                lastReactionAt: DateTime.now(),
              ),
            },
          );

          expect(message.reactionGroups, isNotNull);
          expect(message.reactionGroups!.length, 2);
          expect(message.reactionGroups!['like']!.count, 1);
          expect(message.reactionGroups!['like']!.sumScores, 1);
          expect(message.reactionGroups!['love']!.count, 2);
          expect(message.reactionGroups!['love']!.sumScores, 5);
        },
      );
    });
  });

  test('Message.copyWith keeps the channel id, HTML, markup and deleted reply count', () {
    final message = Message(cid: 'messaging:general', html: '<p>Hi</p>', mml: '<mml>Hi</mml>', deletedReplyCount: 2);

    expect(
      message.copyWith(text: 'Hi'),
      Message(
        id: message.id,
        text: 'Hi',
        cid: 'messaging:general',
        html: '<p>Hi</p>',
        mml: '<mml>Hi</mml>',
        deletedReplyCount: 2,
      ),
    );
  });

  test(
    'Message.withDerivedState treats a message deleted only for the current user as deleted, even when it is soft-deleted',
    () {
      final message = Message(
        id: 'message-id',
        type: 'regular',
        deletedForMe: true,
        deletedAt: DateTime.parse('2026-01-03T00:00:00.000Z'),
        createdAt: DateTime.parse('2026-01-01T00:00:00.000Z'),
        updatedAt: DateTime.parse('2026-01-02T00:00:00.000Z'),
      ).withDerivedState();

      expect((message.type, message.state), (MessageType.deleted, MessageState.deletedForMe));
    },
  );

  test('Message.withDerivedState treats a deleted message as soft-deleted', () {
    final message = Message(
      id: 'message-id',
      type: 'deleted',
      deletedAt: DateTime.parse('2026-01-03T00:00:00.000Z'),
      createdAt: DateTime.parse('2026-01-01T00:00:00.000Z'),
      updatedAt: DateTime.parse('2026-01-02T00:00:00.000Z'),
    ).withDerivedState();

    expect((message.type, message.state), (MessageType.deleted, MessageState.softDeleted));
  });

  test('Message.withDerivedState treats a message updated after it was created as updated', () {
    final message = Message(
      id: 'message-id',
      type: 'regular',
      createdAt: DateTime.parse('2026-01-01T00:00:00.000Z'),
      updatedAt: DateTime.parse('2026-01-02T00:00:00.000Z'),
    ).withDerivedState();

    expect((message.type, message.state), (MessageType.regular, MessageState.updated));
  });

  test('Message.withDerivedState treats a message never updated as sent', () {
    final message = Message(
      id: 'message-id',
      type: 'regular',
      createdAt: DateTime.parse('2026-01-01T00:00:00.000Z'),
      updatedAt: DateTime.parse('2026-01-01T00:00:00.000Z'),
    ).withDerivedState();

    expect((message.type, message.state), (MessageType.regular, MessageState.sent));
  });

  group('MessageVisibility Extension Tests', () {
    group('hasRestrictedVisibility', () {
      test('should return false when restrictedVisibility is null', () {
        final message = Message(restrictedVisibility: null);
        expect(message.hasRestrictedVisibility, false);
      });

      test('should return false when restrictedVisibility is empty', () {
        final message = Message(restrictedVisibility: const []);
        expect(message.hasRestrictedVisibility, false);
      });

      test('should return true when restrictedVisibility has entries', () {
        final message = Message(restrictedVisibility: const ['user1', 'user2']);
        expect(message.hasRestrictedVisibility, true);
      });
    });

    group('isVisibleTo', () {
      test('should return true when restrictedVisibility is null', () {
        final message = Message(restrictedVisibility: null);
        expect(message.isVisibleTo('anyUser'), true);
      });

      test('should return true when restrictedVisibility is empty', () {
        final message = Message(restrictedVisibility: const []);
        expect(message.isVisibleTo('anyUser'), true);
      });

      test('should return true when user is in restrictedVisibility list', () {
        final message = Message(restrictedVisibility: const ['user1', 'user2', 'user3']);
        expect(message.isVisibleTo('user2'), true);
      });

      test('should return false when user is not in restrictedVisibility list', () {
        final message = Message(restrictedVisibility: const ['user1', 'user2', 'user3']);
        expect(message.isVisibleTo('user4'), false);
      });

      test('should handle case sensitivity correctly', () {
        final message = Message(restrictedVisibility: const ['User1', 'USER2']);
        expect(message.isVisibleTo('user1'), false, reason: 'Should be case sensitive');
        expect(message.isVisibleTo('User1'), true);
      });
    });

    group('isNotVisibleTo', () {
      test('should return false when restrictedVisibility is null', () {
        final message = Message(restrictedVisibility: null);
        expect(message.isNotVisibleTo('anyUser'), false);
      });

      test('should return false when restrictedVisibility is empty', () {
        final message = Message(restrictedVisibility: const []);
        expect(message.isNotVisibleTo('anyUser'), false);
      });

      test('should return false when user is in restrictedVisibility list', () {
        final message = Message(restrictedVisibility: const ['user1', 'user2', 'user3']);
        expect(message.isNotVisibleTo('user2'), false);
      });

      test('should return true when user is not in restrictedVisibility list', () {
        final message = Message(restrictedVisibility: const ['user1', 'user2', 'user3']);
        expect(message.isNotVisibleTo('user4'), true);
      });

      test('should be the exact opposite of isVisibleTo', () {
        final message = Message(restrictedVisibility: const ['user1', 'user2']);
        const userId = 'testUser';
        expect(message.isNotVisibleTo(userId), !message.isVisibleTo(userId));
      });
    });

    group('MessageType Extension Tests', () {
      test('should correctly compare extension type with string values', () {
        final regularMessage = Message(type: MessageType.regular);
        final ephemeralMessage = Message(type: MessageType.ephemeral);
        final errorMessage = Message(type: MessageType.error);
        final replyMessage = Message(type: MessageType.reply);
        final systemMessage = Message(type: MessageType.system);
        final deletedMessage = Message(type: MessageType.deleted);

        // Test comparing extension type with string literals
        expect(regularMessage.type == 'regular', isTrue);
        expect(ephemeralMessage.type == 'ephemeral', isTrue);
        expect(errorMessage.type == 'error', isTrue);
        expect(replyMessage.type == 'reply', isTrue);
        expect(systemMessage.type == 'system', isTrue);
        expect(deletedMessage.type == 'deleted', isTrue);

        // Test the helper methods
        expect(regularMessage.isRegular, isTrue);
        expect(ephemeralMessage.isEphemeral, isTrue);
        expect(errorMessage.isError, isTrue);
        expect(replyMessage.isReply, isTrue);
        expect(systemMessage.isSystem, isTrue);
        expect(deletedMessage.isDeleted, isTrue);
      });

      test('should correctly handle string assignment to MessageType', () {
        final message = Message(type: 'regular');
        expect(message.type, equals(MessageType.regular));
        expect(message.isRegular, isTrue);

        final customTypeMessage = Message(type: 'custom_type');
        expect(customTypeMessage.type, equals('custom_type'));
      });

      test('should correctly serialize and deserialize from json', () {
        expect(MessageType.toJson(MessageType.regular), equals('regular'));
        expect(MessageType.toJson(MessageType.system), equals('system'));
        expect(MessageType.toJson(MessageType.ephemeral), isNull);

        expect(MessageType.fromJson('regular'), equals(MessageType.regular));
        expect(MessageType.fromJson('custom'), equals('custom'));
      });
    });
  });

  group('MessageModerationHelper', () {
    test('should correctly identify different moderation actions', () {
      final flaggedMessage = Message(
        moderation: const Moderation(
          action: ModerationAction.flag,
          originalText: 'original text',
        ),
      );

      final bouncedMessage = Message(
        moderation: const Moderation(
          action: ModerationAction.bounce,
          originalText: 'original text',
        ),
      );

      final removedMessage = Message(
        moderation: const Moderation(
          action: ModerationAction.remove,
          originalText: 'original text',
        ),
      );

      final shadowedMessage = Message(
        moderation: const Moderation(
          action: ModerationAction.shadow,
          originalText: 'original text',
        ),
      );

      // Flagged message
      expect(flaggedMessage.isFlagged, isTrue);
      expect(flaggedMessage.isBounced, isFalse);
      expect(flaggedMessage.isRemoved, isFalse);
      expect(flaggedMessage.isShadowed, isFalse);

      // Bounced message
      expect(bouncedMessage.isFlagged, isFalse);
      expect(bouncedMessage.isBounced, isTrue);
      expect(bouncedMessage.isRemoved, isFalse);
      expect(bouncedMessage.isShadowed, isFalse);

      // Removed message
      expect(removedMessage.isFlagged, isFalse);
      expect(removedMessage.isBounced, isFalse);
      expect(removedMessage.isRemoved, isTrue);
      expect(removedMessage.isShadowed, isFalse);

      // Shadowed message
      expect(shadowedMessage.isFlagged, isFalse);
      expect(shadowedMessage.isBounced, isFalse);
      expect(shadowedMessage.isRemoved, isFalse);
      expect(shadowedMessage.isShadowed, isTrue);
    });

    test('should handle special cases in moderation', () {
      // Bounced message with error
      final bouncedWithErrorMessage = Message(
        type: MessageType.error,
        moderation: const Moderation(
          action: ModerationAction.bounce,
          originalText: 'original text',
        ),
      );
      expect(bouncedWithErrorMessage.isBouncedWithError, isTrue);

      // No moderation
      final noModerationMessage = Message(moderation: null);
      expect(noModerationMessage.isFlagged, isFalse);
      expect(noModerationMessage.isBounced, isFalse);
      expect(noModerationMessage.isRemoved, isFalse);
      expect(noModerationMessage.isShadowed, isFalse);

      // Custom moderation action
      final customModerationMessage = Message(
        moderation: const Moderation(
          action: ModerationAction('custom'),
          originalText: 'original text',
        ),
      );
      expect(customModerationMessage.isFlagged, isFalse);
      expect(customModerationMessage.isBounced, isFalse);
      expect(customModerationMessage.isRemoved, isFalse);
      expect(customModerationMessage.isShadowed, isFalse);
    });
  });

  group('syncWith', () {
    test('should preserve local timestamps from the other message', () {
      final localCreatedAt = DateTime(2024, 1, 1);
      final localUpdatedAt = DateTime(2024, 1, 2);
      final localDeletedAt = DateTime(2024, 1, 3);

      final serverMessage = Message(id: 'msg-1', text: 'Hello');
      final localMessage = Message(
        id: 'msg-1',
        text: 'Hello',
        localCreatedAt: localCreatedAt,
        localUpdatedAt: localUpdatedAt,
        localDeletedAt: localDeletedAt,
      );

      final synced = serverMessage.syncWith(localMessage);
      expect(synced.localCreatedAt, localCreatedAt);
      expect(synced.localUpdatedAt, localUpdatedAt);
      expect(synced.localDeletedAt, localDeletedAt);
    });

    test('should return this if other is null', () {
      final message = Message(id: 'msg-1', text: 'Hello');
      final synced = message.syncWith(null);
      expect(identical(synced, message), isTrue);
    });

    test(
      'should preserve deletedForMe from local when server does not have it',
      () {
        final serverMessage = Message(
          id: 'msg-1',
          text: 'Hello',
        );
        final localMessage = Message(
          id: 'msg-1',
          text: 'Hello',
          deletedForMe: true,
          type: MessageType.deleted,
          state: MessageState.deletedForMe,
        );

        final synced = serverMessage.syncWith(localMessage);
        expect(synced.deletedForMe, isTrue);
        expect(synced.type, MessageType.deleted);
        expect(synced.state, MessageState.deletedForMe);
        expect(synced.isDeleted, isTrue);
      },
    );

    test(
      'should keep server deletedForMe when both server and local have it',
      () {
        final serverMessage = Message(
          id: 'msg-1',
          text: 'Hello',
          deletedForMe: true,
          type: MessageType.deleted,
          state: MessageState.deletedForMe,
        );
        final localMessage = Message(
          id: 'msg-1',
          text: 'Hello',
          deletedForMe: true,
          type: MessageType.deleted,
          state: MessageState.deletedForMe,
        );

        final synced = serverMessage.syncWith(localMessage);
        expect(synced.deletedForMe, isTrue);
        expect(synced.type, MessageType.deleted);
        expect(synced.state, MessageState.deletedForMe);
      },
    );

    test(
      'should not set deletedForMe when neither server nor local have it',
      () {
        final serverMessage = Message(id: 'msg-1', text: 'Hello');
        final localMessage = Message(id: 'msg-1', text: 'Hello');

        final synced = serverMessage.syncWith(localMessage);
        expect(synced.deletedForMe, isNull);
        expect(synced.type, isNot(MessageType.deleted));
      },
    );
  });

  group('updateWith', () {
    test('returns this unchanged when other is null', () {
      final message = createTestMessage(id: 'msg-1', text: 'Hello');
      final merged = message.updateWith(null);
      expect(identical(merged, message), isTrue);
    });

    test('preserves local timestamps from this onto the server payload', () {
      final localCreatedAt = DateTime(2024, 1, 1);
      final localUpdatedAt = DateTime(2024, 1, 2);
      final localDeletedAt = DateTime(2024, 1, 3);

      final localMessage = Message(
        id: 'msg-1',
        text: 'Hello',
        localCreatedAt: localCreatedAt,
        localUpdatedAt: localUpdatedAt,
        localDeletedAt: localDeletedAt,
      );
      final serverMessage = Message(id: 'msg-1', text: 'Hello (edited)');

      final merged = localMessage.updateWith(serverMessage);

      expect(merged.text, 'Hello (edited)');
      expect(merged.localCreatedAt, localCreatedAt);
      expect(merged.localUpdatedAt, localUpdatedAt);
      expect(merged.localDeletedAt, localDeletedAt);
    });

    test(
      'promotes deletedForMe + type/state when local was deleted-for-me but '
      'the server payload omits the flag',
      () {
        final localMessage = createTestMessage(
          id: 'msg-1',
          text: 'Hello',
          deletedForMe: true,
          type: MessageType.deleted,
          state: MessageState.deletedForMe,
        );
        final serverMessage = createTestMessage(id: 'msg-1', text: 'Hello');

        final merged = localMessage.updateWith(serverMessage);

        expect(merged.deletedForMe, isTrue);
        expect(merged.type, MessageType.deleted);
        expect(merged.state, MessageState.deletedForMe);
        expect(merged.isDeleted, isTrue);
      },
    );

    test(
      'preserves the local `poll` when the server payload omits it '
      '(regression: thread reply destroys poll on parent message)',
      () {
        final poll = Poll(
          id: 'poll-1',
          name: 'My poll',
          options: const [PollOption(id: 'a', text: 'A')],
          createdById: 'u',
        );
        final localMessage = createTestMessage(id: 'msg-1', text: 'Vote!', poll: poll, pollId: poll.id);

        // Server bumps `replyCount` but does not echo the `poll` object back.
        final serverMessage = createTestMessage(id: 'msg-1', text: 'Vote!', pollId: poll.id, replyCount: 1);

        final merged = localMessage.updateWith(serverMessage);

        expect(merged.replyCount, 1);
        expect(merged.poll, isNotNull);
        expect(merged.poll!.id, poll.id);
        expect(merged.poll!.name, poll.name);
      },
    );

    test('the server `poll`, when present, takes precedence over the local one', () {
      final localPoll = Poll(
        id: 'poll-1',
        name: 'Original',
        options: const [PollOption(id: 'a', text: 'A')],
        createdById: 'u',
      );
      final updatedPoll = localPoll.copyWith(name: 'Edited');

      final localMessage = createTestMessage(id: 'msg-1', text: 'Vote!', poll: localPoll, pollId: localPoll.id);
      final serverMessage = createTestMessage(id: 'msg-1', text: 'Vote!', poll: updatedPoll, pollId: updatedPoll.id);

      final merged = localMessage.updateWith(serverMessage);

      expect(merged.poll!.name, 'Edited');
    });

    test('keeps the poll translations when the server `poll` leaves them out', () {
      final localPoll = Poll(
        id: 'poll-1',
        name: 'Original',
        nameI18n: const {'language': 'en', 'nl_text': 'Origineel'},
        options: const [
          PollOption(id: 'a', text: 'A', textI18n: {'language': 'en', 'nl_text': 'Een'}),
        ],
        createdById: 'u',
      );
      // A reaction or message update carrying the poll without its translations.
      final serverPoll = Poll(
        id: 'poll-1',
        name: 'Original',
        options: const [PollOption(id: 'a', text: 'A')],
        createdById: 'u',
      );

      final localMessage = createTestMessage(id: 'msg-1', poll: localPoll, pollId: localPoll.id);
      final serverMessage = createTestMessage(id: 'msg-1', poll: serverPoll, pollId: serverPoll.id);

      final merged = localMessage.updateWith(serverMessage);

      expect(merged.poll!.nameI18n, localPoll.nameI18n);
      expect(merged.poll!.options.single.textI18n, localPoll.options.single.textI18n);
    });

    test('does not carry poll translations over to a different poll', () {
      final localPoll = Poll(
        id: 'poll-1',
        name: 'Original',
        nameI18n: const {'language': 'en', 'nl_text': 'Origineel'},
        options: const [PollOption(id: 'a', text: 'A')],
        createdById: 'u',
      );
      final otherPoll = Poll(
        id: 'poll-2',
        name: 'Original',
        options: const [PollOption(id: 'a', text: 'A')],
        createdById: 'u',
      );

      final localMessage = createTestMessage(id: 'msg-1', poll: localPoll, pollId: localPoll.id);
      final serverMessage = createTestMessage(id: 'msg-1', poll: otherPoll, pollId: otherPoll.id);

      final merged = localMessage.updateWith(serverMessage);

      expect(merged.poll!.nameI18n, isNull);
    });

    test(
      'recursively preserves the embedded quotedMessage poll when the '
      'server returns a stripped nested `quoted_message` (regression #59)',
      () {
        final poll = Poll(
          id: 'poll-1',
          name: 'My poll',
          options: const [PollOption(id: 'a', text: 'A')],
          createdById: 'u',
        );
        final pollMessage = createTestMessage(id: 'poll-msg', poll: poll, pollId: poll.id);
        final localReply = createTestMessage(
          id: 'reply-1',
          text: 'My pick',
          quotedMessageId: pollMessage.id,
          quotedMessage: pollMessage,
        );
        // Constructed directly because copyWith cannot clear `poll` — see
        // Message.copyWith.
        final strippedQuoted = createTestMessage(id: pollMessage.id, pollId: pollMessage.pollId);
        final serverReply = localReply.copyWith(quotedMessage: strippedQuoted);

        final merged = localReply.updateWith(serverReply);

        expect(merged.quotedMessage, isNotNull);
        expect(merged.quotedMessage!.id, pollMessage.id);
        expect(merged.quotedMessage!.poll, isNotNull);
        expect(merged.quotedMessage!.poll!.id, poll.id);
      },
    );

    test(
      'preserves the entire local quotedMessage when the server payload '
      'has no nested `quoted_message` at all',
      () {
        final quoted = createTestMessage(id: 'quoted-1', text: 'Original');
        final localReply = createTestMessage(
          id: 'reply-1',
          text: 'Reply',
          quotedMessageId: quoted.id,
          quotedMessage: quoted,
        );
        final serverReply = createTestMessage(
          id: 'reply-1',
          text: 'Reply (edited)',
          quotedMessageId: quoted.id,
        );

        final merged = localReply.updateWith(serverReply);

        expect(merged.text, 'Reply (edited)');
        expect(merged.quotedMessage, isNotNull);
        expect(merged.quotedMessage!.id, quoted.id);
        expect(merged.quotedMessage!.text, 'Original');
      },
    );

    test(
      'when the user changes which message is being quoted, the server '
      'payload wins without recursive merging into the previous quote',
      () {
        final originalQuoted = createTestMessage(id: 'quoted-1', text: 'First');
        final newQuoted = createTestMessage(id: 'quoted-2', text: 'Second');
        final localReply = createTestMessage(
          id: 'reply-1',
          text: 'Reply',
          quotedMessageId: originalQuoted.id,
          quotedMessage: originalQuoted,
        );
        final serverReply = createTestMessage(
          id: 'reply-1',
          text: 'Reply',
          quotedMessageId: newQuoted.id,
          quotedMessage: newQuoted,
        );

        final merged = localReply.updateWith(serverReply);

        expect(merged.quotedMessage, isNotNull);
        expect(merged.quotedMessage!.id, newQuoted.id);
        expect(merged.quotedMessage!.text, 'Second');
      },
    );
  });
}

/// Helper function to create a Message for testing
Message createTestMessage({
  String? id,
  String? text,
  String type = 'regular',
  DateTime? createdAt,
  DateTime? updatedAt,
  User? user,
  Map<String, Object?>? custom,
  List<String>? restrictedVisibility,
  Poll? poll,
  String? pollId,
  Message? quotedMessage,
  String? quotedMessageId,
  int replyCount = 0,
  bool? deletedForMe,
  MessageState state = const MessageState.initial(),
}) {
  return Message(
    id: id,
    text: text,
    type: type,
    state: state,
    localCreatedAt: createdAt,
    localUpdatedAt: updatedAt,
    user: user,
    custom: custom ?? {},
    restrictedVisibility: restrictedVisibility,
    poll: poll,
    pollId: pollId,
    quotedMessage: quotedMessage,
    quotedMessageId: quotedMessageId,
    replyCount: replyCount,
    deletedForMe: deletedForMe,
  );
}

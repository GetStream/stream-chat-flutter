// ignore_for_file: cascade_invocations, avoid_redundant_argument_values

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

/// Creates a test message with customizable properties.
Message createTestMessage({
  String id = 'test-message',
  String text = 'Test message',
  String userId = 'test-user',
  bool pinned = false,
  String? parentId,
  Poll? poll,
  MessageType type = MessageType.regular,
  int? replyCount,
  bool? showInChannel,
}) {
  final message = Message(
    id: id,
    text: text,
    user: User(id: userId),
    pinned: pinned,
    parentId: parentId,
    poll: poll,
    type: type,
    deletedAt: type == MessageType.deleted ? DateTime.now() : null,
    replyCount: replyCount,
    showInChannel: showInChannel,
    moderation: switch (type) {
      MessageType.error => const Moderation(
        action: ModerationAction.bounce,
        originalText: 'Original message text that violated policy',
      ),
      _ => null,
    },
  );

  var state = MessageState.sent;
  if (message.deletedAt != null) {
    state = MessageState.softDeleted;
  } else if (message.updatedAt.isAfter(message.createdAt)) {
    state = MessageState.updated;
  }

  return message.copyWith(state: state);
}

const allChannelCapabilities = [
  ChannelCapability.sendMessage,
  ChannelCapability.sendReply,
  ChannelCapability.pinMessage,
  ChannelCapability.readEvents,
  ChannelCapability.markRead,
  ChannelCapability.deleteOwnMessage,
  ChannelCapability.deleteAnyMessage,
  ChannelCapability.updateOwnMessage,
  ChannelCapability.updateAnyMessage,
  ChannelCapability.quoteMessage,
];

void main() {
  final message = createTestMessage();
  final currentUser = OwnUser(id: 'current-user');

  setUpAll(() {
    registerFallbackValue(Message());
    // registerFallbackValue(const StreamMessageActionType('any'));
  });

  MockChannel _getChannelWithCapabilities(
    List<ChannelCapability> capabilities, {
    bool enableMutes = true,
    bool enableReplies = true,
    Member? membership,
  }) {
    final customChannel = MockChannel(ownCapabilities: capabilities);
    final channelConfig = ChannelConfig(mutes: enableMutes, replies: enableReplies);
    when(() => customChannel.config).thenReturn(channelConfig);
    when(() => customChannel.membership).thenReturn(membership ?? Member(userId: currentUser.id));
    return customChannel;
  }

  Future<BuildContext> _getContext(WidgetTester tester) async {
    late BuildContext context;
    await tester.pumpWidget(
      StreamChatTheme(
        data: StreamChatThemeData(),
        child: Builder(
          builder: (ctx) {
            context = ctx;
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    return context;
  }

  testWidgets('builds default message actions', (tester) async {
    final context = await _getContext(tester);

    final channel = _getChannelWithCapabilities(allChannelCapabilities);
    final actions = StreamMessageActionsBuilder.buildActions(
      context: context,
      message: message,
      channel: channel,
      currentUser: currentUser,
    );

    // Verify default actions
    actions.expects<QuotedReply>();
    actions.expects<ThreadReply>();
    actions.expects<MarkUnread>();
    actions.expects<CopyMessage>();
    actions.expects<EditMessage>();
    actions.expects<PinMessage>();
    actions.expects<DeleteMessage>();
    actions.expects<FlagMessage>();
    actions.expects<MuteUser>();
    actions.expects<BlockUser>();
  });

  testWidgets('returns empty set for deleted messages', (tester) async {
    final context = await _getContext(tester);
    final deletedMessage = createTestMessage(type: MessageType.deleted);

    final channel = _getChannelWithCapabilities(allChannelCapabilities);
    final actions = StreamMessageActionsBuilder.buildActions(
      context: context,
      message: deletedMessage,
      channel: channel,
      currentUser: currentUser,
    );

    expect(actions.isEmpty, isTrue);
  });

  group('permission-based actions', () {
    testWidgets(
      'includes/excludes edit action based on authorship',
      (tester) async {
        final context = await _getContext(tester);

        // Own message test
        final channel = _getChannelWithCapabilities(allChannelCapabilities);
        final ownMessage = createTestMessage(userId: currentUser.id);
        final ownActions = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: ownMessage,
          channel: channel,
          currentUser: currentUser,
        );

        ownActions.expects<EditMessage>(
          reason: 'Edit action should be available for own messages',
        );

        // Other user's message test
        final otherUserActions = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: message,
          channel: channel,
          currentUser: currentUser,
        );

        otherUserActions.expects<EditMessage>(
          reason: 'Edit action should be available for others messages',
        );
      },
    );

    testWidgets('excludes edit action for messages with polls', (tester) async {
      final context = await _getContext(tester);

      final pollMessage = createTestMessage(
        userId: currentUser.id,
        poll: Poll(
          id: 'poll-id',
          name: 'What is your favorite color?',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          options: const [
            PollOption(text: 'Option 1'),
            PollOption(text: 'Option 2'),
          ],
        ),
      );

      final channel = _getChannelWithCapabilities(allChannelCapabilities);
      final actions = StreamMessageActionsBuilder.buildActions(
        context: context,
        message: pollMessage,
        channel: channel,
        currentUser: currentUser,
      );

      actions.notExpects<EditMessage>(
        reason: 'Edit action should not be available for poll messages',
      );
    });

    testWidgets(
      'includes/excludes delete action based on permission',
      (tester) async {
        final context = await _getContext(tester);

        // With delete permission
        final channel = _getChannelWithCapabilities([
          ChannelCapability.sendMessage,
          ChannelCapability.updateOwnMessage,
          ChannelCapability.deleteOwnMessage,
        ]);

        final ownMessage = createTestMessage(userId: currentUser.id);
        final actionsWithPerm = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: ownMessage,
          channel: channel,
          currentUser: currentUser,
        );

        actionsWithPerm.expects<DeleteMessage>(
          reason: 'Delete action should be available with permission',
        );

        // Without delete permission
        final channelWithoutDeletePerm = _getChannelWithCapabilities([
          ChannelCapability.sendMessage,
          ChannelCapability.updateOwnMessage,
        ]);

        final actionsWithoutPerm = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: message,
          channel: channelWithoutDeletePerm,
          currentUser: currentUser,
        );

        actionsWithoutPerm.notExpects<DeleteMessage>(
          reason: 'Delete action should not be available without permission',
        );
      },
    );

    testWidgets(
      'includes/excludes pin action based on permission',
      (tester) async {
        final context = await _getContext(tester);

        // With pin permission
        final channel = _getChannelWithCapabilities([
          ChannelCapability.sendMessage,
          ChannelCapability.sendReply,
          ChannelCapability.pinMessage,
        ]);

        final actionsWithPerm = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: message,
          channel: channel,
          currentUser: currentUser,
        );

        actionsWithPerm.expects<PinMessage>(
          reason: 'Pin action should be available with pin permission',
        );

        // Without pin permission
        final channelWithoutPinPerm = _getChannelWithCapabilities([
          ChannelCapability.sendMessage,
          ChannelCapability.sendReply,
        ]);

        final actionsWithoutPerm = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: message,
          channel: channelWithoutPinPerm,
          currentUser: currentUser,
        );

        actionsWithoutPerm.notExpects<PinMessage>(
          reason: 'Pin action should not be available without permission',
        );
      },
    );

    testWidgets('shows unpin action for pinned messages', (tester) async {
      final context = await _getContext(tester);

      final channel = _getChannelWithCapabilities(allChannelCapabilities);
      final pinnedMessage = createTestMessage(pinned: true);
      final actions = StreamMessageActionsBuilder.buildActions(
        context: context,
        message: pinnedMessage,
        channel: channel,
        currentUser: currentUser,
      );

      actions.expects<UnpinMessage>(
        reason: 'Unpin action should be available for pinned messages',
      );
    });

    testWidgets(
      'includes/excludes flag action based on authorship',
      (tester) async {
        final context = await _getContext(tester);

        // Other user's message
        final channel = _getChannelWithCapabilities(allChannelCapabilities);
        final actionsOtherUser = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: message,
          channel: channel,
          currentUser: currentUser,
        );

        actionsOtherUser.expects<FlagMessage>(
          reason: "Flag action should be available for others' messages",
        );

        // Own message
        final ownMessage = createTestMessage(userId: currentUser.id);
        final actionsOwnMessage = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: ownMessage,
          channel: channel,
          currentUser: currentUser,
        );

        actionsOwnMessage.notExpects<FlagMessage>(
          reason: 'Flag action should not be available for own messages',
        );
      },
    );

    testWidgets(
      'handles block action correctly based on user and block list',
      (tester) async {
        final context = await _getContext(tester);

        final channel = _getChannelWithCapabilities(allChannelCapabilities);

        // Other user, not blocked → Block action
        final userWithNoBlocks = OwnUser(id: 'current-user', blockedUserIds: const []);
        final actionsForNoBlocks = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: message,
          channel: channel,
          currentUser: userWithNoBlocks,
        );

        actionsForNoBlocks.expects<BlockUser>(
          reason: 'Block action should be available for non-blocked users',
        );

        // Other user, already blocked → Unblock action
        final userWithBlocks = OwnUser(
          id: 'current-user',
          blockedUserIds: const ['test-user'],
        );

        final actionsForBlockedUser = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: message,
          channel: channel,
          currentUser: userWithBlocks,
        );

        actionsForBlockedUser.expects<UnblockUser>(
          reason: 'Unblock action should be available for already blocked users',
        );

        // Own message → neither Block nor Unblock
        final ownMessage = createTestMessage(userId: currentUser.id);
        final actionsForOwnMessage = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: ownMessage,
          channel: channel,
          currentUser: currentUser,
        );

        actionsForOwnMessage.notExpects<BlockUser>(
          reason: 'Block action should not be available for own messages',
        );
        actionsForOwnMessage.notExpects<UnblockUser>(
          reason: 'Unblock action should not be available for own messages',
        );
      },
    );

    testWidgets(
      'handles mute action correctly based on user and config',
      (tester) async {
        final context = await _getContext(tester);

        // User with no mutes
        final channel = _getChannelWithCapabilities(allChannelCapabilities);
        final userWithNoMutes = OwnUser(id: 'current-user', mutes: const []);
        final actionsForNoMutes = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: message,
          channel: channel,
          currentUser: userWithNoMutes,
        );

        actionsForNoMutes.expects<MuteUser>(
          reason: 'Mute action should be available for users with no mutes',
        );

        // User with mutes
        final userWithMutes = OwnUser(
          id: 'current-user',
          mutes: [
            Mute(
              user: User(id: 'test-user'),
              target: User(id: 'test-user'),
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
            ),
          ],
        );

        final actionsForMutedUser = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: message,
          channel: channel,
          currentUser: userWithMutes,
        );

        actionsForMutedUser.expects<UnmuteUser>(
          reason: 'Unmute action should be available for already muted users',
        );

        // Own message
        final ownMessage = createTestMessage(userId: currentUser.id);
        final actionsForOwnMessage = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: ownMessage,
          channel: channel,
          currentUser: currentUser,
        );

        actionsForOwnMessage.notExpects<MuteUser>(
          reason: 'Mute action should not be available for own messages',
        );

        // Channel without mutes enabled
        final channelWithoutMutes = _getChannelWithCapabilities(
          allChannelCapabilities,
          enableMutes: false,
        );

        final muteDisabledActions = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: message,
          channel: channelWithoutMutes,
          currentUser: currentUser,
        );

        muteDisabledActions.notExpects<MuteUser>(
          reason: 'Mute action unavailable when channel mutes are disabled',
        );
      },
    );

    testWidgets(
      'handles thread and quote reply actions correctly',
      (tester) async {
        final context = await _getContext(tester);

        // Thread message
        final channel = _getChannelWithCapabilities(allChannelCapabilities);
        final threadMessage = createTestMessage(parentId: 'parent-message-id');
        final actionsForThreadMessage = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: threadMessage,
          channel: channel,
          currentUser: currentUser,
        );

        actionsForThreadMessage.notExpects<ThreadReply>(
          reason: 'Thread reply unavailable for thread messages',
        );

        // Channel without quote permission
        final channelWithoutQuote = _getChannelWithCapabilities([
          ChannelCapability.sendMessage,
          ChannelCapability.sendReply,
        ]);

        final actionsWithoutQuote = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: message,
          channel: channelWithoutQuote,
          currentUser: currentUser,
        );

        actionsWithoutQuote.notExpects<QuotedReply>(
          reason: 'Quote reply unavailable without quote permission',
        );
      },
    );

    testWidgets('handles mark unread action correctly', (tester) async {
      final context = await _getContext(tester);

      // With mark read capability
      final parentMessage = createTestMessage(
        id: 'parent-message',
        text: 'Parent message',
        replyCount: 5,
      );

      final channelWithMarkRead = _getChannelWithCapabilities([
        ChannelCapability.sendMessage,
        ChannelCapability.sendReply,
        ChannelCapability.readEvents,
        ChannelCapability.markRead,
      ]);

      final actionsWithMarkRead = StreamMessageActionsBuilder.buildActions(
        context: context,
        message: parentMessage,
        channel: channelWithMarkRead,
        currentUser: currentUser,
      );

      actionsWithMarkRead.expects<MarkUnread>(
        reason: 'Mark unread available with mark read capability',
      );

      // Without mark read capability
      final channelWithoutMarkRead = _getChannelWithCapabilities([
        ChannelCapability.sendMessage,
        ChannelCapability.sendReply,
        ChannelCapability.readEvents,
      ]);

      final actionsWithoutMarkRead = StreamMessageActionsBuilder.buildActions(
        context: context,
        message: message,
        channel: channelWithoutMarkRead,
        currentUser: currentUser,
      );

      actionsWithoutMarkRead.notExpects<MarkUnread>(
        reason: 'Mark unread unavailable without mark read capability',
      );
    });

    testWidgets('excludes mark unread for a user who is not a member', (tester) async {
      final context = await _getContext(tester);

      final channel = _getChannelWithCapabilities([ChannelCapability.readEvents, ChannelCapability.markRead]);
      when(() => channel.membership).thenReturn(null);

      final actions = StreamMessageActionsBuilder.buildActions(
        context: context,
        message: message,
        channel: channel,
        currentUser: currentUser,
      );

      actions.notExpects<MarkUnread>(
        reason: 'A non-member cannot mark messages unread',
      );
    });

    testWidgets('excludes mark unread for a member who rejected an invite', (tester) async {
      final context = await _getContext(tester);

      final channel = _getChannelWithCapabilities(
        [ChannelCapability.readEvents, ChannelCapability.markRead],
        membership: Member(
          userId: currentUser.id,
          invited: true,
          inviteRejectedAt: DateTime(2023),
        ),
      );

      final actions = StreamMessageActionsBuilder.buildActions(
        context: context,
        message: message,
        channel: channel,
        currentUser: currentUser,
      );

      actions.notExpects<MarkUnread>(
        reason: 'A member who rejected an invite cannot mark messages unread',
      );
    });

    testWidgets(
      'excludes mark unread action for own messages even if parent message',
      (tester) async {
        final context = await _getContext(tester);

        final channelWithReadEvents = _getChannelWithCapabilities([
          ChannelCapability.sendMessage,
          ChannelCapability.sendReply,
          ChannelCapability.readEvents,
          ChannelCapability.markRead,
        ]);

        final ownParentMessage = createTestMessage(
          userId: currentUser.id,
          replyCount: 5,
        );

        final actions = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: ownParentMessage,
          channel: channelWithReadEvents,
          currentUser: currentUser,
        );

        actions.notExpects<MarkUnread>(
          reason:
              'Mark unread should not be available for own messages, '
              'even if it is a parent message',
        );
      },
    );

    testWidgets(
      'excludes mark unread for a thread reply not sent to the channel',
      (tester) async {
        final context = await _getContext(tester);

        final channel = _getChannelWithCapabilities([
          ChannelCapability.sendMessage,
          ChannelCapability.sendReply,
          ChannelCapability.readEvents,
          ChannelCapability.markRead,
        ]);

        final threadOnlyReply = createTestMessage(parentId: 'parent-message');

        final actions = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: threadOnlyReply,
          channel: channel,
          currentUser: currentUser,
        );

        actions.notExpects<MarkUnread>(
          reason: 'A reply not sent to the channel cannot be marked unread',
        );
      },
    );

    testWidgets(
      'includes mark unread for a thread reply also sent to the channel',
      (tester) async {
        final context = await _getContext(tester);

        final channel = _getChannelWithCapabilities([
          ChannelCapability.sendMessage,
          ChannelCapability.sendReply,
          ChannelCapability.readEvents,
          ChannelCapability.markRead,
        ]);

        final alsoInChannelReply = createTestMessage(
          parentId: 'parent-message',
          showInChannel: true,
        );

        final actions = StreamMessageActionsBuilder.buildActions(
          context: context,
          message: alsoInChannelReply,
          channel: channel,
          currentUser: currentUser,
        );

        actions.expects<MarkUnread>(
          reason: 'A reply also sent to the channel can be marked unread',
        );
      },
    );
  });

  group('buildBouncedErrorActions', () {
    testWidgets('returns empty set for non-bounced messages', (tester) async {
      final context = await _getContext(tester);
      final regularMessage = createTestMessage();

      final actions = StreamMessageActionsBuilder.buildBouncedErrorActions(
        context: context,
        message: regularMessage,
      );

      expect(actions.isEmpty, isTrue, reason: 'No actions for regular message');
    });

    testWidgets(
      'builds actions for bounced messages with error',
      (tester) async {
        final context = await _getContext(tester);
        final bouncedMessage = createTestMessage(type: MessageType.error);

        final actions = StreamMessageActionsBuilder.buildBouncedErrorActions(
          context: context,
          message: bouncedMessage,
        );

        // Verify the specific actions for bounced messages
        actions.expects<ResendMessage>(
          reason: 'Send Anyway action should be included',
        );
        actions.expects<EditMessage>(
          reason: 'Edit Message action should be included',
        );
        actions.expects<HardDeleteMessage>(
          reason: 'Delete Message action should be included',
        );

        // Verify the count is correct
        expect(actions.length, 3, reason: 'Should have exactly 3 actions');
      },
    );
  });
}

/// Extension on action lists to simplify message action type checks.
extension StreamMessageActionSetExtension on List<StreamContextMenuAction> {
  void expects<T extends MessageAction>({String? reason}) {
    final containsActionType = this.any((it) => it.props.value is T);
    return expect(containsActionType, isTrue, reason: reason);
  }

  void notExpects<T extends MessageAction>({String? reason}) {
    final containsActionType = this.any((it) => it.props.value is T);
    return expect(containsActionType, isFalse, reason: reason);
  }
}

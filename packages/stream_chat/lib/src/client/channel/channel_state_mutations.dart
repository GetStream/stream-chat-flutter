import 'package:collection/collection.dart';

import '../../../stream_chat.dart';

/// Applies channel event payloads as [ChannelClientState] mutations.
///
/// Each method computes the new state from the current one and the given
/// payload, and writes it to the state.
class ChannelStateMutations {
  /// Creates mutations writing to the given [_state] of the given [_channel].
  const ChannelStateMutations({
    required this._channel,
    required this._state,
    required this._upsertTypingEvent,
    required this._removeTypingEvent,
    required this._removeWatcher,
    required this._removeMember,
    required this._updateMember,
    required this._deleteMessagesFromUser,
  });

  final Channel _channel;
  final ChannelClientState _state;

  final void Function(User user, Event event) _upsertTypingEvent;
  final void Function(User user) _removeTypingEvent;
  final void Function(User watcher, {int? watcherCount}) _removeWatcher;
  final void Function(User user) _removeMember;
  final void Function(Member member) _updateMember;
  final Future<void> Function({
    required String userId,
    bool hardDelete,
    DateTime? deletedAt,
  })
  _deleteMessagesFromUser;

  StreamChatClient get _client => _channel.client;

  /// Records the typing [event] for the given [user].
  void onTypingStart(User user, Event event) => _upsertTypingEvent(user, event);

  /// Clears the typing state for the given [user].
  void onTypingStop(User user) => _removeTypingEvent(user);

  /// Adds the new [message], updating the watcher count when provided.
  ///
  /// Also ends the author's typing, and clears the soft unread mark when the
  /// current user wrote the [message].
  void onMessageNew(Message message, {int? watcherCount}) {
    _state.addNewMessage(message);

    final author = message.user;
    if (author != null) _endTypingFor(author, message, at: message.createdAt);

    if (author != null && author.id == _client.state.currentUser?.id) {
      _state.clearSoftUnread();
    }

    if (watcherCount != null) {
      _state.updateChannelState(
        _state.channelState.copyWith(watcherCount: watcherCount),
      );
    }
  }

  // Ends [user]'s typing in [message]'s context that started by [at]. Their
  // `EventType.typingStop` may arrive late, or never.
  void _endTypingFor(User user, Message message, {required DateTime at}) {
    // Matched by id: the stored user may be an older snapshot.
    final typing = _state.typingEvents.entries.firstWhereOrNull((it) => it.key.id == user.id);
    if (typing == null) return;

    final MapEntry(key: typingUser, value: typingEvent) = typing;
    final isSameContext = typingEvent.parentId == message.parentId;
    final startedBefore = !typingEvent.createdAt.isAfter(at);
    if (isSameContext && startedBefore) onTypingStop(typingUser);
  }

  /// Marks the [message] as deleted.
  void onMessageDeleted(Message message, {bool hardDelete = false}) {
    // A hard-deleted message that counted as unread no longer exists, so it
    // gives its unread slot back. Soft-deleted messages keep theirs.
    if (hardDelete && MessageRules.canCountAsUnread(message, _channel) && _state.unreadCount > 0) {
      _state.unreadCount -= 1;
    }

    return _state.deleteMessage(message, hardDelete: hardDelete);
  }

  /// Applies the updated [message] without inserting it when absent.
  ///
  /// A text edit also ends the [editor]'s typing in the [message]'s channel or
  /// thread.
  void onMessageUpdated(Message message, {User? editor}) {
    _state.updateMessage(message, upsert: false);

    if (editor == null) return;

    // Not every update is an edit: reply counts, link previews, translations.
    final editedAt = message.messageTextUpdatedAt;
    if (editedAt == null) return;

    _endTypingFor(editor, message, at: editedAt);
  }

  /// Applies the updated [draft].
  void onDraftUpdated(Draft draft) => _state.updateDraft(draft);

  /// Removes the deleted [draft].
  void onDraftDeleted(Draft draft) => _state.deleteDraft(draft);

  /// Adds [mark] to the marked message.
  ///
  /// The message is found among the loaded and pinned messages, or the thread
  /// replies under [parentId].
  ///
  /// A mark joins [Message.markGroups] on the current user's own message, or
  /// [Message.ownMarks] when the current user marked another user's message.
  /// A marker already listed for that type is not counted again.
  void onMessageMarkAdded(MessageMark mark, {String? parentId}) {
    final currentUserId = _client.state.currentUser?.id;
    if (currentUserId == null) return;

    final messages = [
      ..._state.messages,
      ...?_state.threads[parentId],
      ..._state.pinnedMessages,
    ];
    final message = messages.firstWhereOrNull((it) => it.id == mark.messageId);
    if (message == null) return;

    final updated = switch (currentUserId) {
      final userId when message.user?.id == userId => message.addMark(mark),
      final userId when mark.userId == userId => message.addMyMark(mark),
      _ => null,
    };
    if (updated == null || identical(updated, message)) return;

    return _state.updateMessage(updated, upsert: false);
  }

  /// Applies the [eventMessage] carrying the new [eventReaction], preserving
  /// the current user's own reactions.
  void onReactionNew(Message eventMessage, Reaction eventReaction) {
    _clearSoftUnreadForReaction(eventReaction);

    final messageId = eventMessage.id;
    final parentId = eventMessage.parentId;

    for (final message in [..._state.messages, ...?_state.threads[parentId]]) {
      if (message.id == messageId) {
        final currentUserId = _client.state.currentUser?.id;

        final currentMessage = switch (currentUserId) {
          final userId? when userId == eventReaction.userId => message.addMyReaction(eventReaction),
          _ => message,
        };

        return _state.updateMessage(
          eventMessage.copyWith(
            ownReactions: currentMessage.ownReactions,
          ),
        );
      }
    }
  }

  /// Applies the [eventMessage] carrying the updated [eventReaction],
  /// preserving the current user's own reactions.
  void onReactionUpdated(Message eventMessage, Reaction eventReaction) {
    _clearSoftUnreadForReaction(eventReaction);

    final messageId = eventMessage.id;
    final parentId = eventMessage.parentId;

    for (final message in [..._state.messages, ...?_state.threads[parentId]]) {
      if (message.id == messageId) {
        final currentUserId = _client.state.currentUser?.id;

        final currentMessage = switch (currentUserId) {
          final userId? when userId == eventReaction.userId =>
            // reaction.updated is only called if enforce_unique is true
            message.addMyReaction(eventReaction, enforceUnique: true),
          _ => message,
        };

        return _state.updateMessage(
          eventMessage.copyWith(
            ownReactions: currentMessage.ownReactions,
          ),
        );
      }
    }
  }

  void _clearSoftUnreadForReaction(Reaction reaction) {
    if (reaction.userId != _client.state.currentUser?.id) return;
    _state.clearSoftUnread();
  }

  /// Applies the [eventMessage] carrying the deleted [eventReaction],
  /// preserving the current user's own reactions.
  void onReactionDeleted(Message eventMessage, Reaction eventReaction) {
    final messageId = eventMessage.id;
    final parentId = eventMessage.parentId;

    for (final message in [..._state.messages, ...?_state.threads[parentId]]) {
      if (message.id == messageId) {
        final currentUserId = _client.state.currentUser?.id;

        final currentMessage = switch (currentUserId) {
          final userId? when userId == eventReaction.userId => message.deleteMyReaction(
            reactionType: eventReaction.type,
          ),
          _ => message,
        };

        return _state.updateMessage(
          eventMessage.copyWith(
            ownReactions: currentMessage.ownReactions,
          ),
        );
      }
    }
  }

  Message? _findPollMessage(String pollId) {
    final message = _state.messages.firstWhereOrNull((it) => it.pollId == pollId);
    if (message != null) return message;

    final threadMessage = _state.threads.values.flattened.firstWhereOrNull((it) {
      return it.pollId == pollId;
    });

    return threadMessage;
  }

  /// Adds the [message] carrying a newly created poll.
  void onPollCreated(Message message) => _state.addNewMessage(message);

  /// Applies the updated [eventPoll] to the message carrying it, preserving
  /// the known answers and own votes.
  void onPollUpdated(Poll eventPoll) {
    final pollMessage = _findPollMessage(eventPoll.id);
    if (pollMessage == null) return;

    final oldPoll = pollMessage.poll;

    final latestAnswers = oldPoll?.latestAnswers ?? eventPoll.latestAnswers;
    final ownVotesAndAnswers = oldPoll?.ownVotesAndAnswers ?? eventPoll.ownVotesAndAnswers;

    final poll = eventPoll.copyWith(
      latestAnswers: latestAnswers,
      ownVotesAndAnswers: ownVotesAndAnswers,
    );

    final message = pollMessage.copyWith(poll: poll.withTranslationsOf(oldPoll));
    _state.updateMessage(message);
  }

  /// Marks the poll matching [eventPoll] as closed.
  void onPollClosed(Poll eventPoll) {
    final pollMessage = _findPollMessage(eventPoll.id);
    if (pollMessage == null) return;

    final oldPoll = pollMessage.poll;
    final poll = oldPoll?.copyWith(isClosed: true) ?? eventPoll;

    final message = pollMessage.copyWith(poll: poll);
    _state.updateMessage(message);
  }

  /// Applies the casted answer [eventPollVote] to the poll matching
  /// [eventPoll].
  void onPollAnswerCasted(Poll eventPoll, PollVote eventPollVote) {
    final pollMessage = _findPollMessage(eventPoll.id);
    if (pollMessage == null) return;

    final oldPoll = pollMessage.poll;

    final latestAnswers = <String, PollVote>{
      for (final ans in oldPoll?.latestAnswers ?? []) ans.id: ans,
      eventPollVote.id!: eventPollVote,
    };

    final currentUserId = _client.state.currentUser?.id;
    final ownVotesAndAnswers = <String, PollVote>{
      for (final vote in oldPoll?.ownVotesAndAnswers ?? []) vote.id: vote,
      if (eventPollVote.userId == currentUserId) eventPollVote.id!: eventPollVote,
    };

    final poll = eventPoll.copyWith(
      latestAnswers: [...latestAnswers.values],
      ownVotesAndAnswers: [...ownVotesAndAnswers.values],
    );

    final message = pollMessage.copyWith(poll: poll.withTranslationsOf(oldPoll));
    _state.updateMessage(message);
  }

  /// Applies the casted [eventPollVote] to the poll matching [eventPoll].
  void onPollVoteCasted(Poll eventPoll, PollVote eventPollVote) {
    final pollMessage = _findPollMessage(eventPoll.id);
    if (pollMessage == null) return;

    final oldPoll = pollMessage.poll;

    final latestAnswers = oldPoll?.latestAnswers ?? eventPoll.latestAnswers;
    final currentUserId = _client.state.currentUser?.id;
    final ownVotesAndAnswers = <String, PollVote>{
      for (final vote in oldPoll?.ownVotesAndAnswers ?? []) vote.id: vote,
      if (eventPollVote.userId == currentUserId) eventPollVote.id!: eventPollVote,
    };

    final poll = eventPoll.copyWith(
      latestAnswers: latestAnswers,
      ownVotesAndAnswers: [...ownVotesAndAnswers.values],
    );

    final message = pollMessage.copyWith(poll: poll.withTranslationsOf(oldPoll));
    _state.updateMessage(message);
  }

  /// Applies the changed [eventPollVote] to the poll matching [eventPoll].
  void onPollVoteChanged(Poll eventPoll, PollVote eventPollVote) {
    final pollMessage = _findPollMessage(eventPoll.id);
    if (pollMessage == null) return;

    final oldPoll = pollMessage.poll;

    final latestAnswers = oldPoll?.latestAnswers ?? eventPoll.latestAnswers;
    final currentUserId = _client.state.currentUser?.id;
    final ownVotesAndAnswers = <String, PollVote>{
      for (final vote in oldPoll?.ownVotesAndAnswers ?? []) vote.id: vote,
      if (eventPollVote.userId == currentUserId) eventPollVote.id!: eventPollVote,
    };

    final poll = eventPoll.copyWith(
      latestAnswers: latestAnswers,
      ownVotesAndAnswers: [...ownVotesAndAnswers.values],
    );

    final message = pollMessage.copyWith(poll: poll.withTranslationsOf(oldPoll));
    _state.updateMessage(message);
  }

  /// Removes the answer [eventPollVote] from the poll matching [eventPoll].
  void onPollAnswerRemoved(Poll eventPoll, PollVote eventPollVote) {
    final pollMessage = _findPollMessage(eventPoll.id);
    if (pollMessage == null) return;

    final oldPoll = pollMessage.poll;

    final latestAnswers = <String, PollVote>{
      for (final ans in oldPoll?.latestAnswers ?? []) ans.id: ans,
    }..remove(eventPollVote.id);

    final ownVotesAndAnswers = <String, PollVote>{
      for (final vote in oldPoll?.ownVotesAndAnswers ?? []) vote.id: vote,
    }..remove(eventPollVote.id);

    final poll = eventPoll.copyWith(
      latestAnswers: [...latestAnswers.values],
      ownVotesAndAnswers: [...ownVotesAndAnswers.values],
    );

    final message = pollMessage.copyWith(poll: poll.withTranslationsOf(oldPoll));
    _state.updateMessage(message);
  }

  /// Removes the [eventPollVote] from the poll matching [eventPoll].
  void onPollVoteRemoved(Poll eventPoll, PollVote eventPollVote) {
    final pollMessage = _findPollMessage(eventPoll.id);
    if (pollMessage == null) return;

    final oldPoll = pollMessage.poll;

    final latestAnswers = oldPoll?.latestAnswers ?? eventPoll.latestAnswers;
    final ownVotesAndAnswers = <String, PollVote>{
      for (final vote in oldPoll?.ownVotesAndAnswers ?? []) vote.id: vote,
    }..remove(eventPollVote.id);

    final poll = eventPoll.copyWith(
      latestAnswers: latestAnswers,
      ownVotesAndAnswers: [...ownVotesAndAnswers.values],
    );

    final message = pollMessage.copyWith(poll: poll.withTranslationsOf(oldPoll));
    _state.updateMessage(message);
  }

  /// Applies a read for the [user], resetting its unread count and
  /// preserving its delivery info.
  void onMessageRead(
    User user, {
    required DateTime lastRead,
    String? lastReadMessageId,
  }) {
    final currentRead = _state.userReadOf(userId: user.id);

    final updatedRead = Read(
      user: user,
      lastRead: lastRead,
      unreadMessages: 0, // Reset unread count
      lastReadMessageId: lastReadMessageId,
      // Preserve delivery info as it's not part of the read event.
      lastDeliveredAt: currentRead?.lastDeliveredAt,
      lastDeliveredMessageId: currentRead?.lastDeliveredMessageId,
    );

    _state.updateRead([updatedRead]);
  }

  /// Clears the current user's soft unread mark.
  void onSoftUnreadCleared() => _state.clearSoftUnread();

  /// Applies an unread mark for the [user], preserving its delivery info.
  ///
  /// Keeps the current [Read.lastRead] when [lastRead] is `null`, and the
  /// current [Read.lastReadMessageId] when a [softUnread] mark has no
  /// [lastReadMessageId].
  void onNotificationMarkUnread(
    User user, {
    DateTime? lastRead,
    int? unreadMessages,
    String? lastReadMessageId,
    bool softUnread = false,
  }) {
    final currentRead = _state.userReadOf(userId: user.id);
    final never = DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);

    final updatedRead = Read(
      user: user,
      lastRead: lastRead ?? currentRead?.lastRead ?? never,
      unreadMessages: unreadMessages,
      lastReadMessageId: lastReadMessageId ?? (softUnread ? currentRead?.lastReadMessageId : null),
      softUnread: softUnread,
      // Preserve delivery info as it's not part of the read event.
      lastDeliveredAt: currentRead?.lastDeliveredAt,
      lastDeliveredMessageId: currentRead?.lastDeliveredMessageId,
    );

    return _state.updateRead([updatedRead]);
  }

  /// Applies a delivery for the [user], preserving its read info.
  void onMessageDelivered(
    User user, {
    DateTime? lastDeliveredAt,
    String? lastDeliveredMessageId,
  }) {
    final currentRead = _state.userReadOf(userId: user.id);
    final never = DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);

    final updatedRead = Read(
      user: user,
      lastDeliveredAt: lastDeliveredAt,
      lastDeliveredMessageId: lastDeliveredMessageId,
      // Preserve read info as it's not part of the delivery event.
      lastRead: currentRead?.lastRead ?? never,
      unreadMessages: currentRead?.unreadMessages,
      lastReadMessageId: currentRead?.lastReadMessageId,
      softUnread: currentRead?.softUnread ?? false,
    );

    _state.updateRead([updatedRead]);
  }

  /// Clears the channel messages and applies the system [message], if any.
  ///
  /// Also clears the current user's soft unread mark when
  /// [Channel.usesLocalUnreadCount] is `true`. Otherwise it keeps the mark,
  /// which [onSoftUnreadCleared] clears.
  void onChannelTruncated({Message? message}) {
    _state.truncate();
    if (_channel.usesLocalUnreadCount) _state.clearSoftUnread();
    if (message != null) {
      _state.updateMessage(message);
    }
  }

  /// Merges the updated [channel] model, and replaces the member list when
  /// [channel] carries one.
  void onChannelUpdated(ChannelModel channel) {
    _state.updateChannelState(
      _state.channelState.copyWith(
        channel: _state.channelState.channel?.merge(channel),
        members: channel.members,
      ),
    );
  }

  /// Updates the channel [memberCount] and [messageCount].
  ///
  /// A null count leaves the currently stored value unchanged.
  void onChannelCounts({int? memberCount, int? messageCount}) {
    _state.updateChannelState(
      _state.channelState.copyWith(
        channel: _state.channelState.channel?.copyWith(
          memberCount: memberCount,
          messageCount: messageCount,
        ),
      ),
    );
  }

  /// Appends the added [member] to the member list.
  ///
  /// If [member] is the current user, it also becomes the membership.
  void onMemberAdded(Member member) {
    final existingMembers = _state.channelState.members ?? [];
    final currentUserId = _client.state.currentUser?.id;
    final isCurrentUser = currentUserId != null && member.userId == currentUserId;

    _state.updateChannelState(
      _state.channelState.copyWith(
        members: [...existingMembers, member],
        membership: isCurrentUser ? member : _state.channelState.membership,
      ),
    );
  }

  /// Removes [user] from the members, along with their read state.
  ///
  /// If [user] is the current user, the membership is cleared too.
  void onMemberRemoved(User user) => _removeMember(user);

  /// Merges the updated [user] into the matching member and membership.
  ///
  /// Does nothing if the user is not an existing member of the channel.
  void onMemberUserUpdated(User user) {
    final existingMembers = [...?_state.channelState.members];
    final existingMembership = _state.channelState.membership;

    // Return if the user is not a existing member of the channel.
    if (!existingMembers.any((m) => m.userId == user.id)) return;

    Member? maybeUpdateMemberUser(Member? existingMember) {
      if (existingMember == null) return null;
      if (existingMember.userId == user.id) {
        return existingMember.copyWith(user: user);
      }
      return existingMember;
    }

    _state.updateChannelState(
      _state.channelState.copyWith(
        membership: maybeUpdateMemberUser(existingMembership),
        members: [...existingMembers.map(maybeUpdateMemberUser).nonNulls],
      ),
    );
  }

  /// Replaces the matching [member] and membership.
  ///
  /// If [member] is the current user, it also becomes the membership.
  void onMemberUpdated(Member member) {
    final existingMembers = _state.channelState.members ?? [];
    final existingMembership = _state.channelState.membership;
    final currentUserId = _client.state.currentUser?.id;
    final isCurrentUser = currentUserId != null && member.userId == currentUserId;

    Member? maybeUpdateMember(Member? existingMember) {
      if (existingMember == null) return null;
      if (existingMember.userId == member.userId) return member;
      return existingMember;
    }

    _state.updateChannelState(
      _state.channelState.copyWith(
        membership: isCurrentUser ? member : maybeUpdateMember(existingMembership),
        members: [...existingMembers.map(maybeUpdateMember).nonNulls],
      ),
    );
  }

  /// Replaces the member matching the banned [member]'s user id, if any.
  void onMemberBanned(Member member) => _updateMember(member);

  /// Replaces the member matching the unbanned [member]'s user id, if any.
  void onMemberUnbanned(Member member) => _updateMember(member);

  /// Marks all messages from the user identified by [userId] as deleted.
  Future<void> onUserMessagesDeleted({
    required String userId,
    bool hardDelete = false,
    DateTime? deletedAt,
  }) {
    return _deleteMessagesFromUser(
      userId: userId,
      hardDelete: hardDelete,
      deletedAt: deletedAt,
    );
  }

  /// Adds the [watcher], updating the watcher count when provided.
  void onUserStartWatching(User watcher, {int? watcherCount}) {
    final existingWatchers = _state.channelState.watchers;

    _state.updateChannelState(
      _state.channelState.copyWith(
        watchers: [
          watcher,
          ...?existingWatchers?.where((user) => user.id != watcher.id),
        ],
        watcherCount: watcherCount,
      ),
    );
  }

  /// Removes the [watcher], updating the watcher count when provided.
  void onUserStopWatching(User watcher, {int? watcherCount}) {
    return _removeWatcher(watcher, watcherCount: watcherCount);
  }

  /// Applies the created [reminder].
  void onReminderCreated(MessageReminder reminder) => _state.updateReminder(reminder);

  /// Applies the updated [reminder].
  void onReminderUpdated(MessageReminder reminder) => _state.updateReminder(reminder);

  /// Removes the deleted [reminder].
  void onReminderDeleted(MessageReminder reminder) => _state.deleteReminder(reminder);

  Message? _findLocationMessage(String id) {
    final message = _state.messages.firstWhereOrNull((it) {
      return it.sharedLocation?.messageId == id;
    });

    if (message != null) return message;

    return _state.threads.values.flattened.firstWhereOrNull((it) {
      return it.sharedLocation?.messageId == id;
    });
  }

  /// Adds the [message] sharing a live location.
  void onLocationShared(Message message) => _state.addNewMessage(message);

  /// Applies the updated [location] to the message sharing it.
  void onLocationUpdated(Location location) {
    final messageId = location.messageId;
    if (messageId == null) return;

    final oldMessage = _findLocationMessage(messageId);
    if (oldMessage == null) return;

    final updatedMessage = oldMessage.copyWith(sharedLocation: location);
    return _state.updateMessage(updatedMessage);
  }

  /// Applies the expired [location] to the message sharing it.
  void onLocationExpired(Location location) {
    final messageId = location.messageId;
    if (messageId == null) return;

    final oldMessage = _findLocationMessage(messageId);
    if (oldMessage == null) return;

    final updatedMessage = oldMessage.copyWith(sharedLocation: location);
    return _state.updateMessage(updatedMessage);
  }

  /// Applies the updated channel [pushPreferences].
  void onChannelPushPreferenceUpdated(ChannelPushPreference pushPreferences) {
    _state.updateChannelState(
      _state.channelState.copyWith(
        pushPreferences: pushPreferences,
      ),
    );
  }
}

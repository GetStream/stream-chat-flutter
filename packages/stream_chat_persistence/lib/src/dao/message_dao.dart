import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:stream_chat/stream_chat.dart';

import '../codec/message_state_codec.dart';
import '../db/drift_chat_database.dart';
import '../entity/messages.dart';
import '../entity/users.dart';
import '../mapper/mapper.dart';

part 'message_dao.g.dart';

/// The Data Access Object for operations in [Messages] table.
@DriftAccessor(tables: [Messages, Users])
class MessageDao extends DatabaseAccessor<DriftChatDatabase> with _$MessageDaoMixin {
  /// Creates a new message dao instance
  MessageDao(this._db) : super(_db);

  final DriftChatDatabase _db;

  $UsersTable get _users => alias(users, 'users');

  $UsersTable get _pinnedByUsers => alias(users, 'pinnedByUsers');

  /// Marks the messages left sending, updating or deleting as failed.
  ///
  /// Each keeps the options its request was made with.
  Future<void> settleInterruptedRequests() async {
    final query = select(messages)..where((tbl) => tbl.state.like('%"runtimeType":"outgoing"%'));
    final rows = await query.get();
    for (final row in rows) {
      final state = messageStateFromData(jsonDecode(row.state)).settled;
      final settled = MessagesCompanion(state: Value(jsonEncode(state.toData())));
      await (update(messages)..where((tbl) => tbl.id.equals(row.id))).write(settled);
    }
  }

  // Matches the messages created at or after their channel's last truncation,
  // and the messages not sent yet.
  Expression<bool> get _survivesTruncation {
    final truncatedLater = select(_db.channels)
      ..where((channel) {
        final createdAt = messages.remoteCreatedAt;
        final sameChannel = channel.cid.equalsExp(messages.channelCid);
        final isLater = channel.truncatedAt.isBiggerThan(createdAt);
        return sameChannel & isLater;
      });
    return notExistsQuery(truncatedLater);
  }

  /// Removes all the messages by matching [Messages.id] in [messageIds]
  ///
  /// This will automatically delete the following linked records
  /// 1. Message Reactions
  Future<int> deleteMessageByIds(List<String> messageIds) =>
      (delete(messages)..where((tbl) => tbl.id.isIn(messageIds))).go();

  /// Removes all the messages by matching [Messages.channelCid] in [cids]
  ///
  /// This will automatically delete the following linked records
  /// 1. Message Reactions
  Future<void> deleteMessageByCids(List<String> cids) async =>
      (delete(messages)..where((tbl) => tbl.channelCid.isIn(cids))).go();

  /// Removes the messages of the channel with [cid] created before
  /// [createdBefore], keeping the ones not sent yet.
  Future<void> deleteMessagesCreatedBefore(
    String cid,
    DateTime createdBefore,
  ) {
    final query = delete(messages)
      ..where((tbl) {
        final inChannel = tbl.channelCid.equals(cid);
        final isOlder = tbl.remoteCreatedAt.isSmallerThanValue(createdBefore);
        return inChannel & isOlder;
      });
    return query.go();
  }

  /// Hydrates `rows` into `Message`s using batched lookups for related
  /// entities. Reactions, polls, and (optionally) quoted messages and drafts
  /// are each fetched once via a single `WHERE ... IN (?).
  Future<List<Message>> _messagesFromJoinRows(
    List<TypedResult> rows, {
    bool fetchDraft = false,
    bool fetchQuotedMessage = true,
    bool fetchSharedLocation = false,
  }) async {
    if (rows.isEmpty) return const [];

    final messageIds = <String>[];
    final quotedIds = <String>[];
    final pollIds = <String>[];
    // note: While possible, in real case scenarios this will NOT hold more than
    // a single value.
    final cids = <String>{};
    for (final row in rows) {
      final msg = row.readTable(messages);
      messageIds.add(msg.id);
      if (msg.quotedMessageId case final id?) quotedIds.add(id);
      if (msg.pollId case final id?) pollIds.add(id);
      cids.add(msg.channelCid);
    }

    final results = await Future.wait([
      // Reactions. We fetch every reaction for these messages once; own
      // reactions are the current-user subset and are derived in-memory below
      // instead of issuing a second, near-identical table scan.
      _db.reactionDao.getReactionsForMessages(messageIds),
      // Polls
      if (pollIds.isNotEmpty) _db.pollDao.getPollsByIds(pollIds) else Future.value(const <String, Poll?>{}),
      // Drafts
      if (fetchDraft)
        Future.wait([
          for (final cid in cids)
            _db.draftMessageDao.getDraftMessagesByParentIds(cid, messageIds).then((map) => MapEntry(cid, map)),
        ]).then(Map.fromEntries)
      else
        Future.value(const <String, Map<String, Draft?>>{}),
      // Locations
      if (fetchSharedLocation)
        _db.locationDao.getLocationsByMessageIds(messageIds)
      else
        Future.value(const <String, Location>{}),
    ]);

    final latestReactionsByMsg = results[0] as Map<String, List<Reaction>>;
    final pollsById = results[1] as Map<String, Poll?>;
    final draftsByCidByParentId = results[2] as Map<String, Map<String, Draft?>>;
    final locationsByMsg = results[3] as Map<String, Location>;

    final ownReactionsByMsg = _ownReactionsFrom(latestReactionsByMsg);

    final quotedById = fetchQuotedMessage && quotedIds.isNotEmpty
        ? await _resolveQuotedMessages(
            rows,
            messageIds,
            quotedIds,
            latestReactionsByMsg: latestReactionsByMsg,
            ownReactionsByMsg: ownReactionsByMsg,
            pollsById: pollsById,
            locationsByMsg: locationsByMsg,
            fetchSharedLocation: fetchSharedLocation,
          )
        : const <String, Message>{};

    return [
      for (final row in rows)
        _buildMessage(
          row,
          latestReactionsByMsg: latestReactionsByMsg,
          ownReactionsByMsg: ownReactionsByMsg,
          pollsById: pollsById,
          quotedById: quotedById,
          draftsByCidByParentId: draftsByCidByParentId,
          locationsByMsg: locationsByMsg,
        ),
    ];
  }

  /// Builds a single [Message] from a join row + the pre-fetched maps
  /// assembled by [_messagesFromJoinRows].
  Message _buildMessage(
    TypedResult row, {
    required Map<String, List<Reaction>> latestReactionsByMsg,
    required Map<String, List<Reaction>> ownReactionsByMsg,
    required Map<String, Poll?> pollsById,
    required Map<String, Message> quotedById,
    required Map<String, Map<String, Draft?>> draftsByCidByParentId,
    required Map<String, Location> locationsByMsg,
  }) {
    final userEntity = row.readTableOrNull(_users);
    final pinnedByEntity = row.readTableOrNull(_pinnedByUsers);
    final msgEntity = row.readTable(messages);

    final quotedMessage = switch (msgEntity.quotedMessageId) {
      final id? => quotedById[id],
      _ => null,
    };
    final poll = switch (msgEntity.pollId) {
      final id? => pollsById[id],
      _ => null,
    };
    final draft = draftsByCidByParentId[msgEntity.channelCid]?[msgEntity.id];
    final sharedLocation = locationsByMsg[msgEntity.id];

    return msgEntity.toMessage(
      user: userEntity?.toUser(),
      pinnedBy: pinnedByEntity?.toUser(),
      latestReactions: latestReactionsByMsg[msgEntity.id] ?? const [],
      ownReactions: ownReactionsByMsg[msgEntity.id] ?? const [],
      quotedMessage: quotedMessage,
      poll: poll,
      draft: draft,
      sharedLocation: sharedLocation,
    );
  }

  /// Derives each message's own reactions — those authored by the current
  /// user — from the already-fetched [latestReactionsByMsg], avoiding a second,
  /// near-identical table scan.
  Map<String, List<Reaction>> _ownReactionsFrom(
    Map<String, List<Reaction>> latestReactionsByMsg,
  ) {
    return {
      for (final MapEntry(:key, :value) in latestReactionsByMsg.entries)
        key: [
          for (final reaction in value)
            if (reaction.userId == _db.userId) reaction,
        ],
    };
  }

  /// Resolves the quoted-message previews referenced by a page of messages,
  /// keyed by quoted-message id.
  ///
  /// Quotes already present in [rows] are rebuilt from the maps already loaded
  /// for the page (no extra queries); only quotes outside the page are fetched
  /// from the DB. Either way a quote is hydrated a single level deep and never
  /// carries a draft, and always includes its shared location.
  Future<Map<String, Message>> _resolveQuotedMessages(
    List<TypedResult> rows,
    List<String> messageIds,
    List<String> quotedIds, {
    required Map<String, List<Reaction>> latestReactionsByMsg,
    required Map<String, List<Reaction>> ownReactionsByMsg,
    required Map<String, Poll?> pollsById,
    required Map<String, Location> locationsByMsg,
    required bool fetchSharedLocation,
  }) async {
    final quotedById = <String, Message>{};
    final pageIds = messageIds.toSet();

    // A quote already in this page can be rebuilt from the maps we loaded for
    // the page instead of re-querying it — but only when the page fetched
    // everything the quote needs. Reactions and polls are always loaded for the
    // page; the shared location is only loaded when [fetchSharedLocation] is
    // set, and that location is the one field a rebuilt quote relies on. So
    // reuse in-page quotes only in that case; otherwise let the DB branch below
    // fetch them (it always loads locations — quotes keep their location even
    // when the caller opted out of locations for the page).
    final inPageQuotedIds = fetchSharedLocation ? quotedIds.where(pageIds.contains).toSet() : const <String>{};
    if (inPageQuotedIds.isNotEmpty) {
      final rowById = {for (final row in rows) row.readTable(messages).id: row};
      for (final id in inPageQuotedIds) {
        final row = rowById[id];
        if (row == null) continue;
        quotedById[id] = _buildMessage(
          row,
          latestReactionsByMsg: latestReactionsByMsg,
          ownReactionsByMsg: ownReactionsByMsg,
          pollsById: pollsById,
          quotedById: const {}, // quotes are hydrated a single level only
          draftsByCidByParentId: const {}, // quotes never carry a draft
          locationsByMsg: locationsByMsg,
        );
      }
    }

    // Everything not rebuilt above — including all quotes when
    // fetchSharedLocation is false — is fetched + hydrated from the DB.
    final outOfPageQuotedIds = quotedIds.toSet().difference(inPageQuotedIds).toList();
    if (outOfPageQuotedIds.isNotEmpty) {
      final quoteRows = await (select(messages).join([
        leftOuterJoin(_users, messages.userId.equalsExp(_users.id)),
        leftOuterJoin(
          _pinnedByUsers,
          messages.pinnedByUserId.equalsExp(_pinnedByUsers.id),
        ),
      ])..where(messages.id.isIn(outOfPageQuotedIds))).get();
      final quotedMessages = await _messagesFromJoinRows(
        quoteRows,
        fetchQuotedMessage: false,
        fetchSharedLocation: true,
      );
      for (final m in quotedMessages) {
        quotedById[m.id] = m;
      }
    }

    return quotedById;
  }

  /// Returns a single message by matching the [Messages.id] with [id].
  ///
  /// If [fetchDraft] is true, it will also fetch the draft message for the
  /// message.
  Future<Message?> getMessageById(
    String id, {
    bool fetchDraft = true,
    bool fetchSharedLocation = true,
  }) async {
    final query = select(messages).join([
      leftOuterJoin(_users, messages.userId.equalsExp(_users.id)),
      leftOuterJoin(
        _pinnedByUsers,
        messages.pinnedByUserId.equalsExp(_pinnedByUsers.id),
      ),
    ])..where(messages.id.equals(id));

    final result = await query.getSingleOrNull();
    if (result == null) return null;

    final hydrated = await _messagesFromJoinRows(
      [result],
      fetchDraft: fetchDraft,
      fetchSharedLocation: fetchSharedLocation,
    );
    return hydrated.firstOrNull;
  }

  /// Returns all the messages of a particular thread by matching
  /// [Messages.channelCid] with [cid]
  Future<List<Message>> getThreadMessages(String cid) async {
    final rows =
        await (select(messages).join([
                leftOuterJoin(_users, messages.userId.equalsExp(_users.id)),
                leftOuterJoin(
                  _pinnedByUsers,
                  messages.pinnedByUserId.equalsExp(_pinnedByUsers.id),
                ),
              ])
              ..where(messages.channelCid.equals(cid))
              ..where(messages.parentId.isNotNull())
              ..where(_survivesTruncation)
              ..orderBy([OrderingTerm.asc(messages.createdAt.julianday)]))
            .get();
    return _messagesFromJoinRows(rows);
  }

  /// Returns all the messages of a particular thread by matching
  /// [Messages.parentId] with [parentId]
  Future<List<Message>> getThreadMessagesByParentId(
    String parentId, {
    PaginationParams? options,
  }) async {
    final (
      lessThanCursor,
      lessThanOrEqualCursor,
      greaterThanCursor,
      greaterThanOrEqualCursor,
    ) = await (
      _lookupThreadCursor(parentId, options?.lessThan),
      _lookupThreadCursor(parentId, options?.lessThanOrEqual),
      _lookupThreadCursor(parentId, options?.greaterThan),
      _lookupThreadCursor(parentId, options?.greaterThanOrEqual),
    ).wait;

    // When the caller is paginating forward (greaterThan / greaterThanOrEqual
    // only), order ASC so the SQL `LIMIT` retains the N replies immediately
    // AFTER the cursor. Otherwise order DESC so `LIMIT` retains the N replies
    // closest to a `lessThan` cursor (or the thread's tail when no cursor is
    // set). The final result is always reshaped to ASC for display.
    final isForwardPagination =
        (greaterThanCursor != null || greaterThanOrEqualCursor != null) &&
        lessThanCursor == null &&
        lessThanOrEqualCursor == null;

    final orderBy = isForwardPagination
        ? [
            OrderingTerm.asc(messages.createdAt.julianday),
            OrderingTerm.asc(messages.id),
          ]
        : [
            OrderingTerm.desc(messages.createdAt.julianday),
            OrderingTerm.desc(messages.id),
          ];

    final query =
        select(messages).join([
            leftOuterJoin(_users, messages.userId.equalsExp(_users.id)),
            leftOuterJoin(
              _pinnedByUsers,
              messages.pinnedByUserId.equalsExp(_pinnedByUsers.id),
            ),
          ])
          ..where(messages.parentId.equals(parentId))
          ..where(_survivesTruncation)
          ..orderBy(orderBy);

    // Cursor predicates compare the full `(createdAt, id)` tuple — the same
    // key used in ORDER BY — so replies sharing a `createdAt` with the cursor
    // fall on the correct side of the boundary. Filtering on `createdAt`
    // alone would skip or repeat those siblings across pages.
    if (lessThanCursor case final c?) {
      query.where(
        messages.createdAt.isSmallerThanValue(c.createdAt) |
            (messages.createdAt.equals(c.createdAt) & messages.id.isSmallerThanValue(c.id)),
      );
    }
    if (lessThanOrEqualCursor case final c?) {
      query.where(
        messages.createdAt.isSmallerThanValue(c.createdAt) |
            (messages.createdAt.equals(c.createdAt) & messages.id.isSmallerOrEqualValue(c.id)),
      );
    }
    if (greaterThanCursor case final c?) {
      query.where(
        messages.createdAt.isBiggerThanValue(c.createdAt) |
            (messages.createdAt.equals(c.createdAt) & messages.id.isBiggerThanValue(c.id)),
      );
    }
    if (greaterThanOrEqualCursor case final c?) {
      query.where(
        messages.createdAt.isBiggerThanValue(c.createdAt) |
            (messages.createdAt.equals(c.createdAt) & messages.id.isBiggerOrEqualValue(c.id)),
      );
    }

    if (options != null && options.limit > 0) {
      query.limit(options.limit);
    }

    final rows = await query.get();
    final orderedRows = isForwardPagination ? rows : rows.reversed.toList();

    return _messagesFromJoinRows(orderedRows);
  }

  /// Returns all the messages of a channel by matching
  /// [Messages.channelCid] with [parentId]
  Future<List<Message>> getMessagesByCid(
    String cid, {
    bool fetchDraft = true,
    bool fetchSharedLocation = true,
    PaginationParams? messagePagination,
  }) async {
    final (
      lessThanCursor,
      lessThanOrEqualCursor,
      greaterThanCursor,
      greaterThanOrEqualCursor,
    ) = await (
      _lookupCursor(messagePagination?.lessThan),
      _lookupCursor(messagePagination?.lessThanOrEqual),
      _lookupCursor(messagePagination?.greaterThan),
      _lookupCursor(messagePagination?.greaterThanOrEqual),
    ).wait;

    // When the caller is paginating forward (greaterThan / greaterThanOrEqual
    // only), order ASC so the SQL `LIMIT` retains the N messages immediately
    // AFTER the cursor. Otherwise order DESC so `LIMIT` retains the N most
    // recent (closest to a `lessThan` cursor, or the channel tail when no
    // cursor is set). The final result is always reshaped to ASC for display.
    final isForwardPagination =
        (greaterThanCursor != null || greaterThanOrEqualCursor != null) &&
        lessThanCursor == null &&
        lessThanOrEqualCursor == null;

    final orderBy = isForwardPagination
        ? [
            OrderingTerm.asc(messages.createdAt.julianday),
            OrderingTerm.asc(messages.id),
          ]
        : [
            OrderingTerm.desc(messages.createdAt.julianday),
            OrderingTerm.desc(messages.id),
          ];

    final query =
        select(messages).join([
            leftOuterJoin(_users, messages.userId.equalsExp(_users.id)),
            leftOuterJoin(
              _pinnedByUsers,
              messages.pinnedByUserId.equalsExp(_pinnedByUsers.id),
            ),
          ])
          ..where(messages.channelCid.equals(cid))
          ..where(messages.parentId.isNull() | messages.showInChannel.equals(true))
          ..where(_survivesTruncation)
          ..orderBy(orderBy);

    // Cursor predicates compare the full `(createdAt, id)` tuple — the same
    // key used in ORDER BY — so messages sharing a `createdAt` with the cursor
    // fall on the correct side of the boundary. Filtering on `createdAt` alone
    // would skip or repeat those siblings across pages.
    if (lessThanCursor case final c?) {
      query.where(
        messages.createdAt.isSmallerThanValue(c.createdAt) |
            (messages.createdAt.equals(c.createdAt) & messages.id.isSmallerThanValue(c.id)),
      );
    }
    if (lessThanOrEqualCursor case final c?) {
      query.where(
        messages.createdAt.isSmallerThanValue(c.createdAt) |
            (messages.createdAt.equals(c.createdAt) & messages.id.isSmallerOrEqualValue(c.id)),
      );
    }
    if (greaterThanCursor case final c?) {
      query.where(
        messages.createdAt.isBiggerThanValue(c.createdAt) |
            (messages.createdAt.equals(c.createdAt) & messages.id.isBiggerThanValue(c.id)),
      );
    }
    if (greaterThanOrEqualCursor case final c?) {
      query.where(
        messages.createdAt.isBiggerThanValue(c.createdAt) |
            (messages.createdAt.equals(c.createdAt) & messages.id.isBiggerOrEqualValue(c.id)),
      );
    }

    if (messagePagination != null) {
      query.limit(messagePagination.limit);
    }

    final rows = await query.get();
    final orderedRows = isForwardPagination ? rows : rows.reversed.toList();
    return _messagesFromJoinRows(
      orderedRows,
      fetchDraft: fetchDraft,
      fetchSharedLocation: fetchSharedLocation,
    );
  }

  /// Deletes all messages sent by a user with the given [userId].
  ///
  /// If [hardDelete] is `true`, permanently removes messages from the database.
  /// Otherwise, soft-deletes them by updating their type, deletion timestamp,
  /// and state.
  ///
  /// If [cid] is provided, only deletes messages in that channel. Otherwise,
  /// deletes messages across all channels.
  ///
  /// The [deletedAt] timestamp is used for soft deletes. Defaults to the
  /// current time if not provided.
  ///
  /// Returns the number of rows affected.
  Future<int> deleteMessagesByUser({
    String? cid,
    required String userId,
    bool hardDelete = false,
    DateTime? deletedAt,
  }) async {
    if (hardDelete) {
      // Hard delete: remove from database
      final deleteQuery = delete(messages)..where((tbl) => tbl.userId.equals(userId));

      if (cid != null) {
        deleteQuery.where((tbl) => tbl.channelCid.equals(cid));
      }

      return deleteQuery.go();
    }

    // Soft delete: update messages to mark as deleted
    final updateQuery = update(messages)..where((tbl) => tbl.userId.equals(userId));

    if (cid != null) {
      updateQuery.where((tbl) => tbl.channelCid.equals(cid));
    }

    return updateQuery.write(
      MessagesCompanion(
        type: const Value('deleted'),
        remoteDeletedAt: Value(deletedAt ?? DateTime.now()),
        state: Value(jsonEncode(MessageState.softDeleted.toData())),
      ),
    );
  }

  /// Bulk updates the message data of multiple channels
  Future<void> bulkUpdateMessages(
    Map<String, List<Message>?> channelWithMessages,
  ) {
    final entities = channelWithMessages.entries
        .map(
          (entry) =>
              entry.value?.map(
                (message) => message.toEntity(cid: entry.key),
              ) ??
              [],
        )
        .expand((it) => it)
        .toList(growable: false);
    return batch(
      (batch) => batch.insertAllOnConflictUpdate(messages, entities),
    );
  }

  /// Returns the `(createdAt, id)` cursor for the message with [id] in the
  /// local cache, or `null` if [id] is null, the message isn't cached, or
  /// isn't visible in the channel (i.e. a thread reply with
  /// `showInChannel = false`).
  Future<({DateTime createdAt, String id})?> _lookupCursor(String? id) async {
    if (id == null) return null;
    final createdAt =
        await (selectOnly(messages)
              ..addColumns([messages.createdAt])
              ..where(messages.id.equals(id))
              ..where(
                messages.parentId.isNull() | messages.showInChannel.equals(true),
              ))
            .map((row) => row.read(messages.createdAt))
            .getSingleOrNull();
    if (createdAt == null) return null;
    return (createdAt: createdAt, id: id);
  }

  /// Returns the `(createdAt, id)` cursor for the thread reply with [id]
  /// under [parentId] in the local cache, or `null` if [id] is null or no
  /// such reply is cached.
  Future<({DateTime createdAt, String id})?> _lookupThreadCursor(
    String parentId,
    String? id,
  ) async {
    if (id == null) return null;
    final createdAt =
        await (selectOnly(messages)
              ..addColumns([messages.createdAt])
              ..where(messages.id.equals(id))
              ..where(messages.parentId.equals(parentId)))
            .map((row) => row.read(messages.createdAt))
            .getSingleOrNull();
    if (createdAt == null) return null;
    return (createdAt: createdAt, id: id);
  }
}

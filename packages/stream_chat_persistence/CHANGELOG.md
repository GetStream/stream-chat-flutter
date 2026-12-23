## Upcoming Beta

🛑️ Breaking

- `StreamChatPersistenceClient` no longer takes `logLevel` or `logHandlerFunction`. Logging is configured once, on `StreamChatClient`, with `logConfig`.
- The sort arguments on `getChannelStates`, `queryChannelStates` and `saveChannelQueries` are typed `List<ChannelSort>` rather than `SortOrder<ChannelState>`.
- The filter arguments on `getChannelStates`, `queryChannelStates`, `updateChannelQueries` and `saveChannelQueries` are typed `ChannelFilter?` rather than an untyped `Filter`.
- A predefined-filter query whose resolved filter is absent now stores no filter, rather than an empty one. The schema version is bumped for it, so the local cache is rebuilt once on upgrade.
- `StreamChatPersistenceClient.getConnectionInfo` returns the stored `OwnUser?` instead of an `Event?`, and `updateConnectionInfo` takes a `HealthCheckEvent` instead of an `Event`.
- The local cache now keeps a message's HTML, MML and deleted reply count. The schema version is bumped for it, so the local cache is rebuilt once on upgrade.

🔄 Changed

- Raised minimum Flutter to `>=3.47.0` and Dart SDK to `^3.13.0`.
- Every persistence call logged its own name at `info`; that call trace is `verbose` now.
- Only the current user a connection opens with is stored; the health checks that follow no longer write to the local database.
- A cached poll with a voting visibility the SDK does not name is read back instead of failing.

🐞 Fixed

- A cached channel query given no sort came back in whatever order the lookup returned; it now applies `ChannelSort.defaultSort`, the ordering the API would have.
- A member's `banExpires` is now kept in the local cache.
- A pinned message's channel, here, group and role mentions are now kept in the local cache.
- A message's `silent` flag is now kept in the local cache; a cached silent message came back as not silent. The schema version is bumped for it, so the local cache is rebuilt once on upgrade.
- Messages sent before a channel was truncated no longer come back from the local cache, including after a truncation the client missed.
- Truncating a channel no longer removes the stored messages sent after its truncation time.
- A message left sending, updating or deleting when the app was closed no longer comes back from the local cache still in progress; it comes back failed, so it is retried.

## 10.8.0

✅ Added

- Added a `databaseNamePrefix` parameter to `StreamChatPersistenceClient` to keep the offline data of apps that share storage apart, such as two web apps on one origin.
- Message marks are now kept in the local cache.

🐞 Fixed

- Removed the `sqlite3_flutter_libs` dependency, which conflicted with `drift_flutter` 0.3 and bundled a second copy of SQLite.

## 10.7.0

✅ Added

- `Channel.activeMemberCount` is now kept in the local cache.

## 10.6.0

✅ Added

- Poll translations are now stored in the offline cache.

🐞 Fixed

- Fixed messages, reactions, members, reads, poll votes and channels loaded from the offline cache coming back out of order when some of them were created on the device.

## 10.5.0

🐞 Fixed

- Fixed storing `lastSyncAt` silently doing nothing after the database was reset, which lost the events missed while offline.

## 10.4.0

🔄 Changed

- Raised minimum Flutter to `>=3.44.0` and Dart SDK to `^3.12.0`.

## 10.3.0

🐞 Fixed

- Fixed truncated channels being the first to fall out of the 250-channel cap returned by `getChannelCids`.

## 10.2.0

🚀 Performance

- Add indices on the `channel_cid` column on the `Messages`, `Members`, and `Reads` tables to improve read times on large databases.
- Add indices on the `message_id` column on the `Reactions` table to improve read times on large databases.
- Speed up hydrating a page of cached messages (`MessageDao`/`PinnedMessageDao`): derive each message's own reactions from the already-fetched reactions instead of issuing a second query, and stop re-fetching/re-hydrating quoted messages that are already part of the loaded page.

🐞 Fixed

- `MessageDao.getThreadMessagesByParentId` now treats a `PaginationParams.limit` of `0` as "unset" and returns all matching replies, instead of returning none.

## 10.1.0

✅ Added

- Added persistence for enhanced-mention fields on messages: `mentionedChannel`, `mentionedHere`, `mentionedRoles`, `mentionedGroupIds`, and `mentionedGroups`.

🚀 Performance

- Read only the thread replies matching the `PaginationParams` from DB when calling `MessageDao.getThreadMessagesByParentId` instead of reading all replies for the thread and applying pagination in memory.
- Read only the messages matching the `PaginationParams` from DB when calling `PinnedMessageDao.getMessagesByCid` instead of reading all pinned messages for the channel and applying pagination in memory.

🐞 Fixed

- `MessageDao.getThreadMessagesByParentId` now honours all `PaginationParams` cursor variants (`lessThan`/`lessThanOrEqual`/`greaterThan`/`greaterThanOrEqual`) and returns the page of replies closest to the cursor.
- `PinnedMessageDao.getMessagesByCid` now honours `PaginationParams.lessThanOrEqual` and `PaginationParams.greaterThanOrEqual` (inclusive of the cursor message), in addition to the existing strict `lessThan`/`greaterThan`.
- `PinnedMessageDao.getMessagesByCid` with a forward cursor (`greaterThan`/`greaterThanOrEqual`) and a `limit` now returns the messages immediately AFTER the pivot, instead of the channel tail.
- Bump database version.

🔄 Internal / Non-breaking

- Removed unused / test-only methods from internal DAO classes.

## 10.0.1

✅ Added

- Added support for predefined filters for `QueryChannels` on `StreamChatPersistenceClient`.

🔄 Changed

- Raised minimum versions of bundled dependencies (`drift`, `path`, `path_provider`) to current resolved versions.
- Raised minimum Flutter to `>=3.41.0` and Dart SDK to `^3.11.0`.

🐞 Fixed

- Fixed channel list re-sorting on refresh or when returning from background.

## 9.25.0

🚀 Performance

- Reduce the number of DB reads in the `ChatPersistenceClient.getChannelStates` method.
- Read only the messages matching the `PaginationParams` from DB when calling `MessageDao.getMessagesByCid` instead of reading all messages for the channel and applying pagination in memory.
- Read only the reactions matching the `userId` from DB when calling `ReactionDao.getReactionsByUserId` instead of reading all reactions for the message and filtering in memory.
- Read only the reactions matching the `userId` from DB when calling `PinnedMessageReactionDao.getReactionsByUserId` instead of reading all reactions for the message and filtering in memory.
- Improve the message read times from DB.

🐞 Fixed

- `MessageDao.getMessagesByCid` now honours `PaginationParams.lessThanOrEqual` and `PaginationParams.greaterThanOrEqual` (inclusive of the cursor message), in addition to the existing strict `lessThan`/`greaterThan`.
- `MessageDao.getMessagesByCid` now treats `PaginationParams.greaterThan` as strict (exclusive of the cursor), matching the `PaginationParams` contract and the existing `lessThan` behaviour.
- `MessageDao.getMessagesByCid` with a forward cursor (`greaterThan`/`greaterThanOrEqual`) and a `limit` now returns the messages immediately AFTER the pivot, instead of the channel tail — mirroring how `lessThan` already returned the messages immediately before the pivot.
- Fixed missing persistence of the `team` field on channel entities.

🔄 Changed

- Changed how dates are stored in the local cache, from integer seconds to ISO-8601 strings, in order to preserve millisecond precision.

## 9.24.0

- Updated `stream_chat` dependency to [`9.24.0`](https://pub.dev/packages/stream_chat/changelog).

## 10.0.0-beta.13

🛑️ Breaking
- SDK Redesign Changes. For more details, please refer to the [migration guide](https://github.com/GetStream/stream-chat-flutter/blob/210ff93f955be3f85c62e860309bd9aa240a5446/migrations).
  The SDK redesign introduces a fresher default UI, but also better APIs for customization of the components.

## 10.0.0-beta.12

- Included the changes from version [`9.23.0`](https://pub.dev/packages/stream_chat_persistence/changelog).

## 9.23.0

- Updated `stream_chat` dependency to [`9.23.0`](https://pub.dev/packages/stream_chat/changelog).

## 10.0.0-beta.11

- Included the changes from version [`9.22.0`](https://pub.dev/packages/stream_chat_persistence/changelog).

## 9.22.0

✅ Added

- Added support for `ChannelModel.filterTags` field.

## 10.0.0-beta.10

- Included the changes from version [`9.21.0`](https://pub.dev/packages/stream_chat_persistence/changelog).

## 9.21.0

- Updated `stream_chat` dependency to [`9.21.0`](https://pub.dev/packages/stream_chat/changelog).

## 10.0.0-beta.9

- Included the changes from version [`9.20.0`](https://pub.dev/packages/stream_chat_persistence/changelog).

## 9.20.0

✅ Added

- Added support for `Read.lastDeliveredAt` and `Read.lastDeliveredMessageId` fields to track message
  delivery receipts.

## 10.0.0-beta.8

✅ Added

- Added a new `StreamChatPersistenceClient.deleteMessagesFromUser()` method to delete
  all messages from a specific user across all channels.
- Added a new `messageLimit` parameter to the `getChannelStates` method
  to limit the number of messages fetched per channel.

- Included the changes from version [`9.19.0`](https://pub.dev/packages/stream_chat_persistence/changelog).

## 9.19.0

- Updated `stream_chat` dependency to [`9.19.0`](https://pub.dev/packages/stream_chat/changelog).

## 10.0.0-beta.7

- Added support for `Messages.deletedForMe`, `PinnedMessages.deletedForMe`, and
  `Members.deletedMessages` fields.

- Included the changes from version [`9.18.0`](https://pub.dev/packages/stream_chat_persistence/changelog).

## 9.18.0

✅ Added

- Added support for `Message.channelRole` field.
- Added support for `client.flush()` method to clear database.
- Added support for `Channel.messageCount` field.

## 10.0.0-beta.6

- Included the changes from version [`9.17.0`](https://pub.dev/packages/stream_chat_persistence/changelog).

## 9.17.0

- Updated `stream_chat` dependency to [`9.17.0`](https://pub.dev/packages/stream_chat/changelog).

## 10.0.0-beta.5

- Included the changes from version [`9.16.0`](https://pub.dev/packages/stream_chat_persistence/changelog).

## 9.16.0

- Updated `stream_chat` dependency to [`9.16.0`](https://pub.dev/packages/stream_chat/changelog).

## 10.0.0-beta.4

- Added support for `Location` entity in the database.
- Added support for `emojiCode` and `updatedAt` fields in `Reaction` entity.

- Included the changes from version [`9.15.0`](https://pub.dev/packages/stream_chat_persistence/changelog).

## 9.15.0

🐞 Fixed

- Fixed draft message retrieval logic where channel drafts were incorrectly attached to all messages
  instead of only thread drafts being attached to their respective parent messages.

✅ Added

- Added support for `User.avgResponseTime` field.

## 10.0.0-beta.3

- Included the changes from version [`9.14.0`](https://pub.dev/packages/stream_chat_persistence/changelog).

## 9.14.0

- Updated `stream_chat` dependency to [`9.14.0`](https://pub.dev/packages/stream_chat/changelog).

## 10.0.0-beta.2

- Included the changes from version [`9.13.0`](https://pub.dev/packages/stream_chat_persistence/changelog).

## 9.13.0

- Updated `stream_chat` dependency to [`9.13.0`](https://pub.dev/packages/stream_chat/changelog).

## 10.0.0-beta.1

- Updated `stream_chat` dependency to [`10.0.0-beta.1`](https://pub.dev/packages/stream_chat/changelog).

## 9.12.0

- Updated `stream_chat` dependency to [`9.12.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.11.0

- Added support for `Message.reactionGroups` field.

## 9.10.0

- Fixed an issue in the `getChannelStates` method where `paginationParams.offset` greater than the
  available channel count would cause an exception. The method now properly handles this edge case.

## 9.9.0

- Added support for `User.teamsRole` field.

## 9.8.0

- Added `pinnedAt` and `archivedAt` fields on `Member`.
- Added support for DraftMessages.

## 9.7.0

- Updated `stream_chat` dependency to [`9.7.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.6.0

- Updated `stream_chat` dependency to [`9.6.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.5.0

- Added support for `Message.restrictedVisibility` field.
- Added support for `Member.extraData` field.

## 9.4.0

- Updated minimum Flutter version to 3.27.4 for the SDK.

## 9.3.0

- Updated `stream_chat` dependency to [`9.3.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.2.0

- Updated `stream_chat` dependency to [`9.2.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.1.0

- Updated `stream_chat` dependency to [`9.1.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.0.0

- Added support for `Poll` and `PollVote` entities in the database.
- Updated minimum Flutter version to 3.24.5 for the SDK.

## 8.3.0

- Updated `stream_chat` dependency to [`8.3.0`](https://pub.dev/packages/stream_chat/changelog).

## 8.2.0

- Updated `stream_chat` dependency to [`8.2.0`](https://pub.dev/packages/stream_chat/changelog).

## 8.1.0

- Updated `stream_chat` dependency to [`8.1.0`](https://pub.dev/packages/stream_chat/changelog).

## 8.0.0

- Updated `stream_chat` dependency to [`8.0.0`](https://pub.dev/packages/stream_chat/changelog).

## 7.3.0

🔄 Changed

- Changed minimum Flutter version to 3.19 for the SDK.
- Updated `stream_chat` dependency to [`7.3.0`](https://pub.dev/packages/stream_chat/changelog).

## 7.2.2

- Updated `stream_chat` dependency to [`7.2.2`](https://pub.dev/packages/stream_chat/changelog).

## 7.2.1

- Updated `stream_chat` dependency to [`7.2.1`](https://pub.dev/packages/stream_chat/changelog).

## 7.2.0-hotfix.1

- Updated `stream_chat` dependency to [`7.2.0-hotfix.1`](https://pub.dev/packages/stream_chat/changelog).

## 7.2.0

- Updated `stream_chat` dependency to [`7.2.0`](https://pub.dev/packages/stream_chat/changelog).

## 7.1.0

- Updated `stream_chat` dependency to [`7.1.0`](https://pub.dev/packages/stream_chat/changelog).

## 7.0.2

- Updated `stream_chat` dependency to [`7.0.2`](https://pub.dev/packages/stream_chat/changelog).

## 7.0.1

- Updated `stream_chat` dependency to [`7.0.1`](https://pub.dev/packages/stream_chat/changelog).

## 7.0.0

- Updated minimum supported `SDK` version to Flutter 3.13/Dart 3.1
- 🛑 **BREAKING** Removed deprecated `getChannelStates.sort` parameter. Use `getChannelStates.channelStateSort` instead.

## 6.10.0

- Updated `stream_chat` dependency to [`6.10.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.9.0

- Updated `stream_chat` dependency to [`6.9.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.8.0

- Updated minimum supported `SDK` version to Flutter 3.10/Dart 3.0
- Updated `stream_chat` dependency to [`6.8.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.7.0

- [[#1683]](https://github.com/GetStream/stream-chat-flutter/issues/1683) Fixed SqliteException no such column `messages.state`.
- Updated `stream_chat` dependency to [`6.7.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.6.0

- Updated `stream_chat` dependency to [`6.6.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.5.0

- Updated minimum supported `SDK` version to Flutter 3.7/Dart 2.19

## 6.4.0

- Updated `stream_chat` dependency to [`6.4.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.3.0

- Updated `stream_chat` dependency to [`6.3.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.2.0

- Added support for `StreamChatPersistenceClient.isConnected` for checking if the client is connected to the database.
- [[#1422]](https://github.com/GetStream/stream-chat-flutter/issues/1422) Removed default values
  from `UserEntity` `createdAt` and `updatedAt` fields.
- Updated `stream_chat` dependency to [`6.2.0`](https://pub.dev/packages/stream_chat/changelog).
- Added support for `StreamChatPersistenceClient.openPersistenceConnection`
  and `StreamChatPersistenceClient.closePersistenceConnection` for opening and closing the database connection.

## 6.1.0

- Updated `dart` sdk environment range to support `3.0.0`.
- Updated `stream_chat` dependency to [`6.1.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.0.0

- Updated `drift` to `^2.7.0`.
- Updated dependencies to resolvable versions.

## 5.1.0

- Reintroduce support for experimental indexedDB on Web.
- Deprecated the `sort` parameter in the getChannelStates method in favor of `channelStateSort`.
- Use the comparator function to sort the channel states and not the channel models.

🐞 Fixed

- Fix offline message pagination.

## 5.0.0

- Included the changes from version [4.3.0](#430) and [4.4.0](#440).

## 5.0.0-beta.1

- Updated `stream_chat` dependency to [`5.0.0-beta.1`](https://pub.dev/packages/stream_chat/changelog).

## 4.4.0

- Allowed experimental use of indexedDb on web with `webUseExperimentalIndexedDb` parameter
  on `StreamChatPersistenceClient`.
  Thanks [geweald](https://github.com/geweald).

## 4.3.0

- Updated `stream_chat` dependency to [`4.4.0`](https://pub.dev/packages/stream_chat/changelog).

## 4.2.0

- Added support for `Channel.ownCapabilities`

## 4.1.0

🔄 Changed

- Deprecated `role` field in `Member` table in favor of `channelRole`

## 4.0.1

- Updated `stream_chat` dependency to [`4.0.1`](https://pub.dev/packages/stream_chat/changelog).

## 4.0.0

- Updated `stream_chat` dependency to [`4.0.0`](https://pub.dev/packages/stream_chat/changelog).

## 4.0.0-beta.0

- Updated `stream_chat` dependency to [`4.0.0-beta.0`](https://pub.dev/packages/stream_chat/changelog).

## 3.1.0

- Bump `drift` to `1.3.0`.

## 3.0.0

- Updated `stream_chat` dependency to [`3.0.0`](https://pub.dev/packages/stream_chat/changelog).
- [[#604]](https://github.com/GetStream/stream-chat-flutter/issues/604) Fix cascade deletion by enabling `pragma foreign_keys`.
- Added a new table `PinnedMessageReactions` and dao `PinnedMessageReactionDao` specifically for pinned messages.

## 2.2.0

- Updated llc dependency
- Added support for message.i18n
- Added support for user.language

## 2.1.1

- Updated llc dependency

## 2.1.0

✅ Added

- Added support for `Message.i18n`
- Added support for `User.language`

## 2.0.0

* Migrate this package to null safety
* Minor fixes and improvements

## 2.0.0-nullsafety.8

* Updated llc dependency
* Upgraded moor dependencies and generated files with the latest dependency

## 2.0.0-nullsafety.7

* Update llc dependency
* Minor fixes and improvements

## 2.0.0-nullsafety.5

* Update llc dependency
* Minor fixes and improvements

## 2.0.0-nullsafety.2

* Update llc dependency
* Minor fixes and improvements
* Fixed bug not saving message.mentioned_users

## 2.0.0-nullsafety.1

* Migrate this package to null safety
* Update llc dependency

## 1.5.2

* Fix sorting by last_updated

## 1.5.1

* Improved test coverage to > 95%
* Minor fixes and improvements

## 1.5.0

* Update llc dependency
* Wait for all operations to finish before disconnecting

## 1.4.0-beta

* Update llc dependency

## 1.3.0-beta

* Update llc dependency

## 1.2.0-beta

* Update llc dependency

## 1.1.0-beta

* Update llc dependency

## 1.0.2-beta

* Update llc dependency

## 1.0.1-beta

* Update llc dependency

## 1.0.0-beta

* Initial release
## Upcoming

✅ Added

- Added `ChannelConfig.messageEditWindow` and `messageDeleteWindow`, and `Channel.isMessageEditWindowExpired` and `isMessageDeleteWindowExpired` to check them.
- Added `StreamChatClient.searchAll`, which takes a `SearchAllQuery` and searches messages, users and channels together, with per-section paging, errors and the words that matched in each message.
- Added `image`, `isDistinct`, `isGroup` and `isOneToOne` to `ChannelModel`.
- Added `ChannelCapability.markDelivered` and `Channel.canMarkDelivered`, which say whether the current user has the capability to mark messages in the channel delivered.

🐞 Fixed

- Fixed a deleted message reappearing in the quote of a reply sent just before the delete.
- Fixed failed messages and edits being retried after the message was deleted or edited again.

## 10.9.0

✅ Added

- Added voice message transcription: request it with `transcribeMessage` on `Channel` or `StreamChatClient` when `Channel.canTranscribeVoiceMessage`, and read the result from `Attachment.voiceTranscript`, also returned on `TranscribeMessageResponse.message`.
- Added marking a whole channel unread: call `Channel.markUnread` without a message id, then read `ChannelClientState.softUnread`.
- Added `Member.isActive`, which is `false` for a member who rejected an invite to the channel.
- Added `ChannelCapability.markRead` and `Channel.canMarkRead`, which say whether the current user has the capability to mark the channel read or unread.
- Added `StreamChatClient.eventProtocol`. Set it to `EventProtocol.v3` to receive events of large channels without their member list.

🔄 Changed

- `Channel.markUnread`, `StreamChatClient.markChannelUnread` and `ChannelApi.markUnread` now take an optional `messageId`; a class overriding one must make it optional too.
- `Channel` no longer sends read, unread or delivery requests for a user who isn't a member or rejected an invite, nor read or unread requests without `Channel.canMarkRead`.
- Without `Channel.canMarkRead`, new messages no longer add to a channel's unread count, unless `Channel.usesLocalUnreadCount` is `true`.

🐞 Fixed

- Fixed `ChannelClientState.replaceMessage` adding a message the state didn't have, which a failed reaction could do.
- Fixed connecting with a `Token.development` token, or any token with padded segments, failing with `jose` 0.3.7 and later.
- Fixed `StreamChatClient.setPushPreferences` and `StreamChatClient.updateLiveLocation` failing for a `disabledUntil` or `endAt` given in local time.
- Fixed `Channel.truncate` and `StreamChatClient.truncateChannel` failing whenever `truncatedAt` is given.
- Fixed `Channel.state` dropping a new reply count, edited text or other change to a message that shares a location.
- Fixed the unread count going up and never clearing in channels the current user isn't a member of, such as for guest and anonymous users.

## 10.8.0

✅ Added

- Added `redactedHeaders` and `redactedQueryParameters` to `LoggingInterceptor`, naming the headers and query parameters it logs as `<redacted>`, and `LoggingInterceptor.defaultRedactedHeaders`.
- Added scheduled messages: schedule one with `Channel.scheduleMessage`, which uploads its attachments first, and read the current user's unsent ones from `ClientState.scheduledMessages` after `StreamChatClient.loadScheduledMessages`, or per channel and thread with `ClientState.scheduledChannelMessages` and `ClientState.scheduledThreadReplies`.
- Added `ScheduledMessage.failure`, which says why a scheduled message failed, and `StreamChatClient.resendScheduledMessage` to retry one whose request failed.
- Added `ScheduledMessageRefusedError`, thrown for a message that can't be scheduled, usually before any request, and `ScheduledMessageRules` to check up front.
- Added message marks, such as a played voice recording, with `Channel.markMessage`, `Channel.queryMessageMarks`, `Message.markGroups` and `Message.ownMarks`.

🔄 Changed

- Overrides of the channel query methods on `Channel` and `StreamChatClient` must add the new `includeScheduledMessages` parameter.
- Attachment uploads go through the client's attachment file uploader, set with `attachmentFileUploaderProvider`, instead of `Channel.sendImage` and `Channel.sendFile`.
- `StreamWebSocketError.message` reads `The WebSocket connection failed` when the connection fails to open.
- `LoggingInterceptor` logs the `Authorization`, `Cookie` and `Proxy-Authorization` headers as `<redacted>`. Pass `redactedHeaders: const {}` to log them as is.

🐞 Fixed

- Fixed `Channel.retryAttachmentUpload` sending the message before its other attachments finished uploading.
- Fixed `UploadState.inProgress` counting more bytes than the attachment's file has.
- Fixed the WebSocket connect and reconnect logs, a failed connection's `StreamWebSocketError` and `Token.toString()` including the user's token.

## 10.7.0

✅ Added

- Added quiet hours to push preferences, set and cleared through `PushPreferenceInput` and reported on `PushPreference.schedule`.
- Added `includeActiveMemberCount` to the channel queries, which fills the new `Channel.activeMemberCount`: the number of members who are neither deactivated nor deleted.

🔄 Changed

- `Attachment.type` is now `url_preview` for every attachment scraped from a link in the message text, including a link to an image or file. Use `Attachment.rawType` to read the type it was created or received with.
- `Attachment.toJson` keeps the original `type` of an attachment scraped from a link, such as `video` or `image`, instead of writing `url_preview`.

🐞 Fixed

- Fixed the connection getting stuck while connecting, and requests never completing, when the token provider throws while refreshing an expired token.
- Fixed sending, updating and deleting a message not retrying when the server answers with a timeout (408), a rate limit (429) or a server error (5xx).
- Fixed hard-deleting an unread message not lowering the channel's unread count.
- Fixed a draft saved or deleted while offline not being kept.
- Fixed a thread draft replacing the channel's draft when the thread's parent message isn't loaded.

## 10.6.0

✅ Added

- Added `Poll.nameI18n`, `Poll.descriptionI18n`, `PollOption.textI18n` and `PollVote.answerTextI18n`, holding the server's translations of a poll.

🔄 Changed

- Allowed `equatable` 3.x alongside 2.x.
- `name_i18n`, `description_i18n` and `text_i18n` are no longer kept in `Poll.extraData` and `PollOption.extraData`; read the new `*I18n` fields instead.
- Reduced the channel state updates emitted for message updates in channels without active live locations.
- `StreamChatClient.state.usersStream` no longer emits when an update brings no new or changed users, such as an event without a user.
- `User` equality now also compares `createdAt`.
- Deleting a bounced or unsent message now emits a local `message.deleted` with `hardDelete: true`. The server never stored these messages.

🐞 Fixed

- Fixed `Event.aiState` reading `AI_STATE_EXTERNAL_SOURCES` as `idle` instead of `checkingSources`.
- Fixed `Channel.disableSlowMode` and `StreamChatClient.disableSlowdown` always failing.
- Fixed users still showing as typing after sending or editing a message, or after switching between a thread and the channel.
- Fixed a message the server had already stored being shown as failed after a lost response or a retried send.
- Fixed a message deleted while its attachments upload coming back.
- Fixed `Channel.state.pinnedMessages` falling out of order when a message is pinned; it is now kept newest pin first.

## 10.5.0

✅ Added

- Added a getter for `StreamChatClient.recoverStateOnReconnect`, which was previously write-only.
- Added `ChannelClientState.isMarkedAsUnread`, which reports whether the current user marked the channel unread and hasn't read past that point since.

🔄 Changed

- Reconnecting after a long spell offline now resets the offline cache and re-queries channels instead of replaying a large event backlog.
- Improved the speed of converting models to and from JSON.

🐞 Fixed

- Fixed reconnecting with more than 255 channels clearing the offline cache and skipping the events missed while offline.
- Fixed reconnect recovery refreshing only the first 30 active channels.
- Fixed reconnect catch-up covering an arbitrary subset of channels when many are active; the most recently active now come first.
- Fixed `CurrentPlatform` throwing `UnimplementedError` on WebAssembly builds.
- Fixed live location expiry emitting repeated `location.expired` events for the same expired location.
- Fixed members removed from a channel keeping their read state in the channel state.
- Fixed `AttachmentFile.extension` returning the whole file name when the file has no extension.
- Fixed `UploadConfig.sizeLimit` being `0` when no size limit is set in the Stream Dashboard; it now falls back to `UploadConfig.defaultSizeLimit`.
- Fixed a slow first app settings load replacing a newer `StreamChatClient.getAppSettings()` result.

🔄 Internal / Non-breaking

- Errors thrown while handling a channel event are now logged as warnings instead of surfacing as fatal crashes.

## 10.4.0

✅ Added

- Added `Event.channelMemberCount`, exposing the server-provided `channel_member_count` field on channel events (e.g. `member.added`, `member.removed`, `member.updated`).

🔄 Changed

- `Channel.translateMessage` now merges the translated message into the channel state, so the translation reaches anything watching the channel without the caller applying the response itself.
- Raised minimum Dart SDK to `^3.12.0`.
- `Channel` and `ClientState` streams that expose a single primitive value are now distinct, so they only emit when the value actually changes. Affects `Channel.memberCountStream`, `messageCountStream`, `watcherCountStream`, `cooldownStream`, `nameStream`, `imageStream`, `frozenStream`, `disabledStream`, `hiddenStream`, `isPinnedStream`, `isArchivedStream`, `createdAtStream`, `updatedAtStream`, `deletedAtStream`, `truncatedAtStream`, `lastMessageAtStream`, and `ClientState.totalUnreadCountStream`, `unreadChannelsStream`, `unreadThreadsStream`.

🐞 Fixed

- Fixed `Channel.memberCount` / `memberCountStream` staying stale for the rest of the session after members joined or left; channel events now apply the server-provided member count, the same way `messageCount` already did.
- Fixed reconnect state recovery surfacing an uncatchable error when the connection dropped again mid-recovery; it is now logged, and `connection.recovered` still fires. [#2910](https://github.com/GetStream/stream-chat-flutter/issues/2910)
- Fixed every failed websocket connect leaving an unhandled error in the root zone, which crash reporters listening on `PlatformDispatcher.onError` report as a fatal crash. [#2921](https://github.com/GetStream/stream-chat-flutter/issues/2921)

⚠️ Deprecated

- Deprecated `StreamChatClient.unflagMessage` and `StreamChatClient.unflagUser`. The `/moderation/unflag` endpoint is no longer supported by the server and the calls have no effect; both methods will be removed in a future major release.

## 10.3.0

✅ Added

- Added `StreamChatClient.isLocalUnreadCountEnabled` (default `false`). When enabled, channels that have read events disabled (e.g. livestream channel types) track their unread count locally, on-device: incoming messages increment it, hard-deleted messages decrement it, and `Channel.markRead` / `markUnread` / `markUnreadByTimestamp` update it locally without a network request — including `Read.lastReadMessageId`, so the unread divider and jump-to-unread button anchor to the right message. Channels that support read receipts are unaffected and keep relying on server-driven unread counts.
- Added `Event.watcherCount`, exposing the server-provided `watcher_count` field on events (e.g. `user.watching.start`, `user.watching.stop`, `message.new`).
- Added `StreamChatNetworkError.type` (a `StreamChatNetworkErrorType` capturing the transport failure kind — connection error, timeout, cancellation, etc.).
- Exported `FilterOperator` alongside `Filter`.

⚠️ Deprecated

- Deprecated `StreamChatNetworkError.isRequestCancelledError` in favor of `type == StreamChatNetworkErrorType.cancel`.

🔄 Changed

- Raised the minimum `dio` version to `^5.11.0`.

🐞 Fixed

- Fixed pinned channels appearing at the bottom of the list when sorting by `pinned_at` descending.
- Fixed channels without messages appearing at the top of the list when sorting by `last_message_at` descending.
- Fixed `StreamWebSocketError.toString()` using a `WebSocketError(...)` prefix instead of the class name; it now also includes `code`, and `StreamChatNetworkError.toString()` now surfaces the transport `type` when known.
- Fixed `ChannelClientState.watcherCount` staying stale during a session.
- Fixed watchers not being removed from `ChannelClientState.watchers` on `user.watching.stop`.
- Fixed `Channel.name`/`image`/`extraData` setters throwing after a *failed* initialization; they now only throw once the channel is successfully initialized.
- Fixed `Channel.initialized` staying errored after a failed init; it now reflects a subsequent successful (re)initialization.
- Fixed a `StateError` (`Cannot add new events after calling close`) thrown when the client is disposed while a reconnect recovery is still in flight.
- Fixed `StreamChatClient.sync` letting a failure from its final `updateLastSyncAt` write escape to the caller; it is now handled by the method's own error handling, like every other sync failure.
- Fixed `Message.deleteMyReaction` dropping an entire reaction group when its summed scores reached zero even though other users' reactions kept the count positive; the group is now retained as long as its count stays above zero.
- Fixed reaction groups synthesized from legacy `reaction_counts`/`reaction_scores` payloads being discarded at parse time when their score total was zero or negative despite a positive count.
- Fixed `Channel.getReplies` adding the parent message to `ChannelClientState.threads` when a backend returns it alongside the replies, which rendered the thread root twice. The online path now filters it out, matching the offline one.
- Fixed truncated channels dropping to the bottom of the list when sorting by `last_updated`.
- Fixed `ChannelClientState` no longer handling `notification.mark_read` (regression since 9.20.0), which left `unreadCount` stale after `Channel.markRead` on channels the user isn't watching.

## 10.2.0

✅ Added

- Added an `upsert` flag to `ChannelClientState.updateMessage` (defaults to `true`). Pass `false` to update a message only if it's already loaded in the state, skipping unknown messages instead of adding them.
- Added `EventType.userPresenceChanged` (`user.presence.changed`) constant.

🔄 Changed

- Reduced the default `participantLimit` and `memberLimit` on `ThreadOptions` from `100` to `10`.
- `StreamChatClient.updateSystemEnvironment` now sanitizes the passed `SystemEnvironment`: `sdkName`, `sdkVersion`, and `osName` are locked to internal defaults, and `sdkIdentifier` only accepts the `dart` → `flutter` promotion (other values, including a `flutter` → `dart` demotion, are ignored). `appName`, `appVersion`, `osVersion`, and `deviceModel` continue to pass through as-is.

🐞 Fixed

- `StreamChatNetworkError.fromDioException` no longer throws `FormatException` when an edge/proxy returns a non-JSON body (e.g. a plain `upstream request timeout` from a 504); the original network error now surfaces with `statusCode` / `statusMessage` intact.
- `ComparableField` now folds diacritics/ligatures and ignores case when comparing strings, so `SortOption` on fields like `name` no longer pushes lowercase or non-ASCII names (`jhon`, `Łukasz`, `Øystein`) to the end of client-sorted lists ([#2601](https://github.com/GetStream/stream-chat-flutter/issues/2601)).
- Fixed `message.updated` and soft `message.deleted` events being incorrectly upserted into `ChannelState.messages` (and thread reply lists) when they targeted a message outside the currently loaded window.
## 10.1.0

✅ Added

- Added roles API on `StreamChatClient`: `searchRoles` for searching roles.
- Added user-group APIs on `StreamChatClient`: `listUserGroups`, `searchUserGroups`, `getUserGroup`, `createUserGroup`, `updateUserGroup`, `deleteUserGroup`, `addUserGroupMembers`, `removeUserGroupMembers`.
- Added enhanced-mention fields on `Message`: `mentionedChannel`, `mentionedHere`, `mentionedRoles`, `mentionedGroupIds`, and `mentionedGroups`.
- Added `ChannelCapability.notifyChannel`, `notifyHere`, `notifyRole`, and `notifyGroup` capabilities, with matching `Channel.canNotifyChannel` / `canNotifyHere` / `canNotifyRole` / `canNotifyGroup` getters.
- Added `ChannelConfig.pushLevel`, `pushNotifications`, and `chatPreferences` for per-channel-type push configuration.
- Added `PushLevel` and `ChatPreferenceLevel` extension types and the `ChatPreferences` model — granular per-category push preferences (direct, channel, here, role, group mentions, thread replies, default).
- Added `chatPreferences` field to `PushPreferenceInput`, `PushPreference`, and `ChannelPushPreference`.
- Added `Command.set` field and `CommandSet` extension type (`fun`, `moderation`) for typed access to the backend's command set classifier.
- Added `StreamChatClient.pauseReconnect` / `resumeReconnect` to suspend the WebSocket's auto-retry loop without tearing down the user session.

🔄 Changed

- `Command` constructor: `description` and `args` are now optional (default to `''`), matching the backend's "always present, may be empty" wire shape.

🐞 Fixed

- `Message.toJson` mention sanitization (`removeMentionsIfNotIncluded`) now requires `@token` to match at a word boundary, so e.g. typing `@administrator` no longer keeps a stale `admin` role mention alive, and `@channels` / `@hereafter` no longer keep `mentionedChannel` / `mentionedHere` set.
- Fixed an unhandled `WebSocketChannelException` surfacing when a reconnect attempt failed (e.g. DNS lookup failed in background); the duplicate signal on `sink.done` is now ignored since the stream's `onError` already handles it.
- Fixed resetting channel unread count on `message.read` events delivered for threads.

## 10.0.1

✅ Added

- Added `StreamChatClient.appSettings` and `StreamChatClient.getAppSettings()` to read and refresh the per-app upload configuration set in the Stream Dashboard.
- Added `AppSettings` model with `fileUploadConfig` / `imageUploadConfig` (both `UploadConfig`) — exposes `sizeLimit`, `allowedFileExtensions`, `blockedFileExtensions`, `allowedMimeTypes`, and `blockedMimeTypes`.
- Added `StreamChatClient.recoverStateOnReconnect` (defaults to `true`); when `false`, the client no longer auto-re-queries active channels on connection recovery — useful for consumers driving their own refresh from the `connectionRecovered` event.
- Added `Message.updateWith(Message? other)` — merges a server-side update onto the local message while preserving locally-known `poll`, `sharedLocation`, `ownReactions`, and nested `quotedMessage` enrichment when the server omits them.
- Added `Channel.isOneToOne` — true when the channel is `isDistinct` and has exactly two members. For the looser count-only check, inline `channel.memberCount == 2`.
- Added `IterableMergeX.merge` (keyed-map merge on `Iterable<T>`, unsorted output) and `SortedListX.mergeSorted` (two-pointer merge on a sorted `List<T>`). Splits what `SortedListX.merge` did in 9.24.0 — see Changed below.
- Added support for predefined filters for `QueryChannels` on `StreamChatClient` (`StreamChatClient.queryChannels` and `StreamChatClient.queryChannelsWithResult`).
- Added `ChatPersistenceClient.queryChannelStates` and `ChatPersistenceClient.saveChannelQueries` as the unified read/write methods for channel-query persistence. Both accept standard and predefined-filter parameters and internally dispatch.

⚠️ Deprecated

- Deprecated `Message.syncWith` in favor of `Message.updateWith`. Note the arguments are flipped: `local.updateWith(remote)` replaces `remote.syncWith(local)`.
- Deprecated `ChatPersistenceClient.getChannelStates` and `ChatPersistenceClient.updateChannelQueries` in favor of the unified `queryChannelStates` / `saveChannelQueries`. The deprecated methods stay overridable so downstream subclasses keep working unchanged.

🔄 Changed

- Raised minimum versions of bundled Dart dependencies (`async`, `collection`, `dio`, `equatable`, `http_parser`, `json_annotation`, `logging`, `synchronized`, `uuid`, `web_socket_channel`) to current resolved versions.
- Raised minimum Dart SDK to `^3.11.0`.
- Tightened `Channel.isGroup` from `memberCount != 2` to `memberCount > 2 || !isDistinct`. Two-member non-distinct channels now correctly report as groups, and 1-member distinct channels no longer do. Migrate via `!channel.isOneToOne` or `channel.memberCount != 2`.
- Tightened `Channel.isDistinct` to require the `!members-` prefix (with trailing dash), matching the backend's `DistinctChannelPrefix` constant. Real server-generated ids always include the dash; only malformed/test ids that previously matched the looser `!members` check are affected.
- Renamed `SortedListX.merge` (added in 9.24.0) → `SortedListX.mergeSorted` and moved the unsorted/iterable variant to `IterableMergeX.merge`. Callers on `List<T>` that want sorted output should switch to `mergeSorted`; callers on `Iterable<T>` keep using `merge`.
- Made the collection getters on `ClientState` (`channels`, `users`, `activeLiveLocations`) unmodifiable. Direct mutation used to silently bypass their streams; update them via `addChannels` / `removeChannel`, `updateUser` / `updateUsers`.
- Marked the cache-mutation surface on `ClientState` (`channels=`, `currentUser=`, `activeLiveLocations=`, `totalUnreadCount=`, `blockedUserIds=`, `updateUsers`, `updateUser`, `addChannels`, `removeChannel`) as `@internal`. App flows (`connectUser`, etc.) are unaffected.

🔒 Security

- Bumped `jose` floor to `0.3.5+1` to address [CVE-2026-34240](https://github.com/advisories/GHSA-vm9r-h74p-hg97) (untrusted JWK header accepted during signature verification). The SDK only uses `JsonWebToken.unverified` and is not directly exploitable, but the floor bump ensures consumers resolve to a patched version.

🐞 Fixed

- Fixed slow mode (cooldown) not activating after sending a reply in a thread. `Channel.getRemainingCooldown()` and `currentUserLastMessageAt` now scan thread replies in addition to main-channel messages, matching the backend behaviour where both message types share the same per-channel cooldown bucket.
- Fixed reactions, polls, and quoted-message enrichment briefly flickering after the app returned from the background. The reconnect path now refreshes channels and advances `lastSyncAt` to the current time instead of replaying every event since `lastSyncAt` through `handleEvent`. `client.sync()` remains available for consumers that need event-level replay.
- Fixed `Channel.sendMessage` / `Channel.updateMessage` hanging forever when any attachment upload failed; they now throw `StreamChatError`.
- Fixed quoted poll messages losing their poll, shared-location, or nested-quote content when the server omits it from the `quoted_message` payload during channel re-sync.
- Fixed a poll attached to a parent message disappearing when a thread reply was added; partial `message.updated` events no longer clobber locally-known `poll` / `sharedLocation` on the parent.

## 9.25.0

- Minor bug fixes and improvements

## 9.24.0

🔒 Security

- Bumped `jose` floor to `0.3.5+1` to address [CVE-2026-34240](https://github.com/advisories/GHSA-vm9r-h74p-hg97)
  (untrusted JWK header accepted during signature verification). The SDK only uses `JsonWebToken.unverified` and
  is not directly exploitable, but the floor bump ensures consumers resolve to a patched version.

🐞 Fixed

- Fixed `Channel.getMessagesById` mutating the loaded channel window as a side effect of fetching.
- Fixed `StreamChatClient.queryDrafts` not forwarding the `filter` argument to the API.

- Coalesced concurrent `queryChannels` calls with identical parameters via an in-flight cache.
  Rapid reconnect bursts no longer fire multiple duplicate requests in parallel.

✅ Added

- Added `SortedListX` and `ListX` extensions on `List` for keyed merge, sorted insert/upsert and
  conditional update.

- Added `ChannelClientState.pruneOldest(int)` that drops the oldest messages and keeps at most the
  requested number. No-op when the channel isn't up to date. Prefer `StreamChannel.pruneOldest`
  from `stream_chat_flutter_core` when available — it also resets top-pagination.

- Added `StreamChatClient.recoverStateOnReconnect` setter (default `true`). Controls whether the
  client re-queries active channels on WebSocket reconnect. Set to `false` if your app handles its
  own state recovery — e.g. via channel-list controllers.

🚀 Performance

- Faster channel state updates, especially for read receipts, reactions, and other partial-state
  events that don't touch the messages list. Reactions targeted at thread messages no longer scan
  the channel-level message list.

- `Channel.readStream`, `Channel.currentUserReadStream`, and `Channel.unreadCountStream` now dedupe
  consecutive equal values via `.distinct()`. Previously all three were derived from
  `channelStateStream` without deduplication, so every channel state mutation (new message, reaction,
  edit, member change, etc.) would push through to subscribers — causing UI listeners that only
  cared about read state to rebuild on unrelated events.

🔄 Changed

- `Channel.currentUserReadStream` now emits `null` when the user logs out (previously the
  transition was swallowed).

- Removed proactive re-fetching of messages with expired CDN attachment URLs on every channel
  state update. URL refreshes now flow through normal server events.

## 10.0.0-beta.13

🛑️ Breaking
- SDK Redesign Changes. For more details, please refer to the [migration guide](https://github.com/GetStream/stream-chat-flutter/blob/210ff93f955be3f85c62e860309bd9aa240a5446/migrations).
  The SDK redesign introduces a fresher default UI, but also better APIs for customization of the components.

## 10.0.0-beta.12

- Included the changes from version [`9.23.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.23.0

- Minor bug fixes and improvements

## 10.0.0-beta.11

- Included the changes from version [`9.22.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.22.0

✅ Added

- Added support for `filterTags` in channels.
- Added support for `Channel.markUnreadByTimestamp` and `Client.markChannelUnreadByTimestamp`
  methods to mark all messages after a given timestamp as unread.
- Added support for `hideHistoryBefore` in `Channel.addMembers` and `Client.addChannelMembers` to
  specify a timestamp before which channel history should be hidden for newly added members. When
  provided, it takes precedence over the `hideHistory` boolean flag.

## 10.0.0-beta.10

- Included the changes from version [`9.21.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.21.0

🐞 Fixed

- Fixed user's ID from being inadvertently used as their display name during the WebSocket
  connection process. [[#2447]](https://github.com/GetStream/stream-chat-flutter/issues/2447)

## 10.0.0-beta.9

🐞 Fixed

- Fixed `Location.endAt` field not being properly converted to UTC, causing "expected date" API
  errors when sending location messages.

- Included the changes from version [`9.20.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.20.0

✅ Added

- Added support for user-level privacy settings via `OwnUser.privacySettings`.
- Added `invisible` field to `User` and `OwnUser` models.
- Added message delivery receipts support with `lastDeliveredAt` and `lastDeliveredMessageId` fields
  in `Read` model.
- Added `Client.markChannelsDelivered` method to submit delivery receipts.
- Added `deliveriesOf` and `readsOf` helper methods to `ReadIterableExtension` for querying read and
  delivery statuses.
- Added channel capability getters: `Channel.canUseDeliveryReceipts`, `Channel.canUseReadReceipts`,
  `Channel.canUseTypingEvents`.

⚠️ Deprecated

- Deprecated `Channel.canSendTypingEvents` in favor of `Channel.canUseTypingEvents`.

🔄 Changed

- Typing and read receipts now respect both channel capabilities and user privacy settings.
- `markRead`, `markUnread`, `markThreadRead`, and `markThreadUnread` methods now throw
  `StreamChatError` when channel lacks required capabilities.

## 10.0.0-beta.8

✅ Added

- Added support for `user.messages.deleted` event.

- Included the changes from version [`9.19.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.19.0

- Minor bug fixes and improvements

## 10.0.0-beta.7

🛑️ Breaking

- **Changed `MessageState` factory constructors**: The `deleting`, `deleted`, and `deletingFailed` 
  factory constructors now accept a `MessageDeleteScope` parameter instead of `bool hard`. 
  Pattern matching callbacks also receive `MessageDeleteScope scope` instead of `bool hard`.
- **Added new abstract methods to `AttachmentFileUploader`**: The `AttachmentFileUploader` interface
  now includes four new abstract methods (`uploadImage`, `uploadFile`, `removeImage`, `removeFile`).
  Custom implementations must implement these methods.

For more details, please refer to the [migration guide](../../migrations/v10-migration.md).

✅ Added

- Added support for deleting messages only for the current user:
  - `Channel.deleteMessageForMe()` - Delete a message only for the current user
  - `StreamChatClient.deleteMessageForMe()` - Delete a message only for the current user via client
  - `MessageDeleteScope` - New sealed class to represent deletion scope
  - `MessageState.deletingForMe`, `MessageState.deletedForMe`, `MessageState.deletingForMeFailed` states
  - `Message.deletedOnlyForMe`, `Event.deletedForMe`, `Member.deletedMessages` model fields
- Added standalone file and image upload/removal methods for CDN operations:
  - `StreamChatClient.uploadImage()` - Upload an image to the Stream CDN
  - `StreamChatClient.uploadFile()` - Upload a file to the Stream CDN
  - `StreamChatClient.removeImage()` - Remove an image from the Stream CDN
  - `StreamChatClient.removeFile()` - Remove a file from the Stream CDN

- Included the changes from version [`9.18.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.18.0

🐞 Fixed

- Improved sync reliability and error handling with enhanced `lastSyncAt` initialization, 400
  error recovery, and automatic flushing of stale persistence data after 30 days of inactivity.

✅ Added

- Added support for `Message.channelRole` field to provide access to the sender's channel role.
- Added support for `Channel.messageCount` field.
- Added support for Pending Messages. Pending messages can be accessed via
  `ChannelState.pendingMessages` or `ChannelState.pendingMessagesStream`.

🐞 Fixed

- Fixed thread messages increasing the unread count in the main channel.
- Fixed `ChannelState.memberCount`, `ChannelState.config` and `ChannelState.extraData` getting reset
  on first load.

## 10.0.0-beta.6

- Included the changes from version [`9.17.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.17.0

🐞 Fixed

- Fixed `currentUser.pushPreferences` not updating immediately after calling `setPushPreferences`.
- Fixed `Channel.sendMessage` to prevent sending empty messages when all attachments are cancelled
  during upload.
- Fixed `toDraftMessage` to only include successfully uploaded attachments in draft messages.

## 10.0.0-beta.5

- Included the changes from version [`9.16.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.16.0

🐞 Fixed

- Fixed `skipPush` and `skipEnrichUrl` not preserving during message send or update retry
- Fixed `Channel` methods to throw proper `StateError` exceptions instead of relying on assertions
  for state validation.
- Fixed `OwnUser` specific fields getting lost when creating a new `OwnUser` instance from
  an `User` instance.
- Fixed `Client.currentUser` specific fields getting reset on `user.updated` events.

✅ Added

- Added support for `Client.setPushPreferences` which allows setting PushPreferences for the
  current user or for a specific channel.

## 10.0.0-beta.4

🛑️ Breaking

- **Changed `sendReaction` method signature**: The `sendReaction` method on both `Client` and
  `Channel` now accepts a full `Reaction` object instead of individual parameters (`type`, `score`,
  `extraData`). This change provides more flexibility and better type safety.

✅ Added

- Added comprehensive location sharing support with static and live location features:
  - `Channel.sendStaticLocation()` - Send a static location message to the channel
  - `Channel.startLiveLocationSharing()` - Start sharing live location with automatic updates
  - `Channel.activeLiveLocations` - Track members active live location shares in the channel
  - `Client.activeLiveLocations` - Access current user active live location shares across channels
  - Location event listeners for `locationShared`, `locationUpdated`, and `locationExpired` events

- Included the changes from version [`9.15.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.15.0

✅ Added

- Added `avgResponseTime` field to the `User` model to track average response time in seconds.
- Added support for `skipPush` while updating a channel message, which allows you to update a
  message without sending a push notification.

🐞 Fixed

- Fixed `WebSocket` race condition where reconnection could access null user during disconnect.
- Fixed draft message persistence issues where removed drafts were not properly deleted from the
  database.

## 10.0.0-beta.3

🛑️ Breaking

- **Deprecated API Cleanup**: Removed all deprecated classes, methods, and properties for the v10 major release:
  - **Removed Classes**: `PermissionType` (use string constants like `'delete-channel'`, `'update-channel'`), `CallApi`, `CallPayload`, `CallTokenPayload`, `CreateCallPayload`
  - **Removed Methods**: `cooldownStartedAt` getter from `Channel`, `getCallToken` and `createCall` from `StreamChatClient`
  - **Removed Properties**: `reactionCounts` and `reactionScores` getters from `Message` (use `reactionGroups` instead), `call` property from `StreamChatApi`
  - **Removed Files**: `permission_type.dart`, `call_api.dart`, `call_payload.dart` and their associated tests

- Included the changes from version [`9.14.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.14.0

🐞 Fixed

- Fixed cached messages are cleared from channels with unread messages when accessed
  offline. [[#2083]](https://github.com/GetStream/stream-chat-flutter/issues/2083)
- Fixed RetryQueue skipping messages due to premature removal from the
  queue. [[#2308]](https://github.com/GetStream/stream-chat-flutter/pull/2308)

✅ Added

- Added support for `client.getUnreadCount()`, which returns the unread count information for the
  current user.

🔄 Changed

- Deprecated `SortOption.new` constructor in favor of `SortOption.desc` and `SortOption.asc`.

## 10.0.0-beta.2

- Included the changes from version [`9.13.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.13.0

- Bug fixes and improvements

## 10.0.0-beta.1

- Bug fixes and improvements

## 9.12.0

✅ Added

- Added support for `MessageReminder` feature, which allows users to bookmark or set reminders
  for specific messages in a channel.

## 9.11.0

✅ Added

- Added `reactionGroups` to the `Message` model. This field is a map of reaction types to their
  respective counts and scores and additional metadata such as the first and last reaction
  timestamps.

🔄 Changed

- Deprecated `message.reactionCounts`, `message.reactionScores` in favor of
  `message.reactionGroups`.

🐞 Fixed
- `Null check operator used on a null value` in Websocket connect.
- Ensure query cache is cleared when refreshing channel queries.

## 9.10.0

🐞 Fixed

- [[#2013]](https://github.com/GetStream/stream-chat-flutter/issues/2013) Fix pinned message get duplicated.

🔄 Changed

- Updated `freezed_annotation` dependency to `">=2.4.1 <4.0.0"`.

## 9.9.0

✅ Added

- Added teams role support for users.
- Added support for Filtering and Sorting in the `client.queryThreads` method.

## 9.8.0

✅ Added

- Added support for Channel pinning and archiving.
- Added support for 'DraftMessage' feature, which allows users to save draft messages in channels.
  Several methods have been added to the `Client` and `Channel` class to manage draft messages:
    - `channel.createDraft`: Saves a draft message for a specific channel.
    - `channel.getDraft`: Retrieves a draft message for a specific channel.
    - `channel.deleteDraft`: Deletes a draft message for a specific channel.
    - `client.queryDrafts`: Queries draft messages created by the current user.

🐞 Fixed

- Fixed `channelState.unreadCount` not updating if the user is not part of the read list.

🔄 Changed

- Improved read event handling in the `Channel` class to properly update unread state information.

## 9.7.0

✅ Added

- Added new helper extensions on `Channel` to provide a convenient way to check if the current user
  has specific capabilities in a channel.

  ```dart
  final canSendMessage = channel.canSendMessage;
  final canSendReaction = channel.canSendReaction;
  ```

- Added support for message moderation feature.

- Improved user blocking functionality by updating client state when blocking/unblocking users:
  - `client.blockUser` now updates `currentUser.blockedUserIds` list with newly blocked user IDs.
  - `client.unblockUser` now removes the unblocked user ID from `currentUser.blockedUserIds` list.
  - `client.queryBlockedUsers` now updates `currentUser.blockedUserIds` with the latest blocked users data.

🐞 Fixed

- [[#1964]](https://github.com/GetStream/stream-chat-flutter/issues/1964) Fixes `Channel.membership`
  field not updating correctly.
- [[#2171]](https://github.com/GetStream/stream-chat-flutter/issues/2171) Fixed [Flutter Web]
  dynamic TypeError

🔄 Changed

- Deprecated `PermissionType` in favor of `ChannelCapability`.
- Deprecated third party calls related APIs (Agora and 100ms).

## 9.6.0

🐞 Fixed

- [[#1775]](https://github.com/GetStream/stream-chat-flutter/issues/1775) Fix incorrect message order.

## 9.5.0

✅ Added

- [[#2101]](https://github.com/GetStream/stream-chat-flutter/issues/2101) Added support for system messages not updating `channel.lastMessageAt`.
- Added support for sending private or restricted visibility messages.
- Add `member.extraData` field.

🐞 Fixed

- [[#1774]](https://github.com/GetStream/stream-chat-flutter/issues/1774) Fixed failed to execute 'close' on 'WebSocket'.
- [[#2016]](https://github.com/GetStream/stream-chat-flutter/issues/2016) Fix muted channel's unreadCount incorrectly updated.
  
🔄 Changed

- Refactored identifying the `Attachment.uploadState` logic for local and remote attachments. Also updated the logic for determining the attachment type to check for ogScrapeUrl instead of `AttachmentType.giphy`.
- Improved the `x-stream-client` header generation for better client identification and analytics.

## 9.4.0

🔄 Changed

- Updated minimum Flutter version to 3.27.4 for the SDK.

## 9.3.0

✅ Added

- Added support for overriding the `baseUrl` of the websocket.

  ```dart
  final client = StreamChatClient(
    apiKey,
    logLevel: Level.INFO,
    baseWsUrl: 'http://localhost:8080',
  );
  ```

## 9.2.0

- Bug fixes and improvements

## 9.1.0

✅ Added

- Added support for Threads v2 feature, which allows users to query all the threads.

## 9.0.0

✅ Added

- Added support for Polls feature, which allows users to create and vote on polls in chat messages.

🔄 Changed

- Updated minimum Dart version to 3.5.4 for the SDK.

## 8.3.0

✅ Added

- Added support for AI assistant states and events.

## 8.2.0

✅ Added

- Added user blocking to the client.

## 8.1.0

✅ Added

- Added `httpClientAdapter` to `StreamHttpClient` that enables the use native http implementations

🔄 Changed

- Changed minimum Flutter version to 3.22 for the SDK.

## 8.0.0

🐞 Fixed

- Fixed incorrect user object and online presence when user is updated.

## 7.3.0

🔄 Changed

- Changed minimum Flutter version to 3.19 for the SDK.

## 7.2.2

- Version to keep in sync with the rest of the packages

## 7.2.1

✅ Added

- Added `voiceRecording` attachment type

## 7.2.0-hotfix.1

- Version to keep in sync with the rest of the packages

## 7.2.0

✅ Added

- Added `markUnread` method to `Channel` that marks messages from the provided message id onwards as
  unread

## 7.1.0

🐞 Fixed

- Fixes a thread message causing reply messages on the main thread to be considered deleted

## 7.0.2

🐞 Fixed

- [[#1837]](https://github.com/GetStream/stream-chat-flutter/issues/1837) Delete image and file 
  attachments from the CDN, when the message get's hard deleted.
- [[#1819]](https://github.com/GetStream/stream-chat-flutter/issues/1819) Handle network errors
  with String payload.

## 7.0.1

🐞 Fixed

- [[#1811]](https://github.com/GetStream/stream-chat-flutter/issues/1811) Bumped `UUID` dependency to `^4.2.1`. This
  **might** produce a **breaking change** if you your code depends in `UUID` `3.x.x` directly or indirectly.

## 7.0.0

- 🛑️ Breaking

- Removed deprecated `channelQuery.sort` property. Use `channelStateSort` instead.
- Removed deprecated `RetryPolicy.retryTimeout` property. Use `delayFactor` instead.
- Removed deprecated `StreamChatNetworkError.fromDioError` constructor. Use `StreamChatNetworkError.fromDioException`
  instead.
- Removed deprecated `MessageSendingStatus` enum. Use `MessageState` instead.

🔄 Changed

- Updated minimum supported `SDK` version to Flutter 3.13/Dart 3.1
  
# 6.10.0

🐞 Fixed

- [[#1753]](https://github.com/GetStream/stream-chat-flutter/issues/1753) Fixed Unhandled null 
  check operator exception when user is removed from a channel.

## 6.9.0

🐞 Fixed

- [[#1716]](https://github.com/GetStream/stream-chat-flutter/issues/1716) Fixed client not able to
  update message with `type: reply`.
- [[#1724]](https://github.com/GetStream/stream-chat-flutter/issues/1724) Fixed sendFile error
  on `AttachmentFile` with `bytes` and no `name`.

## 6.8.0

🐞 Fixed

- Fixed `Channel.query` not initializing `ChannelState`.

✅ Added

- Added support for `channel.countUnreadMentions()` to get the count of unread messages mentioning the current user on a
  channel. [#1692](https://github.com/GetStream/stream-chat-flutter/issues/1692)

🔄 Changed

- Updated minimum supported `SDK` version to Dart 3.0

## 6.7.0

✅ Added

- Added support for setting `Message.type`. [#1682](https://github.com/GetStream/stream-chat-flutter/issues/1682)
  ```
  It is now possible to send system messages. System messages differ from normal messages in the way they are
  presented to the user. Like the name says, system messages are normally send from the system itself, but a user is
  able to send it as well by specifying type: 'system' with the message. The user who sends a system message client-side
  should have the Create System Message permission. Server-side system messages don't need that permission.
  ```

## 6.6.0

🔄 Changed

- Deprecated `Message.status` in favor of `Message.state`.
- Deprecated `RetryPolicy.retryTimeout` in favor of `RetryPolicy.delayFactor`.

## 6.5.0

🔄 Changed

- Updated minimum supported `SDK` version to Dart 2.19

## 6.4.0

🐞 Fixed

- [[#1293]](https://github.com/GetStream/stream-chat-flutter/issues/1293) Fixed wrong message order when sending
  messages quickly.
- [[#1612]](https://github.com/GetStream/stream-chat-flutter/issues/1612) Fixed `Channel.isMutedStream` does not emit
  when channel mute expires.

## 6.3.0

🐞 Fixed

- [[#1585]](https://github.com/GetStream/stream-chat-flutter/issues/1585) Fixed channels left not being removed from
  the persistent storage.

🔄 Changed

- Updated `dio` dependency to `^5.2.0`.

## 6.2.0

🐞 Fixed

- [[#1422]](https://github.com/GetStream/stream-chat-flutter/issues/1422) Fixed `User.createdAt` property using
  currentTime when the ws connection is not established.

✅ Added

- Added support for `ChatPersistenceClient.isConnected` for checking if the client is connected to the database.
- Added support for `ChatPersistenceClient.userId` for getting the current connected user id.
- Added two new methods `ChatPersistenceClient.disconnect` and `ChatPersistenceClient.connect` for disconnecting and
  connecting to the database.

## 6.1.0

🐞 Fixed

- [[#1355]](https://github.com/GetStream/stream-chat-flutter/issues/1355) Fixed error while hiding channel and clearing
  message history.
- [[#1525]](https://github.com/GetStream/stream-chat-flutter/issues/1525) Fixed removing message not removing quoted
  message reference.

✅ Added

- Expose `ChannelMute` class. [#1473](https://github.com/GetStream/stream-chat-flutter/issues/1473)
- Added synchronization to the `StreamChatClient.sync`
  api. [#1392](https://github.com/GetStream/stream-chat-flutter/issues/1392)
- Added support for `StreamChatClient.chatApiInterceptors` to add custom interceptors to the API client.
  [#1265](https://github.com/GetStream/stream-chat-flutter/issues/1265).

  ```dart
    final client = StreamChatClient(
      chatApiInterceptors: [
        InterceptorsWrapper(
          onRequest: (options, handler) {
            // Do something before request is sent.
            return handler.next(options);
          },
          onResponse: (response, handler) {
            // Do something with response data
            return handler.next(response);
          },
          onError: (DioError e, handler) {
            // Do something with response error
            return handler.next(e);
          },
        ),
      ],
  );
  ```

🔄 Changed

- Updated `dart` sdk environment range to support `3.0.0`.

## 6.0.0

🐞 Fixed

- Fixed streamWatchers. Before it was always new, now it is possible to follow the watchers of a channel.
- Make `Message.i18n` field read-only.

🔄 Changed

- Cancelling a attachment upload now removes the attachment from the message.
- Updated `dio` and other dependencies to resolvable versions.

✅ Added

- Added `presence` property to `Channel::watch` method.

## 5.3.0

🔄 Changed

- Updated `rate_limiter` dependency to `^1.0.0`

## 5.2.0

✅ Added

- Added `Huawei` and `Xiaomi` PushProviders.

🐞 Fixed

- Fixed initializing last synced date.

## 5.1.0

✅ Added

- Added `thumbUrl` field in `SendFileResponse` model.

🐞 Fixed

- Remove disposed channel clients from the client state.

- Deprecated the `sort` parameter in `queryChannels` in favor of `channelStateSort`.

## 5.0.0

- Included the changes from version [4.5.0](#450).

🛑️ Breaking Changes from `5.0.0-beta.2`

- `Channel.addMembers`, `Channel.removeMembers`, `Channel.inviteMembers` and `Channel.update`
  positional parameters are now optional parameters.

  ```dart
    // previous
    channel.addMembers([...ids], message, hideHistory);
    channel.removeMembers([...ids], message);
    channel.inviteMembers([...ids], message);
    channel.update({...channelData}, updateMessage);
  
    // new
    channel.addMembers([...ids], message: ..., hideHistory: ...);
    channel.removeMembers([...ids], message: ...);
    channel.inviteMembers([...ids], message: ...);
    channel.update({...channelData}, updateMessage: ...);
    ```

## 5.0.0-beta.2

- Included the changes from version [4.4.0](#440) and [4.4.1](#441).

## 5.0.0-beta.1

- Minor fixes.
- Removed deprecated code.

## 4.6.0

✅ Added

- Added `StreamChatClient.getCallToken` and `StreamChatClient.createCall` methods.

🐞 Fixed

- Only listen to client events when the user is connected to the websocket.

## 4.5.0

🐞 Fixed

- Fix `Channel.removeMessage` not able to remove thread message.

✅ Added

- Added `hide_history` flag in `client.addChannelMembers`, `channel.addMembers`.

## 4.4.1

🐞 Fixed

- Do not serialize `AttachmentFile.bytes`

## 4.4.0

🐞 Fixed

- Fix WebSocket contemporary connection calls while disconnecting

✅ Added

- Export `StreamAttachmentFileUploader`.

🔄 Changed

- Deprecated `StreamChatClient.attachmentFileUploader`,
  Use `StreamChatClient.attachmentFileUploaderProvider` instead.

## 4.3.0

🐞 Fixed

- [[#1135]](https://github.com/GetStream/stream-chat-flutter/issues/1135) Persistence was not
  removing the hidden channels.
- Fix `x-stream-client` header generation.

## 4.2.0

✅ Added

- Added `PaginationParams.createdAtAfterOrEqual` for message pagination.
- Added `PaginationParams.createdAtAfter` for message pagination.
- Added `PaginationParams.createdAtBeforeOrEqual` for message pagination.
- Added `PaginationParams.createdAtBefore` for message pagination.
- Added `PaginationParams.createdAtAround` for message pagination.
- Added support for `channel.disabled`, `channel.hidden` and `channel.truncatedAt` in `Channel`.
- Added support for `channel.membership` and `channel.membershipStream` in `Channel`.
- `Channel` now listens for `member.updated` events and updates the `Channel.members` accordingly.

🔄 Changed

- Deprecated `PaginationParams.before` and `PaginationParams.after`. Use `PaginationParams.limit`
  instead.

🐞 Fixed

- [[#1147]](https://github.com/GetStream/stream-chat-flutter/issues/1147) `channel.unset` not
  updating the extra data stream.

## 4.1.0

✅ Added

- Added support for extra data in attachment file uploader.
  Thanks, [@rlee1990](https://github.com/rlee1990).

🔄 Changed

- Deprecated `role` in `Member` in favor of `channelRole`
- Deprecated `currentUserRole` getter in `Channel` in favor of `currentUserChannelRole`

## 4.0.1

- Minor fixes

## 4.0.0

For upgrading to V4, please refer to
the [V4 Migration Guide](https://getstream.io/chat/docs/sdk/flutter/guides/migration_guide_4_0/)

✅ Added

- Added `push_provider_name` to `addDevice` API call

## 4.0.0-beta.2

🐞 Fixed

- Fixed reactions not working for threads in offline mode.
- [[#1046]](https://github.com/GetStream/stream-chat-flutter/issues/1046) After `/mute` command on
  reload cannot access any channel.
- [[#1047]](https://github.com/GetStream/stream-chat-flutter/issues/1047) `own_capabilities`
  extraData missing after channel update.
- [[#1054]](https://github.com/GetStream/stream-chat-flutter/issues/1054)
  Fix `Unsupported operation: Cannot remove from an unmodifiable list`.
- [[#1033]](https://github.com/GetStream/stream-chat-flutter/issues/1033) Hard delete from dashboard
  does not delete message from client.
- Send only `user_id` while reconnecting.

✅ Added

- Handle `event.message` in `channel.truncate` events
- Added additional parameters to `channel.truncate`

## 4.0.0-beta.0

✅ Added

- Added support for ownCapabilities.

🐞 Fixed

- Minor fixes and improvements.

## 3.6.1

🐞 Fixed

- [[#1081]](https://github.com/GetStream/stream-chat-flutter/issues/1081) Fixed a bug with user
  reconnection.

## 3.6.0

🐞 Fixed

- Fixed reactions not working for threads in offline mode.
- [[#1046]](https://github.com/GetStream/stream-chat-flutter/issues/1046) After `/mute` command on
  reload cannot access any channel.
- [[#1047]](https://github.com/GetStream/stream-chat-flutter/issues/1047) `own_capabilities`
  extraData missing after channel update.
- [[#1054]](https://github.com/GetStream/stream-chat-flutter/issues/1054)
  Fix `Unsupported operation: Cannot remove from an unmodifiable list`.
- [[#1033]](https://github.com/GetStream/stream-chat-flutter/issues/1033) Hard delete from dashboard
  does not delete message from client.
- Send only `user_id` while reconnecting.

✅ Added

- Handle `event.message` in `channel.truncate` events
- Added additional parameters to `channel.truncate`

## 3.5.1

🐞 Fixed

- `channel.unreadCount` was being set as using global unread count on a very specific case.
- The reconnection logic for the WebSocket connection is now more robust.

## 3.5.0

✅ Added

- You can now pass `score` to `client.sendReaction` and `channel.sendReaction` functions.
- Added new `client.partialUpdateUsers` function in order to partially update users.

🐞 Fixed

- [[#890]](https://github.com/GetStream/stream-chat-flutter/pull/890) Fixed Reactions not updating
  on thread messages. Thanks [bstolinski](https://github.com/bstolinski).
- [[#897]](https://github.com/GetStream/stream-chat-flutter/issues/897) Fixed error type mis-match
  in `AuthInterceptor`.
- [[#891]](https://github.com/GetStream/stream-chat-flutter/pull/891) Fixed reply counter for parent
  message not updating correctly after deleting thread message.
- Fix `channelState.copyWith` with respect to pinnedMessages.

## 3.4.0

🐞 Fixed

- [[#857]](https://github.com/GetStream/stream-chat-flutter/issues/857) Channel now listens for
  member ban/unban and updates the channel state with the latest data.
- [[#748]](https://github.com/GetStream/stream-chat-flutter/issues/748) `Message.user` is now also
  included while saving users in persistence.
- [[#871]](https://github.com/GetStream/stream-chat-flutter/issues/871) Fixed thread message
  deletion.
- [[#846]](https://github.com/GetStream/stream-chat-flutter/issues/846) Fixed `message.ownReactions`
  getting truncated when receiving a reaction event.
- Add check for invalid image URLs
- Fix `channelState.pinnedMessagesStream` getting reset to `0` after a channel update.
- Fixed `unreadCount` after removing user from a channel.

🔄 Changed

- `client.location` is now deprecated in favor of the
  new [edge server](https://getstream.io/blog/chat-edge-infrastructure) and will be removed in
  v4.0.0.
- `channel.banUser`, `channel.unbanUser` is now deprecated in favor of the new `channel.banMember`
  and `channel.unbanMember`. These deprecated methods will be removed in v4.0.0.
- Added `banExpires` property of type `DateTime` on the `Member`, `OwnUser`, and `User` models.

✅ Added

- Added `client.enrichUrl` endpoint for enriching URLs with metadata.
- Added `client.queryBannedUsers`, `channel.queryBannedUsers` endpoint for querying banned users.

## 3.3.1

🐞 Fixed

- [[#799]](https://github.com/GetStream/stream-chat-flutter/issues/799) Fixed `totalUnreadCount` is
  not updating when app is resumed from background mode.
- Fix retry mechanism failing in some cases.

## 3.3.0

✅ Added

- Extra properties added to `PaginationParams` to aid in fetching messages.
- Added hard delete functionality.

🐞 Fixed

- `closeConnection()` now uses `normalClosure` status when closing websocket.
- Fixed local unread count indicator increasing for thread replies.
- Fixed user presence indicator not updating correctly.
- `ChannelEvent.membersCount` defaults to 0 avoiding parsing errors due to missing `members_count`
  field.

## 3.2.1

🐞 Fixed

- Fixed `StreamChatClient.markAllRead` api call

## 3.2.0

🐞 Fixed

- `markAllRead()` now updates local channel states.
- [[#744]](https://github.com/GetStream/stream-chat-flutter/issues/744) Fixed unread count not
  updating correctly

## 3.1.1

✅ Added

- Added `Filter.notExists`.

🐞 Fixed

- [[#710]](https://github.com/GetStream/stream-chat-flutter/issues/710) Fixed JWT requiring
  using `String` as id.
- Fixed expired CDN attachment links not updating correctly.

## 3.0.0

🛑️ Breaking Changes from `2.2.1`

- Added 6 new methods in `ChatPersistenceClient`.
    - `bulkUpdateMessages`
    - `bulkUpdatePinnedMessages`
    - `bulkUpdateMembers`
    - `bulkUpdateReads`
    - `updatePinnedMessageReactions`
    - `deletePinnedMessageReactionsByMessageId`

✅ Added

- Added `Filter.contains` and `Filter.empty`
- Added support for `next`, `previous` value pagination in `client.search`
  , [read more.](https://getstream.io/chat/docs/other-rest/search/#pagination)
- `Attachment` class now has a `fileSize` and `mimeType` property. Setting a `file` will also set
  the `file_size`
  , `mime_type` key on `extraData`, so `attachment.fileSize`, `attachment.mimetype`
  and `attachment.extraData['file_size']`
  , `attachment.extraData['mime_type]` is same respectively.

🐞 Fixed

- [[#659]](https://github.com/GetStream/stream-chat-flutter/issues/659) Fixed unread count not
  updating correctly.
- Fix `Filter.empty()` json encoding.
- [[#700]](https://github.com/GetStream/stream-chat-flutter/issues/700) Connecting user without
  providing `name`
  uses `id` instead for setting `user.name`.

## 2.2.1

🐞 Fixed

- Fixed unread indicator not updating correctly
- Fix `channel.show` not working because of null body

## 2.2.0

🐞 Fixed

- Fixed `channel.markAllRead` throwing failed host lookup.

✅ Added

- `User` and `OwnUser` classes now have an `image` property. Setting an image will also set the '
  image' key on `extraData`, so `user.image` and `user.extraData['image']` is the same.
- `User` and `OwnUser` classes now have a `name` property. Setting a name will also set the 'name'
  key on `extraData`, so `user.name` and `user.extraData['name']` is the same.
- `Channel` class now has extra `image` getter and setter. As well as an `updateImage` to do a
  partial update after a channel has been initialized.
- `Channel` class now has extra `name` getter and setter. As well as an `updateName` to do a partial
  update after a channel has been initialized.
- Added slow mode which allows a cooldown period after a user sends a message.

## 2.1.1

🐞 Fixed

- Mutes were not working correctly in 2.1.0

## 2.1.0

🛑️ Removed

- The `MessageTranslation` class has been removed. Use the new `i18n` field in the `Message` class
  instead.

✅ Added

- The `Message` class now has an `i18n` field for translations
- The `User` class now has a `language` field for the user's language preference.

🔄 Changed

- `client.user` is now deprecated in favor of `client.currentUser`.
- `client.userStream` is now deprecated in favor of `client.currentUserStream`.

🐞 Fixed

- [#563](https://github.com/GetStream/stream-chat-flutter/issues/563): `Channel.stopWatching()` not
  working
- [#575](https://github.com/GetStream/stream-chat-flutter/issues/575): Wrong `OwnUser.*`

## 2.0.0

🛑️ Breaking Changes from `1.5.3`

- migrate this package to null safety
- `ConnectUserWithProvider` now requires `tokenProvider` as a required parameter. (Removed from the
  constructor)
- `client.disconnect()` is now divided into two different functions
    - `client.closeConnection()` -> for closing user web socket connection.
    - `client.disconnectUser()` -> for disconnecting user and resetting client state.
- `client.devToken()` now returns a `Token` model instead of `String`.
- `ApiError` is removed in favor of `StreamChatError`
    - `StreamChatError` -> parent type for all the stream errors.
    - `StreamWebSocketError` -> for user web socket related errors.
    - `StreamChatNetworkError` -> for network related errors.
- `client.queryChannels()`, `channel.query()` options parameter is removed in favor of individual parameters
    - `option.state` -> bool state
    - `option.watch` -> bool watch
    - `option.presence` -> bool presence
- `client.queryUsers()` options parameter is removed in favor of individual parameters
    - `option.presence` -> bool presence
- Migrate this package to null safety
- Added typed filters

🐞 Fixed

- [#369](https://github.com/GetStream/stream-chat-flutter/issues/369): Client does not return
  without internet connection
- several minor fixes
- performance improvements

✅ Added

- New `Location` enum is introduced for easily changing the client location/baseUrl.
- New `client.openConnection()` and `client.closeConnection()` is introduced to connect/disconnect
  user ws connection.
- New `client.partialUpdateMessage` and `channel.partialUpdateMessage` methods
- `connectWebSocket` parameter in connect user calls to use the client in "connection-less" mode.

🔄 Changed

- `baseURL` is now deprecated in favor of using `Location` to change data location.

## 2.0.0-nullsafety.8

🐞 Fixed

- Export `PushProvider` enum

## 2.0.0-nullsafety.7

🛑️ Breaking Changes from `2.0.0-nullsafety.6`

- `ConnectUserWithProvider` now requires `tokenProvider` as a required parameter. (Removed from the
  constructor)
- `client.disconnect()` is now divided into two different functions
    - `client.closeConnection()` -> for closing user web socket connection.
    - `client.disconnectUser()` -> for disconnecting user and resetting client state.
- `client.devToken()` now returns a `Token` model instead of `String`.
- `ApiError` is removed in favor of `StreamChatError`
    - `StreamChatError` -> parent type for all the stream errors.
    - `StreamWebSocketError` -> for user web socket related errors.
    - `StreamChatNetworkError` -> for network related errors.
- `client.queryChannels()`, `channel.query()` options parameter is removed in favor of individual parameters
    - `option.state` -> bool state
    - `option.watch` -> bool watch
    - `option.presence` -> bool presence
- `client.queryUsers()` options parameter is removed in favor of individual parameters
    - `option.presence` -> bool presence

✅ Added

- New `Location` enum is introduced for easily changing the client location/baseUrl.
- New `client.openConnection()` and `client.closeConnection()` is introduced to connect/disconnect
  user WS connection.

🔄 Changed

- `baseURL` is now deprecated in favor of using `Location` to change data location.

## 2.0.0-nullsafety.6

- Fix thread reply not working with attachments
- Minor fixes

## 2.0.0-nullsafety.5

- Minor fixes
- Performance improvements
- Fixed `skip_push` in `client.sendMessage`
- Added partial message update method

## 2.0.0-nullsafety.2

- Added new `Filter.raw` constructor
- Changed extraData
- Minor fixes

## 2.0.0-nullsafety.1

- Migrate this package to null safety
- Added typed filters

## 1.5.3

- fix: `StreamChatClient.connect` returns quicker when you're using the persistence package

## 1.5.2

- fix: `queryChannels` should throw exceptions only if no data is present in cache.

## 1.5.1

- Minor fixes and improvements

## 1.5.0

- Minor fixes and improvements

## 1.4.0-beta

- Improved attachment uploading
- Fix: update member presence
- Added skip_push to message model
- Minor fixes and improvements

## 1.3.2+1-beta

- Fixed queryChannels bug

## 1.3.1-beta

- Debounced frequent db calls

## 1.3.0-beta

- Save pinned messages in offline storage
- Minor fixes
- `StreamClient.QueryChannels` now returns a Stream and fetches the channels from storage before
  calling the api
- Added `StreamClient.QueryChannelsOnline` and `StreamClient.QueryChannelsOffline` to fetch channels
  only from online or offline

## 1.2.0-beta

- 🛑 **BREAKING** Changed signature of `StreamClient.search` method
- Added `pinMessage`
  feature [docs here](https://getstream.io/chat/docs/flutter-dart/pinned_messages/?language=dart)
- Fixed minor bugs

## 1.1.0-beta

- Fixed minor bugs
- Add support for custom attachment
  upload [docs here](https://getstream.io/chat/docs/flutter-dart/file_uploads/?language=dart)
- Add support for asynchronous attachment upload

## 1.0.3-beta

- Fixed issue with disconnecting after connecting without awaiting the connection result
- Fixed bug that caused duplicated typing.stop events to be fired

## 1.0.2-beta

- Deprecated `setUser`, `setGuestUser`, `setUserWithProvider` in favor of `connectUser`
  , `connectGuestUser`
  , `connectUserWithProvider`
- Optimised reaction updates - i.e., Update first call Api later.

## 1.0.1-beta

- Fixed pub analysis issues

## 1.0.0-beta

- 🛑 **BREAKING** Renamed `Client` to less generic `StreamChatClient`
- 🛑 **BREAKING** Segregated the persistence layer into separate
  package [`stream_chat_persistence`](https://pub.dev/packages/stream_chat_persistence)
- 🛑 **BREAKING** Moved `Client.backgroundKeepAlive`
  to [core package](https://pub.dev/packages/stream_chat_core)
- 🛑 **BREAKING** Moved `Client.showLocalNotification`
  to [core package](https://pub.dev/packages/stream_chat_core) and renamed it
  to `StreamChatCore.onBackgroundEventReceived`
- Removed `flutter` dependency. This is now a pure Dart package 🥳
- Minor improvements and bugfixes

## 0.2.24+2

- Fix reconnection bug while using tokenProvider

## 0.2.24+1

- Stop ws reconnection after calling disconnect

## 0.2.24

- Create enum for push providers
- Add merge helper functions in `Message` and `ChannelModel` for easier data manipulation

## 0.2.23+3

- Remove + notation from userAgent
- Fix optimistic update for totalUnreadCount

## 0.2.23+2

- Do not throw an error when calling queryChannels without an active connection if the offline
  storage is enabled

## 0.2.23+1

- Throw an error when calling queryChannels without an active connection
- Wait to establish a connection if calling queryChannels while connecting

## 0.2.23

- Add thread_participants in message model

## 0.2.22

- Add thread-less message reply feature (QuotedMessage)

## 0.2.21+2

- Fix but not throwing error during querychannels and persistance disabled
- Fix reaction.updated event handling

## 0.2.21+1

- Fix error in the offline storage queryChannelCids query

## 0.2.21

- Fix channel.hide(clearHistory: true) not clearing local messages
- Add banned field to member

## 0.2.20

- Return offline data only if the backend is unreachable. This avoids the glitch of the
  ChannelListView because we cannot sort by custom properties.

## 0.2.19

- Added message filters for `Client.search()`

## 0.2.18

- Correctly dispose resources when disposing the client state
- Limit parallel queryChannels with same parameters to 1
- Added `clearUser` parameter to `client.disconnect` to remove the user instance of the client

## 0.2.17+1

- Do not retry messages when server returns error

## 0.2.17

- Add shadow ban feature

## 0.2.16

- Listen for user.updated events

## 0.2.15+2

- Fix reaction score updates

## 0.2.15+1

- Listen to reaction.updated event

## 0.2.15

- Fix search message response

## 0.2.14

- Add event.extradata

## 0.2.13+1

- Let user change channel.extradata if the channel is not initialized yet

## 0.2.13

- Add parent_id to events for typing indicators in threads

## 0.2.12+2

- Fix error with reactions with null user

## 0.2.12

- Do not save channels in memory if not being watched. This was leading to some bugs in some
  specific use-cases.

## 0.2.11

- Fix user.name getter
- Use detached loggers
- Throw error while connecting if it comes from backend
- Fix ws reconnection

## 0.2.10+2

- Fix bug with event filtering

## 0.2.10+1

- Add default limit to pagination

## 0.2.10

- Added `channel.state.unreadCountStream`

## 0.2.9

- Adding a message on `Channel.update` is now optional

## 0.2.8+1

- Fix retry logic

## 0.2.8

- Add missing event types
- Fix local sorting on offline storage

## 0.2.7+1

- `Client.channel` returns an existing channel if available
- Update message in the offline storage if attachment has expired (for the new CDN)
- Fix `GetMessagesByIdResponse` format
- Do not query messages if already existing in offline storage

## 0.2.6

- Experimental support for Flutter web and MacOs

## 0.2.5+2

- Cleaned up Serialization on extra_data

## 0.2.5+1

- Fix `channel.show` api call

## 0.2.5

- Add `channelType` and `channelId` properties to event object

## 0.2.4+2

- Fix query members messing channel state

## 0.2.4+1

- Do not resync if there is no channel in offlinestorage

## 0.2.4

- Add null-safety to ws disconnect
- Add pagination parameters to queryUsers request

## 0.2.3+3

- Fix reaction add/remove logic

## 0.2.3+2

- Skip system messages during unreadCount computation

## 0.2.3+1

- Removed moor_ffi from dependencies in favor of moor/ffi

## 0.2.3

- Fix reject invite payload

- Add multi-tenant properties to channel and user

## 0.2.2+1

- Fix queryChannels payload

## 0.2.2

- Fix add/remove/invite members api calls

## 0.2.1

- Add `isMutedStream` to `Channel`
- Add `isGroup` to `Channel`
- Add `isDistinct` to `Channel`

## 0.2.0+2

- Fix search messages response class

## 0.2.0+1

- Fix offline members update
- Add channel mutes
- Fix default channel sort

## 0.2.0

- Add `lastMessage` getter to Channel.state
- Add `isSystem` property to Message
- Incremental websocket reconnection timeout
- Add translate message api call
- Add queryMembers api call
- Add user list to client state
- Synchronize channel members status
- Add offline storage
- Add push notifications helper functions

## 0.2.0-alpha+23

- Add `lastMessage` getter to `Channel.state`

## 0.2.0-alpha+22

- Add `isSystem` property to Message

## 0.2.0-alpha+21

- Incremental websocket reconnection timeout

## 0.2.0-alpha+20

- More robust offline storage insertions

## 0.2.0-alpha+19

- Add translate message api call
- Add queryMembers api call

## 0.2.0-alpha+18

- Revert moor_ffi version to 0.5.0

## 0.2.0-alpha+17

- Add user list to client

- Synchronize channel members status

## 0.2.0-alpha+16

- Try QueryChannels when `resync` endpoint returns an error

## 0.2.0-alpha+15

- Fix receiving reactions

## 0.2.0-alpha+14

- Avoid sending local event for optimistic updates

## 0.2.0-alpha+13

- Fix offline on app first start up

## 0.2.0-alpha+12

- Fix retry mechanism in threads
- Fix delete channel query

## 0.2.0-alpha+9

- Add retry mechanism and retry queue

## 0.2.0-alpha+8

- Add copyWith to Attachment

## 0.2.0-alpha+7

- Add channel deleted/updated event handling

## 0.2.0-alpha+6

- Align with stable release

## 0.2.0-alpha+5

- Rename client parameters

## 0.2.0-alpha+3

- Remove dependencies on notification service

- Expose some helping method for integrate offline storage with push notifications

## 0.2.0-alpha+2

- Fix unread count

## 0.2.0-alpha

- Offline storage

- Push notifications

- Minor bug fixes

## 0.1.30

- Add silent property to message

## 0.1.29

- Fix read event handling

## 0.1.28

- Fix bug clearing members when receiving a message

## 0.1.27

- Update dependencies

## 0.1.26

- Remove wrong `members` property from `ChannelModel`

## 0.1.25

- Fix online status

## 0.1.24

- Fix unread count

## 0.1.22

- Add mute/unmute channel

## 0.1.20

- Fix channel query path without id

## 0.1.19

- Fix loading message replies

## 0.1.18

- Export dio error

## 0.1.17

- Ignore current user typing events

- Add event types

## 0.1.16

- Fix message update

## 0.1.15

- Fix mentions handling

## 0.1.14

- Handle message modification and commands

## 0.1.13

- Add message.updated event handling

## 0.1.12

- Add export multipart_file from dio

## 0.1.11

- Add channel config checks

## 0.1.10

- Rename Channel.channelClients to channels

## 0.1.9

- Fix channel update on message delete

## 0.1.8

- Add delete message handling

## 0.1.7

- Add reaction handling

## 0.1.6

- Add initialized completer

- Update example

## 0.1.5

- Add `ClientState` and `ChannelClientState` classes to handle channel state updates using events

- Update example supporting threads

## 0.1.4

- Update some api with wrong or incomplete signatures

- Add documentation for public apis

## 0.1.2

- add websocket reconnection logic

- add token expiration mechanism

## 0.1.1

- add typing events handling

## 0.1.0

- a better example can be found in the example/ directory

- fix some api calls and add missing one

## 0.0.2

- first beta version

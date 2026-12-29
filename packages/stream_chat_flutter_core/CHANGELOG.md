## Upcoming Beta

🛑️ Breaking

- Built on [`material_ui`](https://pub.dev/packages/material_ui) instead of Flutter's own `material.dart`. Apps should import `package:material_ui/material_ui.dart` and use its `MaterialApp`.
- `PagedValue.error` and every `errorBuilder` now carry a `StreamChatException` instead of a `StreamChatError`, following the low-level client's error layer. A generic throwable is reported as a `StreamClientException` naming the load that failed, with the original kept as its `cause` rather than stringified into the message.
- Each list controller's `filter` is typed for the query it runs — `StreamChannelListController` a `ChannelFilter?`, `StreamUserListController` a `UserFilter?`, and so on — so a field from another model does not compile.
- `StreamMessageSearchListController.messageFilter` is a `MessageSearchFilter?`, distinct from the `ChannelFilter` its `filter` takes.
- The sort argument on every list controller is typed `List<ChannelSort>`, `List<MemberSort>` and so on, rather than `SortOrder<T>`. On the controllers that have a default, the `sort` property is non-nullable: leaving it unset selects that default, and `ChannelSort.empty` / `MemberSort.empty` / … query with the ordering the API applies on its own.
- `defaultChannelListSort`, `defaultMemberListSort`, `defaultUserListSort`, `defaultDraftListSort`, `defaultMessageReminderListSort` and `defaultPollVoteListSort` are removed. Use `ChannelSort.defaultSort`, `MemberSort.defaultSort` and so on from `stream_chat`. Leaving a controller's sort unset still applies the same ordering.
- `StreamChannelListController.muteChannel` and `unmuteChannel` return a `Result` instead of throwing.
- `StreamChannelListController.deleteChannel` returns a `Result<DeleteChannelResponse>` instead of throwing.
- `StreamPollController.addOption` and `updateOption` take the option's custom data as `custom` instead of `extraData`.
- `StreamMessageComposerController` takes the channel it writes to, and sends, edits, saves drafts and follows slow mode itself. See the [v11 migration guide](../../migrations/v11-migration.md#message-composer).
- `StreamMessageComposerController.value` is a `MessageComposerValue` instead of a `Message`.
- `StreamMessageComposerController.validateCommand` is renamed `commandBlockedReason`, and returns a `CommandBlockedReason`, which replaces `CommandUnavailableReason`.
- `StreamMessageComposerController` is a `final class`: it can be neither extended nor implemented, so test with a real controller instead of a mock or subclass.
- The composer validator moves to `StreamMessageComposerConfig.validator` and returns why a message can't be sent, a `SendBlockedReason`, or `null` when it can, instead of a `bool`.
- `StreamMessageComposerController.addMentionedUser`, `addMentionedRole` and `addMentionedUserGroup` are replaced by `addMention`, and `removeMentionedUser` by `removeMention`, which take a `StreamMention`. See the [v11 migration guide](../../migrations/v11-migration.md#symbol-map).
- `StreamRestorableMessageComposerController` is removed; unsent text is kept as a draft.

✅ Added

- Added `StreamMessageComposerConfig`, the composer controller's settings, including `typingEventsEnabled`.
- Added `StreamAttachmentValidator` and its errors, including `AttachmentUploadNotAllowedError` and `AttachmentNotAllowedWithCommandError`.
- Added `StreamMessageComposerController.sendMessage`, `updateMessage` and `sendPoll`, which send the message, save an edit or send a poll, and return a `MessageComposerSendResult`.
- Added `StreamMessageComposerController.updateDraft`, which saves the draft.
- Added `CommandBlockedError`, reported when a picked command can't run with the message being written.
- Added `SendBlockedError`, reported when a send is blocked before it is sent.
- Added `SendBlockedReason.commandNotSchedulable`, the reason a command can't be scheduled.
- Added `StreamMessageComposerController.suggestions`, the options for the trigger being typed, with `selectSuggestion`, `acceptSuggestion`, `dismissSuggestions` and `refreshSuggestions`.
- Added `StreamAutocompleteTrigger`, the base of the triggers in `StreamMessageComposerConfig.autocompleteTriggers`, with the built-in `StreamMentionTrigger` and `StreamCommandTrigger`.
- Added `StreamMessageComposerFileStore`, which keeps the files of picked attachments readable until they are uploaded, and `StreamMessageComposerFileStore.none()`, which keeps no copies.
- Added `LinkPreviewConfig`, which sets which links the composer previews and when.
- Added `StreamMessageComposerController.scheduleMessage`, `editScheduled`, `updateScheduledMessage` and `rescheduleMessage`, which schedule what is written and edit or move a scheduled message.
- Added `skipPush` to the `StreamMessageComposerController` sends, which sends the message without a push notification.
- Added `StreamMessageComposerController.isHeldBySlowMode`, which tells whether slow mode holds back what is being written.
- Added `ValueListenable.select`, which listens to one part of a value and notifies only when that part changes, as an optional `equals` tells.
- Added `listen` to `StreamChannel.of`/`maybeOf` and `StreamStateScope.of`/`maybeOf`, and `StreamStateScope.dependency`, to rebuild the caller when given a different channel or dependency.

🔄 Changed

- Raised minimum Flutter to `>=3.47.0` and Dart SDK to `^3.13.0`.

🐞 Fixed

- A list controller sorted each loaded page with an unstable sort, so rows it called equal — members sharing a `created_at`, say — were reordered on every page append. They keep the order they arrived in now.

- `StreamThreadListController` no longer reorders a thread when a reply it does not hold is deleted.
- A moderation command typed while replying is refused, as when it is picked.

## 10.8.0

✅ Added

- Added `StreamChannelListController.includeScheduledMessages`, to load the current user's scheduled messages with the channels.

## 10.7.0

✅ Added

- Added `StreamChannelListController.includeActiveMemberCount`, which fills `Channel.activeMemberCount` on every page the controller loads.
- Added `StreamMessageComposerController.skipEnrichUrl` and a `dismissed` parameter to `StreamMessageComposerController.clearOGAttachment`, to send a message without a link preview the user removed.

🔄 Changed

- A subclass of `StreamMessageComposerController` that overrides `clearOGAttachment` must add the new `dismissed` parameter.

🐞 Fixed

- Fixed `StreamChannelState.getFirstUnreadMessage` returning no message when the current user's read state has unread messages but no last read message.

## 10.6.0

✅ Added

- Added `StreamMessageComposerController.validator` and `canSend`, which decide whether the message being composed can be sent, and `StreamMessageComposerController.defaultValidator`.
- Added `StreamPollVoteListController.forOption` and `StreamPollVoteListController.forAnswers`, which list only a poll's votes for one option or only its answers.

🔄 Changed

- A mocked `StreamMessageComposerController` passed to the composer must now stub `canSend`.

🐞 Fixed

- Fixed `StreamDraftListController.deleteDraft` removing the wrong draft.
- Fixed `StreamPollVoteListController` adding votes and comments from other polls in the same channel.
- Fixed `StreamThreadListController` reordering a thread when a reply it does not hold is deleted.
- Fixed `StreamRestorableMessageComposerController` failing to restore a message that mentions users.

## 10.5.0

✅ Added

- Added `StreamChannel.openAtFirstUnread`; set it to `false` to open a channel at the latest message instead of the first unread.

## 10.4.0

🔄 Changed

- Raised minimum Flutter to `>=3.44.0` and Dart SDK to `^3.12.0`.

## 10.3.0

✅ Added

- Added `StreamChannelState.retry()` to re-run a failed channel initialization, for use as the retry action in `StreamChannel.errorBuilder`.
- Added `DefaultStreamChannelBuilders`, an inherited widget that supplies default loading and error builders to descendant `StreamChannel`s (resolved via `loadingBuilderOf`/`errorBuilderOf`).
- Added `search()`, `searchWithFilter()`, and `clearResults()` to `StreamMessageSearchListController`, `StreamUserListController`, and `StreamMemberListController`. `search()`/`searchWithFilter()` debounce reloads by the search-text length (a filter with no search text reloads immediately) and drop superseded results; `clearResults()` cancels any pending search and clears the results.

🐞 Fixed

- Fixed `StreamChannel`'s default error state exposing raw error details; it now shows a safe error state (icon, message, and a Try Again button wired to `retry()`) that adapts to the failure type.
- Fixed `StreamChannelListController` crashing with a null-check error when its local sort ran over a channel disposed mid-query (e.g. a client disconnect/logout racing an in-flight `loadMore`); such channels are now sorted last instead.

## 10.2.0

🐞 Fixed

- Fixed `StreamChannelListController` not handling `notification.channel_deleted` event.
- Fixed backwards pagination not working if channel was never opened.
- Guarded `StreamChannelListController`'s `channel.updated`, `member.updated`, and `user.presence.changed`/`user.updated` event handlers to skip the full list re-sort when the event doesn't affect any listed channel.

## 10.1.0

🐛 Fixed

- Fixed a use-after-dispose race condition in all `PagedValueNotifier` subclasses (`StreamChannelListController`, `StreamUserListController`, `StreamMemberListController`, `StreamThreadListController`, `StreamDraftListController`, `StreamMessageReminderListController`, `StreamPollVoteListController`, `StreamReactionListController`, `StreamMessageSearchListController`): in-flight async loads could write `value` after `dispose()` had been called, triggering a `notifyListeners()` assertion throw in debug mode. A new `DisposeAwareValueNotifier` mixin guards the `value` setter and also prevents event subscriptions from being set up post-dispose.

✅ Added

- Added `DisposeAwareValueNotifier<T>` mixin on `ValueNotifier<T>` that silently drops post-dispose `value` writes and exposes a `disposed` getter. Useful for any `ValueNotifier` subclass with async methods.
- Added `mentionedChannel`, `mentionedHere`, `mentionedRoles`, `addMentionedRole`, `mentionedUserGroups`, and `addMentionedUserGroup` to `StreamMessageComposerController` for composing enhanced mentions.
- Added `StreamMessageComposerController.setCommand(Command)` and `activeCommand` getter for set-aware command activation and tracking.
- Added `StreamMessageComposerController.validateCommand(Command)` returning a nullable `CommandUnavailableReason` so callers can gate activation against the composer state.
- Added `CommandUnavailableReason` enum (`editing`, `quotedMessage`, `other`) and `CommandValidator` typedef.

⚠️ Deprecated

- Deprecated `set command(String?)` on `StreamMessageComposerController`; use `setCommand(Command)` or `clearCommand()` instead.

🔄 Changed

- `StreamMessageComposerController.quotedMessage` now auto-clears an active moderation-set command (backend doesn't support activating a moderation command alongside a quoted message).
- `StreamMessageComposerController.editMessage` now clears any active command (backend doesn't process commands on edit).
- `StreamMessageComposerController.setCommand` now also clears `mentionedChannel`, `mentionedHere`, `mentionedRoles`, and `mentionedGroups`/`mentionedGroupIds` (was only clearing `mentionedUsers`); `clearCommand` restores them.

🐞 Fixed

- Fixed a reconnect storm when the OS closed the WebSocket during the background keep-alive window; reconnects are now paused on background and resumed on foreground.

## 10.0.1

🛑️ Breaking

- Renamed `StreamMessageInputController` → `StreamMessageComposerController`.
- Renamed `StreamRestorableMessageInputController` → `StreamRestorableMessageComposerController`.
- Renamed `StreamMessageComposerController.editingOriginalMessage` → `messageBeingEdited`.
- `StreamMessageComposerController` constructor no longer accepts non-initial messages;
  use `editMessage()` to enter edit mode.
- `StreamMessageComposerController.cancelEditMessage()` is now a no-op when no edit is active.
- `StreamMessageComposerController.clear()` no longer exits edit mode;
  use `cancelEditMessage()` instead.

✅ Added

- Added support for predefined filters on `StreamChannelListController`.
- Added `StreamMessageComposerController.isEditing` getter.
- Added `StreamMessageComposerController.clearCommand()`; setting `command = null` is
  now an alias for it.
- `StreamMessageComposerController.editMessage()` and the `command` setter are now
  re-entrant — repeated calls preserve the original restore snapshot.

🔄 Changed

- Widened `device_info_plus` to `>=12.4.0 <14.0.0`, `package_info_plus` to `>=9.0.1 <11.0.0`, and `connectivity_plus` to `>=7.1.1 <8.0.0` so apps can adopt the latest majors. Floors raised to current resolved versions.
- Raised minimum Flutter to `>=3.41.0` and Dart SDK to `^3.11.0`.
- `StreamChatCore` now sets `client.recoverStateOnReconnect = false` on mount; refreshes on `connectionRecovered` are driven by the list controllers in this package, avoiding a duplicate `queryChannels` round-trip and the historical event-replay flicker on reactions, polls, and quoted messages.
- Apps watching a `Channel` outside any list controller (e.g. a deep link into a single channel screen) should subscribe to `client.on(EventType.connectionRecovered)` and call `channel.watch()` themselves to refresh state on reconnect.
- Changed the default `backgroundKeepAlive` from 1 minute to 15 seconds — covers quick app-switches and notification-shade checks while closing cleanly before the server's 35-second read timeout. Still configurable.

🐞 Fixed

- Fixed `StreamChatCore` disconnecting the WebSocket immediately on background when no `onBackgroundEventReceived` handler was provided; the keep-alive timer now fires before the connection closes regardless of whether a handler is set.
- Fixed `StreamMessageComposerController.cancelEditMessage` losing the pre-edit draft when a remote update arrived for the message being edited.

## 9.25.0

✅ Added

- Added `StreamChannel.value` — exposes an already-initialized channel without running channel-page
  positioning. Use it for sub-route and overlay wraps.
- Added `StreamStateScope<T>` — a generic `InheritedWidget` that exposes a `State` to descendants for
  O(1) `.of(context)` lookup. Use it to back `static of(BuildContext)` accessors instead of
  `BuildContext.findAncestorStateOfType`.

🐞 Fixed

- Fixed `StreamChannel.getMessage` hitting the network for thread replies and pinned messages
  already in local state.
- Fixed `MessageListCore` reloading the parent channel from its dispose path when running in
  thread mode.
- Fixed `StreamChannel.reloadChannel` merging the latest page on top of the previously loaded
  window instead of replacing it. The reload now matches a fresh open of the channel.

🚀 Performance

- `StreamChannel.of` and `StreamChatCore.of` now resolve via `StreamStateScope<T>` instead of
  `findAncestorStateOfType`, replacing an O(tree-depth) element walk with an O(1) inherited-widget
  lookup. Callers and behavior are unchanged.

## 9.24.0

✅ Added

- `MessageListCore` now accepts `maximumMessageLimit` and `retentionTrimBuffer` to cap the loaded
  message list. Trim fires on new messages past `limit + buffer`; top pagination, edits, deletions,
  jump-to-message, and threads don't trigger it. Disabled by default.
- Added `StreamChannel.pruneOldest(int)` — delegates to `ChannelClientState.pruneOldest` and resets
  the top-pagination tracker.

🔄 Changed

- `defaultMessageFilter` now accepts an optional `currentUserId`; passing `null` treats every
  message as not-my-message.

🚀 Performance

- `MessageListCore` now caches the resolved `messagesStream`, avoiding subscription churn on
  every parent rebuild.
- `MessageListCore` now applies its message filter and reversal in a single lazy pass, dropping
  two intermediate `List<Message>` allocations per emission.
- `MessageListCore` no longer applies a redundant `ListEquality` comparator on its
  `BetterStreamBuilder` outputs.

🐞 Fixed

- Fixed `MessageListController.paginateData` not being cleared when `MessageListCore` is
  disposed or its controller is swapped.
- Fixed `BetterStreamBuilder` rendering the previous stream's last value for one frame after
  the stream changes.
- Fixed `BetterStreamBuilder` getting stuck on the error state when the next stream event
  equals the cached value.
- Fixed `BetterStreamBuilder` silently swallowing stream errors when no `errorBuilder` is
  provided; errors now route through `FlutterError.reportError`.
- Debounced connectivity events by 3 seconds in `StreamChatCore`. Rapid network flaps (cellular
  handovers, brief drops) now collapse into a single reconnect instead of firing a fresh
  `connectionRecovered` per emission.

## 10.0.0-beta.13

🛑️ Breaking
- SDK Redesign Changes. For more details, please refer to the [migration guide](https://github.com/GetStream/stream-chat-flutter/blob/210ff93f955be3f85c62e860309bd9aa240a5446/migrations).
  The SDK redesign introduces a fresher default UI, but also better APIs for customization of the components.

## 10.0.0-beta.12

- Included the changes from version [`9.23.0`](https://pub.dev/packages/stream_chat_flutter_core/changelog).

## 9.23.0

- Updated `stream_chat` dependency to [`9.23.0`](https://pub.dev/packages/stream_chat/changelog).

## 10.0.0-beta.11

- Included the changes from version [`9.22.0`](https://pub.dev/packages/stream_chat_flutter_core/changelog).

## 9.22.0

- Updated `stream_chat` dependency to [`9.22.0`](https://pub.dev/packages/stream_chat/changelog).

## 10.0.0-beta.10

- Included the changes from version [`9.21.0`](https://pub.dev/packages/stream_chat_flutter_core/changelog).

## 9.21.0

- Updated `stream_chat` dependency to [`9.21.0`](https://pub.dev/packages/stream_chat/changelog).

## 10.0.0-beta.9

- Included the changes from version [`9.20.0`](https://pub.dev/packages/stream_chat_flutter_core/changelog).

## 9.20.0

🐞 Fixed

- Fixed race condition where `connectUser` could be blocked when connectivity monitoring triggers
  during initial connection. [[#2409]](https://github.com/GetStream/stream-chat-flutter/issues/2409)

## 10.0.0-beta.8

- Included the changes from version [`9.19.0`](https://pub.dev/packages/stream_chat_flutter_core/changelog).

## 9.19.0

- Updated `stream_chat` dependency to [`9.19.0`](https://pub.dev/packages/stream_chat/changelog).

## 10.0.0-beta.7

- Included the changes from version [`9.18.0`](https://pub.dev/packages/stream_chat_flutter_core/changelog).

## 9.18.0

- Updated `stream_chat` dependency to [`9.18.0`](https://pub.dev/packages/stream_chat/changelog).

## 10.0.0-beta.6

- Included the changes from version [`9.17.0`](https://pub.dev/packages/stream_chat_flutter_core/changelog).

## 9.17.0

- Updated `stream_chat` dependency to [`9.17.0`](https://pub.dev/packages/stream_chat/changelog).

## 10.0.0-beta.5

- Included the changes from version [`9.16.0`](https://pub.dev/packages/stream_chat_flutter_core/changelog).

## 9.16.0

🐞 Fixed

- Fixed `MessageListCore` not properly loading and paginating thread replies.

✅ Added

- Added methods for paginating thread replies in `StreamChannel`.

## 10.0.0-beta.4

- Included the changes from version [`9.15.0`](https://pub.dev/packages/stream_chat_flutter_core/changelog).

## 9.15.0

✅ Added

- Added `StreamChatCore.maybeOf()` method for safe context access in async operations.
- Added `StreamChannel.maybeOf()` method for safe context access in async operations.

🐞 Fixed

- Fixed `MessageListCore.dispose()` crash when channel reload fails due to insufficient permissions.
- Fixed incorrect parent message comparison in `MessageListCore.didUpdateWidget()`.
- Ensure `StreamChannel` future builder completes after channel
  initialization. [[#2323]](https://github.com/GetStream/stream-chat-flutter/issues/2323)

## 10.0.0-beta.3

- Included the changes from version [`9.14.0`](https://pub.dev/packages/stream_chat_flutter_core/changelog).

## 9.14.0

🐞 Fixed

- Fixed cached messages are cleared from channels with unread messages when accessed
  offline. [[#2083]](https://github.com/GetStream/stream-chat-flutter/issues/2083)

## 10.0.0-beta.2

- Included the changes from version [`9.13.0`](https://pub.dev/packages/stream_chat_flutter_core/changelog).

## 9.13.0

🐞 Fixed

- Fixed pagination end detection logic to properly determine when the top or bottom of the message
  list has been reached.

## 10.0.0-beta.1

- Updated `stream_chat` dependency to [`10.0.0-beta.1`](https://pub.dev/packages/stream_chat/changelog).

## 9.12.0

✅ Added

- Added `StreamMessageReminderListController` to manage the list of message reminders.

## 9.11.0

- Updated `stream_chat` dependency to [`9.11.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.10.0

🐞 Fixed

- Fixed an issue with `StreamChannel` where loading channel at `lastReadMessageId` might fail
  if the channel exceeds the member threshold. This is now handled gracefully by falling back to loading
  the channel at the `lastRead` date.

🔄 Changed

- Updated `freezed_annotation` dependency to `">=2.4.1 <4.0.0"`.

## 9.9.0

✅ Added

- Added `StreamDraftListController` to manage the list of draft messages.
- Added support for Filtering and Sorting in the `StreamThreadListController`.

## 9.8.0

✅ Added

- Added `StreamChannelState.getFirstUnreadMessage` to get the first unread message in the channel.
- Added support for Channel pinning and archiving.

## 9.7.0

🐞 Fixed

- Fixed issue with not being able to use a non-initialized `Channel` in `StreamChannel`
  widget. [#2080](https://github.com/GetStream/stream-chat-flutter/issues/2080)

🔄 Changed

- Updated `StreamChannel` to provide proper background colors in the `defaultLoadingBuilder` and `defaultErrorBuilder`
- Removed redundant `Material` widget wrapping in the `build` method of `StreamChannelState`

## 9.6.0

🔄 Changed

- Increase range of allowed version `device_info_plus`.

## 9.5.0

🔄 Changed

- Simplified the logic for setting and clearing OG attachments by removing the `_ogAttachment` field
  and directly working with the attachments list.
- Added proper userAgent and systemEnvironment information for better diagnostics and analytics.

🐞 Fixed
- type '_$Loading<int, Channel>' is not a subtype of type 'Success<int, Channel>' in type cast [#1894](https://github.com/GetStream/stream-chat-flutter/issues/1894)

## 9.4.0

- Updated minimum Flutter version to 3.27.4 for the SDK.

## 9.3.0

- Updated `stream_chat` dependency to [`9.3.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.2.0

- Updated `stream_chat` dependency to [`9.2.0`](https://pub.dev/packages/stream_chat/changelog).

## 9.1.0

✅ Added

- Added `StreamThreadListController` to load and paginate list of threads.

## 9.0.0

✅ Added

- Added `StreamPollController` to create and manage a poll based on the passed configs.
- Added `StreamPollVoteListController` to manage the list of votes for a poll.

🔄 Changed

- Updated minimum Flutter version to 3.24.5 for the SDK.

## 8.3.0

- Updated `stream_chat` dependency to [`8.3.0`](https://pub.dev/packages/stream_chat/changelog).

## 8.2.0

- Updated `stream_chat` dependency to [`8.2.0`](https://pub.dev/packages/stream_chat/changelog).

## 8.1.0

🔄 Changed

- Changed minimum Flutter version to 3.22 for the SDK.
- Updated `stream_chat` dependency to [`8.1.0`](https://pub.dev/packages/stream_chat/changelog).

## 8.0.0

🐞 Fixed

- Fixed bug causing background events to be sent in foreground.

🔄 Changed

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
- Reverted the `connectivity_plus` dependency bump causing [1889](https://github.com/GetStream/stream-chat-flutter/issues/1889)

## 7.2.0

- Updated `stream_chat` dependency to [`7.2.0`](https://pub.dev/packages/stream_chat/changelog).

## 7.1.0

- Updated `stream_chat` dependency to [`7.1.0`](https://pub.dev/packages/stream_chat/changelog).

## 7.0.2

- Updated `stream_chat` dependency to [`7.0.2`](https://pub.dev/packages/stream_chat/changelog).

## 7.0.1

- Updated `stream_chat` dependency to [`7.0.1`](https://pub.dev/packages/stream_chat/changelog).

## 7.0.0

- 🛑 **BREAKING** Removed deprecated `StreamChannelListController.sort` parameter.
  Use `StreamChannelListController.channelStateSort` instead.
- Updated minimum supported `SDK` version to Flutter 3.13/Dart 3.1
- Updated `stream_chat` dependency to [`7.0.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.11.0

🐞 Fixed

- [[#1754]](https://github.com/GetStream/stream-chat-flutter/pull/1754) Fixed video attachment uploading.

## 6.10.0

- Added mixin support to `StreamChannelListEventHandler`.

## 6.9.0

- Added support for `StreamChannel.loadingBuilder` and `StreamChannel.errorBuilder` to customize
  loading and error states.

## 6.8.0

- Updated minimum supported `SDK` version to Flutter 3.10/Dart 3.0
- Updated `stream_chat` dependency to [`6.8.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.7.0

- Updated `stream_chat` dependency to [`6.7.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.6.0

- Updated `stream_chat` dependency to [`6.6.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.5.0

- Updated minimum supported `SDK` version to Flutter 3.7/Dart 2.19
- Updated `stream_chat` dependency to [`6.5.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.4.0

- Updated `stream_chat` dependency to [`6.4.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.3.0

- Updated `stream_chat` dependency to [`6.3.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.2.0

- Fixed `StreamMessageInputController.textPatternStyle` not matching case-insensitive patterns.
- Updated `connectivity_plus` dependency to `^4.0.0`
- Fixed `StreamChannel` shows black screen while loading in some cases.
- Updated `stream_chat` dependency to [`6.2.0`](https://pub.dev/packages/stream_chat/changelog).

## 6.1.0

- Updated `dart` sdk environment range to support `3.0.0`.
- Updated `stream_chat` dependency to [`6.1.0`](https://pub.dev/packages/stream_chat/changelog).
- [[#1356]](https://github.com/GetStream/stream-chat-flutter/issues/1356) Channel doesn't auto
  display again after being
  hidden.
- [[#1540]](https://github.com/GetStream/stream-chat-flutter/issues/1540)
  Use `CircularProgressIndicator.adaptive`
  instead of material indicator.

## 6.0.0

- Updated dependencies to resolvable versions.

## 5.3.0

- Updated `stream_chat` dependency to [`5.3.0`](https://pub.dev/packages/stream_chat/changelog).

## 5.2.0

🔄 Changed

- Updated `connectivity_plus` dependency to `^3.0.2`

## 5.1.0

- Deprecated the `sort` parameter in the `StreamChannelListController` in favor
  of `channelStateSort`.

## 5.0.0

- Included the changes from version [4.5.0](#450).

✅ Added

- Added `StreamMemberListController`.

## 5.0.0-beta.2

- Included the changes from version [4.4.0](#440) and [4.4.1](#441).

## 5.0.0-beta.1

- Updated `stream_chat` dependency
  to [`5.0.0-beta.1`](https://pub.dev/packages/stream_chat/changelog).
- Removed deprecated code.

## 4.6.0

- Updated `stream_chat` dependency to [`4.6.0`](https://pub.dev/packages/stream_chat/changelog).

## 4.5.0

- Updated `stream_chat` dependency to [`4.5.0`](https://pub.dev/packages/stream_chat/changelog).
- [#1269](https://github.com/GetStream/stream-chat-flutter/issues/1269)
  Fix `ChannelListEventHandler` castError at PagedValue.asSuccess.
- [#1241](https://github.com/GetStream/stream-chat-flutter/issues/1241) StreamChannelListView load
  more indicator non stop.

## 4.4.1

- Updated `stream_chat` dependency to [`4.4.1`](https://pub.dev/packages/stream_chat/changelog).

## 4.4.0

- Updated `stream_chat` dependency to [`4.4.0`](https://pub.dev/packages/stream_chat/changelog).

## 4.3.0

- Updated `stream_chat` dependency to [`4.3.0`](https://pub.dev/packages/stream_chat/changelog).

## 4.2.0

- Updated `stream_chat` dependency to [`4.2.0`](https://pub.dev/packages/stream_chat/changelog).

🔄 Changed

- Deprecated `before` and `after` parameters in `StreamChannel.queryAroundMessage`. Use `limit`
  instead.
- Deprecated `before` and `after` parameters in `StreamChannel.loadChannelAtMessage`. Use `limit`
  instead.

## 4.1.0

- Updated `stream_chat` dependency to [`4.1.0`](https://pub.dev/packages/stream_chat/changelog).

## 4.0.1

- Minor fixes
- Updated `stream_chat` dependency to [`4.0.1`](https://pub.dev/packages/stream_chat/changelog).

## 4.0.0

For upgrading to V4, please refer to
the [V4 Migration Guide](https://getstream.io/chat/docs/sdk/flutter/guides/migration_guide_4_0/)

- Deprecated `UsersBloc` in favor of `StreamUserListController` to control the user list.
- Deprecated `MessageSearchBloc` in favor of `StreamMessageSearchListController` to control the user
  list.

## 4.0.0-beta.2

- Updated `stream_chat` dependency
  to [`4.0.0-beta.2`](https://pub.dev/packages/stream_chat/changelog).

## 4.0.0-beta.0

✅ Added

- Added `MessageInputController` to hold `Message` related data.
- Deprecated old widgets in favor of Stream-prefixed ones.
- Deprecated `ChannelsBloc` in favor of `StreamChannelListController` to control the channel list.
- Added `MessageTextFieldController` to be used with the new `StreamTextField` ui widget.

- Updated `stream_chat` dependency
  to [`4.0.0-beta.0`](https://pub.dev/packages/stream_chat/changelog).

## 3.6.1

- Updated `stream_chat` dependency to [`3.6.1`](https://pub.dev/packages/stream_chat/changelog).

## 3.6.0

- Updated `stream_chat` dependency to [`3.6.0`](https://pub.dev/packages/stream_chat/changelog).

## 3.5.1

- Updated `stream_chat` dependency to [`3.5.1`](https://pub.dev/packages/stream_chat/changelog).

## 3.5.0

- Updated `stream_chat` dependency to [`3.5.0`](https://pub.dev/packages/stream_chat/changelog).

## 3.4.0

- Updated `stream_chat` dependency to [`3.4.0`](https://pub.dev/packages/stream_chat/changelog).

🐞 Fixed

- Do not move a channel to top if the new message is from a thread.
- [[#848]](https://github.com/GetStream/stream-chat-flutter/issues/848) Fixed "Bad state: Cannot add
  new events after calling close" by replacing all `.add` methods with a new `.safeAdd`.

## 3.3.1

- Updated `stream_chat` dependency to [`3.3.1`](https://pub.dev/packages/stream_chat/changelog).

## 3.3.0

- Updated `stream_chat` dependency to [`3.3.0`](https://pub.dev/packages/stream_chat/changelog).

## 3.2.0

- Updated `stream_chat` dependency to [`3.2.0`](https://pub.dev/packages/stream_chat/changelog).

## 3.1.1

- Updated `stream_chat` dependency to [`3.1.1`](https://pub.dev/packages/stream_chat/changelog).

## 3.0.0

- Updated `stream_chat` dependency to [`3.0.0`](https://pub.dev/packages/stream_chat/changelog).

🛑️ Breaking Changes from `2.2.1`

- `MessageSearchListViewCore` `paginationParams` property is now deprecated in favor of `limit`.
    ```dart
    // previous
    paginationParams = const PaginationParams(limit: 30)
    
    // new
    limit = 30
    ```
- `UserListCore` `pagination` property is now deprecated in favor of `limit`.
    ```dart
    // previous
    pagination = const PaginationParams(limit: 30)
    
    // new
    limit = 30
    ```
- `ChannelListCore` `pagination` property is now deprecated in favor of `limit`.
    ```dart
    // previous
    pagination = const PaginationParams(limit: 30)
    
    // new
    limit = 30
    ```

- `UserListCore` `filter` property now is non-nullable.

🔄 Changed

- `UserListCore` filter property now has a default value.
    ```dart
    filter = const Filter.empty()
    ```

🐞 Fixed

- Fixed `MessageSearchBloc` pagination.
- [[#673]](https://github.com/GetStream/stream-chat-flutter/issues/673): Fix `Core Widgets` not
  getting rebuild with new data on configuration change.

## 2.2.1

- Updated `stream_chat` dependency to 2.2.1

## 2.2.0

🛑️ Breaking Changes from `2.1.1`

- Renamed `BetterStreamBuilder.loadingBuilder` to `.noDataBuilder`

🔄 Changed

- `BetterStreamBuilder.initialData` is now nullable/not-required.

🐞 Fixed

- [#612](https://github.com/GetStream/stream-chat-flutter/issues/612) `ChannelListView` pagination
  doesn't work after refresh

## 2.1.1

- Updated llc dependency

## 2.1.0

🛑️ Breaking Changes from `2.0.0`

- Changed default message filter of `MessageListCore`

✅ Added

- Added `MessageListCore.paginationLimit`

🔄 Changed

- `StreamChatCore.of(context).user` is now deprecated in favor
  of `StreamChatCore.of(context).currentUser`.
- `StreamChatCore.of(context).userStream` is now deprecated in favor
  of `StreamChatCore.of(context).currentUserStream`.

## 2.0.0

🛑️ Breaking Changes from `1.5.3`

- migrate this package to null safety
- `channelsBloc.queryChannels()`, `ChannelListCore` options param/property is removed in favor of
  individual params/properties
    - `options.state` -> bool state
    - `options.watch` -> bool watch
    - `options.presence` -> bool presence
- `usersBloc.queryUsers()`, `UserListCore` options param/property is removed in favor of individual
  params/properties
    - `options.presence` -> bool presence

✅ Added

- Monitor connection using `connectivity_plus` package

🐞 Fixed

- Minor fixes
- Performance improvements

## 2.0.0-nullsafety.9

- Update llc dependency

## 2.0.0-nullsafety.8

🛑️ Breaking Changes from `2.0.0-nullsafety.7`

- `channelsBloc.queryChannels()`, `ChannelListCore` options param/property is removed in favor of
  individual params/properties
    - `options.state` -> bool state
    - `options.watch` -> bool watch
    - `options.presence` -> bool presence
- `usersBloc.queryUsers()`, `UserListCore` options param/property is removed in favor of individual
  params/properties
    - `options.presence` -> bool presence

## 2.0.0-nullsafety.7

* Fixed a bug with connectivity implementation

## 2.0.0-nullsafety.6

* Update llc dependency
* Minor fixes and improvements

## 2.0.0-nullsafety.5

* Update llc dependency
* Minor fixes and improvements
* Performance improvements
* Monitor connection using `connectivity_plus` package

## 2.0.0-nullsafety.3

* Update llc dependency
* Minor fixes and improvements

## 2.0.0-nullsafety.2

* Fix ChannelsBloc not performing calls if pagination ended

## 2.0.0-nullsafety.1

* Migrate this package to null safety
* Update llc dependency

## 1.5.3

* Fix ChannelsBloc not performing calls if pagination ended

## 1.5.2

* Update llc dependency

## 1.5.1

* Improved test coverage to > 90%
* Minor fixes and improvements

## 1.5.0

* Minor fixes and improvements

## 1.4.0-beta

* Added `MessageListCore.messageFilter` to filter messages locally
* Minor fixes and improvements

## 1.3.2-beta

* Update llc dependency

## 1.3.1-beta

* Update llc dependency

## 1.3.0-beta

* Update llc dependency
* Minor fixes

## 1.2.0-beta

* Update llc dependency
* Minor fixes

## 1.1.0-beta

* Update llc dependency

## 1.0.2-beta

* Update llc dependency

## 1.0.1-beta

* Update llc dependency

## 1.0.0-beta

* First release

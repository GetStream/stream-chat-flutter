# Stream Chat Flutter SDK v11.0.0 Migration Guide

This guide covers the breaking changes in **Stream Chat Flutter SDK v11.0.0**, where the low-level client moves
onto Stream's OpenAPI-generated API client.

> **Status: in progress.** The version number is provisional until release. This guide is written *as the
> migration happens* — every PR that lands a breaking change appends its entry here, so the guide is complete on
> release day rather than reconstructed from a changelog afterwards. If you are landing such a PR, see
> [Contributing to this guide](#contributing-to-this-guide).

---

## Table of Contents

- [Who Should Read This](#who-should-read-this)
- [What Changed and Why](#what-changed-and-why)
- [Quick Reference](#quick-reference)
- [Symbol Map](#symbol-map)
- [Error Handling](#error-handling)
    - [Calls that still throw](#calls-that-still-throw)
    - [Logging](#logging)
    - [Anonymous connections identify as `!anon`](#anonymous-connections-identify-as-anon)
    - [Retry behaviour changed](#retry-behaviour-changed)
    - [The error type changed too](#the-error-type-changed-too)
- [Offline Cache](#offline-cache)
- [Feature Areas](#feature-areas)
    - [Sorting](#sorting)
    - [Roles](#roles)
    - [Devices](#devices)
    - [Push Preferences](#push-preferences)
    - [Moderation](#moderation)
    - [App Settings](#app-settings)
    - [Guest Users](#guest-users)
    - [Polls](#polls)
    - [Message Reminders](#message-reminders)
    - [Threads & Drafts](#threads--drafts)
    - [File Upload](#file-upload)
    - [Messages](#messages)
    - [User Groups](#user-groups)
    - [Link Previews](#link-previews)
    - [Partial Updates](#partial-updates)
    - [Channel Lifecycle](#channel-lifecycle)
    - [Read Receipts](#read-receipts)
    - [Sending Events](#sending-events)
    - [Real-time Events](#real-time-events)
    - [Unread Counts](#unread-counts)
    - [User Blocking](#user-blocking)
    - [Scheduled Messages](#scheduled-messages)
    - [User Updates](#user-updates)
    - [Users](#users)
    - [Channels and Members](#channels-and-members)
    - [Channel and Member Custom Data](#channel-and-member-custom-data)
    - [User Custom Data](#user-custom-data)
    - [Message Custom Data](#message-custom-data)
    - [Channel Truncation](#channel-truncation)
    - [Message States](#message-states)
    - [Localizations](#localizations)
    - [Material and Cupertino](#material-and-cupertino)
- [Migration Checklist](#migration-checklist)
- [For AI Agents](#for-ai-agents)
- [Contributing to this guide](#contributing-to-this-guide)

---

## Who Should Read This

| Upgrading From | Sections to Review |
| --- | --- |
| v10.x, using `StreamChatClient` / `Channel` directly | All of it — the API-facing types are what changed |
| v10.x, UI widgets only (`stream_chat_flutter`) | [Error Handling](#error-handling) and any [Feature Area](#feature-areas) whose models you read from `Message`, `Channel`, or `User` |
| v10.x, with a custom `AttachmentFileUploader` | [Feature Areas](#feature-areas) → File Upload |
| v10.x, with `stream_chat_persistence` | [Offline Cache](#offline-cache) — the local database is rebuilt on first launch |
| v10.x, using list controllers without an explicit `sort` | [Feature Areas](#feature-areas) → [Sorting](#sorting) |
| v10.x, listening to events (`on`, `eventStream`), or with a custom `ChatPersistenceClient` | [Feature Areas](#feature-areas) → [Real-time Events](#real-time-events) |
| v10.x, behind a proxy or allow-list that matches the WebSocket's address | [Feature Areas](#feature-areas) → [Real-time Events](#real-time-events) — the address moved to `/api/v2/connect` |
| A v11 beta | [Symbol Map](#symbol-map) only — entries are additive across betas |

---

## What Changed and Why

The `stream_chat` package is moving onto a client generated from the same OpenAPI spec that backs our other
SDKs, replacing its hand-written HTTP layer endpoint by endpoint. For you this means:

- **Consistent shapes across Stream products.** A response type in Flutter now matches its counterpart in our
  other SDKs, because both come from one spec.
- **New API surface arrives faster.** Endpoints and fields land by regenerating, not by hand-writing a DTO.
- **Some types were replaced rather than kept.** Where a hand-written type existed only to mirror the wire, the
  generated type takes over. Where our type was the better public API, we kept ours — so this is not a blanket
  rename.

Types under `package:stream_chat/open_api/...` are generated. Treat them as data holders: they are regenerated
from the spec, so don't subclass them or depend on their private constructors.

---

## Quick Reference

| Feature Area | Key Changes |
| --- | --- |
| [**Error Handling**](#error-handling) | Failures carry `stream_core`'s sealed `StreamException` family instead of `StreamChatNetworkError`; `ChatErrorCode` → `StreamErrorCode`. API calls will return `Result<T>` rather than throwing, endpoint by endpoint |
| [**Moderation**](#moderation) | Muting, banning and flagging return a `Result` and call the moderation v2 API; `banUser`'s options map becomes named parameters; `unflagMessage`, `unflagUser` and `removeShadowBan` are removed; `queryBannedUsers` returns a `Result`, and a `BannedUser`'s `createdAt` is required and it no longer decodes JSON |
| [**App Settings**](#app-settings) | `getAppSettings` returns a `Result<AppSettingsResponse>` instead of throwing; `GetAppSettingsResponse` is renamed `AppSettingsResponse` |
| [**Guest Users**](#guest-users) | `connectGuestUser` is unchanged; `StreamChatApi.guest` and `ConnectGuestUserResponse` are removed |
| [**Polls**](#polls) | Poll calls return a `Result`; eight responses become `PollResponse`, `PollOptionResponse` and `PollVoteResponse`; queries take `limit`/`next`/`prev`; `VotingVisibility` is an extension type; `extraData` is `custom` |
| [**Message Reminders**](#message-reminders) | Reminder calls return a `Result`; `deleteReminder` answers a new `DeleteReminderResponse`; `queryReminders` takes `limit`/`next`/`prev`; `MessageReminder` no longer decodes JSON |
| [**Threads & Drafts**](#threads--drafts) | Thread and draft calls return a `Result`; `partialUpdateThread` becomes `updateThreadPartial`; `deleteDraft` returns `Result<void>`; queries take `limit`/`next`/`prev`; `Thread` no longer decodes JSON, and its `extraData` is `custom` |
| [**File Upload**](#file-upload) | Uploads return a `Result<UploadedFile>` and deletes a `Result<void>` instead of throwing; `AttachmentFileUploaderProvider` receives a `Dio`; `extraData` is `custom` |
| [**Partial Updates**](#partial-updates) | Channel and member partial updates — `updatePartial`, `updateName`, `updateImage`, slow mode, pin and archive — return a `Result` instead of throwing; their responses take the API's names, `UpdateChannelPartialResponse` and `UpdateMemberPartialResponse`, and `partialMemberUpdate` becomes `updateMemberPartial` |
| [**Channel Lifecycle**](#channel-lifecycle) | Hiding, showing and deleting a channel return a `Result` instead of throwing |
| [**Read Receipts**](#read-receipts) | Marking read, unread and delivered return a `Result` instead of throwing; `ChannelDeliveryReporter`'s callback returns a `Result` |
| [**Unread Counts**](#unread-counts) | `getUnreadCount` returns a `Result<GetUnreadCountResponse>` instead of throwing; the response and its `UnreadCounts*` models lose their JSON codecs and compare by value |
| [**User Blocking**](#user-blocking) | `blockUser`, `unblockUser` and `getBlockedUsers` (was `queryBlockedUsers`) return a `Result` instead of throwing; their responses are renamed `BlockUserResponse` and `GetBlockedUsersResponse`, `unblockUser` answers a new `UnblockUserResponse`, and `UserBlock`'s fields are all non-nullable |
| [**Messages**](#messages) | `Moderation`, `ReactionGroup`, `Action`, `Reaction`, `Location` and `AttachmentTranscript` no longer decode from or encode to JSON; `Action` compares by value; reaction calls and `transcribeMessage` return a `Result`, `getReactions` answers a new `GetReactionsResponse`, and the reaction queries take `limit`/`offset` or `limit`/`next`/`prev`; message reads and search return a `Result`, `getMessagesById` is `getManyMessages`, `getReplies` takes a required `limit` and reply ids, `translateMessage` takes a `TranslationLanguage`, search results are `SearchMessageResult`s, `sendAction` returns a `Result`, takes `Map<String, String>` form data and, on the client, no channel id or type; sending, updating, pinning and deleting messages return a `Result`, `partialUpdateMessage` is `updateMessagePartial` and deletes answer a `DeleteMessageResponse`; `Message`, `Attachment`, `Draft`, `DraftMessage` and the marks no longer decode JSON, `Attachment.fromData` / `toData` are removed, and `Attachment.giphy` is a typed `GiphyImages` |
| [**User Updates**](#user-updates) | `updateUser` and `updateUsers` return a `Result<UpdateUsersResponse>` instead of throwing; `partialUpdateUser(s)` becomes `updateUserPartial` / `updateUsersPartial` and `PartialUpdateUserRequest` becomes `UpdateUserPartialRequest`; `updateUser` no longer sends `role`, `teams` or `teamsRole`, and the returned users no longer carry their private fields in `extraData` |
| [**Users**](#users) | `queryUsers` returns a `Result<QueryUsersResponse>` instead of throwing; `QueryUsersResponse` no longer decodes from JSON and compares by value; `getActiveLiveLocations` is `getUserLiveLocations`, and it, `updateLiveLocation` and `stopLiveLocation` return a `Result`, with the last two no longer taking `createdByDeviceId`; `StreamChat(Core)`'s `currentUser` is an `OwnUser?` |
| [**Channel and Member Custom Data**](#channel-and-member-custom-data) | `extraData` is `custom` on `ChannelModel`, `Member` and `Channel`; the channel and member flags it carried are fields |
| [**User Custom Data**](#user-custom-data) | `extraData` is `custom` on `User` and `OwnUser`; `name` is nullable and `nameOrId` falls back to the id; the user fields it carried are fields |
| [**Message Custom Data**](#message-custom-data) | `extraData` is `custom` on `Message`, `Attachment`, `Reaction` and `DraftMessage`; a message's channel id, HTML, markup and deleted reply count, and an attachment's Giphy renditions, are fields |
| [**Sending Events**](#sending-events) | `sendEvent` takes `type`, `parentId` and `custom` instead of an `Event` and returns a `Result<EventResponse>`; the typing calls, `stopAIResponse` and `KeyStrokeHandler` return a `Result<void>` instead of throwing |
| [**Channels and Members**](#channels-and-members) | Querying, creating, watching, updating and truncating a channel, its invites and its members, and querying its members, return a `Result` instead of throwing; the invite and member calls answer an `UpdateChannelResponse`, and the channel queries a `ChannelStateResponse`; the data a channel is created or updated with and the members added to it are typed (`CreateChannelData`, `UpdateChannelData`, `ChannelMemberData`); `ChannelState`, `ChannelModel`, `Member` and `PredefinedFilter` no longer decode JSON and compare by value, and the first three's `copyWith` clears a field passed as `null`; `stopChannelWatching` becomes `stopWatchingChannel`; `StreamChatApi`, `StreamHttpClient`, `EmptyResponse` and `ErrorResponse` are removed |
| [**Channel Truncation**](#channel-truncation) | `ChannelClientState.truncate` truncates the channel instead of emptying the loaded messages, which is now `clearMessages`; `ChatPersistenceClient.truncateChannel` is required |
| [**Message States**](#message-states) | `MessageState.sending` and `.updating` are factories carrying the request's options; a partial update has its own `partialUpdating` state |
| [**Real-time Events**](#real-time-events) | `Event` is replaced by one class per event type extending `ChatEvent`, and a custom or unknown type arrives as an `UnknownEvent`; `on<MessageNewEvent>()` filters by class; an event's `extraData` is `custom`; `typingEvents` holds `TypingStartEvent`s; `AITypingState` is an extension type; a custom `ChatPersistenceClient`'s `updateConnectionInfo` takes a `HealthCheckEvent` and `getConnectionInfo` returns an `OwnUser`; the WebSocket connects to `/api/v2/connect` and no longer puts the user token in its address |
| [**Scheduled Messages**](#scheduled-messages) | Scheduling, listing, editing, rescheduling, sending now, resending and deleting scheduled messages return a `Result` instead of throwing; their responses are immutable and no longer decode JSON; `ScheduledMessage` no longer decodes JSON; `StreamChatApi.scheduledMessages` is removed |
| [**Push Preferences**](#push-preferences) | `setPushPreferences` returns a `Result<UpsertPushPreferencesResponse>` instead of throwing; `callLevel` and `CallLevel` are removed; `PushPreferenceInput` and `UpsertPushPreferencesResponse` no longer encode or decode JSON; `StreamChatApi.device` is removed |
| [**Localizations**](#localizations) | Every string has a US English default; `unreadMessagesSeparatorText` is removed; English formats dates as US English |
| [**Material and Cupertino**](#material-and-cupertino) | The UI package is built on `material_ui` and `cupertino_ui`; apps import `package:material_ui/material_ui.dart` and use its `MaterialApp` |
| _(filled in per feature as PRs land)_ | |

---

## Symbol Map

The mechanical part of the upgrade: every renamed, removed, or retyped public symbol. Each row is a
search-and-replace you can apply directly. `Kind` is one of `renamed`, `removed`, `retyped`, `moved`.

| Old symbol | New symbol | Kind | Notes |
| --- | --- | --- | --- |
| `StreamChatNetworkError` | `StreamApiException` (`stream_core`) | `retyped` | Thrown-then-caught becomes `Failure.error`; a sealed family, so `switch` is exhaustive |
| `StreamChatNetworkError.code` / `.message` / `.statusCode` | `StreamApiException.code` / `.message` / `.statusCode` | `moved` | `code` is now a `StreamErrorCode` |
| `StreamChatNetworkError.isRequestCancelledError` | `StreamNetworkException.isCancelled` | `moved` | |
| `StreamChatNetworkError.stackTrace` | `Failure.stackTrace`, or the language at the throw site | `removed` | A `StreamException` carries `message` and `cause` and no trace: a trace records the raise, not the failure |
| `StreamChatNetworkError.type` (`StreamChatNetworkErrorType`) | `StreamNetworkException.isTimeout` / `.isCancelled` | `retyped` | Lossy: `connectionTimeout`, `sendTimeout` and `receiveTimeout` all become `isTimeout` |
| `StreamChatError` | `StreamChatException` | `retyped` | The base of the old tree. `on StreamChatError catch` becomes `on StreamChatException catch`; SDK precondition failures now raise `StreamClientException` |
| `StreamWebSocketError` | `StreamApiException` / `StreamNetworkException` | `retyped` | A refusal the server sent carries the first; a socket that failed on its own carries the second |
| `StreamWebSocketError.isRetriable` | `StreamChatException.isRetriable` | `moved` | Now an extension over the sealed family, so it reads the same on any failure |
| `ChatErrorCode` | `StreamErrorCode` (`stream_core`) | `removed` | Extension type over `int` with named constants. `requestTimeout` was `23`, which the API never returns; the real code is `48` |
| `RetryPolicy.shouldRetry`'s `StreamChatError?` | `StreamChatException?` | `retyped` | |
| `UploadState`'s `Preparing` / `InProgress` / `Success` / `Failed` | `UploadStatePreparing` / `UploadStateInProgress` / `UploadStateSuccess` / `UploadStateFailed` | `renamed` | Frees `Success` for `Result` |
| `PagedValue.error(StreamChatError)` (`stream_chat_flutter_core`) | `PagedValue.error(StreamChatException)` | `retyped` | |
| `StreamChannelListController.muteChannel` / `unmuteChannel` → `Future<void>` (`stream_chat_flutter_core`) | `Future<Result<void>>` | `retyped` | Returns a `Result` instead of throwing, so a `try`/`catch` around either no longer catches a failed call. A subclass overriding one needs the new return type |
| `StreamChannelListController.deleteChannel` → `Future<void>` (`stream_chat_flutter_core`) | `Future<Result<DeleteChannelResponse>>` | `retyped` | Returns a `Result` instead of throwing, so a `try`/`catch` around it no longer catches a failed call. A subclass overriding it needs the new return type |
| `errorBuilder: Function(BuildContext, StreamChatError)` (scroll views) | `Function(BuildContext, StreamChatException)` | `retyped` | |
| `StreamAttachmentValidator.validate()` / `.validateCount()` returning `StreamChatError?` | returning `AttachmentValidationError?` | `retyped` | `stream_chat_flutter`. They always returned rather than threw; the return type now says so |
| `AttachmentLimitReachedError` / `AttachmentTooLargeError` / `AttachmentBlockedError` extending `StreamChatError` | extending `sealed AttachmentValidationError` | `retyped` | A refused attachment is not a failed call, so it is no longer one of the `StreamException` kinds. `switch` over them is exhaustive |
| `Token` | `UserToken` (`stream_core`) | `renamed` | `Token.fromRawValue(x)` → `UserToken(x)`; parses `exp`, so expiry is known |
| `TokenProvider` (typedef `Future<String> Function(String)`) | `TokenProvider` (interface, `stream_core`) | `retyped` | A closure no longer satisfies it. Wrap it: `TokenProvider.dynamic(loader)`, where `typedef UserTokenLoader = Future<UserToken> Function(String userId)` — so the loader returns a `UserToken`, not a `String`, and must be async |
| — | `UserToken(rawJwt)` | `added` | **Throws on a malformed JWT**, where `Token.fromRawValue` accepted anything. It also rejects a token whose `user_id` claim does not match the id it was loaded for. Both present as "cannot log in" rather than as a compile error |
| `TokenManager.loadToken()` / `.isStatic` / `.setTokenOrProvider()` | `.getToken()` / `.usesStaticProvider` / `.setTokenProvider()` | `renamed` | `loadToken(refresh: true)` becomes `expireToken()` then `getToken()` |
| `StreamChatClient.devToken(userId)` | — | `removed` | Generate tokens on your backend |
| `StreamChatClient(logLevel:, logHandlerFunction:)` | `StreamChatClient(logConfig: StreamLogConfig(...))` | `retyped` | Default is unchanged: warnings and errors to the console |
| `StreamChatClient.logger` (a `Logger`) | `StreamChatClient.logger` (a `StreamLogger`) | `retyped` | Messages are lazy: `logger.i(() => '…')` |
| `StreamChatClient.detachedLogger` / `.defaultLogHandler` / `LogHandlerFunction` | — | `removed` | Supply a `StreamLogHandler`; `StreamLogHandler.console()` is the default |
| `export 'package:logging'` (`Logger`, `Level`, `LogRecord`) | `StreamLogger`, `StreamLogConfig`, `StreamLogHandler`, `StreamLogFilter`, `StreamLogPriority`, `StreamLogRecord` | `removed` | `package:logging` is no longer a dependency |
| `StreamChatPersistenceClient(logLevel:, logHandlerFunction:)` | — | `removed` | Logging is configured once, on the client |
| `SortOption<T>.asc(field)` / `.desc(field)` | `ChannelSort.asc(field)` / `MemberSort.desc(field)` / … | `renamed` | One `Sort` subclass per model, as in `stream_feeds`. `nullOrdering` is still a named parameter |
| `SortOption.ASC` / `.DESC` | `SortDirection.asc` / `.desc` | `retyped` | An enum carrying `value` (`1` / `-1`) rather than a bare `int` |
| `const [SortOption.desc(f)]` | `[ChannelSort.desc(f)]` | `retyped` | **Drop the `const`.** A sort list can no longer be `const`: a `SortField` holds a closure that reads the value off the model, which is not a constant expression. Every v10 example wrote `const`, so expect this on the first line you touch |
| `ChannelSortKey` / `MessageSortKey` / `UserSortKey` / … (extension types over `String`) | `ChannelSortField` / `MessageSearchSortField` / `UserSortField` / … | `retyped` | Same member names. A field is no longer a `String`: read `field.remote` for the wire name. `MessageSortKey` is named for its one endpoint: searching |
| `SortOption.desc('my_custom_field')` | `ChannelSort.desc(ChannelSortField.custom('my_custom_field'))` | `retyped` | Only for a field the model does not declare, and only on channel, member, user and message-search sorts — the other queries pin their sort to declared fields and reject a custom one. `custom` reads the model's custom data, so pointing it at a declared field sends the right wire name but reads `null` locally — an offline or re-sorted list comes back unordered |
| `SortOrder<T extends ComparableFieldProvider>` | `List<ChannelSort>`, `List<MemberSort>`, … | `removed` | The typedef is gone; signatures name the model's sort type |
| `SortOption.fromJson` | `ChannelSort.fromJson` | `moved` | `Sort` has no `fromJson`: the remote name has to resolve back to a declared field |
| `SortOption(comparator:)` | — | `removed` | Declare a field whose value projects onto something orderable, or sort the list yourself |
| `DraftSortKey`'s `extraData` fallback | — | `removed` | The server rejects a custom sort field on drafts |
| `PollVoteSortKey.answerText` | — | `removed` | The API rejects a sort on `answer_text` |
| a raw-string sort on `language` | `UserSortField.language` | `added` | Declared now, so prefer it over `UserSortField.custom('language')`, which reads the custom data and never sees a typed property |
| a raw-string sort on `updated_at` for members | `MemberSortField.updatedAt` | `added` | Same: prefer the declared field over `.custom` |
| a raw-string sort on `text` / `type` / `parent_id` / `reply_count` / `pinned` | `MessageSearchSortField.text` / `.type` / `.parentId` / `.replyCount` / `.pinned` | `added` | The fields the JS client already exposed |
| _(new)_ | `ChannelSortField.cid` | `added` | Both iOS and Android sort channels by `cid` |
| _(new)_ | `MessageReminderSortField.messageId` | `added` | The server allows it and breaks reminder ties on it |
| _(new)_ | `MessageSearchSortField.relevance` | `added` | Sorts search results by match quality; the server drops it when the request has no text filter |
| `defaultChannelListSort` / `defaultMemberListSort` / `defaultUserListSort` / `defaultDraftListSort` / `defaultMessageReminderListSort` / `defaultPollVoteListSort` (`stream_chat_flutter_core`) | `ChannelSort.defaultSort` / `MemberSort.defaultSort` / … (`stream_chat`) | `moved` | The default belongs to the sort, as in `stream_feeds` and on Android. Now reachable without the Flutter layer |
| `StreamChannelListController(channelStateSort: null)` and the other controllers' `sort: null` | omit the argument, or pass `ChannelSort.empty` | `retyped` | A controller's `sort` is non-nullable where the model declares a default. Omitting it applies that default; `XSort.empty` queries with the ordering the API applies on its own and leaves the page in the order it arrived in |
| `ComparableField` / `ComparableFieldProvider` | — | `removed` | Never exported. A field now carries its own extractor, passed to `XSortField(remote, localValue)`; there is no public getter for the value it reads, so assert on the ordering a sort produces rather than on the value behind it |
| `getComparableField(String)` on `User`, `Message`, `Member`, `Draft`, `Thread`, `Poll`, `PollVote`, `Reaction`, `BannedUser`, `MessageReminder` and `ChannelState` | — | `removed` | The types it named were unexported, but the method was public on all eleven models. A field reads its own value now, so an override has nowhere to go |
| `NullOrdering` / `CompositeComparator` | `stream_core`'s, re-exported | `moved` | Same names and semantics |
| `client.search(sort:)` / `channel.search(sort:)` / `StreamMessageSearchListController.sort`, taking `SortOrder?` | `List<MessageSearchSort>?` | `retyped` | Was untyped, so a channel field compiled — and the server does not reject one, it reads it as a custom message field, which is null on every message, so the term silently did nothing |
| `Filter.equal('type', 'messaging')` | `ChannelFilter.equal(ChannelFilterField.type, 'messaging')` | `retyped` | One `Filter` alias and one field registry per query, as with sort and as in `stream_feeds` |
| `Filter` (`key`, `value`, `operator`) | `stream_core`'s sealed `Filter<T>` | `retyped` | The parts are gone; read the filter with `toJson()` |
| `Filter` value equality | — | `removed` | It was `Equatable`; core's compares by identity. Compare `toJson()` |
| `FilterOperator` (enum) | `FilterOperator` (extension type over `String`) | `retyped` | `'$eq'` and `FilterOperator.equal` interchange |
| `Filter.empty()` | `null` | `removed` | Every `filter` argument is nullable. `queryThreads` widens for an omitted filter but not an empty one, so the two are not the same request |
| `Filter.notEqual` / `Filter.notIn` / `Filter.nor` | — | `removed` | `$ne`, `$nin` and `$nor` are deprecated server-side and are being withdrawn. Drop the rows from the result instead, as the iOS and React Native sample apps do |
| `Filter.notExists(key)` | `Filter.exists(field, exists: false)` | `renamed` | One operator with a flag, matching the wire shape |
| `Filter.custom(value:, operator:, key:)` | `XFilterField.custom(remote)` or `Filter.raw` | `removed` | A field the SDK does not model, versus a query it cannot express |
| `Filter.raw(value: {...})` | `Filter.raw({...})` | `retyped` | Positional. Not validated, and `matches` throws for it |
| `queryChannels(filter:)`, `queryUsers(filter:)`, `queryMembers(filter:)`, … taking `Filter?` | `ChannelFilter?`, `UserFilter?`, `MemberFilter?`, … | `retyped` | A field from another model no longer compiles |
| `ChatPersistenceClient` filter arguments | `ChannelFilter?` | `retyped` | `getChannelStates`, `queryChannelStates`, `updateChannelQueries`, `saveChannelQueries` |
| _(new)_ | `ChannelFilterField.members` / `.memberUserName` | `added` | Keeps the standard "channels I am in" query typed |
| _(new)_ | `ChannelModel.muted` / `.blocked`, `Channel.blocked` / `.blockedStream` | `added` | Already on the channel payload; now read without reaching into extra data |
| `LocationCoordinates` | `LocationCoordinate` | `renamed` | `stream_core`'s, re-exported. Singular, since it is one point |
| `LocationCoordinates.copyWith` | — | `removed` | Two required doubles; construct a new one |
| `LocationCoordinates` exact equality | `LocationCoordinate` equality within ~1cm | `retyped` | Compares to a 1e-7 epsilon, so coordinates that round-trip through the API still match |
| _(new)_ | `LocationCoordinate.distanceTo` | `added` | Haversine distance, returning a `Distance` |
| `SortedListX` / `IterableMergeX` / `ListX` | `SortedListExtensions` (`stream_core`) | `moved` | Re-exported from this package. One extension where there were three, so a call site that used two of them needs no extra import |
| `mergeSorted` | `sortedMerge` | `renamed` | A key held twice now collapses to the last element carrying it, as `merge` does, rather than being carried through |
| `updateIf(test, update)` | `updateWhere(test, update: update)` | `renamed` | The second argument is named |
| `mergeFrom(other, key:, value:)` | `merge(other.map(value).nonNulls, key:)` | `removed` | Project first, then merge |
| `StreamMessageSearchListController.filter` / `.messageFilter` (both `Filter`) | `ChannelFilter` / `MessageSearchFilter?` | `retyped` | Two registries on one controller: `filter` narrows the channels searched, `messageFilter` the messages. Fields for the latter are `MessageSearchFilterField` — `ChannelFilterField` has no `text` |
| `Result` (`package:async`, via this barrel) | `Result` (`stream_core`) | `retyped` | A different type under the same name. `package:async` is still re-exported, but with `Result` hidden |
| `CurrentPlatform` / `PlatformType` (`stream_chat`) | `CurrentPlatform` / `PlatformType` (`stream_core`) | `moved` | Re-exported from this package. Same seven platforms and the same strings |
| `CurrentPlatform.name` | `CurrentPlatform.operatingSystem` | `renamed` | Same value — `'android'`, `'ios'`, `'web'`, `'macos'`, … |
| `client.wsConnectionStatus` / `.wsConnectionStatusStream` | `client.connectionStatus` / `.connectionStatusStream` | `renamed` | Same `ConnectionStatus`, same three values. The WebSocket's own state, and the disconnection sources it carries, are no longer exported: `ConnectionStatus` is the whole connection API, as on the other Stream SDKs |
| `StreamChatClient.searchRoles` → `Future<SearchRolesResponse>` | `Future<Result<SearchRolesResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `StreamChatClient.addDevice` / `removeDevice` → `Future<EmptyResponse>` | `Future<Result<void>>` | `retyped` | Returns a `Result` instead of throwing, and carries no value on success |
| `StreamChatClient.getDevices` → `Future<ListDevicesResponse>` | `Future<Result<ListDevicesResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `StreamChatClient.muteUser` → `Future<EmptyResponse>` | `Future<Result<void>>` | `retyped` | Returns a `Result` instead of throwing, and carries no value |
| — | `muteUser(timeout:)` | `added` | Expires the mute after that long. v10 took only the user id |
| — | `moderation.muteUsers` / `unmuteUsers` | `added` | Mute or unmute several users in one call. `MuteUsersResponse.nonExistingUsers` names the ids that matched no user; the single-id methods carry no value, because a call where no id matches fails instead |
| `StreamChatClient.unmuteUser` → `Future<EmptyResponse>` | `Future<Result<void>>` | `retyped` | Same |
| `StreamChatClient.muteChannel` / `unmuteChannel` → `Future<EmptyResponse>` | `Future<Result<void>>` | `retyped` | Returns a `Result` instead of throwing, and carries no value on success |
| `StreamChatClient.flagMessage` / `flagUser` → `Future<EmptyResponse>` | `Future<Result<FlagResponse>>` | `retyped` | Plus optional `reason` and `custom` arguments. `FlagResponse.itemId` identifies the review queue item |
| `StreamChatClient.banUser(id, Map options)` | `banUser(id, {channelCid, timeout, reason, shadow, ipBan, deleteMessages})` | `retyped` | Named parameters mirroring the endpoint's options. `timeout` is a `Duration` applied with minute granularity |
| `StreamChatClient.unbanUser(id, Map options)` | `unbanUser(id, {channelCid})` | `retyped` | `remove_future_channels_ban` and `reason` are gone — the moderation v2 unban endpoint has neither |
| `StreamChatClient.shadowBan(id, Map options)` | `shadowBan(id, {channelCid, timeout, reason, ipBan, deleteMessages})` | `retyped` | Same options as `banUser`, minus `shadow` |
| `StreamChatClient.removeShadowBan` / `Channel.removeShadowBan` | `moderation.unbanUser` / `Channel.unbanMember` | `removed` | It sent `shadow: true` to unban, which no version of that endpoint reads, so it always did what `unbanUser` does |
| `StreamChatClient.unflagMessage` / `unflagUser` | — | `removed` | `POST /moderation/unflag` has no v2 endpoint and the v1 one removed no flag |
| `Channel.banMember(id, Map options)` / `shadowBan(id, Map options)` | `banMember(id, {timeout, reason, shadow, ipBan, deleteMessages})` / `shadowBan(id, {…})` | `retyped` | The channel supplies its own `channelCid`; the `type` + `id` pair it used to send is deprecated server-side |
| `Channel.mute` / `unmute` / `unbanMember` → `Future<EmptyResponse>` | `Future<Result<void>>` | `retyped` | Returns a `Result` instead of throwing |
| — | `MuteUsersResponse` / `UnmuteUsersResponse` / `FlagResponse` | `added` | What the mute, unmute and flag calls answer with |
| — | `DeleteType` | `added` | Extension type over `String` with `soft` / `pruning` / `hard`, for `banUser(deleteMessages:)`. A value it does not name still carries: `DeleteType('...')` |
| `StreamChatClient.muteUser` / `unmuteUser` / `muteChannel` / `unmuteChannel` / `banUser` / `unbanUser` / `shadowBan` / `flagMessage` / `flagUser` | `StreamChatClient.moderation.<same name>` | `moved` | Grouped onto a `ModerationClient`. `Channel`'s moderation methods keep their place |
| `StreamChatClient.queryBannedUsers` / `Channel.queryBannedUsers` → `Future<QueryBannedUsersResponse>` | `Future<Result<QueryBannedUsersResponse>>` | `retyped` | Returns a `Result` instead of throwing. Calling `Channel.queryBannedUsers` before the channel is initialized still throws a `StateError` |
| `BannedUser.createdAt` → `DateTime?`, optional in the constructor | `DateTime`, required | `retyped` | Every ban has a creation time; drop the `null` handling, and pass it when you construct one |
| `BannedUser.fromJson` / `toJson` | — | `removed` | A plain class; construct it directly |
| `BannedUser extends Equatable`, `BannedUser.props` | `BannedUser` (value `==`, `copyWith`) | `removed` | Equality is unchanged; `props` is gone and `BannedUser` is no longer an `Equatable` |
| `BannedUser.copyWith` keeping a field passed as `null` | `copyWith` that clears a field passed as `null` | `retyped` | `null` clears `bannedBy`, `channel`, `expires` and `reason`; `user`, `createdAt` and `shadow` take non-nullable values |
| `QueryBannedUsersResponse.fromJson`, its mutable `duration` and `bans` | `const QueryBannedUsersResponse({required duration, bans})` | `retyped` | Immutable, compared by value, with a non-nullable `duration`; no longer decodes JSON |
| `StreamChatApi.moderation` (`ModerationApi`) | `StreamChatClient.queryBannedUsers` | `removed` | Its last method moved onto the generated client |
| `Device.fromJson` / `toJson`, `Role.fromJson` | — | `removed` | The models are plain classes; construct them directly |
| `PushProvider` (enum), `Device.pushProvider` (`String`) | `PushProvider` (extension type over `String`), `Device.pushProvider` (`PushProvider`) | `retyped` | Same four constants and wire values, and still usable as a `String`. `.name` and `.values` are gone and a `switch` over it needs a default; wrap a raw value as `PushProvider('firebase')` |
| `ListDevicesResponse.fromJson`, `SearchRolesResponse.fromJson`, `ListDevicesResponse()..devices = …` | `ListDevicesResponse(duration: …, devices: …)` | `retyped` | The responses are plain classes with a const constructor and final fields |
| `ListDevicesResponse.duration` / `SearchRolesResponse.duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| `Device` / `ListDevicesResponse` / `SearchRolesResponse` identity `==` | value `==`, plus `copyWith` | `retyped` | Two instances with the same fields are now equal |
| `Role extends Equatable`, `Role.props` | `Role` (value `==`, `copyWith`) | `removed` | Equality is unchanged; `props` is gone and `Role` is no longer an `Equatable` |
| `StreamChatApi.device` (`DeviceApi`) | `StreamChatClient.addDevice` / `getDevices` / `removeDevice` / `setPushPreferences` | `removed` | Every call moved to the generated client; use the client's methods |
| `StreamChatClient.listUserGroups` / `searchUserGroups` / `getUserGroup` / `createUserGroup` / `updateUserGroup` / `addUserGroupMembers` / `removeUserGroupMembers` → `Future<XResponse>` | `Future<Result<XResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `StreamChatClient.deleteUserGroup` → `Future<EmptyResponse>` | `Future<Result<void>>` | `retyped` | Returns a `Result` instead of throwing, and carries no value on success |
| `UserGroup.fromJson` / `toJson`, `UserGroupMember.fromJson` / `toJson`, the user group responses' `fromJson` | — | `removed` | The models are plain classes; construct them directly |
| `ListUserGroupsResponse()..userGroups = …` and the other user group responses' `late` setters | `ListUserGroupsResponse(duration: …, userGroups: …)` | `retyped` | The responses are plain classes with a const constructor and final fields |
| The user group responses' `duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| `GetUserGroupResponse` / `CreateUserGroupResponse` / `UpdateUserGroupResponse` / `AddUserGroupMembersResponse` / `RemoveUserGroupMembersResponse`.`userGroup` (`UserGroup`) | `UserGroup?` | `retyped` | The API does not guarantee the group in the response; handle `null` |
| `UserGroup` / `UserGroupMember extends Equatable`, `.props` | value `==`, plus `copyWith` | `removed` | Equality is unchanged; `props` is gone |
| The user group responses' identity `==` | value `==`, plus `copyWith` | `retyped` | Two instances with the same fields are now equal |
| `StreamChatApi.userGroups` | `StreamChatClient` user group methods | `removed` | The endpoints moved to the generated client |
| `StreamChatClient.enrichUrl` → `Future<OGAttachmentResponse>` | `Future<Result<OGAttachmentResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `OGAttachmentResponse.fromJson` | — | `removed` | The response is a plain class; construct it directly |
| `OGAttachmentResponse()..ogScrapeUrl = …` and its other setters | `OGAttachmentResponse(duration: …, ogScrapeUrl: …)` | `retyped` | A plain class with a const constructor and final fields |
| `OGAttachmentResponse.duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| `OGAttachmentResponse` identity `==` | value `==`, plus `copyWith` | `retyped` | Two instances with the same fields are now equal |
| `StreamChatApi.general.enrichUrl` | `StreamChatClient.enrichUrl` | `removed` | The endpoint moved to the generated client |
| `StreamChatClient.getAppSettings` → `Future<AppSettings>` | `Future<Result<AppSettingsResponse>>` | `retyped` | Returns a `Result` instead of throwing, and answers the whole response: read the settings off `.app`. `client.appSettings` is unchanged |
| `GetAppSettingsResponse` | `AppSettingsResponse` | `renamed` | Same fields: `duration` and `app` |
| `AppSettings.fromJson`, `UploadConfig.fromJson` | — | `removed` | The models are plain classes; construct them directly |
| `GetAppSettingsResponse.fromJson`, `GetAppSettingsResponse()..app = …` | `AppSettingsResponse(duration: …, app: …)` | `retyped` | The response is a plain class with a const constructor and final fields |
| `GetAppSettingsResponse.duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| `GetAppSettingsResponse` identity `==` | value `==`, plus `copyWith` | `retyped` | Two instances with the same fields are now equal |
| `AppSettings extends Equatable` / `UploadConfig extends Equatable`, `props` | `AppSettings` / `UploadConfig` (value `==`, `copyWith`) | `removed` | Equality is unchanged; `props` is gone and neither is an `Equatable` any more |
| `StreamChatApi.general.getAppSettings()` | `StreamChatClient.getAppSettings()` | `removed` | The call moved to the generated client |
| `StreamChatApi.guest` (`GuestApi.getGuestUser`) | `StreamChatClient.connectGuestUser` | `removed` | The call moved to the generated client; `connectGuestUser` keeps its signature and still throws |
| `ConnectGuestUserResponse` | — | `removed` | Only `StreamChatApi.guest` returned it; `connectGuestUser` still returns the connected `OwnUser` |
| `StreamChatClient` poll methods → `Future<CreatePollResponse>` and the like | `Future<Result<PollResponse>>` and the like | `retyped` | `createPoll`, `getPoll`, `updatePoll`, `partialUpdatePoll`, `closePoll`, `createPollOption`, `getPollOption`, `updatePollOption`, `castPollVote`, `addPollAnswer`, `removePollVote`, `queryPolls` and `queryPollVotes` return a `Result` instead of throwing |
| `StreamChatClient.deletePoll` / `.deletePollOption` → `Future<EmptyResponse>` | `Future<Result<void>>` | `retyped` | No value on success |
| `Channel.sendPoll` / `.updatePoll` / `.deletePoll` / `.closePoll` / `.createPollOption` / `.castPollVote` / `.addPollAnswer` / `.removePollVote` / `.queryPollVotes` | the same names, returning a `Result` | `retyped` | `sendPoll` also returns a failure when the message cannot be sent, rather than throwing |
| `CreatePollResponse` / `GetPollResponse` / `UpdatePollResponse` | `PollResponse` | `renamed` | Same fields: `duration` and `poll` |
| `CreatePollOptionResponse` / `GetPollOptionResponse` / `UpdatePollOptionResponse` | `PollOptionResponse` | `renamed` | Same fields: `duration` and `pollOption` |
| `CastPollVoteResponse` / `RemovePollVoteResponse` | `PollVoteResponse` | `renamed` | `vote` is nullable |
| `queryPolls(pagination: PaginationParams(limit: l, next: n))` / `queryPollVotes(…)` | `queryPolls(limit: l, next: n)` / `queryPollVotes(…)` | `retyped` | `limit` is still 10 when omitted. Pass a response's `prev` as `prev` to page backwards. The other `PaginationParams` fields never had an effect on these queries |
| `Channel.castPollVote` / `.removePollVote` throwing `ArgumentError` | a `Failure` carrying a `StreamClientException` | `retyped` | For an option or vote without an id |
| `Poll.copyWith` / `PollOption.copyWith` / `PollVote.copyWith` keeping a field passed as `null` | freezed's `copyWith` | `retyped` | `null` clears a nullable field and re-applies the constructor default of `Poll.id`, `createdAt` and `updatedAt`; `Poll.maxVotesAllowed` and `PollOption.id` already cleared |
| `Poll.extraData` / `PollOption.extraData` | `Poll.custom` / `PollOption.custom` | `renamed` | The wire's name for it; the first models to take it |
| `Poll.custom` / `PollOption.custom` entry named like one of the model's own fields | the same entry, as custom data | `retyped` | Sent and returned as custom data; v10's request body let it overwrite the field |
| `StreamPollController.addOption(extraData:)` / `.updateOption(extraData:)` (`stream_chat_flutter_core`) | `custom:` | `renamed` | Follows `PollOption.custom` |
| `Poll.topLevelFields` / `PollOption.topLevelFields` | — | `removed` | They listed the JSON keys of models that no longer have JSON |
| `VotingVisibility` (enum) | `VotingVisibility` (extension type over `String`) | `retyped` | `VotingVisibility.public` and `.anonymous` are unchanged; a `switch` needs a default arm, and `.name` / `.values` are gone — it is a `String`, so use it directly |
| `Poll.fromJson` / `.toJson`, `PollOption.fromJson` / `.toJson`, `PollVote.fromJson` / `.toJson` | — | `removed` | The models are plain classes; construct them directly. `Message.poll` and the poll events still decode from the same keys |
| `CreatePollResponse()..poll = …` and the other response setters | `PollResponse(duration: …, poll: …)` | `retyped` | The responses are plain classes with a const constructor and final fields |
| poll responses' `duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| `Poll` / `PollOption` / `PollVote extends Equatable`, `props` | value `==` | `removed` | `Poll` and `PollOption` now compare `custom` too |
| `StreamChatApi.polls` (`PollsApi`) | `StreamChatClient`'s poll methods | `removed` | The endpoints moved to the generated client |
| `sendImage` / `sendFile` / `uploadImage` / `uploadFile` → `Future<SendImageResponse>` and siblings | `Future<Result<UploadedFile>>` | `retyped` | On `StreamChatClient`, `Channel` and `AttachmentFileUploader`. Returns a `Result` instead of throwing |
| `deleteImage` / `deleteFile` / `removeImage` / `removeFile` → `Future<EmptyResponse>` | `Future<Result<void>>` | `retyped` | On `StreamChatClient`, `Channel` and `AttachmentFileUploader`. Returns a `Result` instead of throwing |
| `SendAttachmentResponse`, `SendFileResponse`, `SendImageResponse`, `UploadImageResponse`, `UploadFileResponse` | `UploadedFile` (`stream_core`) | `removed` | `.file` becomes `.fileUrl`; `.thumbUrl` is unchanged; `duration` is gone |
| `sendImage(extraData: …)` / `sendFile(extraData: …)` / `deleteImage(extraData: …)` / `deleteFile(extraData: …)` | `custom:` | `renamed` | On `StreamChatClient`, `Channel` and `AttachmentFileUploader`; an uploader's overrides rename it too |
| `AttachmentFileUploaderProvider` = `AttachmentFileUploader Function(StreamHttpClient)` | `AttachmentFileUploader Function(Dio)` | `retyped` | Receives the client's `Dio`; `StreamAttachmentFileUploader(dio)` builds the default |
| `StreamChatApi.fileUploader`, `StreamChatApi(attachmentFileUploaderProvider:)` | `StreamChatClient(attachmentFileUploaderProvider:)` | `removed` | The uploader belongs to `StreamChatClient` |
| `PartialUpdateChannelResponse` | `UpdateChannelPartialResponse` | `renamed` | The name of the API's response. Same fields: `duration`, `channel` and `members` |
| `PartialUpdateMemberResponse` | `UpdateMemberPartialResponse` | `renamed` | The name of the API's response. Same fields: `duration` and `channelMember` |
| `StreamChatClient.partialMemberUpdate` | `StreamChatClient.updateMemberPartial` | `renamed` | The name of the API's operation, matching `updateChannelPartial` |
| `StreamChatClient.enableSlowdown` / `disableSlowdown` | `StreamChatClient.enableSlowMode` / `disableSlowMode` | `renamed` | Matches `Channel.enableSlowMode` / `disableSlowMode` and `ChannelCapability.slowMode` |
| `StreamChatClient.updateChannelPartial` / `enableSlowdown` / `disableSlowdown` → `Future<PartialUpdateChannelResponse>` | `updateChannelPartial` / `enableSlowMode` / `disableSlowMode` → `Future<Result<UpdateChannelPartialResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `Channel.updatePartial` / `updateName` / `updateImage` / `enableSlowMode` / `disableSlowMode` → `Future<PartialUpdateChannelResponse>` | `Future<Result<UpdateChannelPartialResponse>>` | `retyped` | Returns a `Result` instead of throwing. Calling one before the channel is initialized still throws a `StateError` |
| `StreamChatClient.partialMemberUpdate` / `pinChannel` / `unpinChannel` / `archiveChannel` / `unarchiveChannel` → `Future<PartialUpdateMemberResponse>` | `Future<Result<UpdateMemberPartialResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `Channel.pin` → `Future<Member>`, `unpin` / `archive` / `unarchive` → `Future<Member?>` | `Future<Result<UpdateMemberPartialResponse>>` | `retyped` | Returns a `Result` instead of throwing, and answers the whole response: read the member off `.channelMember`. Calling one before the channel is initialized still throws a `StateError` |
| `PartialUpdateChannelResponse.channel` (`ChannelModel`) | `UpdateChannelPartialResponse.channel` (`ChannelModel?`) | `retyped` | Nullable, as the API declares it |
| `PartialUpdateChannelResponse.members` (`List<Member>?`) | `UpdateChannelPartialResponse.members` (`List<Member>`) | `retyped` | Always present, empty when the channel has no members; drop any `?.` or `?? []` |
| `PartialUpdateMemberResponse.channelMember` (`Member`) | `UpdateMemberPartialResponse.channelMember` (`Member?`) | `retyped` | Nullable, as the API declares it |
| `PartialUpdateChannelResponse.duration` / `PartialUpdateMemberResponse.duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| `PartialUpdateChannelResponse.fromJson` / `PartialUpdateMemberResponse.fromJson` | — | `removed` | The responses are plain classes; construct them directly |
| `PartialUpdateChannelResponse()..channel = …`, `PartialUpdateMemberResponse()..channelMember = …` and their other setters | `UpdateChannelPartialResponse(duration: …, channel: …)` / `UpdateMemberPartialResponse(duration: …, channelMember: …)` | `retyped` | Plain classes with a const constructor and final fields |
| `PartialUpdateChannelResponse` / `PartialUpdateMemberResponse` identity `==` | value `==`, plus `copyWith` | `retyped` | Two instances with the same fields are now equal |
| `StreamChatApi.channel.updateChannelPartial` / `enableSlowdown` / `disableSlowdown` / `updateMemberPartial` | the `StreamChatClient` methods | `removed` | The endpoints moved to the generated client |
| `StreamChatClient.hideChannel` / `showChannel` / `deleteChannel` → `Future<EmptyResponse>` | `Future<Result<HideChannelResponse>>` / `Future<Result<ShowChannelResponse>>` / `Future<Result<DeleteChannelResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `Channel.hide` / `show` / `delete` → `Future<EmptyResponse>` | `Future<Result<HideChannelResponse>>` / `Future<Result<ShowChannelResponse>>` / `Future<Result<DeleteChannelResponse>>` | `retyped` | Returns a `Result` instead of throwing. Calling one before the channel is initialized still throws a `StateError` |
| `StreamChatApi.channel.hideChannel` / `showChannel` / `deleteChannel` | the `StreamChatClient` methods | `removed` | The endpoints moved to the generated client |
| `StreamChatClient.stopChannelWatching` → `Future<EmptyResponse>` | `StreamChatClient.stopWatchingChannel` → `Future<Result<void>>` | `renamed` | Returns a `Result` instead of throwing, and carries no value on success |
| `Channel.stopWatching` → `Future<EmptyResponse>` | `Future<Result<void>>` | `retyped` | Returns a `Result` instead of throwing. Calling it before the channel is initialized still throws a `StateError` |
| `StreamChatApi.channel` (`ChannelApi`) | `StreamChatClient.stopWatchingChannel` | `removed` | `stopWatching` was its last endpoint |
| `StreamChatApi`, `StreamChatClient(chatApi:)` | — | `removed` | Every call goes through the generated client. Add interceptors with `chatApiInterceptors` and swap the transport with `httpClientAdapter` |
| `StreamHttpClient`, `StreamHttpClientOptions` | `StreamChatClient(baseURL:, connectTimeout:, receiveTimeout:)` | `removed` | `kDefaultConnectTimeout` and `kDefaultReceiveTimeout` stay. Send extra headers or query parameters from an interceptor in `chatApiInterceptors` |
| `EmptyResponse`, `ErrorResponse` | — | `removed` | No call returns them; a failure is a `StreamChatException` |
| `MemberUpdatePayload(pinned: true).toJson()` / `MemberUpdateType.pinned.name` | `{'pinned': true}` / `'pinned'` | `removed` | Same for `archived`. Or call `pinChannel` / `unpinChannel` / `archiveChannel` / `unarchiveChannel` |
| `StreamChatClient.markChannelRead` / `markThreadRead` / `markAllRead` → `Future<EmptyResponse>` | `Future<Result<MarkReadResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `StreamChatClient.markChannelUnread` / `markChannelUnreadByTimestamp` / `markThreadUnread` → `Future<EmptyResponse>` | `Future<Result<void>>` | `retyped` | Returns a `Result` instead of throwing, and carries no value on success |
| `StreamChatClient.markChannelsDelivered` → `Future<EmptyResponse>` | `Future<Result<MarkDeliveredResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `Channel.markRead` / `markThreadRead` → `Future<EmptyResponse>` | `Future<Result<MarkReadResponse>>` | `retyped` | Returns a `Result` instead of throwing, including when the current user cannot send read events. Calling one before the channel is initialized still throws a `StateError` |
| `Channel.markUnread` / `markUnreadByTimestamp` / `markThreadUnread` → `Future<EmptyResponse>` | `Future<Result<void>>` | `retyped` | Returns a `Result` instead of throwing, including when the current user cannot send read events, and when `markUnread` counts locally and the message is not among the loaded ones. Calling one before the channel is initialized still throws a `StateError` |
| `MarkChannelsDelivered` = `Future<void> Function(Iterable<MessageDelivery>)` | `Future<Result<void>> Function(Iterable<MessageDelivery>)` | `retyped` | The callback `ChannelDeliveryReporter` takes. Return a failure rather than throwing; the reporter keeps the receipts for a later batch |
| `MessageDelivery.toJson` | — | `removed` | `MessageDelivery` is a plain class |
| `MessageDelivery` identity `==` | value `==`, plus `copyWith` | `retyped` | Two instances with the same fields are now equal |
| `StreamChatApi.channel.markRead` / `markUnread` / `markUnreadByTimestamp` | `StreamChatClient.markChannelRead` / `markChannelUnread` / `markChannelUnreadByTimestamp` | `removed` | The endpoints moved to the generated client |
| `StreamChatApi.channel.markThreadRead` / `markThreadUnread` / `markAllRead` / `markChannelsDelivered` | the `StreamChatClient` methods of the same name | `removed` | The endpoints moved to the generated client |
| `StreamChatClient.getUnreadCount` → `Future<GetUnreadCountResponse>` | `Future<Result<GetUnreadCountResponse>>` | `retyped` | Returns a `Result` instead of throwing. The current user's unread counts are still updated on success |
| `GetUnreadCountResponse.fromJson`, `UnreadCountsChannel.fromJson` / `toJson`, `UnreadCountsThread.fromJson` / `toJson`, `UnreadCountsChannelType.fromJson` / `toJson` | — | `removed` | The response and models are plain classes; construct them directly |
| `GetUnreadCountResponse()..totalUnreadCount = …` and its other setters | `GetUnreadCountResponse(duration: …, totalUnreadCount: …, …)` | `retyped` | A plain class with a const constructor and final fields |
| `GetUnreadCountResponse`, `UnreadCountsChannel`, `UnreadCountsThread`, `UnreadCountsChannelType` identity `==` | value `==`, plus `copyWith` | `retyped` | Two instances with the same fields are now equal |
| `GetUnreadCountResponse.duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| `StreamChatApi.user.getUnreadCount` | `StreamChatClient.getUnreadCount` | `removed` | The endpoint moved to the generated client |
| `StreamChatClient.blockUser` → `Future<UserBlockResponse>` | `Future<Result<BlockUserResponse>>` | `retyped` | Returns a `Result` instead of throwing. The blocked user is still added to `OwnUser.blockedUserIds` on success |
| `StreamChatClient.unblockUser` → `Future<EmptyResponse>` | `Future<Result<UnblockUserResponse>>` | `retyped` | Returns a `Result` instead of throwing. The user is still removed from `OwnUser.blockedUserIds` on success |
| `StreamChatClient.queryBlockedUsers` | `StreamChatClient.getBlockedUsers` | `renamed` | Same call; the name of the API's operation |
| `StreamChatClient.queryBlockedUsers` → `Future<BlockedUsersResponse>` | `Future<Result<GetBlockedUsersResponse>>` | `retyped` | Returns a `Result` instead of throwing. `OwnUser.blockedUserIds` is still replaced on success |
| `UserBlockResponse` | `BlockUserResponse` | `renamed` | Same fields: `duration`, `blockedByUserId`, `blockedUserId` and `createdAt` |
| `BlockedUsersResponse` | `GetBlockedUsersResponse` | `renamed` | The name of the API's response. Same fields: `duration` and `blocks` |
| `UserBlockResponse.fromJson`, `BlockedUsersResponse.fromJson`, `UserBlock.fromJson` / `toJson` | — | `removed` | The responses and model are plain classes; construct them directly |
| `UserBlockResponse()..blockedUserId = …`, `BlockedUsersResponse()..blocks = …` and their other setters | `BlockUserResponse(duration: …, blockedUserId: …, …)`, `GetBlockedUsersResponse(duration: …, blocks: …)` | `retyped` | Plain classes with a const constructor and final fields |
| `UserBlockResponse`, `BlockedUsersResponse` identity `==` | value `==`, plus `copyWith` | `retyped` | Two instances with the same fields are now equal |
| `UserBlockResponse.duration`, `BlockedUsersResponse.duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| `UserBlock extends Equatable`, `UserBlock.props` | `UserBlock` (value `==`, `copyWith`) | `removed` | Equality is unchanged; `props` is gone and `UserBlock` is no longer an `Equatable` |
| `UserBlock.blockedUser` (`User?`), `.userId` / `.blockedUserId` (`String?`), `.createdAt` (`DateTime?`) | `User`, `String`, `DateTime` — required in the constructor | `retyped` | The server always sends them; drop any `!`, `?.` or `?? …` |
| `UserBlock.copyWith(user: User?, …)`, keeping a field when passed `null` | `copyWith(user: User, …)` | `retyped` | Every argument is non-nullable, so a call that passed a nullable value no longer compiles; pass the value or leave the argument out |
| `StreamChatApi.user.blockUser` / `unblockUser` / `queryBlockedUsers` | `StreamChatClient.blockUser` / `unblockUser` / `getBlockedUsers` | `removed` | The endpoints moved to the generated client |
| `Moderation.fromJson` / `toJson` | — | `removed` | A plain class; construct it directly |
| `Moderation extends Equatable`, `Moderation.props` | `Moderation` (value `==`, `copyWith`) | `removed` | Equality is unchanged; `props` is gone and `Moderation` is no longer an `Equatable` |
| `ReactionGroup.fromJson` / `toJson` | — | `removed` | A plain class; construct it directly |
| `ReactionGroup extends Equatable`, `ReactionGroup.props` | `ReactionGroup` (value `==`) | `removed` | Equality is unchanged; `props` is gone and `ReactionGroup` is no longer an `Equatable` |
| `Action.fromJson` / `toJson` | — | `removed` | A plain class; construct it directly |
| `Action` identity `==` | value `==`, plus `copyWith` | `retyped` | Two actions with the same fields are now equal, and so are attachments that differ only in holding separate copies of them |
| `Attachment.fromData` / `toData` | — | `removed` | They wrote the offline database's format, which `stream_chat_persistence` now reads and writes itself |
| `Message.fromJson` / `toJson` / `topLevelFields`, `Attachment.fromJson` / `toJson` / `topLevelFields` / `dbSpecificTopLevelFields`, `Draft.fromJson` / `toJson`, `DraftMessage.fromJson` / `toJson` / `topLevelFields` | — | `removed` | The models are plain classes; construct them directly. The client reads messages off the API itself |
| `Message` / `Attachment` / `Draft` / `DraftMessage extends Equatable`, `.props` | the same classes, compared by the same values | `removed` | Equality is unchanged; `props` is gone and they are no longer `Equatable`s |
| `Draft.copyWith` keeping a field passed as `null` | freezed's `copyWith` | `retyped` | `null` clears `channel`, `parentId`, `parentMessage` and `quotedMessage`; the other fields take non-nullable values |
| `MarkGroup` / `MessageMarker` / `OwnMark` / `MessageMark` `.fromJson` / `toJson`, `extends Equatable`, `.props` | the same classes, compared by value | `removed` | Plain classes; construct them directly. `MarkGroup.copyWith` takes non-nullable values; `MessageMarker`, `OwnMark` and `MessageMark` gain `copyWith` |
| `AttachmentFile`, `UploadState`, `MessageState`, `OutgoingState`, `CompletedState`, `FailedState`, `MessageDeleteScope` `.fromJson` / `toJson` | — | `removed` | They no longer have a JSON codec; keep what you need with your own code |
| `Reaction.fromJson` / `toJson` | — | `removed` | A plain class; construct it directly. Messages, events and `sendReaction` still read and write reactions |
| `Reaction extends Equatable`, `Reaction.props` | `Reaction` (value `==`) | `removed` | Equality and `merge` are unchanged; `props` is gone and `Reaction` is no longer an `Equatable` |
| `Location.fromJson` / `toJson` | — | `removed` | A plain class; construct it directly. Messages, channel states and the live location calls still read and write locations |
| `Location extends Equatable`, `Location.props` | `Location` (value `==`) | `removed` | Equality is unchanged; `props` is gone and `Location` is no longer an `Equatable` |
| `StreamChatClient.updateUser` / `updateUsers` → `Future<UpdateUsersResponse>` | `Future<Result<UpdateUsersResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `StreamChatClient.partialUpdateUser` | `StreamChatClient.updateUserPartial` | `renamed` | Same arguments |
| `StreamChatClient.partialUpdateUser` → `Future<UpdateUsersResponse>` | `updateUserPartial` → `Future<Result<UpdateUsersResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `StreamChatClient.partialUpdateUsers` | `StreamChatClient.updateUsersPartial` | `renamed` | Takes `List<UpdateUserPartialRequest>` |
| `StreamChatClient.partialUpdateUsers` → `Future<UpdateUsersResponse>` | `updateUsersPartial` → `Future<Result<UpdateUsersResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `PartialUpdateUserRequest` | `UpdateUserPartialRequest` | `renamed` | Same fields |
| `PartialUpdateUserRequest.toJson` | — | `removed` | `UpdateUserPartialRequest` is a plain class |
| `UpdateUsersResponse.fromJson` | — | `removed` | The response is a plain class; construct it directly |
| `PartialUpdateUserRequest.props` | — | `removed` | No longer an `Equatable`; still compares by value, and gains `copyWith` |
| `UpdateUsersResponse()..users = …` | `UpdateUsersResponse(duration: …, users: …)` | `retyped` | A plain class with a const constructor and final fields |
| `UpdateUsersResponse` identity `==` | value `==`, plus `copyWith` | `retyped` | Two instances with the same fields are now equal |
| `UpdateUsersResponse.duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| `StreamChatApi.user.updateUsers` / `partialUpdateUsers` | `StreamChatClient.updateUsers` / `updateUsersPartial` | `removed` | The endpoints moved to the generated client |
| `StreamChatClient.queryUsers` → `Future<QueryUsersResponse>` | `Future<Result<QueryUsersResponse>>` | `retyped` | Returns a `Result` instead of throwing. The returned users are still stored in `ClientState.users` on success |
| `QueryUsersResponse.fromJson` | — | `removed` | The response is a plain class; construct it directly |
| `QueryUsersResponse.duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| `QueryUsersResponse` identity `==` | value `==`, plus `copyWith` | `retyped` | Two responses with the same fields are now equal |
| `StreamChatClient.getActiveLiveLocations` | `StreamChatClient.getUserLiveLocations` | `renamed` | Same call; the name of the API's operation |
| `StreamChatClient.getActiveLiveLocations` → `Future<GetActiveLiveLocationsResponse>` | `Future<Result<SharedLocationsResponse>>` | `retyped` | Returns a `Result` instead of throwing. The returned locations are still stored in `ClientState.activeLiveLocations` on success |
| `StreamChatClient.updateLiveLocation` → `Future<Location>` | `Future<Result<SharedLocationResponse>>` | `retyped` | Returns a `Result` instead of throwing; the updated location is `response.location` |
| `StreamChatClient.stopLiveLocation` → `Future<Location>` | `Future<Result<SharedLocationResponse>>` | `retyped` | Returns a `Result` instead of throwing; the stopped location is `response.location` |
| `StreamChatClient.updateLiveLocation(createdByDeviceId:)` | — | `removed` | Had no effect |
| `StreamChatClient.stopLiveLocation(createdByDeviceId:)` | — | `removed` | Had no effect |
| `GetActiveLiveLocationsResponse` | `SharedLocationsResponse` | `renamed` | Same fields; the name of the API's response |
| `GetActiveLiveLocationsResponse.fromJson` | — | `removed` | The response is a plain class; construct it directly |
| `GetActiveLiveLocationsResponse.duration` (`String?`) | `SharedLocationsResponse.duration` (`String`) | `retyped` | Always present; drop any `!` or `?? ''` |
| `StreamChatApi.user` | `StreamChatClient.queryUsers`, `getUserLiveLocations`, `updateLiveLocation`, `stopLiveLocation` | `removed` | The endpoints moved to the generated client |
| `StreamChatState.currentUser` / `currentUserStream` (`User?` / `Stream<User?>`) | `OwnUser?` / `Stream<OwnUser?>` | `retyped` | Same value as `client.state.currentUser`; readers compile unchanged |
| `StreamChatCoreState.currentUser` / `currentUserStream` (`User?` / `Stream<User?>`) | `OwnUser?` / `Stream<OwnUser?>` | `retyped` | Same value as `client.state.currentUser`; readers compile unchanged |
| `ChannelModel.extraData` / `Member.extraData` | `ChannelModel.custom` / `Member.custom` | `renamed` | The wire's name for it; also the constructor and `copyWith` arguments |
| `Channel.extraData` / `Channel.extraDataStream` / `Channel(…, extraData:)` / `StreamChatClient.channel(…, extraData:)` | `Channel.custom` / `Channel.customStream` / `data: CreateChannelData(custom: …)` | `renamed` | Follows `ChannelModel.custom`; the setter is renamed too |
| `channel.extraData['disabled']` / `['hidden']` / `['muted']` / `['blocked']` / `['truncated_at']` / `['truncated_by']` / `['auto_translation_enabled']` / `['auto_translation_language']` | `ChannelModel.disabled` / `hidden` / `muted` / `blocked` / `truncatedAt` / `truncatedBy` / `autoTranslationEnabled` / `autoTranslationLanguage` | `retyped` | Fields now, not custom data; `copyWith(custom:)` no longer sets them |
| `member.extraData['notifications_muted']` / `['status']` / `['ban_from_future_channels']` / `['future_channel_ban_expires']` / `['deleted_at']` | `Member.notificationsMuted` / `status` / `banFromFutureChannels` / `futureChannelBanExpires` / `deletedAt` | `retyped` | Fields now, not custom data; `copyWith(custom:)` no longer sets them |
| `ChannelModel.custom` / `Member.custom` entry named like one of the model's own fields | the same entry, as custom data | `retyped` | Kept as the API returns it; it cannot overwrite the field |
| `User.extraData` / `OwnUser.extraData` | `User.custom` / `OwnUser.custom` | `renamed` | The wire's name for it; also the constructor and `copyWith` arguments |
| `User.name` (`String`, the id when the user has none) | `User.nameOrId` | `retyped` | `User.name` is a `String?` that is null when the user has none. Use `nameOrId` wherever a user is named by text, and `name` where a missing name matters, such as initials |
| `User.image` (`null` for an empty image URL) | `User.image` | `retyped` | Returns `''` as given; check `image?.isNotEmpty` where an empty URL means no image |
| `user.extraData['name']` / `['image']` / `['deactivated_at']` / `['deleted_at']` / `['shadow_banned']` | `User.name` / `image` / `deactivatedAt` / `deletedAt` / `shadowBanned` | `retyped` | Fields now, not custom data; `copyWith(custom:)` no longer sets them |
| `OwnUser.blockedUserIds` | `User.blockedUserIds` | `moved` | Still on `OwnUser`. Empty for anyone but the current user |
| `OwnUser.fromUser(user)` reading devices, mutes, unread counts, push preferences and privacy settings out of `user.extraData` | — | `removed` | A `User` no longer carries them; they are left at their defaults |
| `User.custom` entry named like one of the user's own fields | the same entry, as custom data | `retyped` | Kept as the API returns it; `toJson` leaves it out so it cannot overwrite the field |
| `MessageType.rawType` / `AttachmentType.rawType` / `PushLevel.rawType` / `ChatPreferenceLevel.rawType` / `ChatLevel.rawType` / `CallLevel.rawType` / `RoleType.rawType`, `ModerationAction.action`, `ChannelCapability.capability` | the value itself | `removed` | Each is a `String`, so use it directly: `message.type.rawType` becomes `message.type` |
| `StreamChatClient.createReminder` / `.updateReminder` / `.queryReminders` → `Future<CreateReminderResponse>` and the like | `Future<Result<CreateReminderResponse>>` and the like | `retyped` | Return a `Result` instead of throwing; the same holds for `Channel.createReminder` and `.updateReminder` |
| `StreamChatClient.deleteReminder` / `Channel.deleteReminder` → `Future<EmptyResponse>` | `Future<Result<DeleteReminderResponse>>` | `retyped` | A new response carrying `duration` |
| `queryReminders(pagination: PaginationParams(limit: l, next: n))` | `queryReminders(limit: l, next: n)` | `retyped` | `limit` is still 10 when omitted. Pass a response's `prev` as `prev` to page backwards. The other `PaginationParams` fields never had an effect on this query |
| `CreateReminderResponse()..reminder = …`, `UpdateReminderResponse()..reminder = …`, `QueryRemindersResponse()..reminders = …` and their other setters | `CreateReminderResponse(duration: …, reminder: …)` and the like | `retyped` | The responses are plain classes with a const constructor and final fields |
| `CreateReminderResponse.fromJson`, `UpdateReminderResponse.fromJson`, `QueryRemindersResponse.fromJson` | — | `removed` | Construct the responses directly |
| reminder responses' `duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| reminder responses' identity `==` | value `==`, plus `copyWith` | `retyped` | Two responses with the same fields are now equal |
| `MessageReminderResponse` | — | `removed` | The shared base class of the create and update responses |
| `MessageReminder.fromJson` / `toJson` | — | `removed` | A plain class; construct it directly. Messages and events still read reminders |
| `MessageReminder extends Equatable`, `MessageReminder.props` | `MessageReminder` (value `==`) | `removed` | Equality and `merge` are unchanged; `props` is gone and `MessageReminder` is no longer an `Equatable` |
| `Location.copyWith` / `MessageReminder.copyWith` / `Reaction.copyWith` / `ReactionGroup.copyWith` keeping a field passed as `null` | `copyWith` that clears a field passed as `null` | `retyped` | `null` clears a nullable field and resets `createdAt`, `updatedAt`, `firstReactionAt` and `lastReactionAt` to now; `MessageReminder.remindAt` already cleared |
| `AttachmentTranscript.fromJson` / `toJson`, `TranscriptLanguage.fromJson` / `toJson` | — | `removed` | Plain classes; construct them directly. `Attachment.fromJson` and `toJson` still read and write a recording's transcript |
| `AttachmentTranscript` / `TranscriptLanguage extends Equatable`, `props` | value `==`, plus `copyWith` | `removed` | Equality is unchanged; `props` is gone and neither is an `Equatable` |
| `StreamChatClient.transcribeMessage` / `Channel.transcribeMessage` → `Future<TranscribeMessageResponse>` | `Future<Result<TranscribeMessageResponse>>` | `retyped` | Returns a `Result` instead of throwing. `Channel.transcribeMessage` still puts the message back when the request fails |
| `TranscribeMessageResponse()..message = …` and its other setters | `TranscribeMessageResponse(duration: …, message: …)` | `retyped` | A plain class with a const constructor and final fields, compared by value, with `copyWith` |
| `TranscribeMessageResponse.fromJson` | — | `removed` | Construct the response directly |
| `TranscribeMessageResponse.duration` (`String?`) / `message` (`Message?`) | `String` / `Message` | `retyped` | Always present; drop any `!`, `?.` or null check |
| `StreamChatApi.message.transcribeMessage` | `StreamChatClient.transcribeMessage` | `removed` | The endpoint moved to the generated client |
| `StreamChatApi.reminders` (`RemindersApi`) | `StreamChatClient` reminder methods | `removed` | The endpoints moved to the generated client |
| `Message.extraData` / `Attachment.extraData` / `Reaction.extraData` / `DraftMessage.extraData` | `Message.custom` / `Attachment.custom` / `Reaction.custom` / `DraftMessage.custom` | `renamed` | The wire's name for it; also the constructor and `copyWith` arguments |
| `Channel.sendStaticLocation(extraData: …)` / `startLiveLocationSharing(extraData: …)` | `sendStaticLocation(custom: …)` / `startLiveLocationSharing(custom: …)` | `renamed` | The message's custom data |
| `message.extraData['cid']` / `['html']` / `['mml']` / `['deleted_reply_count']` | `Message.cid` / `html` / `mml` / `deletedReplyCount` | `retyped` | Fields now, not custom data; an edit sends the markup, so the message keeps it |
| `attachment.extraData['giphy']` | `Attachment.giphy`, a `GiphyImages` | `retyped` | A typed field now, not custom data: `giphy.fixedHeight.url` for `extraData['giphy']['fixed_height']['url']` |
| `Message.custom` / `Attachment.custom` / `Reaction.custom` / `DraftMessage.custom` entry named like one of the model's own fields | the same entry, as custom data | `retyped` | Kept as the API returns it; left out when the model is sent, so it cannot overwrite the field |
| `Reaction.topLevelFields` | — | `removed` | It listed the JSON keys of a model that no longer has JSON |
| `StreamChatClient.queryThreads` / `.getThread` / `.createDraft` / `.getDraft` / `.queryDrafts` → `Future<QueryThreadsResponse>` and the like | `Future<Result<QueryThreadsResponse>>` and the like | `retyped` | Return a `Result` instead of throwing; the same holds for `Channel.createDraft` and `.getDraft` |
| `StreamChatClient.partialUpdateThread` → `Future<UpdateThreadResponse>` | `StreamChatClient.updateThreadPartial` → `Future<Result<UpdateThreadPartialResponse>>` | `renamed` | Named after the API's operation, like `updateChannelPartial` and `updateMemberPartial` |
| `UpdateThreadResponse` | `UpdateThreadPartialResponse` | `renamed` | The response of `updateThreadPartial` |
| `StreamChatClient.deleteDraft` / `Channel.deleteDraft` → `Future<EmptyResponse>` | `Future<Result<void>>` | `retyped` | Carries no value on success |
| `queryThreads(pagination: PaginationParams(limit: l, next: n))` | `queryThreads(limit: l, next: n)` | `retyped` | `limit` is still 10 when omitted. Pass a response's `prev` as `prev` to page backwards. The other `PaginationParams` fields never had an effect on this query |
| `queryDrafts(pagination: PaginationParams(limit: l, next: n))` | `queryDrafts(limit: l, next: n)` | `retyped` | Pass a response's `prev` as `prev` to page backwards. The other `PaginationParams` fields never had an effect on this query |
| `QueryThreadsResponse()..threads = …`, `GetThreadResponse()..thread = …`, `CreateDraftResponse()..draft = …`, `GetDraftResponse()..draft = …`, `QueryDraftsResponse()..drafts = …` and their other setters | `QueryThreadsResponse(duration: …, threads: …)` and the like | `retyped` | The responses are plain classes with a const constructor and final fields |
| `QueryThreadsResponse.fromJson`, `GetThreadResponse.fromJson`, `UpdateThreadResponse.fromJson`, `CreateDraftResponse.fromJson`, `GetDraftResponse.fromJson`, `QueryDraftsResponse.fromJson` | — | `removed` | Construct the responses directly |
| thread and draft responses' `duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| thread and draft responses' identity `==` | value `==`, plus `copyWith` | `retyped` | Two responses with the same fields are now equal |
| `DraftResponse` | — | `removed` | The shared base class of the create and get draft responses |
| `Thread.fromJson` / `toJson`, `ThreadParticipant.fromJson` / `toJson` | — | `removed` | Plain classes; construct them directly. Events still read threads |
| `Thread extends Equatable`, `ThreadParticipant extends Equatable`, their `props` | `Thread`, `ThreadParticipant` (value `==`) | `removed` | `Thread.merge` is unchanged; `Thread` equality now includes `custom` |
| `Thread.copyWith` / `ThreadParticipant.copyWith` keeping a field passed as `null` | `copyWith` that clears a field passed as `null` | `retyped` | `null` clears a nullable field and re-applies the constructor default of `Thread.createdAt` and `updatedAt`; `Thread.draft` already cleared |
| `Thread.copyWith(channelCid: String?, …)` / `ThreadParticipant.copyWith(channelCid: String?, …)` | `copyWith(channelCid: String, …)` | `retyped` | `Thread`'s `channelCid`, `parentMessageId`, `createdByUserId`, `replyCount`, `participantCount`, `threadParticipants`, `latestReplies` and `custom`, and `ThreadParticipant`'s `channelCid`, `createdAt` and `lastReadAt`, are non-nullable, so a call that passed a nullable value no longer compiles; pass the value or leave the argument out |
| `Thread.extraData` | `Thread.custom` | `renamed` | The wire's name for it; also the constructor and `copyWith` arguments |
| `Thread.custom` entry named like one of the thread's own fields | the same entry, as custom data | `retyped` | Kept as the API returns it |
| `Thread.topLevelFields` | — | `removed` | It listed the JSON keys of a model that no longer has JSON |
| `ThreadOptions.toJson`, `ThreadOptions extends Equatable`, `ThreadOptions.props` | `ThreadOptions` (value `==`, plus `copyWith`) | `removed` | Only the client reads the options |
| `StreamChatApi.threads` (`ThreadsApi`), `StreamChatApi.message.createDraft` / `.getDraft` / `.deleteDraft` / `.queryDrafts` | `StreamChatClient` thread and draft methods | `removed` | The endpoints moved to the generated client |
| `StreamChatClient.sendReaction` / `Channel.sendReaction` → `Future<SendReactionResponse>` | `Future<Result<SendReactionResponse>>` | `retyped` | Returns a `Result` instead of throwing. `Channel.sendReaction` still takes the reaction back off the message when sending fails |
| `StreamChatClient.deleteReaction` / `Channel.deleteReaction` → `Future<EmptyResponse>` | `Future<Result<DeleteReactionResponse>>` | `retyped` | A new response carrying the message and the removed reaction |
| `getReactions(id, pagination: PaginationParams(limit: l, offset: o))` → `Future<QueryReactionsResponse>` | `getReactions(id, limit: l, offset: o)` → `Future<Result<GetReactionsResponse>>` | `retyped` | On `StreamChatClient` and `Channel`. A new response carrying the reactions. The other `PaginationParams` fields never had an effect on this call |
| `queryReactions(id, pagination: PaginationParams(limit: l, next: n))` | `queryReactions(id, limit: l, next: n)` | `retyped` | Returns a `Result`. Pass a response's `prev` as `prev` to page backwards. The other `PaginationParams` fields never had an effect on this query |
| `SendReactionResponse()..reaction = …`, `QueryReactionsResponse()..reactions = …` and their other setters | `SendReactionResponse(duration: …, message: …, reaction: …)` and the like | `retyped` | The responses are plain classes with a const constructor and final fields; `SendReactionResponse` no longer extends `MessageResponse` |
| `SendReactionResponse.fromJson`, `QueryReactionsResponse.fromJson` | — | `removed` | Construct the responses directly |
| `SendReactionResponse.duration` / `QueryReactionsResponse.duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| `SendReactionResponse` / `QueryReactionsResponse` identity `==` | value `==`, plus `copyWith` | `retyped` | Two responses with the same fields are now equal |
| `StreamChatApi.message.sendReaction` / `.deleteReaction` / `.getReactions` / `.queryReactions` | the `StreamChatClient` methods | `removed` | The endpoints moved to the generated client |
| `StreamChatClient.getMessage` → `Future<GetMessageResponse>` | `Future<Result<GetMessageResponse>>` | `retyped` | Returns a `Result` instead of throwing. `GetMessageResponse.channel` is non-nullable; drop any `?.` or `!` on it |
| `getMessagesById(…)` → `Future<GetMessagesByIdResponse>` | `getManyMessages(…)` → `Future<Result<GetManyMessagesResponse>>` | `renamed` | On `StreamChatClient` and `Channel`, same arguments. A message that does not exist or cannot be shown is left out of the response |
| `getReplies(parentId, options: PaginationParams(limit: l, lessThan: id))` → `Future<QueryRepliesResponse>` | `getReplies(parentId, limit: l, idLt: id)` → `Future<Result<GetRepliesResponse>>` | `retyped` | On `StreamChatClient` and `Channel`. `limit` is required: a call that passed no `PaginationParams` got up to 100 replies and now has to pick a limit. The reply ids are `idLt`, `idLte`, `idGt`, `idGte` and `idAround`, for `PaginationParams`' `lessThan`, `lessThanOrEqual`, `greaterThan`, `greaterThanOrEqual` and `idAround`. The date and offset fields of `PaginationParams` never changed which replies came back; `Channel.getReplies` with `createdAtAround` only cleared the thread before adding the page |
| `translateMessage(id, 'fr')` → `Future<TranslateMessageResponse>` | `translateMessage(id, TranslationLanguage.fr)` → `Future<Result<TranslateMessageResponse>>` | `retyped` | On `StreamChatClient` and `Channel`. Wrap a language code held as a string: `TranslationLanguage(code)` |
| `search(filter, paginationParams: PaginationParams(limit: l, next: n))` → `Future<SearchMessagesResponse>` | `search(filter, limit: l, next: n)` → `Future<Result<SearchMessagesResponse>>` | `retyped` | On `StreamChatClient` and `Channel`; `offset` is an argument too. The other `PaginationParams` fields never had an effect on search |
| `SearchMessagesResponse.results` (`List<GetMessageResponse>`) | `List<SearchMessageResult>` | `retyped` | Each result carries `message` and `channel`, as before |
| `GetMessageResponse()..message = …`, `TranslateMessageResponse()..message = …`, `SearchMessagesResponse()..results = …` and their other setters | `GetMessageResponse(duration: …, message: …, channel: …)` and the like | `retyped` | The responses are plain classes with a const constructor and final fields; `GetMessageResponse` and `TranslateMessageResponse` no longer extend `MessageResponse` |
| `GetMessageResponse.fromJson`, `TranslateMessageResponse.fromJson`, `SearchMessagesResponse.fromJson`, `QueryRepliesResponse`, `GetMessagesByIdResponse` | — | `removed` | Construct the new responses directly |
| `GetMessageResponse.duration` / `TranslateMessageResponse.duration` / `SearchMessagesResponse.duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| `GetMessageResponse` / `TranslateMessageResponse` / `SearchMessagesResponse` identity `==` | value `==`, plus `copyWith` | `retyped` | Two responses with the same fields are now equal |
| `StreamChannel.getMessage(id)` → `Future<Message>` | `Future<Result<Message>>` | `retyped` | A message that does not exist is a `Failure` carrying a `StreamClientException`, where v10 threw a `StateError` |
| `StreamChannel.getReplies(parentId)` → `Future<void>` | `Future<Result<void>>` | `retyped` | Returns the failure instead of throwing |
| `StreamMessageSearchListController` (`PagedValueNotifier<String, GetMessageResponse>`), `StreamMessageSearchListView`, `StreamMessageSearchListViewIndexedWidgetBuilder`, `defaultMessageSearchListViewSeparatorBuilder`, `MessageSearchItemTapCallback`, `MessageSearchItemBuilder` | the same, over `SearchMessageResult` | `retyped` | |
| `StreamMessageSearchListTile.messageResponse`, `MessageSearchListTileTitle.messageResponse` | `searchResult` | `renamed` | Also in `StreamMessageSearchListTile.copyWith` |
| `StreamChatApi.message.getMessage` / `.getMessagesById` / `.getReplies` / `.translateMessage`, `StreamChatApi.general.searchMessages` | the `StreamChatClient` methods | `removed` | The endpoints moved to the generated client |
| `client.sendAction(channelId, channelType, messageId, formData)` → `Future<SendActionResponse>` | `client.sendAction(messageId, formData)` → `Future<Result<SendActionResponse>>` | `retyped` | Drop the channel id and type. `formData` is a `Map<String, String>` |
| `channel.sendAction(message, formData)` → `Future<SendActionResponse>` | `Future<Result<SendActionResponse>>` | `retyped` | `formData` is a `Map<String, String>` |
| `SendActionResponse()..message = …` and its other setters | `SendActionResponse(duration: …, message: …)` | `retyped` | A plain class with a const constructor and final fields |
| `SendActionResponse.fromJson` | — | `removed` | Construct the response directly |
| `SendActionResponse.duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| `SendActionResponse` identity `==` | value `==`, plus `copyWith` | `retyped` | Two responses with the same fields are now equal |
| `StreamChatApi.message.sendAction` | `StreamChatClient.sendAction` | `removed` | The endpoint moved to the generated client |
| `sendMessage(…)` → `Future<SendMessageResponse>` | `Future<Result<SendMessageResponse>>` | `retyped` | On `StreamChatClient` and `Channel`, same arguments. `Channel.sendMessage` keeps the optimistic update and the retry of a failed message; a failure is returned instead of thrown |
| `updateMessage(…)` → `Future<UpdateMessageResponse>` | `Future<Result<UpdateMessageResponse>>` | `retyped` | On `StreamChatClient` and `Channel`, same arguments |
| `partialUpdateMessage(…)` → `Future<UpdateMessageResponse>` | `updateMessagePartial(…)` → `Future<Result<UpdateMessagePartialResponse>>` | `renamed` | On `StreamChatClient` and `Channel`, same arguments. `UpdateMessagePartialResponse.message` is nullable |
| `pinMessage(…)` / `unpinMessage(…)` → `Future<UpdateMessageResponse>` | `Future<Result<UpdateMessagePartialResponse>>` | `retyped` | On `StreamChatClient` and `Channel`, same arguments. `UpdateMessagePartialResponse.message` is nullable |
| `deleteMessage(…)` / `deleteMessageForMe(…)` → `Future<EmptyResponse>` | `Future<Result<DeleteMessageResponse>>` | `retyped` | On `StreamChatClient` and `Channel`. A new response carrying the message the delete applied to; `Channel` deleting a message that was never sent answers one with a `0ms` duration |
| `Channel.sendStaticLocation` / `startLiveLocationSharing` → `Future<SendMessageResponse>` | `Future<Result<SendMessageResponse>>` | `retyped` | Same arguments |
| `Channel.retryMessage` → `Future<Object>` | `Future<Result<Object>>` | `retyped` | The retried call's `Result`. A message that is neither failed nor bounced still throws a `StateError` |
| `SendMessageResponse()..message = …`, `UpdateMessageResponse()..message = …` | `SendMessageResponse(duration: …, message: …)` and the like | `retyped` | Plain classes with a const constructor and final fields |
| `SendMessageResponse.fromJson`, `UpdateMessageResponse.fromJson`, `MessageResponse` | — | `removed` | Construct the responses directly; they no longer share a base class |
| `SendMessageResponse.duration` / `UpdateMessageResponse.duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| `SendMessageResponse` / `UpdateMessageResponse` identity `==` | value `==`, plus `copyWith` | `retyped` | Two responses with the same fields are now equal |
| `sendMessageMark(…)` / `queryMessageMarks(…)` → `Future<SendMessageMarkResponse>` / `Future<QueryMessageMarksResponse>` | `Future<Result<SendMessageMarkResponse>>` / `Future<Result<QueryMessageMarksResponse>>` | `retyped` | On `StreamChatClient`, same arguments. `Channel.markMessage` and `Channel.queryMessageMarks` return a `Result` the same way, and a failed `markMessage` can be retried. The two responses no longer decode JSON; build them with their constructors |
| `StreamChatApi.message`, `MessageApi` | the `StreamChatClient` methods | `removed` | Every message endpoint moved to the generated client |
| `StreamChatClient.sendEvent(channelId, channelType, Event)` → `Future<EmptyResponse>` | `sendEvent(channelId, channelType, type: …, parentId: …, custom: …)` → `Future<Result<EventResponse>>` | `retyped` | Returns a `Result` instead of throwing. The event's `type`, `parentId` and `extraData` become arguments; `extraData` is passed as `custom` |
| `Channel.sendEvent(Event)` → `Future<EmptyResponse>` | `sendEvent(type: …, parentId: …, custom: …)` → `Future<Result<EventResponse>>` | `retyped` | Returns a `Result` instead of throwing. Calling it before the channel is initialized still throws a `StateError`. The event's `type`, `parentId` and `extraData` become arguments; `extraData` is passed as `custom` |
| `Channel.startTyping` / `stopTyping` / `keyStroke` → `Future<void>` | `Future<Result<void>>` | `retyped` | Returns a `Result` instead of throwing. Same arguments. A success when typing events are disabled and nothing is sent |
| `Channel.stopAIResponse` → `Future<EmptyResponse>` | `Future<Result<void>>` | `retyped` | Returns a `Result` instead of throwing. Calling it before the channel is initialized still throws a `StateError` |
| `KeyStrokeHandler.onStartTyping` / `onStopTyping` → `Future<void> Function([String?])` | `Future<Result<void>> Function([String?])` | `retyped` | Return a failure rather than throwing; calling the handler returns `Future<Result<void>>` with the failure of its typing start or stop |
| `ChannelPushPreference.toJson` | — | `removed` | It only decodes; `fromJson` stays. `Event` itself is removed — see [Real-time Events](#real-time-events) |
| `Read.fromJson` / `toJson`, `Read extends Equatable`, `Read.props` | `Read` (value `==`) | `removed` | A plain class; construct it directly. Equality is unchanged |
| `Read.copyWith` keeping a field passed as `null` | freezed's `copyWith` | `retyped` | `null` clears `lastReadMessageId`, `lastDeliveredAt` and `lastDeliveredMessageId`, and resets `unreadMessages` to zero |
| `ScheduledMessageFailure extends Equatable`, `.props` | the same classes, compared by value | `removed` | Equality is unchanged |
| `StreamChatApi.channel.sendEvent` | `StreamChatClient.sendEvent` | `removed` | The endpoint moved to the generated client |
| `StreamChatClient.queryChannel` / `watchChannel` / `createChannel` → `Future<ChannelState>` | `Future<Result<ChannelStateResponse>>` | `retyped` | Returns a `Result` instead of throwing; read the state off `.channelState` |
| `Channel.query` / `watch` / `create` → `Future<ChannelState>` | `Future<Result<ChannelStateResponse>>` | `retyped` | Returns a `Result` instead of throwing; read the state off `.channelState`. A state read from the offline storage answers with a `0ms` duration |
| `ChannelStateResponse` (the channel, messages, members and the rest at the root) | `ChannelStateResponse(duration: …, channelState: …)` | `retyped` | Wraps the `ChannelState` the call answered |
| `StreamChatClient.queryChannelsOnline` → `Future<List<Channel>>` | `Future<Result<List<Channel>>>` | `retyped` | Returns a `Result` instead of throwing. Calling it with no connected user still throws a `StateError` |
| `StreamChatClient.updateChannel` / `Channel.update` → `Future<UpdateChannelResponse>` | `Future<Result<UpdateChannelResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `StreamChatClient.acceptChannelInvite` / `rejectChannelInvite` / `addChannelMembers` / `removeChannelMembers` / `inviteChannelMembers` → `Future<AcceptInviteResponse>` and the like | `Future<Result<UpdateChannelResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `Channel.acceptInvite` / `rejectInvite` / `addMembers` / `removeMembers` / `inviteMembers` → `Future<AcceptInviteResponse>` and the like | `Future<Result<UpdateChannelResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `AcceptInviteResponse`, `RejectInviteResponse`, `AddMembersResponse`, `RemoveMembersResponse`, `InviteMembersResponse` | `UpdateChannelResponse` | `removed` | The invite and member calls share one response |
| `UpdateChannelResponse.channel` (`ChannelModel`) | `UpdateChannelResponse.channel` (`ChannelModel?`) | `retyped` | Nullable, as the API declares it |
| `UpdateChannelResponse.members` (`List<Member>?`) | `UpdateChannelResponse.members` (`List<Member>`) | `retyped` | Always present; drop any `?.` or `?? []` |
| `StreamChatClient.truncateChannel` / `Channel.truncate` → `Future<EmptyResponse>` | `Future<Result<TruncateChannelResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `StreamChatClient.queryMembers` / `Channel.queryMembers` → `Future<QueryMembersResponse>` | `Future<Result<QueryMembersResponse>>` | `retyped` | Returns a `Result` instead of throwing |
| `QueryChannelsResponse.duration` / `QueryMembersResponse.duration` / `UpdateChannelResponse.duration` / `ChannelStateResponse.duration` (`String?`) | `String` | `retyped` | Always present; drop any `!` or `?? ''` |
| `QueryChannelsResponse.fromJson`, `QueryMembersResponse.fromJson`, `UpdateChannelResponse.fromJson`, `ChannelStateResponse.fromJson` | — | `removed` | The responses are plain classes; construct them directly |
| `QueryChannelsResponse()..channels = …` and the other setters of the channel and member responses | `QueryChannelsResponse(duration: …, channels: …)` and the like | `retyped` | Plain classes with a const constructor and final fields. A `ChatPersistenceClient` answering `queryChannelStates` builds one with `duration: '0ms'` |
| `QueryChannelsResponse` / `QueryMembersResponse` / `UpdateChannelResponse` / `ChannelStateResponse` identity `==` | value `==`, plus `copyWith` | `retyped` | Two responses with the same fields are now equal |
| `ChannelState.fromJson` / `.toJson`, `ChannelModel.fromJson` / `.toJson`, `Member.fromJson` / `.toJson`, `PredefinedFilter.fromJson` | — | `removed` | The models are plain classes; construct them directly. The events and models that embed them still decode from the same keys |
| `ChannelConfig.fromJson` / `.toJson` | — | `removed` | A plain class; construct it directly |
| `ChannelModel.topLevelFields` | — | `removed` | It listed the JSON keys of a model that no longer has JSON |
| `ChannelState.copyWith` / `ChannelModel.copyWith` / `Member.copyWith` keeping a field passed as `null` | clearing it | `retyped` | `null` clears a nullable field and gives `createdAt`, `updatedAt`, `ChannelModel.config` and `Member.userId` their default again. Leave an argument out to keep its value, or pass `x ?? model.x` |
| `ChannelState` / `ChannelModel` / `ChannelConfig` / `PredefinedFilter` identity `==`, `Member` `Equatable` `==` and `props` | value `==` | `retyped` | `Member.props` is removed |
| `ChannelModel(ownCapabilities: List<String>?)` / `copyWith(ownCapabilities:)` | `List<ChannelCapability>?` | `retyped` | Pass `ChannelCapability.sendMessage` and the like, or `ChannelCapability('…')` |
| `Member.copyWith(role:)` | — | `removed` | It was ignored; set `channelRole` |
| `member.extraData['role']`, `channel.extraData['hide_messages_before']` / `['mute_expires_at']` | — | `removed` | No longer kept in `custom` |
| `StreamChannel.queryBeforeMessage` / `queryAfterMessage` → `Future<ChannelState>` | `Future<Result<ChannelState>>` | `retyped` | `stream_chat_flutter_core`. Returns a `Result` instead of throwing |
| `StreamChannel.loadChannelAtMessage` / `loadChannelAtTimestamp` / `reloadChannel` / `queryMembersAndWatchers` → `Future<void>` | `Future<Result<void>>` | `retyped` | `stream_chat_flutter_core`. Returns a `Result` instead of throwing |
| `StreamChannel.queryMembers` → `Future<List<Member>>` | `Future<Result<List<Member>>>` | `retyped` | `stream_chat_flutter_core`. Returns a `Result` instead of throwing |
| `StreamChannelListController.getChannel` → `Future<Channel>`, `leaveChannel` → `Future<void>` | `Future<Result<Channel>>` / `Future<Result<UpdateChannelResponse>>` | `retyped` | `stream_chat_flutter_core`. Returns a `Result` instead of throwing |
| `StreamChatApi.channel.queryChannel` / `queryChannels` / `updateChannel` / `acceptChannelInvite` / `rejectChannelInvite` / `inviteChannelMembers` / `addMembers` / `removeMembers` / `truncateChannel`, `StreamChatApi.general.queryMembers` | the `StreamChatClient` methods | `removed` | The endpoints moved to the generated client |
| `Channel(…, custom: …, name: …, image: …)` / `StreamChatClient.channel(…, custom: …)` | `data: CreateChannelData(…)` | `retyped` | `members`, `invites`, `team`, `frozen` and `disabled` are fields; `name`, `image` and everything else go in its `custom` |
| `queryChannel` / `watchChannel` / `createChannel(channelData: Map)` | `channelData: CreateChannelData` | `retyped` | Same fields as the constructor's `data` |
| `StreamChatClient.updateChannel(…, Map data)` / `Channel.update(Map channelData)` | `UpdateChannelData` | `retyped` | Same fields as `CreateChannelData` |
| `'members'` / `'invites'` entries of the channel data: a user id or `{'user_id': …, 'channel_role': …}` | `ChannelMemberData(userId: …, channelRole: …, custom: …)` | `retyped` | |
| `'filter_tags'` / `'config_overrides'` / `'auto_translation_*'` entries of the channel data | — | `removed` | Not settable through the channel data any more |
| `addChannelMembers` / `inviteChannelMembers` / `Channel.addMembers` / `Channel.inviteMembers(List<String>)` | `List<ChannelMemberData>` | `retyped` | Wrap each id: `ChannelMemberData(userId: id)`; a role and custom data can be set too |
| _(new)_ | `ChannelState.merge` | `added` | Folds a newer state of the channel in, keeping the fields it leaves out |
| `ChannelClientState.truncate()` (empties the loaded messages) | `ChannelClientState.clearMessages()` | `moved` | `truncate({DateTime? truncatedAt})` now removes only what was sent before the truncation time |
| — | `ChatPersistenceClient.truncateChannel(cid, {truncatedAt})` | `added` | Abstract: a custom persistence client must implement it |
| `MessageState.sending` / `MessageState.updating` (constants) | `MessageState.sending()` / `MessageState.updating()` | `retyped` | Factories taking `skipPush` and `skipEnrichUrl`; no longer usable in a `const` expression |
| — | `ChatPersistenceClient.settleInterruptedRequests()` | `added` | Abstract: a custom persistence client must implement it |
| — | `OutgoingState.partialUpdating` / `MessageState.partialUpdating(...)` | `added` | The state of a partial update, such as a pin, while it runs. An exhaustive `switch` over `OutgoingState` needs the new case |
| `OutgoingState.when(sending: () => …, updating: () => …)` | `when(sending: (skipPush, skipEnrichUrl) => …, updating: (skipPush, skipEnrichUrl) => …, partialUpdating: (set, unset, skipEnrichUrl) => …)` | `retyped` | Also `whenOrNull` and `maybeWhen`; `map`, `mapOrNull` and `maybeMap` take a `partialUpdating` callback |
| `Event` | `ChatEvent` and one class per event type: `MessageNewEvent`, `TypingStartEvent`, … | `removed` | [Real-time Events](#real-time-events) names the class of each type. A custom or unknown type arrives as an `UnknownEvent` |
| `Event.fromJson`, `Event.topLevelFields` | — | `removed` | Construct the event's class directly |
| `Event.copyWith` | `copyWith` on the event's class | `moved` | |
| `Event.message` / `.channel` / `.user` / `.reaction` / `.member` / … (all nullable) | the same field on the event's class | `moved` | Only on the classes whose type carries it, and non-nullable where the type always does: `MessageNewEvent.message` is a `Message`, so drop the `!` |
| `Event.extraData` | `ChatEvent.custom` | `renamed` | Holds only the custom data the event was sent with. Keys `Event` had no field for, such as `team`, `clear_history` and `thread_id`, are no longer in it |
| `Event.userId` | `event.user?.id`; `userId` on the reminder events | `moved` | |
| `Event.connectionId`, `Event.channelLastMessageAt` | — | `removed` | Only `HealthCheckEvent` carries `connectionId`; no event carries `channelLastMessageAt` |
| `EventType.pollCreated`, and listening for it (`on(EventType.pollCreated)`) | `MessageNewEvent` whose `message.poll` is set | `removed` | No event of type `poll.created` is delivered; a new poll arrives with its message |
| `event.isFromUser(userId: id)` (`EventExtension`) | `event is HasUser && event.user?.id == id` | `removed` | |
| `StreamChatClient.on([String…])` / `Channel.on([String…])` → `Stream<Event>` | `on<T extends ChatEvent>([String…])` → `Stream<T>` | `retyped` | `on(EventType.messageNew)` still compiles and emits `ChatEvent`s; `on<MessageNewEvent>()` emits `MessageNewEvent`s. Both filters combine |
| `StreamChatClient.eventStream` (`Stream<Event>`) | `Stream<ChatEvent>` | `retyped` | |
| `StreamChatClient.handleEvent(Event)` | `handleEvent(ChatEvent)` | `retyped` | The user of a local event (`isLocal`, the default) is no longer stored in `ClientState.users`; pass `isLocal: false` for one that should be |
| `ChannelClientState.typingEvents` / `typingEventsStream` (`Map<User, Event>`) | `Map<User, TypingStartEvent>` | `retyped` | Reads such as `parentId` are unchanged |
| `AITypingState` (enum) | `AITypingState` (extension type over `String`) | `retyped` | A `switch` over it needs a default; `.name` and `.values` are gone. `AI_STATE_EXTERNAL_SOURCES` is `checkingExternalSources`, no longer `checkingSources`; `isCheckingSources` matches both |
| `ChatPersistenceClient.updateConnectionInfo(Event)` | `updateConnectionInfo(HealthCheckEvent)` | `retyped` | Store `event.me`. Called once per opened connection, no longer on every health check |
| `ChatPersistenceClient.getConnectionInfo()` → `Future<Event?>` | `Future<OwnUser?>` | `retyped` | Return the stored current user |
| `StreamChatPersistenceClient.updateConnectionInfo` / `getConnectionInfo` | `updateConnectionInfo(HealthCheckEvent)` / `Future<OwnUser?>` | `retyped` | `stream_chat_persistence`. Nothing to do unless you call them yourself; the stored data is unchanged |
| `SyncResponse` | — | `removed` | Only `StreamChatApi.general.sync` returned it. `StreamChatClient.sync` is unchanged |
| `StreamChatApi.general`, `GeneralApi` | `StreamChatClient.sync` | `removed` | `sync` was its last endpoint |
| `EventHandler` (`void Function(Event)`) | `void Function(ChatEvent)` | `retyped` | `stream_chat_flutter_core`. The type of `StreamChatCore.onBackgroundEventReceived`, and of `StreamChat.onBackgroundEventReceived` in `stream_chat_flutter` |
| `eventListener: bool Function(Event)` on `StreamChannelListController`, `StreamDraftListController`, `StreamMessageReminderListController`, `StreamPollVoteListController` and `StreamThreadListController` | `bool Function(ChatEvent)` | `retyped` | `stream_chat_flutter_core` |
| `StreamChannelListEventHandler.onMessageNew(Event, …)` and every other method of the four `Stream*ListEventHandler`s and of `StreamPollVoteEventHandler` | `onMessageNew(MessageNewEvent, …)`: the type of the event handled | `retyped` | `stream_chat_flutter_core`. [Real-time Events](#real-time-events) lists each method's type |
| WebSocket address `wss://<host>/connect`, with the user token in its query | `wss://<host>/api/v2/connect`, with the token only in the connection's first message | `moved` | Add the new path to any proxy, firewall or allow-list that matches the old one |
| — | `EventResponse.event`, `MarkReadResponse.event` | `added` | The event sending an event produced, and the read event a mark-read sent |
| — | `EventType.notificationChannelMutesUpdated` | `added` | `NotificationChannelMutesUpdatedEvent`'s type |
| `StreamChatClient.queryScheduledMessages` / `updateScheduledMessage` / `rescheduleMessage` / `deleteScheduledMessage` / `sendScheduledMessageNow` / `scheduleMessage` → `Future<…Response>` | the same names, returning `Future<Result<…Response>>` | `retyped` | Returns a `Result` instead of throwing. A misuse still throws a `StateError` or `ArgumentError`, such as `scheduleMessage` for a time that isn't in the future |
| `StreamChatClient.loadScheduledMessages` → `Future<ScheduledMessageListState>` | `Future<Result<ScheduledMessageListState>>` | `retyped` | Returns a `Result` instead of throwing |
| `StreamChatClient.resendScheduledMessage` → `Future<ScheduledMessage?>` | `Future<Result<ScheduledMessage?>>` | `retyped` | Returns a `Result` instead of throwing; a misuse still throws a `StateError` |
| `Channel.scheduleMessage` → `Future<ScheduleMessageResponse>` | `Future<Result<ScheduleMessageResponse>>` | `retyped` | Returns a `Result` instead of throwing. Calling it before the channel is initialized still throws a `StateError` |
| `ScheduleMessageResponse` / `QueryScheduledMessagesResponse` / `UpdateScheduledMessageResponse` / `DeleteScheduledMessageResponse` / `SendScheduledMessageNowResponse` `.fromJson` and `late` setters | const constructors | `retyped` | Immutable, compare by value, `duration` non-null |
| `ScheduledMessage.fromJson` | — | `removed` | Construct it directly; the client reads scheduled messages off the API itself |
| `ScheduledMessage.props` (`Equatable`) | `==` / `hashCode` | `removed` | Equality is unchanged: a channel summary still compares by its name and image |
| `ScheduledMessagesQuery.props` (`Equatable`) / `copyWith` keeping a field passed as `null` | freezed's `copyWith` | `retyped` | `null` clears `cid`, `statuses`, `limit` or `next` instead of keeping it |
| `StreamChatApi.scheduledMessages` (`ScheduledMessagesApi`) | `StreamChatClient`'s scheduled message methods | `removed` | |
| `StreamChatClient.setPushPreferences` → `Future<UpsertPushPreferencesResponse>` | `Future<Result<UpsertPushPreferencesResponse>>` | `retyped` | Returns a `Result` instead of throwing. An empty list is sent as given rather than rejected with an `ArgumentError` |
| `PushPreferenceInput.callLevel`, `PushPreference.callLevel`, `CallLevel` | — | `removed` | Call notification preferences are not set or reported through the chat client |
| `PushPreferenceInput.toJson` | — | `removed` | `PushPreferenceInput` now compares by value |
| `UpsertPushPreferencesResponse.fromJson`, its mutable `duration`, `userPreferences` and `userChannelPreferences` | `const UpsertPushPreferencesResponse({required duration, userPreferences, userChannelPreferences})` | `retyped` | Immutable, compared by value, with `copyWith` and a non-nullable `duration`; no longer decodes JSON |
| `Translations.unreadMessagesSeparatorText()` | `unreadMessagesSeparatorLabel({required int count})` | `removed` | Deprecated since 10.5.0; the separator shows the count |
| _(more added per feature as PRs land)_ | | | |

---

## Error Handling

**This is the change that will touch every call site.** API methods return a `Result<T>` instead of throwing,
matching the `stream_feeds` SDK. The calls that open a connection still throw, but the *type* of failure they throw
has changed — see [Calls that still throw](#calls-that-still-throw).

**Before:**
```dart
try {
  final channels = await client.queryChannelsOnline(filter: filter);
  print(channels);
} on StreamChatNetworkError catch (error) {
  print(error.message);
}
```

**After:**
```dart
final result = await client.queryChannelsOnline(filter: filter);

result.fold(
  onSuccess: (channels) => print(channels),
  onFailure: (error, stackTrace) => print(error),
);
```

`Result<T>` is a sealed type with `Success<T>` and `Failure`, exported from `package:stream_chat/stream_chat.dart`.
Besides `fold` it offers `getOrThrow()`, `getOrNull()`, `getOrElse(...)`, `exceptionOrNull()`, `map(...)` and
`flatMap(...)`.

If you want the old behaviour at a call site while you migrate incrementally, `getOrThrow()` rethrows the
underlying error:

```dart
final channels = (await client.queryChannelsOnline(filter: filter)).getOrThrow();
```

### Calls that still throw

Every API call returns a `Result`, with one group of exceptions: the calls that open a connection —
`connectUser`, `connectUserWithProvider`, `connectAnonymousUser`, `connectGuestUser` and `openConnection` — still
**throw**, and what they throw is a `StreamChatException` now, not a `StreamChatNetworkError`. Both styles report
the same four kinds. A few calls report failures their own way: `queryChannels` and `queryChannelsWithResult` emit
them as errors on their stream, `sync` never throws and logs a catch-up that failed, and a misuse such as
`queryChannelsOnline` with no connected user throws a `StateError`.

```dart
// An API call returns a Result.
final result = await channel.stopWatching();

// Connecting still throws — the type is what changed.
try {
  await client.connectUser(user, token);
} on StreamChatException catch (error) {
  print(error.message);
}
```

`StreamChatException` is an alias of `stream_core`'s `StreamException`, so either name catches the same failures.

**Reading `.code` or `.statusCode` means catching a subtype — and that narrows what you catch.** The
tempting one-for-one swap silently stops handling most failures:

```dart
// ✗ compiles, and no longer catches timeouts, cancellation, auth failures or
//   a response the SDK could not decode.
} on StreamApiException catch (e) {
  if (e.statusCode == 429) backOff();
}

// ✓ catch the root, then match. `StreamChatException` is sealed, so this
//   `switch` is exhaustive with no default arm.
} on StreamChatException catch (e) {
  switch (e) {
    case StreamApiException(:final statusCode) when statusCode == 429: backOff();
    case StreamNetworkException(isTimeout: true): retryLater();
    case StreamAuthenticationException(): reauthenticate();
    case StreamClientException(): rethrow;   // an SDK bug, not yours
    case StreamApiException(): showError(e.message);
    case StreamNetworkException(): showOffline();
  }
}
```

Note this differs from the `Result.fold` example further down: `Failure.error` is typed `Object`, so
a `switch` on it *does* need a default arm. Only the caught root is sealed.

> **The old error types are deleted, not deprecated.** `StreamChatError`, `StreamChatNetworkError`,
> `StreamChatNetworkErrorType` and `StreamWebSocketError` are gone. This is deliberate: a deprecated
> `StreamChatNetworkError` would leave `on StreamChatNetworkError catch (e)` compiling while silently matching
> nothing, so a failure you used to handle would pass straight through at runtime. Deleting the type turns that
> into a compile error instead. Replace each one with `StreamChatException`, or with the specific kind you care
> about — see the Symbol Map for the row-by-row mapping.

### Logging

One `logConfig` replaces the two logging parameters, and records are `stream_core`'s:

**Before:**
```dart
final client = StreamChatClient(
  apiKey,
  logLevel: Level.INFO,
  logHandlerFunction: (LogRecord record) => myTracker.log(record.message),
);
```

**After:**
```dart
class MyHandler extends StreamLogHandler {
  const MyHandler();

  @override
  void handle(StreamLogRecord record) => myTracker.log(record.message);
}

final client = StreamChatClient(
  apiKey,
  logConfig: const StreamLogConfig(
    priority: StreamLogPriority.info,
    handler: MyHandler(),
  ),
);
```

Leave `logConfig` out and nothing changes from before: warnings and errors go to the console.

Records carry a `tag` naming the subsystem — `SCh:Ws`, `SCh:Http`, `SCh:RetryQueue` — and
`StreamLogFilter.prefix` filters on it, so you can turn one subsystem up without the rest. The
handler is process-global across Stream SDKs, which is why the tags are prefixed per product.

`StreamChatPersistenceClient` no longer takes logging parameters at all; it writes through the same
logger.

### Anonymous connections identify as `!anon`

`connectAnonymousUser` previously sent a client-generated random `user_id`; it now sends `!anon`, which is the id
the backend reserves for anonymous access and what our other SDKs send. `client.state.currentUser.id` reflects it.
If you keyed anything off that random id, it is no longer random.

### Retry behaviour changed

If you rely on the SDK's automatic retry of failed messages, it now retries more: a request that never reached the
server, a 5xx, a 429 and a 408. It still never retries another 4xx, a cancelled request, broken credentials, or
anything the server marked `unrecoverable`. Previously only failures *without* a parseable error body retried, so a
500 and a 429 did not. A custom `RetryPolicy.shouldRetry` overrides this, and `error.isRetriable` gives you the
default decision.

### The error type changed too

`Failure.error` is statically typed `Object`, and at runtime it is always a `StreamException` from `stream_core` —
**not** a `StreamChatNetworkError`. Chat now uses the same error types as our other SDKs:

| Type | When | Carries |
| --- | --- | --- |
| `StreamApiException` | the API answered with an error | `statusCode`, `code`, `moreInfo`, `unrecoverable`, `retryAfter`, `apiError` |
| `StreamNetworkException` | transport failed | `isCancelled`, `isTimeout`, `closeCode` |
| `StreamAuthenticationException` | the token was refused | — |
| `StreamClientException` | an SDK bug, or a response body that would not decode | the original error as `cause` |

```dart
result.fold(
  onSuccess: (response) => print(response.devices),
  onFailure: (error, stackTrace) => switch (error) {
    StreamApiException(:final code, :final message, :final statusCode) =>
      print('$code: $message ($statusCode)'),
    StreamNetworkException(isCancelled: true) => null,          // user cancelled
    final StreamException e => print(e.message),
    _ => print('unexpected: $error'),
  },
);
```

It is a sealed family, so a `switch` over it is exhaustive. Everything you read off `StreamChatNetworkError` has a
counterpart: `code` is now a `StreamErrorCode` (an extension type over `int`, with named constants like
`rateLimited` and `inputError`), `statusCode` and `message` are unchanged in spirit, and
`isRequestCancelledError` becomes `StreamNetworkException.isCancelled`.

`StreamApiException` exposes `isTokenExpired`, `isTokenNotYetValid`, `isTokenSignatureInvalid`,
`isApiKeyInvalid` and `isRateLimited` directly, so the common checks need no code of your own.

`ChatErrorCode` is removed — use `StreamErrorCode`. One value differed from the API: `requestTimeout` was `23`, a code the backend never returns, so anything matching on it never matched. The real code is `48`.

`Result` and the `StreamException` family are exported from `package:stream_chat/stream_chat.dart`.

---

## Offline Cache

If you use `stream_chat_persistence`, the local database is **rebuilt from empty** the first time your app runs
on v11. The Drift schema version moves from v10's `1000 + n` (`1035` in v10.5.0) to `1110`, and the upgrade strategy
drops and recreates every table rather than migrating rows.

Everything held on disk is discarded: channels, messages, members, reads, drafts, locations, polls, poll votes
and reactions. **Messages that failed or were queued while offline are stored in the same table**, so they go
too, and they are not re-sent. Anything already synced comes back on the next query; anything that never reached
the server does not.

No code changes for this, but plan for one cold start: the first channel list and the first message list after
upgrading are network reads, not cache reads.

---

## Feature Areas

_Each migrated feature gets a section here. Sections are added by the PR that migrates the feature, using the
template in [Contributing to this guide](#contributing-to-this-guide)._

### Sorting

**`sort: null` no longer suppresses sorting.** A list controller used to default the argument, so passing
`null` explicitly sent no sort and let the server order the result. Its `sort` is non-nullable now: leaving the
argument out applies the model's default, and `XSort.empty` is what sends no sort.

```dart
// v10 — sends no sort, server ordering.
StreamUserListController(client: client, sort: null);

// v11 — sends no sort, server ordering.
StreamUserListController(client: client, sort: UserSort.empty);

// v11 — sends UserSort.defaultSort.
StreamUserListController(client: client);
```

This applies to the user, member, draft, poll-vote, message-reminder and channel controllers.
`StreamThreadListController`, `StreamReactionListController` and `StreamMessageSearchListController` declare no
default and still send nothing unless given a sort.

An empty sort also leaves a loaded page in the order it arrived in, rather than re-sorting it — including a page
read from the offline cache, which orders by the model's default when the query named no sort.

### Roles

**`searchRoles` returns a `Result` instead of throwing.** `Role` and `SearchRolesResponse` keep their
fields.

```dart
// v10
try {
  final response = await client.searchRoles('admin');
  useRoles(response.roles);
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await client.searchRoles('admin');
result.fold(
  onSuccess: (response) => useRoles(response.roles),
  onFailure: (error, _) => report(error),
);
```

`getOrDefault`, `getOrNull` and `map` are available when you only want the happy path — see
[Error Handling](#error-handling) for the full `Result` surface.

**`Role` and `SearchRolesResponse` no longer decode JSON.** Both are plain classes; build them with their
constructors, for example in a test stub:

```dart
// v10
final response = SearchRolesResponse()..roles = [role];

// v11
final response = SearchRolesResponse(duration: '0ms', roles: [role]);
```

**`SearchRolesResponse.duration` is a non-nullable `String`**, where v10 typed it `String?`.

### Devices

**`addDevice`, `getDevices` and `removeDevice` return a `Result` instead of throwing.** `addDevice` and
`removeDevice` carry no value on success. `Device` and `ListDevicesResponse` keep their fields.

```dart
// v10
try {
  await client.addDevice(token, PushProvider.firebase);
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await client.addDevice(token, PushProvider.firebase);
result.fold(
  onSuccess: (_) => registered(),
  onFailure: (error, _) => report(error),
);
```

**`Device` and `ListDevicesResponse` no longer decode JSON.** Both are plain classes; build them with their
constructors — `ListDevicesResponse(duration: '0ms', devices: [device])` where v10 wrote
`ListDevicesResponse()..devices = [device]`. `OwnUser.devices` still decodes from, and encodes to, the same
`id` and `push_provider` keys.

**`ListDevicesResponse.duration` is a non-nullable `String`**, where v10 typed it `String?`.

**`PushProvider` is an extension type over its wire string, and `Device.pushProvider` is a `PushProvider`.** The
four constants and their values are unchanged, and a `PushProvider` still compares equal to its string, so
`PushProvider.firebase` and `device.pushProvider == 'firebase'` keep working. A provider without a constant is
named by wrapping its value.

```dart
// v10
final String wireValue = PushProvider.firebase.name;
final device = Device(id: token, pushProvider: 'firebase');

// v11
final String wireValue = PushProvider.firebase;
final device = Device(id: token, pushProvider: PushProvider.firebase);
```

A `switch` over a `PushProvider` is no longer exhaustive; give it a default case.

### Push Preferences

**`setPushPreferences` returns a `Result` instead of throwing.** On success it still applies the new
preferences to the current user and to each changed channel, and still emits `PushPreferenceUpdatedEvent` and
`ChannelPushPreferenceUpdatedEvent`; on failure it changes nothing. An empty list is no longer rejected with an
`ArgumentError` before the request; it is sent as given, and whatever the API answers comes back in the `Result`.

**A snooze in local time now works.** v10 sent a local `disabledUntil` without its time zone, which the API
rejected; it is now sent as the same instant in UTC. The `.toUtc()` that worked around it can stay or go.

```dart
// v10
try {
  await client.setPushPreferences([
    const PushPreferenceInput(chatLevel: ChatLevel.directMentions),
  ]);
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await client.setPushPreferences([
  const PushPreferenceInput(chatLevel: ChatLevel.directMentions),
]);
result.fold(
  onSuccess: (response) => saved(response.userPreferences),
  onFailure: (error, _) => report(error),
);
```

**`callLevel` is removed from `PushPreferenceInput` and `PushPreference`, along with `CallLevel`.** The chat
client no longer sets or reports call notification preferences; drop the argument and any reads of it.

```dart
// v10
const PushPreferenceInput(chatLevel: ChatLevel.all, callLevel: CallLevel.none);

// v11
const PushPreferenceInput(chatLevel: ChatLevel.all);
```

**`PushPreferenceInput` no longer encodes to JSON** and now compares by value. Both constructors are unchanged.

**`UpsertPushPreferencesResponse` no longer decodes JSON.** It is immutable, compares by value, gains `copyWith`,
and its `duration` is a non-nullable `String`. Build it with its constructor —
`UpsertPushPreferencesResponse(duration: '0ms', userPreferences: {...})` where v10 wrote
`UpsertPushPreferencesResponse()..userPreferences = {...}`.

**`StreamChatApi.device` and `DeviceApi` are removed.** Call `StreamChatClient.setPushPreferences`.

> **Why:** the call moved onto the generated API client, which reports failures as a `Result` like every other
> migrated endpoint. Call notification preferences belong to the video product's API, so the chat client stops
> carrying a field it could neither send nor read back.

### User Groups

**The eight user group methods return a `Result` instead of throwing.** `deleteUserGroup` carries no value on
success. `UserGroup`, `UserGroupMember` and the seven responses keep their names and fields.

```dart
// v10
try {
  final response = await client.searchUserGroups('eng');
  showGroups(response.userGroups);
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await client.searchUserGroups('eng');
result.fold(
  onSuccess: (response) => showGroups(response.userGroups),
  onFailure: (error, _) => report(error),
);
```

**`userGroup` is nullable on the five single-group responses** — `GetUserGroupResponse`, `CreateUserGroupResponse`,
`UpdateUserGroupResponse`, `AddUserGroupMembersResponse` and `RemoveUserGroupMembersResponse`. The API does not
guarantee the group in the response, so handle `null`:

```dart
// v10
final group = (await client.getUserGroup(id)).userGroup;

// v11
final group = (await client.getUserGroup(id)).getOrNull()?.userGroup;
if (group == null) return;
```

**`UserGroup`, `UserGroupMember` and the responses no longer decode JSON.** They are plain classes; build them with
their constructors — `ListUserGroupsResponse(duration: '0ms', userGroups: [group])` where v10 wrote
`ListUserGroupsResponse()..userGroups = [group]`. `Message.mentionedGroups` still decodes from the same keys.

**The responses' `duration` is a non-nullable `String`**, where v10 typed it `String?`.

**`StreamChatApi.userGroups` is removed.** Call the user group methods on `StreamChatClient` instead.

### Link Previews

**`enrichUrl` returns a `Result` instead of throwing.** `OGAttachmentResponse` keeps its name and fields, and
`Attachment.fromOGAttachment` still takes it.

```dart
// v10
try {
  final og = await client.enrichUrl(url);
  showPreview(Attachment.fromOGAttachment(og));
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await client.enrichUrl(url);
result.fold(
  onSuccess: (og) => showPreview(Attachment.fromOGAttachment(og)),
  onFailure: (error, _) => report(error),
);
```

**`OGAttachmentResponse` no longer decodes JSON.** It is a plain class; build it with its constructor —
`OGAttachmentResponse(duration: '0ms', ogScrapeUrl: url)` where v10 wrote `OGAttachmentResponse()..ogScrapeUrl = url`.

**`duration` is a non-nullable `String`**, where v10 typed it `String?`.

### Partial Updates

**Channel and member partial updates return a `Result` instead of throwing.** On the channel side that covers
`StreamChatClient.updateChannelPartial`, `enableSlowMode` and `disableSlowMode` (v10's `enableSlowdown` and
`disableSlowdown`), and `Channel.updatePartial`,
`updateName`, `updateImage`, `enableSlowMode` and `disableSlowMode`. On the member side it covers
`StreamChatClient.updateMemberPartial` (v10's `partialMemberUpdate`), `pinChannel`, `unpinChannel`,
`archiveChannel` and `unarchiveChannel`, and `Channel.pin`, `unpin`, `archive` and `unarchive`. The full update,
`updateChannel` and `Channel.update`, is covered in [Channels and Members](#channels-and-members). A `try`/`catch`
around a partial update still compiles, but no longer catches a failed call: read the returned `Result` instead.

```dart
// v10
try {
  final response = await channel.updatePartial(set: {'name': 'Support'});
  print(response.channel.name);
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await channel.updatePartial(set: {'name': 'Support'});
result.fold(
  onSuccess: (response) => print(response.channel?.name),
  onFailure: (error, _) => report(error),
);
```

**The responses take the API's names.** `PartialUpdateChannelResponse` is now `UpdateChannelPartialResponse`, and
`PartialUpdateMemberResponse` is now `UpdateMemberPartialResponse`. Their fields keep their names.

**`StreamChatClient.enableSlowdown` and `disableSlowdown` are renamed `enableSlowMode` and `disableSlowMode`,** the
names `Channel` already used.

**`Channel.pin`, `unpin`, `archive` and `unarchive` answer the whole response**, where v10 returned the member:

```dart
// v10
final member = await channel.pin();

// v11
final result = await channel.pin();
final member = result.getOrThrow().channelMember;
```

**`UpdateChannelPartialResponse.channel` and `UpdateMemberPartialResponse.channelMember` are nullable**, where v10
typed them non-null. `UpdateChannelPartialResponse.members` goes the other way: it is a `List<Member>`, empty when
the channel has none, where v10 typed it `List<Member>?`.

**The responses no longer decode JSON.** They are plain classes; build them with their constructors —
`UpdateChannelPartialResponse(duration: '0ms', channel: channel)` where v10 wrote
`PartialUpdateChannelResponse()..channel = channel`. `duration` is a non-nullable `String`.

**`StreamChatApi.channel.updateChannelPartial`, `enableSlowdown`, `disableSlowdown` and `updateMemberPartial` are
removed.** Call them on `StreamChatClient`.

**`MemberUpdatePayload` and `MemberUpdateType` are removed.** They only named `pinned` and `archived`; pass the map
directly — `updateMemberPartial(channelId: …, channelType: …, set: {'pinned': true})` — or call `pinChannel`,
`archiveChannel` and their counterparts.

> **Why:** the endpoints moved onto the generated client, which returns a `Result` for every call; the field types
> follow what the API declares, and the names follow the API's so the channel and member updates share one scheme.
> `Channel.pin` and its siblings answer the whole response because every migrated write returns its envelope, so a
> field the API adds later reaches you without another break. `MemberUpdatePayload` and `MemberUpdateType` named
> only two of the keys a membership accepts, so a plain map replaces them.

### Channel Lifecycle

**Hiding, showing and deleting a channel return a `Result` instead of throwing.** That covers
`StreamChatClient.hideChannel`, `showChannel` and `deleteChannel`, `Channel.hide`, `show` and `delete`, and
`StreamChannelListController.deleteChannel` in `stream_chat_flutter_core`. A `try`/`catch` around one still
compiles, but no longer catches a failed call: read the returned `Result` instead.

```dart
// v10
try {
  await channel.delete();
  Navigator.of(context).pop();
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await channel.delete();
result.fold(
  onSuccess: (_) => Navigator.of(context).pop(),
  onFailure: (error, _) => report(error),
);
```

**Each call answers its own response** where v10 answered `EmptyResponse`: `HideChannelResponse`,
`ShowChannelResponse` and `DeleteChannelResponse`, which carries the deleted channel in a nullable `channel`.

**`StreamChatApi.channel.hideChannel`, `showChannel` and `deleteChannel` are removed.** Call them on
`StreamChatClient`.

> **Why:** the endpoints moved onto the generated client, which returns a `Result` for every call. Each write
> answers its own envelope so a field the API adds later reaches you without another break.

### Read Receipts

**Marking a channel or thread read or unread, and sending delivery receipts, return a `Result` instead of
throwing.** That covers `StreamChatClient.markChannelRead`, `markChannelUnread`, `markChannelUnreadByTimestamp`,
`markThreadRead`, `markThreadUnread`, `markAllRead` and `markChannelsDelivered`, and `Channel.markRead`,
`markUnread`, `markUnreadByTimestamp`, `markThreadRead` and `markThreadUnread`. A `try`/`catch` around one still
compiles, but no longer catches a failed call: read the returned `Result` instead. That includes the
`StreamClientException`s the `Channel` methods raised when the current user cannot send read events in the
channel, and the one `markUnread` raised when it counts unread messages locally and the message is not among the
loaded ones. Both now arrive as failures.

```dart
// v10
try {
  await channel.markRead();
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await channel.markRead();
if (result case Failure(:final error)) report(error);
```

**Marking read answers a `MarkReadResponse`, and sending delivery receipts a `MarkDeliveredResponse`**, where v10
answered `EmptyResponse`. Marking unread carries no value on success.

**`MarkChannelsDelivered` returns a `Result`.** It is the callback `ChannelDeliveryReporter` takes. A custom one
returns a failure rather than throwing, and the reporter keeps the receipts for a later batch:

```dart
// v10
ChannelDeliveryReporter(
  onMarkChannelsDelivered: (deliveries) async {
    await client.markChannelsDelivered(deliveries);
  },
);

// v11
ChannelDeliveryReporter(
  onMarkChannelsDelivered: client.markChannelsDelivered,
);
```

**`MessageDelivery` no longer encodes to JSON.** It is a plain class that compares by value and gains `copyWith`.

**`StreamChatApi.channel.markRead`, `markUnread`, `markUnreadByTimestamp`, `markThreadRead`, `markThreadUnread`,
`markAllRead` and `markChannelsDelivered` are removed.** Call `StreamChatClient.markChannelRead`,
`markChannelUnread` and `markChannelUnreadByTimestamp` for the first three, and the `StreamChatClient` methods of
the same name for the rest.

> **Why:** the endpoints moved onto the generated client, which returns a `Result` for every call. Marking read
> and sending receipts answer their own envelope, so a field the API adds later reaches you without another
> break. Marking unread answers nothing the API could extend, so it carries no value.

### Sending Events

**`sendEvent` takes the event's parts instead of an `Event`.** On `StreamChatClient` and `Channel`, pass the
event's `type`, the `parentId` of the thread it belongs to and its `custom` data as arguments. A field you set
on the `Event` besides those goes into `custom` under its JSON key; other users read it from the received
event's `custom` — see [Real-time Events](#real-time-events).

```dart
// v10
await channel.sendEvent(Event(type: 'party_started', parentId: message.id, extraData: {'theme': 'disco'}));

// v11
final result = await channel.sendEvent(type: 'party_started', parentId: message.id, custom: {'theme': 'disco'});
```

**Sending an event returns a `Result` instead of throwing.** `sendEvent` answers an `EventResponse`;
`Channel.startTyping`, `stopTyping`, `keyStroke` and `stopAIResponse` answer a `Result<void>`. A `try`/`catch`
around one still compiles, but no longer catches a failed call: read the returned `Result` instead. When
typing events are disabled, the typing calls send nothing and return a success.

**A custom `KeyStrokeHandler` callback returns a `Result`.** `onStartTyping` and `onStopTyping` are
`Future<Result<void>> Function([String?])`, and calling the handler returns a `Result<void>` carrying the failure
of its typing start or stop.

**`ChannelPushPreference` no longer encodes to JSON.** It still decodes with `fromJson`. `Read` neither encodes nor
decodes any more: it is a plain class, compared by value as before, and its `copyWith` clears a field passed as
`null`. Serialize the fields you need yourself if you stored them. `ChannelState` no longer encodes or
decodes at all — see [Channels and Members](#channels-and-members) — and `Event` is removed — see
[Real-time Events](#real-time-events).

**`StreamChatApi.channel.sendEvent` is removed.** Call `StreamChatClient.sendEvent`.

> **Why:** the endpoint moved onto the generated client, which returns a `Result` for every call and takes the
> event as its own request rather than as a received event. The `toJson` methods had no caller left in the SDK.

### Real-time Events

#### Key Changes:

- **`Event` is replaced by one class per event type.** Each extends `ChatEvent`, which carries `type`, `createdAt`,
  `custom` and `isLocal`, and holds only the fields its type has, non-nullable where the type always carries them:
  `MessageNewEvent.message` is a `Message`. The table below names the class of each type. `Event.fromJson`,
  `topLevelFields` and `EventExtension.isFromUser` go with it.
- **A custom type, or one this version does not model, arrives as an `UnknownEvent`.** Match it by `type`; its
  `custom` holds the data it was sent with, and `rawData` the event as it was received. It has no `cid`, `user`,
  `parentId` or counts: read them from `rawData`, as in `rawData['cid']`. It no longer updates `ClientState.users`,
  the unread counts or a channel's counts. `Channel.on` still delivers it to the channel its `rawData` names.
- **`on` filters by class.** `StreamChatClient.on` and `Channel.on` take the event's class as a type argument:
  `on<MessageNewEvent>()` emits `MessageNewEvent`s. The `EventType` filters still work, alone or combined with a
  class, and alone they emit `ChatEvent`s. `eventStream` is a `Stream<ChatEvent>` and `handleEvent` takes a
  `ChatEvent`.
- **Mixins group events by what they carry:** `HasCid`, `HasUser`, `HasChannel`, `HasMessage`, `HasPollVote`,
  `HasReminder`, `HasOwnUser`, `HasUnreadCounts`, `HasUnreadThreadCount` and `HasChannelCounts`. `on<HasMessage>()` delivers every
  event that carries a message, and `Channel.on` delivers the `HasCid` events of its channel and the `UnknownEvent`s
  whose `rawData` names it.
- **The set of classes is open.** A later release can add a class for a type that arrives as an `UnknownEvent`
  today, so a `switch` over events keeps a default case.
- **An event's `extraData` is `custom`, and holds only the custom data the event was sent with.** The keys v10 left
  in `extraData` because `Event` had no field for them — `team`, `clear_history`, `thread_id` and the like — are no
  longer there. A thread marked unread is named by `NotificationMarkUnreadEvent.threadId`.
- **`ChannelClientState.typingEvents` and `typingEventsStream` hold `TypingStartEvent`s.** Their fields read the same.
- **`AITypingState` is an extension type over its wire value.** Its constants keep their names, a value the SDK has
  no constant for is kept as it is, and a `switch` over it needs a default case. `AI_STATE_EXTERNAL_SOURCES` is the
  new `checkingExternalSources` rather than `checkingSources`; `isCheckingSources` matches both.
- **A custom `ChatPersistenceClient` stores the current user, not an event.** `updateConnectionInfo` takes the
  `HealthCheckEvent` a connection opens with, and `getConnectionInfo` returns the stored `OwnUser`. The client calls
  `updateConnectionInfo` once per opened connection, no longer on every health check. `StreamChatPersistenceClient`
  does this for you, and keeps the data it stored.
- **The `stream_chat_flutter_core` handlers take the event's class.** `EventHandler`,
  `StreamChatCore.onBackgroundEventReceived`, `StreamChat.onBackgroundEventReceived` and the list controllers'
  `eventListener` take a `ChatEvent`; each method of the `Stream*ListEventHandler`s takes the class it handles.
- **`getUnreadCount` no longer emits an event.** It updates the current user's unread counts directly, so a listener
  on every event no longer sees one after the call; read `client.state.totalUnreadCount` and the like.
- **Users carried by events no longer include `shadowBanned` or `banExpires`, nor `invisible` outside `user.updated`.**
  A user in `client.state.users` loses them when an event about that user arrives.
- **A `user.updated` event about the current user keeps their `blockedUserIds`, `shadowBanned` and `banExpires`,** which v10 cleared.
- **`callLevel` on the current user's `pushPreferences` is no longer filled when connecting.**
- **`GeneralApi`, `StreamChatApi.general` and `SyncResponse` are removed.** `StreamChatClient.sync` is unchanged.
- **The WebSocket connects to `/api/v2/connect`**, and the user token is no longer in its address — see below.

| `type` | `EventType` constant | Class |
| --- | --- | --- |
| `message.new` | `messageNew` | `MessageNewEvent` |
| `message.updated` | `messageUpdated` | `MessageUpdatedEvent` |
| `message.deleted` | `messageDeleted` | `MessageDeletedEvent` |
| `message.read` | `messageRead` | `MessageReadEvent` |
| `message.delivered` | `messageDelivered` | `MessageDeliveredEvent` |
| `reaction.new` | `reactionNew` | `ReactionNewEvent` |
| `reaction.updated` | `reactionUpdated` | `ReactionUpdatedEvent` |
| `reaction.deleted` | `reactionDeleted` | `ReactionDeletedEvent` |
| `typing.start` | `typingStart` | `TypingStartEvent` |
| `typing.stop` | `typingStop` | `TypingStopEvent` |
| `ai_indicator.update` | `aiIndicatorUpdate` | `AIIndicatorUpdateEvent` |
| `ai_indicator.stop` | `aiIndicatorStop` | `AIIndicatorStopEvent` |
| `ai_indicator.clear` | `aiIndicatorClear` | `AIIndicatorClearEvent` |
| `channel.updated` | `channelUpdated` | `ChannelUpdatedEvent` |
| `channel.deleted` | `channelDeleted` | `ChannelDeletedEvent` |
| `channel.truncated` | `channelTruncated` | `ChannelTruncatedEvent` |
| `channel.hidden` | `channelHidden` | `ChannelHiddenEvent` |
| `channel.visible` | `channelVisible` | `ChannelVisibleEvent` |
| `member.added` | `memberAdded` | `MemberAddedEvent` |
| `member.removed` | `memberRemoved` | `MemberRemovedEvent` |
| `member.updated` | `memberUpdated` | `MemberUpdatedEvent` |
| `notification.added_to_channel` | `notificationAddedToChannel` | `NotificationAddedToChannelEvent` |
| `notification.removed_from_channel` | `notificationRemovedFromChannel` | `NotificationRemovedFromChannelEvent` |
| `notification.invited` | `notificationInvited` | `NotificationInvitedEvent` |
| `notification.invite_accepted` | `notificationInviteAccepted` | `NotificationInviteAcceptedEvent` |
| `notification.channel_deleted` | `notificationChannelDeleted` | `NotificationChannelDeletedEvent` |
| `notification.channel_truncated` | `notificationChannelTruncated` | `NotificationChannelTruncatedEvent` |
| `notification.mutes_updated` | `notificationMutesUpdated` | `NotificationMutesUpdatedEvent` |
| `notification.channel_mutes_updated` | `notificationChannelMutesUpdated` (new) | `NotificationChannelMutesUpdatedEvent` |
| `notification.mark_read` | `notificationMarkRead` | `NotificationMarkReadEvent` |
| `notification.mark_unread` | `notificationMarkUnread` | `NotificationMarkUnreadEvent` |
| `notification.message_new` | `notificationMessageNew` | `NotificationMessageNewEvent` |
| `notification.thread_message_new` | `notificationThreadMessageNew` | `NotificationThreadMessageNewEvent` |
| `notification.reminder_due` | `notificationReminderDue` | `NotificationReminderDueEvent` |
| `poll.updated` | `pollUpdated` | `PollUpdatedEvent` |
| `poll.closed` | `pollClosed` | `PollClosedEvent` |
| `poll.deleted` | `pollDeleted` | `PollDeletedEvent` |
| `poll.vote_casted` | `pollVoteCasted` | `PollVoteCastedEvent` |
| `poll.vote_changed` | `pollVoteChanged` | `PollVoteChangedEvent` |
| `poll.vote_removed` | `pollVoteRemoved` | `PollVoteRemovedEvent` |
| `poll.answer_casted` | `pollAnswerCasted` | `PollAnswerCastedEvent` — emitted in place of a vote cast or changed that is an answer |
| `poll.answer_removed` | `pollAnswerRemoved` | `PollAnswerRemovedEvent` — emitted in place of a vote removed that is an answer |
| `location.shared` | `locationShared` | `LocationSharedEvent` — emitted in place of a new message that shares a location |
| `location.updated` | `locationUpdated` | `LocationUpdatedEvent` — emitted in place of an update to a live location's message |
| `location.expired` | `locationExpired` | `LocationExpiredEvent` — emitted in place of an update that ends a live location |
| `draft.updated` | `draftUpdated` | `DraftUpdatedEvent` |
| `draft.deleted` | `draftDeleted` | `DraftDeletedEvent` |
| `reminder.created` | `reminderCreated` | `ReminderCreatedEvent` |
| `reminder.updated` | `reminderUpdated` | `ReminderUpdatedEvent` |
| `reminder.deleted` | `reminderDeleted` | `ReminderDeletedEvent` |
| `scheduled_message.created` | `scheduledMessageCreated` | `ScheduledMessageCreatedEvent` |
| `scheduled_message.updated` | `scheduledMessageUpdated` | `ScheduledMessageUpdatedEvent` |
| `scheduled_message.deleted` | `scheduledMessageDeleted` | `ScheduledMessageDeletedEvent` |
| `scheduled_message.sent` | `scheduledMessageSent` | `ScheduledMessageSentEvent` |
| `scheduled_message.failed` | `scheduledMessageFailed` | `ScheduledMessageFailedEvent` |
| `thread.updated` | `threadUpdated` | `ThreadUpdatedEvent` |
| `user.updated` | `userUpdated` | `UserUpdatedEvent` |
| `user.presence.changed` | `userPresenceChanged` | `UserPresenceChangedEvent` |
| `user.watching.start` | `userWatchingStart` | `UserWatchingStartEvent` |
| `user.watching.stop` | `userWatchingStop` | `UserWatchingStopEvent` |
| `user.banned` | `userBanned` | `UserBannedEvent` |
| `user.unbanned` | `userUnbanned` | `UserUnbannedEvent` |
| `user.messages.deleted` | `userMessagesDeleted` | `UserMessagesDeletedEvent` |
| `push_preference.updated` | `pushPreferenceUpdated` | `PushPreferenceUpdatedEvent` — emitted by `setPushPreferences` |
| `channel.push_preference.updated` | `channelPushPreferenceUpdated` | `ChannelPushPreferenceUpdatedEvent` — emitted by `setPushPreferences` |
| `health.check` | `healthCheck` | `HealthCheckEvent` — the message a connection opens with; not delivered by `on` or `eventStream`, passed to `ChatPersistenceClient.updateConnectionInfo` |
| `connection.error` | `connectionError` | `ConnectionErrorEvent` |
| `connection.changed` | `connectionChanged` | `ConnectionChangedEvent` — emitted by the client |
| `connection.recovered` | `connectionRecovered` | `ConnectionRecoveredEvent` — emitted by the client |
| any other type, including a custom one | — | `UnknownEvent` |

The `stream_chat_flutter_core` handler methods take these classes:

| Handler | Methods and the class each takes |
| --- | --- |
| `StreamChannelListEventHandler` | `onChannelDeleted` (`HasChannel`: `ChannelDeletedEvent` or `NotificationChannelDeletedEvent`, and `ChannelHiddenEvent` through the default `onChannelHidden`), `onChannelHidden` (`ChannelHiddenEvent`), `onChannelTruncated` (`ChannelTruncatedEvent`), `onChannelUpdated` (`ChannelUpdatedEvent`), `onChannelVisible` (`HasChannel`: `ChannelVisibleEvent`, and `NotificationAddedToChannelEvent` or `NotificationMessageNewEvent` through the defaults of their handlers), `onConnectionRecovered` (`ConnectionRecoveredEvent`), `onMemberUpdated` (`MemberUpdatedEvent`), `onMessageNew` (`MessageNewEvent`), `onNotificationAddedToChannel` (`NotificationAddedToChannelEvent`), `onNotificationMessageNew` (`NotificationMessageNewEvent`), `onNotificationRemovedFromChannel` (`NotificationRemovedFromChannelEvent`), `onUserPresenceChanged` (`HasUser`: `UserPresenceChangedEvent` or `UserUpdatedEvent`) |
| `StreamDraftListEventHandler` | `onConnectionRecovered` (`ConnectionRecoveredEvent`), `onDraftUpdated` (`DraftUpdatedEvent`), `onDraftDeleted` (`DraftDeletedEvent`) |
| `StreamMessageReminderListEventHandler` | `onConnectionRecovered` (`ConnectionRecoveredEvent`), `onMessageReminderCreated` (`ReminderCreatedEvent`), `onMessageReminderUpdated` (`HasReminder`: `ReminderUpdatedEvent`, and `NotificationReminderDueEvent` through the default `onMessageReminderDue`), `onMessageReminderDeleted` (`ReminderDeletedEvent`), `onMessageReminderDue` (`NotificationReminderDueEvent`) |
| `StreamPollVoteEventHandler` | `onPollVoteCasted` (`HasPollVote`: `PollVoteCastedEvent` or `PollAnswerCastedEvent`), `onPollVoteChanged` (`HasPollVote`: `PollVoteChangedEvent`), `onPollVoteRemoved` (`HasPollVote`: `PollVoteRemovedEvent` or `PollAnswerRemovedEvent`) |
| `StreamThreadListEventHandler` | `onThreadUpdated` (`ThreadUpdatedEvent`), `onConnectionRecovered` (`ConnectionRecoveredEvent`), `onReactionNew` / `onReactionUpdated` / `onReactionDeleted` (`ReactionNewEvent` / `ReactionUpdatedEvent` / `ReactionDeletedEvent`), `onNotificationThreadMessageNew` (`NotificationThreadMessageNewEvent`), `onMessageNew` / `onMessageUpdated` / `onMessageDeleted` (`MessageNewEvent` / `MessageUpdatedEvent` / `MessageDeletedEvent`), `onChannelDeleted` (`ChannelDeletedEvent`), `onChannelTruncated` (`ChannelTruncatedEvent`), `onMessageRead` (`MessageReadEvent`), `onNotificationMarkUnread` (`NotificationMarkUnreadEvent`), `onDraftUpdated` / `onDraftDeleted` (`DraftUpdatedEvent` / `DraftDeletedEvent`) |

#### Migration Steps:

**Listen for a type by its class.** The fields its type always carries need no `!`.

**Before:**
```dart
client.on(EventType.messageNew).listen((event) {
  final message = event.message!;
  showNotification(event.user?.name, message.text);
});
```

**After:**
```dart
client.on<MessageNewEvent>().listen((event) {
  showNotification(event.user?.name, event.message.text);
});
```

**Switch on the class instead of the type string.** Keep the default case: a later release can add a class.

**Before:**
```dart
final description = switch (event.type) {
  EventType.messageNew => 'New message: ${event.message!.text}',
  EventType.reactionNew => 'New reaction: ${event.reaction!.type}',
  EventType.channelDeleted => 'Channel ${event.cid} deleted',
  _ => null,
};
```

**After:**
```dart
final description = switch (event) {
  MessageNewEvent(:final message) => 'New message: ${message.text}',
  ReactionNewEvent(:final reaction?) => 'New reaction: ${reaction.type}',
  ChannelDeletedEvent(:final channel) => 'Channel ${channel.cid} deleted',
  _ => null,
};
```

**Receive a custom event as an `UnknownEvent`, filtered by its type, and read its `custom`.** Sending it is
unchanged from [Sending Events](#sending-events).

**Before:**
```dart
await channel.sendEvent(Event(type: 'party_started', extraData: {'theme': 'disco'}));

channel.on('party_started').listen((event) => startParty(event.extraData['theme']));
```

**After:**
```dart
await channel.sendEvent(type: 'party_started', custom: {'theme': 'disco'});

channel.on<UnknownEvent>('party_started').listen((event) => startParty(event.custom['theme']));
```

**Read an event's custom data from `custom`.**

**Before:**
```dart
channel.on(EventType.typingStart).listen((event) => showDevice(event.extraData['device']));
```

**After:**
```dart
channel.on<TypingStartEvent>().listen((event) => showDevice(event.custom['device']));
```

**Store the current user in a custom `ChatPersistenceClient`.** `getConnectionInfo` is what lets the client start
offline with the user it last connected as.

**Before:**
```dart
class MyPersistenceClient extends ChatPersistenceClient {
  @override
  Future<Event?> getConnectionInfo() async {
    final json = await _store.read('connection');
    return json == null ? null : Event.fromJson(json);
  }

  @override
  Future<void> updateConnectionInfo(Event event) => _store.write('connection', event.toJson());

  // …
}
```

**After:**
```dart
class MyPersistenceClient extends ChatPersistenceClient {
  @override
  Future<OwnUser?> getConnectionInfo() async {
    final json = await _store.read('current_user');
    return json == null ? null : OwnUser.fromJson(json);
  }

  @override
  Future<void> updateConnectionInfo(HealthCheckEvent event) => _store.write('current_user', event.me.toJson());

  // …
}
```

**Give a `switch` over `AITypingState` a default case,** and match checking sources with `isCheckingSources`.

**Before:**
```dart
channel.on(EventType.aiIndicatorUpdate).listen((event) {
  final label = switch (event.aiState) {
    AITypingState.thinking => 'Thinking…',
    AITypingState.checkingSources => 'Checking sources…',
    AITypingState.generating => 'Generating…',
    AITypingState.error => 'Something went wrong',
    AITypingState.idle || null => null,
  };
  showIndicator(label);
});
```

**After:**
```dart
channel.on<AIIndicatorUpdateEvent>().listen((event) {
  final state = event.aiState;
  final label = switch (state) {
    AITypingState.thinking => 'Thinking…',
    _ when state.isCheckingSources => 'Checking sources…',
    AITypingState.generating => 'Generating…',
    AITypingState.error => 'Something went wrong',
    _ => null,
  };
  showIndicator(label);
});
```

**Override a `stream_chat_flutter_core` handler method with the event's class.**

**Before:**
```dart
class MyChannelListEventHandler extends StreamChannelListEventHandler {
  @override
  void onMessageNew(Event event, StreamChannelListController controller) {
    if (event.message?.silent ?? false) return;
    super.onMessageNew(event, controller);
  }
}
```

**After:**
```dart
class MyChannelListEventHandler extends StreamChannelListEventHandler {
  @override
  void onMessageNew(MessageNewEvent event, StreamChannelListController controller) {
    if (event.message.silent) return;
    super.onMessageNew(event, controller);
  }
}
```

**The WebSocket connects to `/api/v2/connect` instead of `/connect`.** The host is unchanged, and `baseWsUrl` still
names it. If a proxy, firewall or allow-list matches the WebSocket's path, add the new one. The user token is no
longer in the address: it travels only in the connection's first message, so it stays out of logged URLs, proxy
logs and the error a failed connection raises.

> **Why:** one `Event` carried every field of every event type, all nullable, so reading one meant knowing which
> fields its type fills and unwrapping them; a class per type says what each event carries, and the compiler checks
> it. The WebSocket moved to the v2 protocol, which takes the user token in the connection's first message rather
> than in its address, keeping it out of URLs.

### Unread Counts

**`StreamChatClient.getUnreadCount` returns a `Result<GetUnreadCountResponse>` instead of throwing.** A
`try`/`catch` around it still compiles, but no longer catches a failed call: read the returned `Result` instead.
On success it still updates the current user's `totalUnreadCount`, `unreadChannels` and `unreadThreads`; a
failure leaves them as they were.

```dart
// v10
try {
  final counts = await client.getUnreadCount();
  showBadge(counts.totalUnreadCount);
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await client.getUnreadCount();
result.fold(
  onSuccess: (counts) => showBadge(counts.totalUnreadCount),
  onFailure: (error, _) => report(error),
);
```

**`UnreadCountsChannel`, `UnreadCountsThread` and `UnreadCountsChannelType` no longer decode from or encode to
JSON, and `GetUnreadCountResponse` no longer decodes from it.** All four compare by value and gain `copyWith`.
`GetUnreadCountResponse` is now a plain class with a const constructor and final fields, and its `duration` is
always present.

**`StreamChatApi.user.getUnreadCount` is removed.** Call `StreamChatClient.getUnreadCount`.

> **Why:** the endpoint moved onto the generated client, which returns a `Result` for every call. The response
> and its models keep their v10 names and fields.

### User Blocking

**`blockUser`, `unblockUser` and `getBlockedUsers` return a `Result` instead of throwing, and `queryBlockedUsers`
is renamed `getBlockedUsers`.** They answer `BlockUserResponse` (renamed from `UserBlockResponse`),
`UnblockUserResponse` (new; `unblockUser` returned an `EmptyResponse`) and `GetBlockedUsersResponse` (renamed from
`BlockedUsersResponse`). A `try`/`catch` around them still compiles, but no longer catches a failed call: read the
returned `Result` instead. On success they still update the current user's `blockedUserIds`; a failure leaves it as
it was.

```dart
// v10
try {
  final response = await client.queryBlockedUsers();
  showBlocked(response.blocks.map((block) => block.blockedUser!));
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await client.getBlockedUsers();
result.fold(
  onSuccess: (response) => showBlocked(response.blocks.map((block) => block.blockedUser)),
  onFailure: (error, _) => report(error),
);
```

**`UserBlock.blockedUser`, `userId`, `blockedUserId` and `createdAt` are non-nullable** and required in the
constructor; drop any `!`, `?.` or `?? …` on them. `UserBlock` no longer decodes from or encodes to JSON and no
longer extends `Equatable`; it still compares by value and keeps `copyWith`. `BlockUserResponse` and
`GetBlockedUsersResponse` no longer decode from JSON, are plain classes with a const constructor, compare by value
and gain `copyWith`, and their `duration` is always present.

**`StreamChatApi.user.blockUser`, `unblockUser` and `queryBlockedUsers` are removed.** Call `blockUser`,
`unblockUser` and `getBlockedUsers` on `StreamChatClient`.

> **Why:** the endpoints moved onto the generated client, which returns a `Result` for every call. `blockUser` and
> `unblockUser` keep their names, and their responses take singular ones, because each takes one user id.
> `queryBlockedUsers` becomes `getBlockedUsers`, the API's name, because the call takes no filter, sort or pagination.
> The server always sends every `UserBlock` field, so the model no longer makes callers handle nulls that never
> arrive.

### Scheduled Messages

**Every scheduled message call returns a `Result` instead of throwing:** `queryScheduledMessages`,
`loadScheduledMessages`, `scheduleMessage`, `resendScheduledMessage`, `updateScheduledMessage`, `rescheduleMessage`,
`deleteScheduledMessage` and `sendScheduledMessageNow` on `StreamChatClient`, and `Channel.scheduleMessage`. A
`try`/`catch` around them still compiles, but no longer catches a failed call: read the returned `Result` instead.
A refusal is a `Failure` carrying the same `ScheduledMessageRefusedError`, and an attachment that fails to upload a
`Failure` too. A misuse still throws a `StateError` or `ArgumentError`: scheduling for a time that isn't in the
future, changing one while it is still being scheduled or its attachments upload, resending one that hasn't failed,
or calling with no user connected. A time that isn't in the future on an edit or a reschedule is a `Failure`, as the
server refuses it. What they list in
`ClientState.scheduledMessages`, and the events they report, are unchanged.

```dart
// v10
try {
  await channel.scheduleMessage(message, scheduledAt: scheduledAt);
} on ScheduledMessageRefusedError catch (e) {
  showRefusal(e.reason);
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await channel.scheduleMessage(message, scheduledAt: scheduledAt);
switch (result) {
  case Success():
    break;
  case Failure(error: final ScheduledMessageRefusedError refusal):
    showRefusal(refusal.reason);
  case Failure(:final error):
    report(error);
}
```

**The five responses are immutable.** `ScheduleMessageResponse`, `QueryScheduledMessagesResponse`,
`UpdateScheduledMessageResponse`, `DeleteScheduledMessageResponse` and `SendScheduledMessageNowResponse` no longer
decode from JSON or have setters; build one with its const constructor. They compare by value, and their `duration`
is always present.

**`ScheduledMessage` no longer decodes from JSON** and no longer extends `Equatable`. It still compares by value, the
same way: a channel summary compares by its name and image. Its `copyWith` is unchanged.

**`ScheduledMessagesQuery` takes freezed's `copyWith`:** a field passed as `null` is cleared instead of kept. It no
longer extends `Equatable` and still compares by value.

**`StreamChatApi.scheduledMessages` is removed.** Call the scheduled message methods on `StreamChatClient`.

> **Why:** the endpoints moved onto the generated client, which returns a `Result` for every call. Loading and
> resending return one too, though each can make more than one request, so the whole feature reports failures one
> way. A misuse still throws, because it is a bug to fix in the call, not a failure to handle.

### User Updates

**`updateUser` and `updateUsers` return a `Result<UpdateUsersResponse>` instead of throwing, and
`partialUpdateUser` and `partialUpdateUsers` are renamed `updateUserPartial` and `updateUsersPartial`.**
`updateUserPartial` keeps its arguments; `updateUsersPartial` takes `UpdateUserPartialRequest`, renamed from
`PartialUpdateUserRequest`. A `try`/`catch` around them still compiles, but no longer catches a failed call: read
the returned `Result` instead. None of them changes `currentUser`; the `user.updated` event still does.

```dart
// v10
try {
  await client.partialUpdateUser(userId, set: {'favorite_color': 'green'});
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await client.updateUserPartial(userId, set: {'favorite_color': 'green'});
if (result case Failure(:final error)) report(error);
```

**`updateUser` sends the user's name, image, language, visibility and custom data, and for an own user their privacy
settings, and nothing else.** v10 sent the whole user, so the user's online status, ban and timestamps, and an own
user's devices, mutes and unread counts, were stored as custom data on every call, and an own user with many devices
went over the custom data size limit and failed; that no longer happens. An own user decoded from the connection
still keeps `unread_count`, `total_unread_count_by_team`, `latest_hidden_channels` and `last_engaged_at` in
`custom`, and one whose tokens were revoked also keeps `revoke_tokens_issued_before`, so passing `currentUser` back
stores them as custom data, as v10 did; remove them from `custom` first if you don't want them stored. `role`, `teams`
and `teamsRole` are no longer sent, so these calls cannot change them.

**The returned users no longer carry the fields only they can see in `extraData`.** v10 left every field `User`
does not model in `extraData` as raw JSON; now their devices, mutes, channel mutes, privacy settings, unread counts, hidden
channels and token revocation time are left out. Read them from `currentUser`. `deactivatedAt`, `deletedAt`,
`shadowBanned` and `blockedUserIds` are fields on `User` (see [User Custom Data](#user-custom-data)); each one is
filled whenever the response carries it.

**`UpdateUsersResponse` no longer decodes from JSON.** It is a plain class with a const constructor and final
fields, compares by value and gains `copyWith`, and its `duration` is always present. `UpdateUserPartialRequest`
no longer encodes to JSON or extends `Equatable`; it still compares by value and gains `copyWith`.

**`StreamChatApi.user.updateUsers` and `partialUpdateUsers` are removed.** Call `updateUsers` and
`updateUsersPartial` on `StreamChatClient`.

> **Why:** the endpoints moved onto the generated client, which returns a `Result` for every call. The partial
> updates take the API's names, as the channel and member partial updates already do. The request carries only
> what the user can change and their custom data as it is.

### Users

**`StreamChatClient.queryUsers` returns a `Result<QueryUsersResponse>` instead of throwing.** A `try`/`catch` around
it still compiles, but no longer catches a failed call: read the returned `Result` instead. On success it still
stores the returned users in `ClientState.users`; a failure leaves them as they were.

**The users `queryUsers` returns no longer carry their private fields in `extraData`.** Their devices, mutes,
channel mutes, privacy settings, unread counts and hidden channels are left out; read them from `currentUser`.

```dart
// v10
try {
  final response = await client.queryUsers(filter: Filter.in_('id', ids));
  showUsers(response.users);
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await client.queryUsers(filter: UserFilter.in_(UserFilterField.id, ids));
result.fold(
  onSuccess: (response) => showUsers(response.users),
  onFailure: (error, _) => report(error),
);
```

**`QueryUsersResponse` no longer decodes from JSON.** It is a plain class with a const constructor and final fields,
compares by value and gains `copyWith`, and its `duration` is always present.

**`getActiveLiveLocations` is renamed `getUserLiveLocations`, and it, `updateLiveLocation` and `stopLiveLocation`
return a `Result` instead of throwing.** A `try`/`catch` around them still compiles, but no longer catches a failed
call: read the returned `Result` instead. The updated or stopped location is `response.location`, and
`getUserLiveLocations` still stores the locations it returns in `ClientState.activeLiveLocations`. A failure leaves
them as they were.

```dart
// v10
try {
  final location = await client.updateLiveLocation(
    messageId: id,
    createdByDeviceId: deviceId,
    location: coordinate,
  );
  show(location);
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await client.updateLiveLocation(messageId: id, location: coordinate);
result.fold(
  onSuccess: (response) => show(response.location),
  onFailure: (error, _) => report(error),
);
```

**`updateLiveLocation` and `stopLiveLocation` no longer take `createdByDeviceId`.** The parameter had no effect, so
drop it from the call.

**`GetActiveLiveLocationsResponse` is replaced by `SharedLocationsResponse`.** It has the same `activeLiveLocations`,
no longer decodes from JSON, is built through a const constructor, compares by value and gains `copyWith`, and its
`duration` is always present.

**`StreamChatApi.user` is removed.** Call `queryUsers`, `getUserLiveLocations`, `updateLiveLocation` and
`stopLiveLocation` on `StreamChatClient`.

**`StreamChat.of(context).currentUser` and `StreamChatCore.of(context).currentUser` are typed `OwnUser?`**, and their
`currentUserStream`s `Stream<OwnUser?>`, matching `client.state.currentUser`. Code that reads them compiles as before;
a mock or subclass of `StreamChatState` or `StreamChatCoreState` that returns a plain `User` must return an `OwnUser`.

> **Why:** the endpoints moved onto the generated client, which returns a `Result` for every call. The users
> response keeps its v10 name and fields; `getUserLiveLocations` and the live-location responses take the API's
> names.

### Channels and Members

**Querying, creating, watching, updating and truncating a channel return a `Result` instead of throwing.** That
covers `StreamChatClient.queryChannel`, `watchChannel`, `createChannel`, `queryChannelsOnline`, `updateChannel`,
`truncateChannel`, `queryMembers`, `acceptChannelInvite`, `rejectChannelInvite`, `addChannelMembers`,
`removeChannelMembers` and `inviteChannelMembers`, and `Channel.query`, `watch`, `create`, `update`, `truncate`,
`queryMembers`, `acceptInvite`, `rejectInvite`, `addMembers`, `removeMembers` and `inviteMembers`. A `try`/`catch`
around one still compiles, but no longer catches a failed call: read the returned `Result` instead.
`queryChannelsOnline` still throws a `StateError` when no user is connected, and `queryChannels` still reports a
failure as an error on its stream.

```dart
// v10
try {
  await channel.addMembers([userId]);
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await channel.addMembers([ChannelMemberData(userId: userId)]);
if (result case Failure(:final error)) report(error);
```

**`queryChannel`, `watchChannel` and `createChannel`, and `Channel.query`, `watch` and `create`, answer a
`ChannelStateResponse`** where v10 answered the `ChannelState`. Read the state off `channelState`. When
`Channel.query` reads the state from the offline storage, the response has a `0ms` duration.

```dart
// v10
final state = await channel.watch();

// v11
final state = (await channel.watch()).getOrThrow().channelState;
```

**The invite and member calls answer an `UpdateChannelResponse`**, where v10 answered an `AcceptInviteResponse`,
`RejectInviteResponse`, `AddMembersResponse`, `RemoveMembersResponse` or `InviteMembersResponse`; those are removed.
Its `channel` is nullable and its `members` is always a list. `truncateChannel` and `Channel.truncate` answer a
`TruncateChannelResponse` where v10 answered an `EmptyResponse`.

**The responses no longer decode JSON.** `QueryChannelsResponse`, `QueryMembersResponse`, `UpdateChannelResponse` and
`ChannelStateResponse` are plain classes that compare by value; build them with their constructors. `duration` is a
non-nullable `String`. A `ChatPersistenceClient` answering `queryChannelStates` writes
`QueryChannelsResponse(duration: '0ms', channels: states)` where v10 wrote `QueryChannelsResponse()..channels = states`.

**`ChannelState`, `ChannelModel`, `Member` and `PredefinedFilter` no longer decode from or encode to JSON.** The
events and models that embed a channel or a member still decode from the same keys. `ChannelModel.topLevelFields`,
which listed its JSON keys, is gone with the JSON. `ChannelConfig` loses `fromJson` and `toJson`.

**`ChannelState`, `ChannelModel`, `Member`, `ChannelConfig` and `PredefinedFilter` compare by value, and the first
three's `copyWith` clears a field passed as `null`.** v10 kept the current value; now a nullable field is set to
`null`, and `createdAt`, `updatedAt`, `ChannelModel.config` and `Member.userId` get their default again. Leave an
argument out to keep its value. `Member` is no longer an `Equatable`, so `props` is gone. `ChannelModel.merge` is
unchanged.

```dart
// v10: keeps the members when newMembers is null
state.copyWith(members: newMembers);

// v11
state.copyWith(members: newMembers ?? state.members);
```

**`ChannelModel`'s `ownCapabilities` argument takes `ChannelCapability`s**, where v10 took strings:
`ChannelModel(ownCapabilities: [ChannelCapability.sendMessage])`.

**`Member.copyWith` no longer takes `role`,** which it ignored; set `channelRole`. A member's `role`, and a
channel's `hide_messages_before` and `mute_expires_at`, are no longer kept in `custom`.

**The data a channel is created or updated with is typed.** `Channel` and `StreamChatClient.channel` take a
`CreateChannelData` as `data` instead of `custom`, `name` and `image`; `queryChannel`, `watchChannel` and
`createChannel` take one as `channelData`; and `updateChannel` and `Channel.update` take an `UpdateChannelData`
instead of a map. Both hold the `members`, `invites`, `team`, `frozen` and `disabled` fields, with everything else
in `custom`. A channel's name and image are custom data under `name` and `image`, and the `name`, `image` and
`custom` setters still work before the channel is initialized.

```dart
// v10
final channel = client.channel('messaging', id: 'team', custom: {
  'name': 'Team',
  'members': [me, {'user_id': other, 'channel_role': 'channel_moderator'}],
});
await channel.update({'name': 'Team', 'frozen': true});

// v11
final channel = client.channel('messaging', id: 'team', data: CreateChannelData(
  members: [ChannelMemberData(userId: me), ChannelMemberData(userId: other, channelRole: 'channel_moderator')],
  custom: {'name': 'Team'},
));
await channel.update(const UpdateChannelData(frozen: true, custom: {'name': 'Team'}));
```

**The data can no longer set a channel's filter tags, config overrides or auto-translation settings.** An entry
with one of those names in `custom` is custom data.

**`addChannelMembers` and `inviteChannelMembers`, and `Channel.addMembers` and `inviteMembers`, take
`ChannelMemberData`s instead of user ids,** so a member's channel role and custom data can be set as it is added or
invited. `removeMembers` still takes ids.

**A member v11 adds carries an entry named `custom` in its custom data.** That covers members added when creating a
channel and by `addMembers` and `inviteMembers`. Without custom data, the member reads back with
`custom: {'custom': null}`. With custom data, a channel query reads it as the member's custom data, but its events
and other SDKs see it nested under `custom`. A member that already belongs to the channel
keeps its custom data.

**In `stream_chat_flutter_core`, the calls built on these return a `Result` too.** `StreamChannel.queryBeforeMessage`
and `queryAfterMessage` answer a `Result<ChannelState>`; `loadChannelAtMessage`, `loadChannelAtTimestamp`,
`reloadChannel` and `queryMembersAndWatchers` a `Result<void>`; and `queryMembers` a `Result<List<Member>>`.
`StreamChannelListController.getChannel` answers a `Result<Channel>` and `leaveChannel` a
`Result<UpdateChannelResponse>`.

**`stopChannelWatching` becomes `stopWatchingChannel`, and it and `Channel.stopWatching` return a `Result<void>`
instead of throwing.** The connection stops receiving the channel's events; membership is unaffected.

```dart
// v10
await client.stopChannelWatching(channelId, channelType);

// v11
final result = await client.stopWatchingChannel(channelId, channelType);
```

**`StreamChatApi.channel.queryChannel`, `queryChannels`, `updateChannel`, `acceptChannelInvite`,
`rejectChannelInvite`, `inviteChannelMembers`, `addMembers`, `removeMembers` and `truncateChannel`, and
`StreamChatApi.general.queryMembers`, are removed.** Call them on `StreamChatClient`.

**The hand-written HTTP layer is removed: `StreamChatApi`, `StreamHttpClient`, `StreamHttpClientOptions`,
`EmptyResponse` and `ErrorResponse`, and `StreamChatClient`'s `chatApi:` parameter.** Every call goes through the
client's own HTTP stack now. Configure it on `StreamChatClient`: `baseURL`, `connectTimeout` and `receiveTimeout` for
what `StreamHttpClientOptions` held, `chatApiInterceptors` to add interceptors (they take the place of the default
logging interceptor), and `httpClientAdapter` to swap the transport. A test that injected a fake `chatApi` stubs the
HTTP layer through `httpClientAdapter` instead.

> **Why:** the endpoints moved onto the generated client, which returns a `Result` for every call. The invite and
> member calls share one API response, so they answer one type. The public models stop being wire shapes, so the
> API payload can change without changing the type a caller holds, and the data a channel is created or updated
> with is checked by the compiler rather than discovered by the server.

### Channel and Member Custom Data

**`extraData` is renamed `custom` on `ChannelModel`, `Member` and `Channel`.** That covers the fields, the
constructor and `copyWith` arguments, `Channel.extraData` and `Channel.extraDataStream` (now `customStream`). The
`extraData` argument of `Channel` and `StreamChatClient.channel` becomes the `custom` of their `CreateChannelData` —
see [Channels and Members](#channels-and-members).

```dart
// v10
final channel = client.channel('messaging', id: 'general', extraData: {'topic': 'support'});
final topic = channel.extraData['topic'];

// v11
final channel = client.channel('messaging', id: 'general', data: const CreateChannelData(custom: {'topic': 'support'}));
final topic = channel.custom['topic'];
```

**The channel and member flags are fields, not custom data.** `ChannelModel.disabled`, `hidden` and `truncatedAt`
read the same, and `muted`, `blocked`, `truncatedBy`, the auto-translation settings and `Member.notificationsMuted`,
`status`, `banFromFutureChannels`, `futureChannelBanExpires` and `deletedAt` are new fields. `custom` no longer holds
any of their keys, and an entry with one of those names in `custom` or in `copyWith(custom:)` no longer sets the
field:

```dart
// v10
final hidden = channel.extraData['hidden'] == true;
final shown = model.copyWith(extraData: {...model.extraData, 'hidden': false});

// v11
final hidden = channel.hidden;
final shown = model.copyWith(hidden: false);
```

**An entry of `custom` named like one of the model's own fields stays in `custom`** and leaves the field alone.

**Filter and sort on a flag through its declared field,** such as `ChannelFilterField.hidden`, rather than
`.custom('hidden')`, which reads `custom` locally and finds nothing there.

> **Why:** the API calls it `custom`, and every migrated model takes that name. The flags arrive as fields of their
> own, so keeping them in the custom data let a custom entry with the same name overwrite them.

### User Custom Data

**`extraData` is renamed `custom` on `User` and `OwnUser`**, along with the constructor and `copyWith` arguments.

```dart
// v10
final color = user.extraData['favorite_color'];

// v11
final color = user.custom['favorite_color'];
```

**`User.name` is nullable and no longer falls back to the id.** It is null when the user has no name.
`User.nameOrId` answers the name, or the id when the name is missing or empty, which is what v10's `name`
answered. Use it wherever you name a user by text — a title, a label, a mention — and keep `name` where a
missing name matters, such as avatar initials or a sort:

```dart
// v10
Text(user.name);

// v11
Text(user.nameOrId);
```

A string interpolation still compiles with the nullable `name`, so check them by hand: `'${user.name} is typing'`
prints `null is typing` for a user with no name. That includes a custom `Translations` or `StreamChatLocalizations`
subclass overriding `userTypingText` or `pinnedByUserText`.

**The user fields are fields, not custom data.** `name` changes as described above, and `User.image` returns an
empty image URL as `''` instead of `null`; `deactivatedAt`, `deletedAt` and `shadowBanned` are new fields, and
`blockedUserIds` moves up from `OwnUser` to `User`. `custom` no longer holds any of their keys, and an entry with
one of those names in `custom` or in `copyWith(custom:)` no longer sets the field:

```dart
// v10
final renamed = user.copyWith(extraData: {...user.extraData, 'name': 'Jane'});

// v11
final renamed = user.copyWith(name: 'Jane');
```

**`OwnUser.fromUser` copies the user's fields and leaves the rest at their defaults.** v10 read an own user's
devices, mutes, unread counts, push preferences and privacy settings back out of the user's `extraData`; a `User`
no longer carries them.

**An entry of `custom` named like one of the user's own fields stays in `custom`** and leaves the field alone;
`toJson` leaves it out, so it cannot overwrite the field.

> **Why:** the API calls it `custom`, and every migrated model takes that name. A name that answered the id could
> not tell an unnamed user from a named one, so initials and sorts read the id as a name.

### Message Custom Data

**`extraData` is renamed `custom` on `Message`, `Attachment`, `Reaction` and `DraftMessage`**, along with the
constructor and `copyWith` arguments and the `extraData` argument of `Channel.sendStaticLocation` and
`startLiveLocationSharing`.

```dart
// v10
final priority = message.extraData['priority'];
final duration = attachment.extraData['duration'];

// v11
final priority = message.custom['priority'];
final duration = attachment.custom['duration'];
```

**A message's channel id, HTML, markup and deleted reply count are fields**, `Message.cid`, `html`, `mml` and
`deletedReplyCount`, and so are an attachment's Giphy renditions, `Attachment.giphy`. `custom` no longer holds
their keys, and an entry with one of those names in `custom` no longer sets the field. An edit sends the
message's markup, so it keeps it.

```dart
// v10
final html = message.extraData['html'] as String?;

// v11
final html = message.html;
```

**An entry of `custom` named like one of the model's own fields stays in `custom`** and leaves the field alone; it
is left out when the model is sent, so it cannot overwrite the field.

> **Why:** the API calls it `custom`, and every migrated model takes that name.

### Moderation

**Muting, banning and flagging return a `Result` instead of throwing**, on both `StreamChatClient`
and `Channel`. `muteUser` and `unmuteUser` answer with the ids that matched no user, and the flag
methods with the review queue item the flag created; the rest carry no value. `OwnUser.mutes` follows
the `notification.mutes_updated` event and `OwnUser.channelMutes` the
`notification.channel_mutes_updated` event, as they always did.

```dart
// v10
try {
  await client.banUser(userId, {'timeout': 30, 'reason': 'spam'});
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await client.moderation.banUser(
  userId,
  timeout: const Duration(minutes: 30),
  reason: 'spam',
);
result.fold(
  onSuccess: (_) => showBanned(),
  onFailure: (error, _) => report(error),
);
```

**`banUser`'s options map becomes named parameters**, mirroring the endpoint: `channelCid`,
`timeout`, `reason`, `shadow`, `ipBan` and `deleteMessages`. `timeout` is a `Duration` applied with
minute granularity, and never as less than one minute — a shorter one would mean no expiry at all.
On `Channel`, `banMember` and `shadowBan` take the same set
minus `channelCid`, which the channel supplies itself — so the `{'type': ..., 'id': ...}` pair those
methods used to send is gone, and with it a pair the API deprecated in favour of `channel_cid`.

**`unbanUser` takes only `channelCid`.** `remove_future_channels_ban` and `reason` were accepted by
the v1 endpoint and are not by its replacement. If you passed either through the options map, they no
longer reach the server.

**`removeShadowBan` is removed** from both `StreamChatClient.moderation` and `Channel`. It passed
`shadow: true` to unban, which no version of that endpoint has ever read, so it did exactly what
`unbanUser` and `Channel.unbanMember` do. Call those — they lift a shadow ban like any other.

**`unflagMessage` and `unflagUser` are removed**, rather than returning a `Result`. There is no v2
endpoint for them, and the v1 one stopped removing flags: it validated the request, answered
successfully, and left the flag in place. Both were deprecated here for that reason before v11. To
act on a flag, use the review queue through `DefaultApi.submitAction`.

**`flagMessage` and `flagUser` gain `reason` and `custom`,** which the endpoint stores alongside the
flag for whoever reviews it.

**These endpoints moved to the moderation v2 API.** `muteUser`, `unmuteUser`, `banUser`, `unbanUser`
and the flag methods now call `/api/v2/moderation/`, where our other SDKs already call them. Those
endpoints are in beta and are refused for an app explicitly pinned to the v1 moderation flow
(`moderation_enabled: false`) — contact support to enable moderation v2 if your app is one of them.
Muting and unmuting a *channel* are unaffected: they were already the endpoint the generated client
calls.

**The client's moderation methods moved to `client.moderation`.** They are now grouped on a
`ModerationClient`, reached through one field:

```dart
// v10
await client.muteUser(userId);

// v11
await client.moderation.muteUser(userId);
```

`Channel`'s moderation methods — `banMember`, `unbanMember`, `shadowBan`, `mute`, `unmute`
and `queryBannedUsers` — keep their place, because they are scoped to that channel.
`queryBannedUsers` stays on the client too.

**`queryBannedUsers` returns a `Result` instead of throwing**, on both the client and the channel.

```dart
// v10
final response = await channel.queryBannedUsers();
final bannedIds = response.bans.map((ban) => ban.user.id);

// v11
final result = await channel.queryBannedUsers();
final bannedIds = result.getOrNull()?.bans.map((ban) => ban.user.id);
```

**A `BannedUser`'s `createdAt` is non-nullable,** and required when you construct one. Every ban has
a creation time, so `ban.createdAt?.…` becomes `ban.createdAt.…`.

**`BannedUser` and `QueryBannedUsersResponse` no longer decode from or encode to JSON.** Both are
immutable and compare by value: `BannedUser` is no longer an `Equatable`, and the response's
`duration` and `bans` are set through its constructor. `BannedUser.copyWith` now clears a nullable
field passed as `null` rather than keeping it.

**`StreamChatApi.moderation` is removed,** with the `ModerationApi` it returned. Call
`StreamChatClient.queryBannedUsers` instead.

**`ModerationAction.action` is removed.** A `ModerationAction` is a `String`, so use it directly:
`message.moderation?.action.action` becomes `message.moderation?.action`. The same goes for the
`rawType` of `MessageType`, `AttachmentType`, `RoleType` and the push preference levels, and for
`ChannelCapability.capability` — see the [Symbol Map](#symbol-map).

### App Settings

**`getAppSettings` returns a `Result` instead of throwing, and answers the whole response** rather than the
settings alone, so read them off `.app`. `AppSettings` and `UploadConfig` keep their fields and defaults, and
`client.appSettings` — the copy `connectUser` loads — is unchanged.

```dart
// v10
try {
  final settings = await client.getAppSettings();
  useSettings(settings);
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await client.getAppSettings();
result.fold(
  onSuccess: (response) => useSettings(response.app),
  onFailure: (error, _) => report(error),
);
```

**`GetAppSettingsResponse` is renamed `AppSettingsResponse`,** with the same `duration` and `app` fields.

**`AppSettings`, `UploadConfig` and `AppSettingsResponse` no longer decode JSON.** All three are plain classes;
build them with their constructors — `AppSettingsResponse(duration: '0ms', app: settings)` where v10 wrote
`GetAppSettingsResponse()..app = settings`. `const AppSettings()`, `const UploadConfig()` and
`UploadConfig.defaultSizeLimit` are unchanged.

**`AppSettingsResponse.duration` is a non-nullable `String`**, where v10 typed it `String?`.

**`AppSettings` and `UploadConfig` no longer extend `Equatable`.** They still compare by value, `props` is
gone, and both gain `copyWith`.

### Guest Users

**`connectGuestUser` is unchanged.** It still returns the connected `OwnUser`, and still throws a
`StreamException` when the guest cannot be created or the connection fails.

**`StreamChatApi.guest` and `ConnectGuestUserResponse` are removed.** `connectGuestUser` creates the guest and
connects it in one call; there is no separate call that only creates one.

**The guest no longer stores your client state as custom data.** v10 sent the whole user, so fields such as
`online`, `banned`, the unread counts, devices and push preferences were saved on the new guest as custom data, and
some came back: an `OwnUser`'s `pushPreferences` on the returned user and in `extraData` when the guest was
queried, and the unread counts when connecting with `connectWebSocket: false`. None of them was ever applied to the
guest. v11 sends its id, name, image, language, `invisible`, an `OwnUser`'s privacy settings, and your own
`extraData`. If you read one of those values back, store it as a custom field of your own instead.

### Polls

**Every poll call returns a `Result` instead of throwing,** on `StreamChatClient` and on `Channel`.
`deletePoll` and `deletePollOption` carry no value on success. Calling a `Channel` method on a channel that is not
initialized still throws a `StateError`, as in v10.

```dart
// v10
try {
  final response = await client.getPoll(pollId);
  showPoll(response.poll);
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await client.getPoll(pollId);
result.fold(
  onSuccess: (response) => showPoll(response.poll),
  onFailure: (error, _) => report(error),
);
```

**`Channel.sendPoll` reports both of its steps through the `Result`.** It creates the poll and then sends it in a
message; a failure in either comes back as a `Failure`, where v10 threw. If the message fails, the poll stays created.

**Eight responses become three.** Creating, fetching and updating a poll all answer a `PollResponse`; the same calls
on an option answer a `PollOptionResponse`; casting and removing a vote answer a `PollVoteResponse`. The fields are
unchanged, except that `PollVoteResponse.vote` is nullable.

```dart
// v10
final CreatePollResponse created = await client.createPoll(poll);

// v11
final Result<PollResponse> created = await client.createPoll(poll);
```

**`queryPolls` and `queryPollVotes` take `limit`, `next` and `prev`** instead of a `PaginationParams`. `limit` is still
10 when omitted. The offset and id-based fields of `PaginationParams` never had an effect on these queries. The
responses now carry a `prev` cursor next to `next`; pass it as `prev` to fetch the page before.

```dart
// v10
await channel.queryPollVotes(pollId, pagination: PaginationParams(limit: 10, next: cursor));

// v11
await channel.queryPollVotes(pollId, limit: 10, next: cursor);
```

**A missing id is a failure, not an `ArgumentError`.** `Channel.castPollVote` with an option that has no id, and
`removePollVote` with a vote that has none, return a `Failure` carrying a `StreamClientException`.

**`VotingVisibility` is an extension type over its wire string.** `VotingVisibility.public` and
`VotingVisibility.anonymous` read the same, and a visibility the SDK does not name is kept rather than rejected.
A `switch` over it needs a default arm, and `.name` / `.values` are gone — it is a `String`, so use it directly.

**`Poll`, `PollOption`, `PollVote` and the responses no longer decode JSON.** Build them with their constructors —
`PollResponse(duration: '0ms', poll: poll)` where v10 wrote `CreatePollResponse()..poll = poll`. `Message.poll` and
the poll events still decode from the same keys. `Poll.topLevelFields` and
`PollOption.topLevelFields`, which listed their JSON keys, are gone with the JSON.

**`Poll`, `PollOption` and `PollVote` no longer extend `Equatable`.** They still compare by value and `props` is gone.
`Poll` and `PollOption` now include their custom data in `==`: two polls that differ only in custom data are no
longer equal, so neither are the messages that carry them, and a widget comparing them rebuilds when only custom
data changes.

**`extraData` is renamed `custom`, and holds the poll's custom data verbatim.** `Poll.custom` and
`PollOption.custom` hold what the API returns as custom data, and the requests send it back as custom data; the
same rename applies to `StreamPollController.addOption` and `updateOption`. In v10 an entry named like one of the
poll's own fields — `name`, `is_closed`, an option's `text` — overwrote that field in the request body; it is now
stored as custom data under that name.

```dart
// v10
final topic = poll.extraData['topic'];
Poll(name: 'Lunch?', options: options, extraData: {'topic': 'food'});

// v11
final topic = poll.custom['topic'];
Poll(name: 'Lunch?', options: options, custom: {'topic': 'food'});
```

**`copyWith` on `Poll`, `PollOption` and `PollVote` is freezed's.** Passing `null` for a nullable field clears it,
where v10 kept the value: `description`, `nameI18n`, `descriptionI18n`, `createdById` and `createdBy` on `Poll`,
`textI18n` on `PollOption`, and every nullable field of `PollVote`. `Poll.maxVotesAllowed` and `PollOption.id`
already cleared. Passing `null` for `Poll.id`, `createdAt` or `updatedAt`, or a vote's `createdAt` or
`updatedAt`, applies the constructor default — a new id or the current time — instead of keeping the value. Omit
the argument to keep a value.

```dart
// v10: description stays 'Pick one'
poll.copyWith(description: null);

// v11: description is null; omit it to keep it
poll.copyWith(description: null);
poll.copyWith(name: 'Dinner?');
```

**`StreamChatApi.polls` is removed.** Call the poll methods on `StreamChatClient` or `Channel` instead.

### Message Reminders

**Every reminder call returns a `Result` instead of throwing,** on `StreamChatClient` and on `Channel`. Calling a
`Channel` method on a channel that is not initialized still throws a `StateError`, as in v10.

```dart
// v10
try {
  final response = await client.createReminder(messageId, remindAt: remindAt);
  showReminder(response.reminder);
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await client.createReminder(messageId, remindAt: remindAt);
result.fold(
  onSuccess: (response) => showReminder(response.reminder),
  onFailure: (error, _) => report(error),
);
```

**`deleteReminder` answers a `DeleteReminderResponse`** where v10 answered an `EmptyResponse`. It carries only
`duration` today.

**`queryReminders` takes `limit`, `next` and `prev`** instead of a `PaginationParams`. `limit` is still 10 when
omitted. The offset and id-based fields of `PaginationParams` never had an effect on this query. The response now
carries a `prev` cursor next to `next`; pass it as `prev` to fetch the page before.

```dart
// v10
await client.queryReminders(pagination: PaginationParams(limit: 10, next: cursor));

// v11
await client.queryReminders(limit: 10, next: cursor);
```

**`MessageReminder` and the reminder responses no longer decode JSON.** Build them with their constructors —
`CreateReminderResponse(duration: '0ms', reminder: reminder)` where v10 wrote
`CreateReminderResponse()..reminder = reminder`. `Message.reminder` and the reminder events still decode from the
same keys. `MessageReminder` is no longer an `Equatable`: equality and `merge` are unchanged, and `props` is
gone. Its `copyWith` clears a nullable field passed as `null` and resets a date passed as `null` to now.

**`StreamChatApi.reminders` is removed.** Call the reminder methods on `StreamChatClient` or `Channel` instead.

> **Why:** a failure is a value the caller handles where it happens, and the public models stop being wire shapes,
> so the API payload can change without changing the type a caller holds.

### Threads & Drafts

**Every thread and draft call returns a `Result` instead of throwing,** on `StreamChatClient` and on `Channel`.
Calling a `Channel` method on a channel that is not initialized still throws a `StateError`, as in v10.

```dart
// v10
try {
  final response = await client.queryThreads();
  showThreads(response.threads);
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await client.queryThreads();
result.fold(
  onSuccess: (response) => showThreads(response.threads),
  onFailure: (error, _) => report(error),
);
```

**`partialUpdateThread` is renamed `updateThreadPartial`,** and answers an `UpdateThreadPartialResponse` where v10
answered an `UpdateThreadResponse`. The thread it carries has no latest replies, reads or draft, as before.

**`deleteDraft` returns a `Result<void>`** where v10 returned an `EmptyResponse`.

**`queryThreads` and `queryDrafts` take `limit`, `next` and `prev`** instead of a `PaginationParams`.
`queryThreads` still pages by 10 when `limit` is omitted. The offset and id-based fields of `PaginationParams` never
had an effect on these queries. The responses now carry a `prev` cursor next to `next`; pass it as `prev` to fetch
the page before.

```dart
// v10
await client.queryDrafts(pagination: PaginationParams(limit: 20, next: cursor));

// v11
await client.queryDrafts(limit: 20, next: cursor);
```

**`Thread`, `ThreadParticipant` and the thread and draft responses no longer decode JSON.** Build them with their
constructors — `GetDraftResponse(duration: '0ms', draft: draft)` where v10 wrote `GetDraftResponse()..draft = draft`.
Thread events still decode from the same keys. `Thread` and `ThreadParticipant` are no longer `Equatable`s:
`Thread.merge` is unchanged and `props` is gone, and two threads that differ only in `custom` are no longer equal.
`Thread.topLevelFields`, which listed its JSON keys, is gone with the JSON. `ThreadOptions` loses `toJson` and
`props` and gains `copyWith`. `DraftResponse`, the base class of the create and get draft responses, is removed.

**`Thread.copyWith` and `ThreadParticipant.copyWith` clear a field passed as `null`.** v10 kept the current value;
now a nullable field is set to `null`, and `Thread.createdAt` and `updatedAt` get a fresh default. Leave an argument
out to keep its value. The arguments for the fields that are never null — `Thread.channelCid`, `replyCount` and the
like, and `ThreadParticipant.channelCid`, `createdAt` and `lastReadAt` — are non-nullable, so a call that passed a
nullable value no longer compiles.

```dart
// v10: keeps the title when newTitle is null
thread.copyWith(title: newTitle);

// v11
thread.copyWith(title: newTitle ?? thread.title);
```

**`Thread.extraData` is renamed `custom`,** and holds the custom data exactly as the API returns it, including an
entry named like one of the thread's own fields.

```dart
// v10
final topic = thread.extraData['topic'];

// v11
final topic = thread.custom['topic'];
```

**`StreamChatApi.threads` is removed.** Call the thread methods on `StreamChatClient` or `Channel` instead.

> **Why:** a failure is a value the caller handles where it happens, and the public models stop being wire shapes,
> so the API payload can change without changing the type a caller holds.

### File Upload

**Uploads and deletes return a `Result` instead of throwing.** `sendImage`, `sendFile`, `uploadImage` and
`uploadFile` answer an `UploadedFile`, and the deletes carry no value on success. That holds on `Channel` and on
`AttachmentFileUploader`. A canceled upload is a failure whose error is a `StreamNetworkException` with
`isCancelled` set.

```dart
// v10
try {
  final response = await channel.sendImage(file);
  setImage(response.file);
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await channel.sendImage(file);
result.fold(
  onSuccess: (uploaded) => setImage(uploaded.fileUrl),
  onFailure: (error, _) => report(error),
);
```

**The response types are replaced by `UploadedFile`**, from `stream_core` and exported by this package.
`file` becomes `fileUrl`; `thumbUrl`, set for a video, is unchanged; `duration` is gone. Build one with
`UploadedFile(fileUrl: url)` where v10 wrote `SendFileResponse()..file = url`.

**A custom uploader returns a `Result`, and its provider receives a `Dio`.** Implement the same eight methods,
returning `Result`s, and build the uploader from the `Dio` the provider hands it — the client's own, with its
authentication and error handling.

**The `extraData` argument of `sendImage`, `sendFile`, `deleteImage` and `deleteFile` is renamed `custom`**, on
`StreamChatClient`, `Channel` and `AttachmentFileUploader`. A custom uploader renames it in its overrides.

```dart
// v10
StreamChatClient(apiKey, attachmentFileUploaderProvider: (httpClient) => MyUploader(httpClient));

// v11
StreamChatClient(apiKey, attachmentFileUploaderProvider: (dio) => MyUploader(dio));
```

### Messages

**`Moderation` and `ReactionGroup` are plain classes.** Neither decodes from or encodes to JSON any more, and
neither is an `Equatable`: equality is unchanged and `props` is gone. `Moderation` gains `copyWith`. A message
still carries them in `Message.moderation` and `Message.reactionGroups`, read from the API as before.

**`Action` is a plain class too, and compares by value.** It no longer decodes from or encodes to JSON, and it gains
`copyWith`. Two actions with the same fields are now equal, where v10 compared them by identity; an `Attachment`
holding them follows suit.

**`Attachment.fromData` and `toData` are removed.** They read and wrote the format the offline database stores,
which `stream_chat_persistence` now owns. If you called them to keep attachments somewhere yourself, write the fields
you need with your own code.

**`Message`, `Attachment`, `Draft` and `DraftMessage` are plain classes.** None of them decodes from or encodes to
JSON any more, and `topLevelFields`, which listed their JSON keys, is gone with the JSON. None of them is an
`Equatable`: equality is unchanged and `props` is gone. `Message`, `Attachment` and `DraftMessage` keep their
`copyWith`, which still keeps a field passed as `null`. `Draft.copyWith` clears `channel`, `parentId`,
`parentMessage` and `quotedMessage` when passed `null`, and takes the other fields as non-nullable values.

```dart
// v10
final message = Message.fromJson(json);
final copy = draft.copyWith(quotedMessage: null); // kept the quoted message

// v11
final message = Message(id: json['id'] as String, text: json['text'] as String?); // build it yourself
final copy = draft.copyWith(quotedMessage: null); // now clears the quoted message
```

**An attachment's Giphy renditions are typed.** `Attachment.giphy` is a `GiphyImages`, with one `GiphyImageData`
per rendition, where v10 kept them in `extraData['giphy']` as a map keyed by rendition name.
`Attachment.giphyInfo` returns `null` for a rendition without an address or with a width or height that is not a
number, where it threw on an empty one.

```dart
// v10
final giphy = attachment.extraData['giphy'] as Map?;
final url = (giphy?['fixed_height'] as Map?)?['url'] as String?;

// v11
final url = attachment.giphy?.fixedHeight.url;
```

**The marks and the local message state no longer serialize.** `MarkGroup`, `MessageMarker`, `OwnMark` and
`MessageMark` lose `fromJson`, `toJson` and `Equatable`, and still compare by value; `MarkGroup.copyWith` takes
non-nullable values. `AttachmentFile`, `UploadState`, `MessageState` and its nested states, and `MessageDeleteScope`
lose `fromJson` and `toJson`.

**`Reaction` and `Location` are plain classes.** Neither decodes from or encodes to JSON any more, and neither is an
`Equatable`; equality is unchanged, as is `Reaction.merge`. Messages, events, channel states, `sendReaction` and
the live location calls still carry them as before. `copyWith` on `Reaction`, `Location` and `ReactionGroup` clears
a nullable field passed as `null` and resets a date passed as `null` to now.

**`AttachmentTranscript` and `TranscriptLanguage` are plain classes.** Neither decodes from or encodes to JSON any
more, and neither is an `Equatable`: equality is unchanged, `props` is gone, and both gain `copyWith`. A recording
still carries its transcript in `Attachment.voiceTranscript`, read from the API and the offline database as before.

**`transcribeMessage` returns a `Result`.** On `StreamChatClient` and `Channel` it answers a
`Result<TranscribeMessageResponse>`, and a failure arrives as a `Failure` rather than a thrown exception. The
response is immutable, and its `message` is always there. `Channel.transcribeMessage` still marks the recordings
pending right away and puts the message back when the request fails.

```dart
// v10
try {
  await channel.transcribeMessage(message);
} on StreamChatError catch (e) {
  report(e);
}

// v11
final result = await channel.transcribeMessage(message);
if (result case Failure(:final error)) report(error);
```

```dart
// v10
final moderation = Moderation.fromJson(json);

// v11
const moderation = Moderation(action: ModerationAction.flag, originalText: 'original text');
```

**Every reaction call returns a `Result` instead of throwing,** on `StreamChatClient` and on `Channel`. Calling a
`Channel` method on a channel that is not initialized still throws a `StateError`, as in v10. `Channel.sendReaction`
and `deleteReaction` still show the change on the message straight away, and still undo it when the call fails.

```dart
// v10
try {
  await channel.sendReaction(message, Reaction(type: 'like'));
} on StreamChatException catch (e) {
  report(e);
}

// v11
final result = await channel.sendReaction(message, Reaction(type: 'like'));
if (result case Failure(:final error)) report(error);
```

**`deleteReaction` answers a `DeleteReactionResponse`** where v10 answered an `EmptyResponse`, carrying the message
and the reaction that was removed.

**`getReactions` answers a `GetReactionsResponse` and takes `limit` and `offset`,** where v10 answered a
`QueryReactionsResponse` and took a `PaginationParams`. **`queryReactions` takes `limit`, `next` and `prev`.** The
other fields of `PaginationParams` never had an effect on either call. A `QueryReactionsResponse` now carries a
`prev` cursor next to `next`; pass it as `prev` to fetch the page before.

```dart
// v10
await client.queryReactions(messageId, pagination: PaginationParams(limit: 20, next: cursor));

// v11
await client.queryReactions(messageId, limit: 20, next: cursor);
```

**The reaction responses no longer decode JSON.** Build them with their constructors —
`QueryReactionsResponse(duration: '0ms', reactions: reactions)` where v10 wrote
`QueryReactionsResponse()..reactions = reactions`. `SendReactionResponse` no longer extends `MessageResponse`.

**Reading, translating and searching messages returns a `Result` too:** `getMessage`, `getManyMessages`,
`getReplies`, `translateMessage` and `search` on `StreamChatClient`, and all but `getMessage` on `Channel`.
`Channel.getReplies` still adds the replies to the thread state and `Channel.translateMessage` still merges the
translation into the channel state, only on success. `Channel.search` and `getManyMessages` still throw a
`StateError` on a channel that is not initialized, as in v10. `StreamChannel.getMessage` and `getReplies` return a
`Result` as well.

**`getMessagesById` is renamed `getManyMessages`** and answers a `GetManyMessagesResponse`.

**`getReplies` takes a required `limit` and the reply ids directly,** where v10 took a `PaginationParams`. A call
that passed none got up to 100 replies; it now picks its page size. The response is a `GetRepliesResponse`.

```dart
// v10
await channel.getReplies(parentId, options: PaginationParams(limit: 30, lessThan: oldestReplyId));

// v11
await channel.getReplies(parentId, limit: 30, idLt: oldestReplyId);
```

**`translateMessage` takes a `TranslationLanguage`,** with a constant for every language translation supports.

```dart
// v10
await channel.translateMessage(message.id, 'fr');

// v11
await channel.translateMessage(message.id, TranslationLanguage.fr);
await channel.translateMessage(message.id, TranslationLanguage(user.language!)); // a code held as a string
```

**`search` takes `limit`, `offset` and `next`,** and each of its results is a `SearchMessageResult` carrying the
message and its channel, where v10 reused `GetMessageResponse`. The search list widgets follow:
`StreamMessageSearchListView`'s callbacks and builders receive a `SearchMessageResult`, and
`StreamMessageSearchListTile.messageResponse` is `searchResult`.

**`GetMessageResponse.channel` is non-nullable,** and the read responses no longer decode JSON: build them with their
constructors.

**`sendAction` returns a `Result` too, and takes its form data as a `Map<String, String>`.** On `StreamChatClient`
it no longer takes the channel id and type. `Channel.sendAction` still replaces the message with the one the action
left, or removes it when the action leaves none, as canceling a Giphy command does; a failure leaves the channel
as it was. `SendActionResponse` no longer decodes JSON: build it with its constructor.

```dart
// v10
await client.sendAction(channel.id!, channel.type, message.id, {'image_action': 'shuffle'});

// v11
await client.sendAction(message.id, {'image_action': 'shuffle'});
```

**Sending, updating, pinning and deleting a message return a `Result` too,** on `StreamChatClient` and `Channel`.
`Channel` still shows the change straight away, keeps a message that fails in a failed state, and retries it later
when the failure is one a retry can fix; the failure is returned rather than thrown. `Channel.retryMessage`,
`sendStaticLocation` and `startLiveLocationSharing` return a `Result` as well, and `sendPoll` is unchanged.

```dart
// v10
try {
  await channel.sendMessage(Message(text: 'Hello'));
} on StreamChatException catch (error) {
  showError(error);
}

// v11
final result = await channel.sendMessage(Message(text: 'Hello'));
if (result case Failure(:final error)) showError(error);
```

**`partialUpdateMessage` is renamed `updateMessagePartial`** and answers an `UpdateMessagePartialResponse`, as
`pinMessage` and `unpinMessage` do. **Deleting a message answers a `DeleteMessageResponse`** instead of an
`EmptyResponse`, also when `Channel` deletes a message that was never sent: that one has a `0ms` duration.

**`SendMessageResponse` and `UpdateMessageResponse` no longer decode JSON** and no longer extend `MessageResponse`,
which is removed: build them with their constructors. `StreamChatApi.message` and `MessageApi` are removed.

> **Why:** a failure is a value the caller handles where it happens, and the public models stop being wire shapes,
> so the API payload can change without changing the type a caller holds.

### Channel Truncation

**`ChannelClientState.truncate` truncates the channel.** It removes the messages, pinned messages and thread
replies sent before `truncatedAt`, or before now when omitted, and keeps the ones sent after it and the ones not
sent yet. When the loaded messages are the latest ones and some of them are removed, it also lowers an unread
count higher than the messages left. To only empty the loaded messages, as `truncate` did in v10, call
`clearMessages`.

```dart
// v10
channel.state?.truncate();

// v11
channel.state?.clearMessages();
```

**A custom `ChatPersistenceClient` implements `truncateChannel`.** It removes the channel's stored messages and
pinned messages sent before `truncatedAt`, or before now when it is null, and keeps the messages not sent yet.

> **Why:** v10 removed every message on truncation, including the ones sent after it and the ones still being
> sent, so they vanished until the next query. A `truncate` that does what its name says, and a separate
> `clearMessages` for a reload, keeps both callers correct.

### Message States

**`MessageState.sending` and `MessageState.updating` are factories.** They take the request's `skipPush` and
`skipEnrichUrl`, both `false` by default, so add `()` where you used the constants. A `const` expression that used
one becomes `final`.

```dart
// v10
message.copyWith(state: MessageState.sending);

// v11
message.copyWith(state: MessageState.sending());
```

**A partial update has its own state.** While `partialUpdateMessage`, `pinMessage` or `unpinMessage` runs, the
message is in `OutgoingState.partialUpdating`, carrying the update's `set`, `unset` and `skipEnrichUrl`, rather than
`updating`. `isUpdating` is true for both. An exhaustive `switch` over `OutgoingState` needs the new case, and the
`when` and `map` helpers take a `partialUpdating` callback.

**A custom `ChatPersistenceClient` implements `settleInterruptedRequests`.** The client calls it once connected,
before any channel loads, to mark the stored messages left sending, updating or deleting as failed, keeping the
options their requests were made with. `MessageState.settled` gives the failed state for each.

> **Why:** each request in progress now keeps what is needed to send it again, mirroring its failed state, so a
> send, edit or delete interrupted by the app closing is retried as it was made.

### Localizations

**Every string has a US English default.** A class that extends `StreamChatLocalizations` or
`GlobalStreamChatLocalizations` overrides only the strings it translates; the rest, including strings added in later
releases, show in US English. To translate the screen-reader strings as well, override `accessibility`. A class that
implements `StreamChatLocalizations` still has to add every string, so extend it instead.

**`unreadMessagesSeparatorText` is removed.** Override `unreadMessagesSeparatorLabel`, which shows the count, to
translate the unread separator.

```dart
// v10
@override
String unreadMessagesSeparatorText() => 'Neue Nachrichten';

// v11
@override
String unreadMessagesSeparatorLabel({required int count}) {
  return Intl.plural(
    count,
    one: '$count ungelesene Nachricht',
    other: '$count ungelesene Nachrichten',
    locale: 'de',
  );
}
```

**`StreamChatLocalizationsEn` formats dates as US English.** `scheduledMessageSendAtText`,
`scheduledMessageScheduledForText`, `scheduleTomorrowText` and `scheduleWeekdayText` format as US English whatever its
`localeName`, so `StreamChatLocalizationsEn(localeName: 'en_GB')` shows "Mon, Jan 15". Override them to format for
another English locale.

> **Why:** an abstract string broke every custom language each time the SDK added one. Defaults make an added string
> safe and leave one English copy to maintain.

### Material and Cupertino

`stream_chat_flutter` is built on [`material_ui`](https://pub.dev/packages/material_ui) and
[`cupertino_ui`](https://pub.dev/packages/cupertino_ui) instead of Flutter's own `material.dart` and
`cupertino.dart`. The two libraries declare their own `ThemeData`, `ThemeExtension` and `MaterialLocalizations`
types, unrelated to Flutter's, so the SDK reads its theme and localizations only from `material_ui`'s `MaterialApp`.

#### Key Changes:

- Stream's theme extensions, such as `StreamChatThemeData` and `StreamTheme`, are `material_ui` `ThemeExtension`s.
  Set through Flutter's own `ThemeData`, they are no longer read.
- The SDK's widgets look up `material_ui`'s `MaterialLocalizations`. An app still built on Flutter's own
  `MaterialApp` provides none, so the first SDK sheet or dialog it opens throws
  `No MaterialLocalizations found`.
- `GlobalMaterialLocalizations` and `GlobalCupertinoLocalizations`, re-exported from `stream_chat_localizations`,
  come from `material_ui` and `cupertino_ui`.

#### Migration Steps:

Add `material_ui` (and `cupertino_ui`, if you use Cupertino widgets) to your dependencies and replace the
Material and Cupertino imports throughout your app:

**Before:**
```dart
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

MaterialApp(
  theme: ThemeData(extensions: [StreamTheme(brightness: Brightness.light)]),
  localizationsDelegates: const [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ],
  home: const ChannelListPage(),
);
```

**After:**
```dart
import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:stream_chat_localizations/stream_chat_localizations.dart';

MaterialApp(
  theme: ThemeData(extensions: [StreamTheme(brightness: Brightness.light)]),
  localizationsDelegates: GlobalStreamChatLocalizations.delegates,
  home: const ChannelListPage(),
);
```

The code reads the same; only the imports change. If you use a package that is still built on Flutter's own
Material library, wrap your app in `material_ui`'s `MaterialUiCompatibilityBridge` until that package moves to
`material_ui`:

```dart
MaterialApp(
  builder: (context, child) => MaterialUiCompatibilityBridge(child: child!),
  // ...
);
```

Wrapping only that package's widgets doesn't cover the sheets and dialogs it opens, which then throw
`No MaterialLocalizations found`.

---

## Migration Checklist

Work top to bottom; each item is independently verifiable.

- [ ] Update `stream_chat` (and any of `stream_chat_flutter`, `stream_chat_flutter_core`,
      `stream_chat_persistence`, `stream_chat_localizations` you depend on) to `^11.0.0`
- [ ] Wrap or fold every API call that previously used `try`/`catch` — see [Error Handling](#error-handling)
- [ ] Replace `on StreamChatNetworkError catch` with a `switch` over the sealed `StreamException` family — see
      [The error type changed too](#the-error-type-changed-too)
- [ ] Replace `ChatErrorCode` comparisons with `StreamErrorCode` constants
- [ ] Apply every row of the [Symbol Map](#symbol-map)
- [ ] Re-check custom data access: fields that used to arrive in `extraData` may now be typed properties
- [ ] If you implement `AttachmentFileUploader`, return a `Result` from it and rename `extraData` to `custom` — see
      [File Upload](#file-upload)
- [ ] If you pass a custom `onMarkChannelsDelivered` to `ChannelDeliveryReporter`, return a `Result` from it — see
      [Read Receipts](#read-receipts)
- [ ] If you build a `KeyStrokeHandler` with your own callbacks, return a `Result` from them — see
      [Sending Events](#sending-events)
- [ ] If you persist models yourself, re-check nullability as endpoints move to the generated types, which are nullable wherever the API allows it
- [ ] Replace `sort: null` on any list controller with `XSort.empty` if you relied on server ordering — see
      [Sorting](#sorting)
- [ ] If you call `ChannelClientState.truncate()` to empty the loaded messages, call `clearMessages()` — see
  [Channel Truncation](#channel-truncation)
- [ ] If you implement `ChatPersistenceClient`, implement `truncateChannel` — see [Channel Truncation](#channel-truncation)
- [ ] If you use `stream_chat_persistence`, expect one cold start after upgrading — see [Offline Cache](#offline-cache)
- [ ] Add `()` to `MessageState.sending` and `MessageState.updating`, and handle `OutgoingState.partialUpdating` in exhaustive
      `switch`es — see [Message States](#message-states)
- [ ] If you implement `ChatPersistenceClient`, implement `settleInterruptedRequests` — see [Message States](#message-states)
- [ ] Move event listeners onto the event classes (`on<MessageNewEvent>()`, a `switch` on the class with a default
      case), and read an event's `custom` where you read `extraData` — see [Real-time Events](#real-time-events)
- [ ] If you implement `ChatPersistenceClient`, retype `updateConnectionInfo` and `getConnectionInfo` — see
      [Real-time Events](#real-time-events)
- [ ] If a proxy, firewall or allow-list matches the WebSocket's path, add `/api/v2/connect` — see
      [Real-time Events](#real-time-events)
- [ ] If you translate the SDK yourself, override `unreadMessagesSeparatorLabel` instead of `unreadMessagesSeparatorText` — see
      [Localizations](#localizations)
- [ ] Replace `package:flutter/material.dart` and `package:flutter/cupertino.dart` with `material_ui` and `cupertino_ui`,
      and use `material_ui`'s `MaterialApp` — see [Material and Cupertino](#material-and-cupertino)
- [ ] Run `dart analyze` and your test suite; the analyzer finds most of the mechanical work for you

---

## For AI Agents

If you are an agent performing this upgrade in a consumer codebase, work in this order:

1. **Bump the dependency** and run `dart pub get`, then `dart analyze`. The error list is your work queue — do not
   try to find call sites by reading code first.
2. **Apply the [Symbol Map](#symbol-map) top to bottom, reading the `Kind` column first.** `renamed` and `moved` rows are whole-symbol rewrites; prefer an
   identifier-aware rewrite over plain text replacement so you don't hit substrings or comments.
3. **Fix error handling per call site**, not globally. `getOrThrow()` preserves existing behaviour and is the
   correct minimal change when the caller already has a `try`/`catch`; use `fold` when the caller should handle
   both branches. Never swallow a `Failure` by defaulting to `null`.
4. **Re-run `dart analyze` after each group** and stop when it is clean. Then run the consumer's tests — type
   changes that compile can still change runtime behaviour, especially around nullability.
5. **Do not edit anything under `package:stream_chat/open_api/`.** It is generated and regenerated from the spec.
6. **Report what you could not resolve** rather than guessing: a removed symbol with no replacement in the Symbol
   Map means the capability moved or was dropped, and that needs a human decision.

---

## Contributing to this guide

If your PR lands a breaking change, add to this guide **in the same PR**. Three edits, in this order:

1. A row per changed symbol in the [Symbol Map](#symbol-map).
2. A row in [Quick Reference](#quick-reference) if the feature area is not listed yet.
3. A section under [Feature Areas](#feature-areas) using this template:

```markdown
### <Feature name>

#### Key Changes:

- <one bullet per user-visible change>

#### Migration Steps:

**Before:**
```dart
// v10 call site
```

**After:**
```dart
// v11 call site
```

> **Why:** <the reason the break was taken — long-term maintainability, or consistency with our other SDKs>
```

Keep the `Why` line. It is what tells a reader whether the change is worth arguing with, and it is the same
justification the PR needed in order to break API at all.

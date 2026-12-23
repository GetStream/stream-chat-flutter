#!/usr/bin/env python3
"""Regenerates the scope tables in openapi-migration/*.md from the SDK itself.

    python3 openapi-migration/tool/generate_plan.py            # regenerate + report
    python3 openapi-migration/tool/generate_plan.py --check     # report only, non-zero on a gap

Run from the repo root. Prose sections (goal, decisions, risks) live in GROUPS
below; the tables are always derived from the code, so they cannot drift.

The report asserts these invariants:
  * every public method in the hand-written api layer belongs to exactly one group
  * every operation in the generated client is claimed by exactly one group
  * the stream_chat barrel exports nothing from the generated client
  * no other package or the sample app imports the generated client
  * no temporary adapter outlives the group that removes it

A non-zero unclaimed count after a regeneration means the plan needs a new group
or a wider path prefix — treat it as a plan bug, not a script bug.
"""

import pathlib
import re
import sys
import textwrap

PKG = pathlib.Path('packages/stream_chat')
API_DIR = PKG / 'lib/src/core/api'
GENERATED_API = PKG / 'lib/open_api/api/default_api.dart'
OUT = pathlib.Path('openapi-migration')
BARREL = PKG / 'lib/stream_chat.dart'
CONSUMERS = [
    pathlib.Path('packages/stream_chat_flutter_core/lib'),
    pathlib.Path('packages/stream_chat_flutter/lib'),
    pathlib.Path('packages/stream_chat_persistence/lib'),
    pathlib.Path('packages/stream_chat_localizations/lib'),
    pathlib.Path('sample_app/lib'),
]
ADAPTER_TODO = re.compile(r'TODO\(openapi-migration\): remove in group (\d+)')


def read_handwritten():
    """{file: [(method, returnType)]} for the hand-written api layer."""
    out = {}
    sources = sorted(API_DIR.glob('*_api.dart')) + [API_DIR / 'attachment_file_uploader.dart']
    for f in sources:
        methods = [
            (m.group(2), m.group(1))
            for m in re.finditer(r'\n  Future<([^\n]+?)>\s+(\w+)\(', f.read_text())
        ]
        if f.name == 'attachment_file_uploader.dart':
            # the abstract interface declares each method, the impl repeats it
            methods = methods[:8]
        if methods:
            out[f.name] = methods
    return out


def read_generated():
    """[(verb, path, operation, responseType)] for the generated client.

    An operation that sends a query parameter as JSON is annotated on a private `_name` method, which the public
    `name` forwards to; it is listed under the public name.
    """
    return [
        (verb, path, response, operation.removeprefix('_'))
        for verb, path, response, operation in re.findall(
            r"@(GET|POST|PATCH|PUT|DELETE)\('([^']+)'\)\s*\n\s*Future<Result<(\w+)>>\s+(\w+)\(",
            GENERATED_API.read_text(),
        )
    ]


# Every 'VERB /path' named by only_ops or unless_ops, so the report can flag one that matches no operation.
EXACT_OPS = set()


def owns(*prefixes, unless=(), unless_ops=()):
    """Claims every operation under one of the path prefixes, except those under an `unless` prefix and the
    'VERB /path' operations in `unless_ops`."""
    EXACT_OPS.update(unless_ops)
    def match(verb, path):
        if any(path.startswith(x) for x in unless) or f'{verb} {path}' in unless_ops:
            return False
        return any(path.startswith(x) for x in prefixes)
    return match


def only_ops(*operations):
    """Claims exactly the given 'VERB /path' operations, for a group split out of another one's path."""
    EXACT_OPS.update(operations)
    def match(verb, path):
        return f'{verb} {path}' in operations
    return match


DONE = textwrap.dedent("""\
    - [ ] Every method above either routes through `DefaultApi` or is listed here as deliberately left
          hand-written, with the reason.
    - [ ] Public methods return `Future<Result<T>>`; no `getOrThrow()` inside the SDK.
    - [ ] Hand-written request/response DTOs for this group are deleted, or their retention is justified.
    - [ ] `copywith_audit.py` was run for every model that loses a v10 `copyWith`, every site it reports is
          handled, and the semantics change is in the CHANGELOG and the guide ([README rule 2](README.md#domain-models)).
    - [ ] `melos run analyze` clean, `melos run test:dart` green, persistence tests green if this group
          persists anything.
    - [ ] `migrations/v11-migration.md`: Symbol Map rows plus a feature section for every break.
    - [ ] CHANGELOG entry under `🛑️ Breaking` for each break; PR title `refactor(llc)!:`.
    - [ ] Decisions recorded in this file, and the status box ticked in `README.md`.
    - [ ] Public dartdoc follows [`STYLE_GUIDE.md` § Documentation](../STYLE_GUIDE.md#documentation)
          and [`EFFECTIVE_DART_DOC.md`](../EFFECTIVE_DART_DOC.md), including on symbols this group
          retyped but whose docs it left alone.
    - [ ] Tests follow [`TESTING.md`](../TESTING.md): no `group` organizing a file by method, each
          name states its subject and behaviour.
    """)

GROUPS = [
    dict(
        num='02', slug='devices', title='Devices',
        hand=[],
        match=owns('/api/v2/devices'),
        goal='Prove the whole pattern end to end on the smallest real surface: three methods, no persistence, '
             'no channel scope.',
        decisions=[],
        taken=textwrap.dedent("""\
            Revisited after landing: the group first adopted the generated `DeviceResponse`,
            `ListDevicesResponse` and `CreateDeviceRequestPushProvider` (now the shared `PushProviderName`)
            as public types. It now follows the [domain-model rules](README.md#domain-models), and the
            decisions below are the ones in force.

            - **`Device` stays our public type, in its v10 shape** (`id`, `pushProvider`), as a plain class with
              no JSON. The repository maps the generated `DeviceResponse` into it. The seven further fields the
              server sends (`user_id`, `created_at`, `disabled`, `disabled_reason`, `hardware_id`,
              `push_provider_name`, `voip`) are not exposed; adding any of them later is non-breaking.
            - **`ListDevicesResponse` is hand-written,** under its v10 name, as a plain class carrying `duration`
              and `devices`. An envelope rather than a bare list, so a field the server adds to the response can
              be exposed without changing the method's signature.
            - **`PushProvider` becomes an extension type over its wire string,** where v10 declared an enum, and
              `Device.pushProvider` is typed with it rather than `String`. The spec types the provider as
              `PushProviderName`, but the server does not check the one it answers with, so a device registered
              with a provider the SDK does not name still decodes, and a provider added later is a new constant
              rather than a breaking enum value. The repository maps it to the generated `PushProviderName` by
              its wire value. **This is the enum precedent for every later group:** a generated request enum
              gets a hand-written public type, so the generator's naming never reaches a signature.
            - **The write calls answer nothing.** `addDevice` and `removeDevice` return `Result<void>`: the
              generated `DurationResponse` carries only a server-timing string no integrator acts on, and v10's
              `EmptyResponse` is a json_serializable, mutable envelope the domain-model rules retire. **The
              precedent for every later group: a write whose response carries only `duration` returns
              `Result<void>`.**
            - **`hardwareId` and `voipToken` are left unset.** `voipToken` is typed `bool?` — a flag meaning "this
              id is a VoIP token", not the token — and surfacing it would imply a VoIP-push story the SDK does not
              have. Neither has an in-tree consumer. Adding them later is non-breaking.
            - **The empty-string `pushProviderName` normalization is preserved,** in the repository. `''` and
              `null` were identical on the wire because the key was omitted for both; keeping the normalization
              means no new wire value ships untested. Note the server does configure providers under the empty
              name — omitting the key resolves to that default — so `''` is normalized because it always was,
              not because the server would reject it.
            - **Mapping happens in the repository,** on the `Result` the generated call returns, through the
              extensions in `lib/src/repository/mapper/devices_mapper.dart`. `StreamChatClient` stays a pure
              delegate and never names a generated type.
            - **`OwnUser.devices` decodes through `DeviceV1JsonConverter`,** a temporary converter that reads and
              writes the v1 keys `id` and `push_provider`. `OwnUser` still decodes the v1 `me` payload with
              json_serializable and is persisted whole in `connection_events.own_user`, so its `devices` field
              needs JSON that `Device` no longer carries. The converter is removed by [group 09](09-users.md).
            - **The wire contract is generator-owned, and deliberately not re-pinned here.** The deleted
              `device_api_test.dart` asserted verb, path and body-versus-query placement, because the
              hand-written api owned them. They now come from the spec through retrofit annotations, so
              asserting them in this package would test the generator. The residual risk is named rather than
              covered: a regeneration that moved a parameter between query and body would pass CI. **This is
              the testing precedent for every later group** — mock at the `DefaultApi` seam, and let the
              generated client own the transport.
            - **Test mapping through the public client method,** from a generated response that sets every field the
              model carries with a distinct value, so a field the mapper drops or swaps fails an assertion. No separate
              repository or mapper tests.
            - **`setPushPreferences` did not come along,** so `device_api.dart` was renamed
              `push_preferences_api.dart` (`DeviceApi` → `PushPreferencesApi`, `StreamChatApi.device` →
              `StreamChatApi.pushPreferences`) rather than deleted — the file split rather than migrating whole.
              It is [group 13](13-push-preferences.md), which is gated behind a spec question and reaches into
              models this group deliberately avoids.
            """),
        risks=[
            '**Request bodies carry explicit nulls — verified harmless.** No model under `lib/open_api/model/` '
            'sets `includeIfNull: false`, so `CreateDeviceRequest.toJson` emits '
            '`{"hardware_id":null,"id":"…","push_provider":"firebase","push_provider_name":null,'
            '"voip_token":null}` where the hand-written path omitted those keys. This is the first request '
            '*body* through the generated client, so it applies to **every** group from here on; a live '
            '`createDevice` accepted it. Recorded rather than fixed — if a later endpoint does mind, the fix '
            "is the generator's model template, never a hand-rolled request builder.",
            'Devices are **not** persisted on their own — no entity, DAO or mapper. `OwnUser` *is*, inside '
            '`connection_events.own_user`, and its devices are written by `DeviceV1JsonConverter` under the '
            'same two keys v10 wrote.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='03', slug='user-groups', title='User Groups',
        hand=[],
        match=owns('/api/v2/usergroups'),
        goal='A clean 1:1 group — eight methods against eight generated operations, no client state, '
             'and one persisted field (`messages.mentioned_groups`).',
        decisions=[],
        taken=textwrap.dedent("""\
            Follows the [domain-model rules](README.md#domain-models).

            - **`UserGroup` and `UserGroupMember` stay our public types, with their current fields,** as plain
              classes whose only JSON is the temporary storage codec below. The generated
              `UserGroupMember.appPk` — the app's internal id, the same for every member — is not exposed; adding
              it later is non-breaking.
            - **The seven responses keep their names,** one file per class. `ListUserGroupsResponse` and
              `SearchUserGroupsResponse` carry a non-nullable `userGroups`, as the generated types do.
            - **`userGroup` is nullable on the five single-group responses** (`Get`, `Create`, `Update`,
              `AddUserGroupMembers`, `RemoveUserGroupMembers`), where v10 declared it non-null. The spec marks it
              optional, so the public type says what the API promises instead of turning a missing group into a
              failure the server never reported. A break outside the sanctioned list, taken deliberately.
            - **A missing list is never mapped to an empty one.** The only nullable generated list,
              `UserGroupResponse.members`, stays `null` when the response leaves it out (list and search do),
              which is not the same as a group with no members.
            - **`deleteUserGroup` returns `Result<void>`,** through `ignoreValue()`, per the duration-only rule.
            - **`StreamChatApi.userGroups` is removed** with `user_groups_api.dart`; every method now routes
              through `DefaultApi`.
            - **All mapping lives in `mapper/user_groups_mapper.dart`,** entity and response mappers together.
            - **`Message.mentionedGroups` decodes through `userGroupsFromV1Json`,** a temporary decode-only function
              rather than a `JsonConverter`: `Message.toJson` never writes the field, so a `toJson` would be dead
              code. It reads the v1 keys directly instead of through `api.UserGroupResponse.fromJson`, whose
              members require `app_pk` — a payload without it should not fail the whole message. Dates go through
              `StreamDateTimeConverter`: v1 sends ISO-8601 strings, but v2 sends epoch nanoseconds, which a live
              check against the demo app caught. Removed by [group 10](10-messages.md).
            - **Persistence stores `mentioned_groups` through `UserGroup.fromData` and `toData`,** generated by the
              temporary `@DataSerializable` typedef ([rule 8](README.md#domain-models)). `includeIfNull: false`
              keeps the stored JSON identical to what earlier v11 builds wrote through `UserGroup.toJson`, so no
              `schemaVersion` bump is needed; upgrading from v10 rebuilds the cache anyway, because the schema
              version differs. `members` needs a `@JsonKey` pair calling `UserGroupMember.fromData` and `toData`.
              Removed by [group 10](10-messages.md).
            - **The mention UI keeps `UserGroup`.** `StreamMentionAutocompleteOptions` reads the `Result` the way it
              already reads `searchRoles`; no UI type changes.
            """),
        risks=[
            '**`updateUserGroup` sends explicit nulls — verified harmless.** `UpdateUserGroupRequest.toJson` '
            'emits `"description": null` where the hand-written path omitted the key, and v10 documented an '
            'omitted `description` as "leave unchanged". A live check confirmed a `null` still leaves it '
            'unchanged.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='04', slug='roles-guest-and-app', title='Roles, Guest & App Settings',
        hand=[],
        match=owns('/api/v2/roles', '/api/v2/guest', '/api/v2/app', '/api/v2/og', '/api/v2/longpoll'),
        goal='Sweep up the singletons — one-method families that share no state and can land in one PR.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **`Role` and `SearchRolesResponse` stay our public types, in their v10 shapes,** as plain classes
              with no JSON, mapped from the generated types in `lib/src/repository/mapper/roles_mapper.dart`. The
              group first adopted the generated types; it now follows the
              [domain-model rules](README.md#domain-models).
            - **`RoleType` stays hand-written.** `searchRoles(roleType:)` accepts exactly `'user'` or `'channel'`
              and the server rejects anything else with a 400, but the v2 spec models `role_type` as an open
              string, so there is nothing generated to adopt. It is an `extension type const RoleType(String)
              implements String` in `lib/src/core/models/role_type.dart`, following `PushLevel`.

              **This is the precedent for every later group that meets an untyped-but-constrained parameter:** the
              absence of a generated type is not a reason to make the public parameter a bare `String`. An
              extension type costs nothing — it *is* the string, so it passes straight into the generated query
              parameter with no mapper — while keeping the valid values discoverable at the call site. It stays
              honest about the wire contract too: the set is open, so a third value the server adds later needs no
              SDK release.

              The trade-off, for the record: no `.values`, no exhaustive `switch`, and `RoleType('nonsense')` is
              constructible and reaches the wire. That matches the four extension types this package already ships.
            - **`OGAttachmentResponse` stays our public type, with its v10 name and fields,** as a plain class with no
              JSON, mapped from the generated `GetOGResponse` in `lib/src/repository/mapper/general_mapper.dart`.
              `enrichUrl` routes through `getOG` via `GeneralRepository`. The v10 name is kept although the generated
              one differs: it is the name customers already use.
            - **`ogScrapeUrl` stays non-null, as in v10.** The server sets it on every successful scrape; the spec marks
              it optional only because the response embeds the shared attachment payload. The mapper falls back to the
              requested URL, which cannot happen in practice.
            - **The twelve fields the generated response adds are not exposed** (`actions`, `author_icon`, `color`,
              `custom`, `fallback`, `fields`, `footer`, `footer_icon`, `giphy`, `original_height`, `original_width`,
              `pretext`). Adding them later is non-breaking. `Attachment.fromOGAttachment` is unchanged.
            - **`Action` is left alone.** `OGAttachmentResponse` carries no actions, so nothing here needs it; it is
              converted with its parent `Attachment` in [group 10](10-messages.md).
            - **`AppSettings` and `UploadConfig` stay our public types, in their v10 shapes,** as plain classes with
              no JSON, and the envelope is `AppSettingsResponse`, renamed from v10's `GetAppSettingsResponse`. They
              are mapped from the generated `AppResponseFields`, `FileUploadConfig` and `GetApplicationResponse` in
              `lib/src/repository/mapper/app_settings_mapper.dart`. `AppResponseFields.id` and `placement` are not
              exposed. This settles the group's open question.
            - **`getAppSettings` answers the envelope,** `Result<AppSettingsResponse>`, where v10 answered the
              bare `AppSettings`. This is a break beyond the [sanctioned ones](README.md#domain-models), approved for
              this group so that every migrated read answers its envelope. `client.appSettings` stays a
              non-nullable `AppSettings` that reads `const AppSettings()` until the load `connectUser` starts
              succeeds.
            - **The other public names stay v10's.** Renaming them to the generated `getApp`,
              `GetApplicationResponse` and `FileUploadConfig` was considered and rejected: each would be a rename
              break with no change in behaviour. Only the envelope drops its `Get` prefix.
            - **An unset size limit stays `0`.** The server reports one as `size_limit: 0`, and
              `UploadConfig.sizeLimit` passes it through as v10 did; `StreamAttachmentValidator` applies
              `UploadConfig.defaultSizeLimit` in that case. No `effectiveSizeLimit` getter was added.
            - **`connectGuestUser` keeps its v10 signature and keeps throwing.** It returns `Future<OwnUser>` and
              throws a `StreamException`, like `connectUser`, `connectUserWithProvider` and `connectAnonymousUser`.
              It unwraps `GeneralRepository.createGuest`'s `Result` with `getOrElse`, the one sanctioned unwrap
              inside the SDK: a `Result` on a connect call could be ignored and hide a failed sign-in.
            - **`createGuest` lives in `GeneralRepository`**, next to `enrichUrl`. Its mappers are in
              `lib/src/repository/mapper/users_mapper.dart`, with the `User` mappers they use.
            - **The envelope is the internal `CreateGuestUserResponse`:** a freezed envelope that only
              `createGuest` returns. It replaces v10's public `ConnectGuestUserResponse`, whose only public reach was
              `StreamChatApi.guest`, removed together with `GuestApi`.
            - **The request carries every field the backend honours for a client-side guest:** id, name, image,
              custom data, language, `invisible` and, for an `OwnUser`, privacy settings. `role`, `teams` and
              `teams_role` are ignored for client-side calls and are not sent.
            - **The rest of the user is no longer sent.** v10 sent the whole flattened user, and v1 filed every key
              the request does not declare (`online`, `banned`, devices, unread counts, push preferences and so on)
              into the guest's custom data, where some were echoed back: `pushPreferences` on the returned
              `OwnUser` and in `queryUsers`' `extraData`, the unread counts when the socket is off, and `ban_expires`
              in the raw `me`. None was ever applied. Verified live against the demo app and in the backend source;
              recorded as a 🐞 Fixed entry.
            - **`UserResponse.toModel()` leaves custom keys named like `OwnUser` fields (`OwnUser.topLevelFields`),
              plus `deleted_at` and `deactivated_at`, out of `extraData`.** v1's flat
              user JSON shadowed them; v2 nests custom data, and without the guard a custom `online` string crashed
              `OwnUser.fromUser`. `User.toRequest()` leaves the same keys out of the custom data it sends.
            - **The two extra names are guarded because the socket connect refuses them.** A custom
              `deleted_at` or `deactivated_at` left in `extraData` is re-sent in the
              connect's user details, and the backend answers 400 ("reserved field", or "expected date" for a
              non-date value). v10's flat response shadowed them, so the same guest connected; confirmed live.
            - **Not a regression: a custom `ban_expires` that isn't a date** fails the connect in v10 and now alike,
              because the socket's `me` lets it through into `OwnUser.fromJson`.
            - **`User` is not restructured here.** `users_mapper.dart` maps the generated types onto today's `User`,
              following [01-foundation](01-foundation.md).
            """),
        done=DONE.replace('- [ ]', '- [x]'),
        risks=[
            '`general_api.dart` has no methods left in this group — `sync` and `queryMembers` go to group 11, '
            '`searchMessages` to group 10. Do not migrate the file as a unit.',
        ],
    ),
    dict(
        num='05', slug='polls', title='Polls',
        hand=[],
        match=owns('/api/v2/polls', '/api/v2/chat/messages/{message_id}/polls'),
        goal='First group with real domain models and persistence behind it.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **`Poll`, `PollOption` and `PollVote` keep their v10 names, fields and defaults,** as `@freezed`
              classes with no JSON, mapped from `PollResponseData`, `PollOptionResponseData` and
              `PollVoteResponseData` in `lib/src/repository/mapper/polls_mapper.dart`. The uuid default `id` and the
              `DateTime.now()` timestamps stay; `PollVote.isAnswer` becomes a getter, and `latestVotes`, `ownVotes` and
              `ownAnswers` stay `late final` caches.
            - **Equality now includes `extraData`.** v10's `Equatable` props left it out of `Poll` and `PollOption`;
              freezed compares every field, and so does `Message`, whose props include its poll. Accepted as a
              behavioural break and flagged for review.
            - **The eight v10 envelopes collapse to the three the server returns:** `PollResponse` (create, get,
              update, partial update), `PollOptionResponse` (create, get, update an option) and `PollVoteResponse`
              (cast, remove a vote), each with one `toModel()`. `QueryPollsResponse` and `QueryPollVotesResponse`
              keep their names. A rename break beyond the [sanctioned ones](README.md#domain-models), approved for
              this group and flagged for review. `PollVoteResponse.vote` is nullable, as the spec marks it.
            - **The fields only the generated types carry stay out:** the `*_i18n` maps, `is_answer` (derived from
              `answerText`) and `PollVoteResponse.poll`. Adding them is additive. The i18n keys are known fields
              (`topLevelFields`), so neither the mapper nor the v1 decoder puts them in `extraData`, and a poll
              compares equal whichever path delivered it.
            - **Write methods keep taking `Poll` and `PollOption`.** The mapper sends only the writable settings;
              the vote summary, `createdBy` and timestamps are not sent. Dedicated request types were considered
              and rejected: the draft a caller builds must stay a `Poll`, because a message carries one. Flagged
              for review.
            - **Option ids are not sent on create.** `PollOptionInput` has none; the server assigns them and
              rejects a client id as reserved (confirmed live: v10 answered 400). **`updatePoll` and
              `updatePollOption` send an option without an id with an empty one** and return the server's failure;
              the SDK does not pre-check a rule the backend owns.
            - **`queryPolls` and `queryPollVotes` take `limit`, `next` and `prev`** instead of `PaginationParams`.
              The generated requests carry only those, and the backend never read the offset or id/date cursors on
              these queries. `limit` defaults to 10, `PaginationParams`' default, so an omitted limit pages as in
              v10. The responses expose `prev`, so the parameter is usable. Flagged for review.
            - **`VotingVisibility` becomes an extension type over its wire string,** following `PushProvider`. An
              unknown value is kept rather than rejected, in the mapper, the v1 decoder and persistence.
            - **An answer's `optionId` stays `""`,** as the server sends it and v10 decoded it.
            - **`custom` is `extraData`, verbatim, in both directions** (README rule 9). The response mappers copy the
              generated `custom` map as is and the request mappers send `extraData` as `custom`; an entry named like
              one of the model's own fields is custom data on v2, where v10's flattened body let it set the field.
              The v1 converters own the key lists that split the flat JSON on read (`Poll.topLevelFields` and
              `PollOption.topLevelFields` are removed), and leave such an entry out on write so it cannot overwrite
              a key.
            - **Every public poll method returns a `Result`,** on `StreamChatClient` and `Channel`. `deletePoll` and
              `deletePollOption` answer `DurationResponse` and return `Result<void>`. `closePoll` stays a
              `partialUpdatePoll` that sets `is_closed`.
            - **`Channel.sendPoll` returns `Result<SendMessageResponse>`.** A `createPoll` failure passes through
              and no message is sent; a `StreamException` thrown by `sendMessage` (still v1) is caught into a
              `Failure`.
            - **A missing option or vote id is a `Failure(StreamClientException)`, not an `ArgumentError`,** in
              `Channel.castPollVote` and `removePollVote`, matching the migrated never-throws contract.
            - **v1 JSON keeps decoding through hand-written converters** (`PollV1JsonConverter`,
              `PollVoteV1JsonConverter`) on `Message.poll`, `DraftMessage.poll`, `Event.poll` and `Event.pollVote`.
              The WebSocket is v1-only and sends custom data flat, with no `custom` key, so the generated
              `fromJson` would throw on it; the converters mirror v10's `fromJson` and tolerate missing keys.
              `Event` writes these fields too, so its converters run both ways.
            - **`PollOption` gets the `@DataSerializable` codec** for `polls.options`. The stored format nests
              custom data under `extra_data` where v10 flattened it, so `schemaVersion` is bumped.
            - **`Poll`, `PollOption` and `PollVote` use freezed's `copyWith`.** The audit found one lib site
              (`stream_message_preview_text.dart`, a `String?` passed for `name`) and one test per model; the
              merging of poll events in `channel_state_mutations.dart` and `Poll.withTranslationsOf` passes no
              argument that is null while the field is set, so it is unchanged. `null` now clears a nullable field
              and re-applies the `id` and timestamp defaults, recorded as a break.
            - **`extraData` is renamed `custom` on `Poll` and `PollOption`,** the wire's name, with no deprecated
              alias; `StreamPollController.addOption` and `updateOption` and the `polls.custom` column follow.
              Every migrated model takes the name from here on (README rule 9); [group 21](21-custom-data.md)
              checks that none was missed.
            - **Verified live** against the demo app with a before/after harness covering every endpoint, the
              error cases and the WebSocket events, and in the sample app on web.
            """),
        done=DONE.replace('- [ ]', '- [x]'),
        risks=[
            'Vote operations live under `/chat/messages/{message_id}/polls/...`, not `/polls` — easy to miss when '
            'grepping by path.',
            'Poll updates also arrive over the WebSocket, so `DateTime` and `custom` handling must tolerate both '
            'encodings.',
            'Touching a file under `lib/src/entity/` trips `check_db_entities`, which demands a `schemaVersion` '
            'bump for any change there — including an import-only one. Do not bump it for a no-op; the guard is '
            'coarse, the schema is what matters.',
        ],
    ),
    dict(
        num='06', slug='reminders', title='Message Reminders',
        hand=[],
        match=owns('/api/v2/chat/messages/{message_id}/reminders', '/api/v2/chat/reminders'),
        goal='Small and self-contained, and it exercises the `PATCH` shape our hand-written layer expresses '
             'differently.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **`MessageReminder` is a plain `@freezed` model.** It loses `fromJson`, `toJson` and `Equatable`;
              equality is unchanged. Its constructor stays non-const (dates default to now). It takes freezed's
              `copyWith` (audited: only `merge` needed `?? channel`, `?? message` and `?? user` to keep what an
              event leaves out) and keeps v10's `merge`. `expiresAt` stays out; adding it
              is additive. It is not persisted after all: `Message.reminder` is never written to JSON and
              `stream_chat_persistence` has no reminder column, so no codec is needed.
            - **v1 JSON keeps decoding through `MessageReminderV1JsonConverter`** on `Message.reminder` and
              `Event.reminder`. `Event` writes the field too, so the converter runs both ways and writes the keys
              v10 did (ids and dates, without the channel, message or user).
            - **The four methods return a `Result`,** on `StreamChatClient` and `Channel`. `deleteReminder`
              answers the named `DeleteReminderResponse`, so it returns a new `DeleteReminderResponse` envelope
              rather than `Result<void>`. `CreateReminderResponse`, `UpdateReminderResponse` and
              `QueryRemindersResponse` keep their names; `reminder` is non-null, as the spec requires it. Their
              shared base class `MessageReminderResponse` is removed (approved).
            - **`queryReminders` takes `limit`, `next` and `prev`** instead of `PaginationParams` (approved). The
              backend reads only those (default limit 10, at most 100, both cursors together rejected), so
              the other `PaginationParams` fields were never honoured. `limit` defaults to 10, and the response
              gains `prev`.
            - **A null `remindAt` on `updateReminder` clears the due date,** as in v10: the backend treats an
              absent and an explicit null `remind_at` alike, and the update is not a partial patch.
            - **The v1 and v2 routes reach the same controllers** (`lib/chat/routes.go` mounts `coreRoutes` under
              both), with no feature flag or beta gate; create still checks the channel's
              `user_message_reminders` setting.
            - **The reminder's message maps through the message mapper** of [10](10-messages.md), its first
              consumer. Create and update answer without the channel; a query includes it.
            - **Verified live** against the demo app: create, bookmark, update (set and clear), query with
              `next`/`prev`, both cursors rejected, delete and a second delete (404).
            """),
        done=DONE.replace('- [ ]', '- [x]'),
        risks=['Reminder events also arrive over the WebSocket.'],
    ),
    dict(
        num='07', slug='threads-and-drafts', title='Threads & Drafts',
        hand=['threads_api.dart',
              'message_api.dart::createDraft', 'message_api.dart::deleteDraft',
              'message_api.dart::getDraft', 'message_api.dart::queryDrafts'],
        match=owns('/api/v2/chat/threads', '/api/v2/chat/drafts', '/api/v2/chat/channels/{type}/{id}/draft'),
        goal='Two related families that share the `Draft` model and the list controllers above them.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **The v2 routes are the v1 handlers.** `lib/chat/routes.go` mounts all seven in the shared `coreRoutes`;
              none is gated or deprecated. `queryDrafts` is in beta on both routes, so the switch changes nothing
              about who may call it.
            - **Moved off `ThreadsApi` and `MessageApi`:** `queryThreads`, `getThread`, `partialUpdateThread`,
              `createDraft`, `getDraft`, `deleteDraft` and `queryDrafts`, each a `StreamChatClient` method over a new
              `ThreadsRepository` or `MessagesRepository` (named after `message_api.dart`, which group 10 empties
              into it). `threads_api.dart` and `StreamChatApi.threads` are deleted; `Channel`'s three draft methods
              return a `Result` too, and still throw a `StateError` on an uninitialized channel.
            - **`partialUpdateThread` becomes `updateThreadPartial`, answering `UpdateThreadPartialResponse`**
              (approved), after the spec and `updateChannelPartial`. The other envelopes keep their v10 names;
              `deleteDraft` answers `DurationResponse`, so it returns `Result<void>`. The shared base class
              `DraftResponse` is removed (approved).
            - **`queryThreads` and `queryDrafts` take `limit`, `next` and `prev`** instead of `PaginationParams`
              (approved). The backend reads only those (both cursors together rejected); `queryThreads` keeps v10's
              limit of 10, `queryDrafts` sends none, so the backend's 25 still applies. Both responses gain `prev`.
            - **`ThreadOptions` moves to `models/request/`** as a freezed class without `toJson`. All four values are
              always sent: `getThread` has no backend defaults (an absent `reply_limit` returns no replies).
            - **`Thread` and `ThreadParticipant` are plain `@freezed` models with freezed's `copyWith`.** They lose
              `fromJson`, `toJson` and `Equatable`; `Thread` equality now includes `custom`, which v10's `props` left
              out. The copyWith audit found no parameter freezed cannot generate; inside `stream_chat` only
              `Thread.merge` relied on `null` keeping a value, so it builds through the constructor with v10's rules.
              Reading the core call sites found two more the audit did not list: `ThreadExtension.deleteReply` and
              `updateParent` (`stream_thread_list_controller.dart`) keep the thread's dates and deletion date with
              `??` fallbacks, as v10 did. One `Thread` serves both the full (`ThreadStateResponse`) and the partial
              (`ThreadResponse`) shape, as in v10: the partial one maps without latest replies, reads or a draft.
              `ThreadParticipant` drops the generated `custom`, which v10 never read.
            - **`Thread.extraData` is renamed `custom`** (README rule 9) and holds the generated `custom` verbatim.
              `Thread.topLevelFields` is removed with the JSON; `ThreadV1JsonConverter` owns the key list.
            - **v1 JSON keeps decoding through `ThreadV1JsonConverter`** on `Event.thread`, both ways, with custom
              data at the root and v10's keys; the writer leaves out a custom entry named like a key.
            - **The channel inside a thread maps through `channels_mapper.dart` now,** onto today's `ChannelModel`, as
              the draft's channel already did; group [11](11-channels-and-members.md) re-points both. A thread's
              reads map through a new `ReadStateResponseMapper` in the same file.
            - **`Draft` and `DraftMessage` stay json_serializable** until group [10](10-messages.md), as the adapters
              table records. Persistence stores drafts as rows in `draft_messages`, column by column, so nothing
              about the stored format changes.
            - **`createDraft` stores what v10 stored.** The backend stores a draft alike from either route, so the
              request mapper (`DraftMessageRequestMapper`, `AttachmentRequestMapper`) reproduces what v1 bound from
              v10's flattened body: mentions the text no longer has are dropped, a command is written into the text,
              and the local id, upload state and file of an attachment are left out. The Giphy renditions and the
              fields and actions map to their typed fields; a key missing from them is sent empty, which the backend
              stores the same as absent. `custom` is sent verbatim on the message and on each attachment (README
              rule 9), `file_size` and `mime_type` included. The draft message's HTML and markup are not modelled
              ([06](06-reminders.md) dropped them): a draft read from v1 JSON keeps them in `custom`, which is sent
              as is, and one read from the generated response does not carry them.
            - **Verified live** against the demo app, each call against v10's v1 request decoded the v10 way: query
              threads with defaults and with a filter, sort, `next` and `prev` (both cursors rejected), get a thread,
              set and unset a custom field on one, and create, get, query and delete three drafts (one with every
              field and attachment kind, one with a command, one carrying a received message's extra data). Every
              thread maps as v10 decoded it, except the nested users' `blocked_user_ids`, which `users_mapper.dart`
              drops for every migrated endpoint (decided in [09](09-users.md)). Every draft v2 saves is stored byte for
              byte as v10's, except the received message's `image_labels`. Deleting or fetching a missing draft
              returns a 404 failure.
            - **`DraftMessage.poll` keeps v10's behaviour.** The draft payload carries `poll_id` only, so the mappers
              leave the field null; the offline cache and `Message.toDraftMessage` still fill it, and a v1 `poll` key
              still lands in `custom`, as in v10, since `poll` is not in `DraftMessage.topLevelFields`.
            - **`MarkReadResponse.event` stays unexposed,** now waiting on group [09](09-users.md): its `user` is a
              `UserResponseCommonFields`, which `users_mapper.dart` has no mapper for.
            """),
        done=DONE.replace('- [ ]', '- [x]'),
        risks=[
            '`createDraft` must keep storing what v10 stored, so v1 readers of the draft — channel queries, '
            'WebSocket events, the offline cache — see no change.',
        ],
    ),
    dict(
        num='08', slug='moderation-and-blocklists', title='Moderation & Blocklists',
        hand=['moderation_api.dart'],
        match=owns('/api/v2/moderation', '/api/v2/chat/moderation', '/api/v2/blocklists',
                   '/api/v2/chat/query_future_channel_bans'),
        goal='The largest generated surface relative to ours — decide what stays unexposed.',
        decisions=[
            'None outstanding. `queryBannedUsers` moved in [14](14-banned-users.md).',
        ],
        taken=textwrap.dedent("""\
            - **The moderation *writes* are this group; the one *read* was split into
              [14](14-banned-users.md).** Every method here answers with nothing we keep, so none of them needs
              model mapping — which is why they moved together and cleanly. `queryBannedUsers` answers with
              `BanResponse`, whose `UserResponse` and `ChannelResponse` belong to groups 09 and 11, so it became
              its own group rather than an asterisk on this one.

            - **`muteUser`, `unmuteUser`, `banUser` and the flag methods change service, not just shape.** Ours
              called the chat v1 routes `lib/chat/routes.go` mounts at the root and comments as deprecated; the
              generated operations are the moderation product under `/api/v2/moderation/`. The handlers are
              equivalent — `moderation/controller/mute.go` uses the same `state.InsertUserMutes` and emits the
              same `notification.mutes_updated` and `user.muted` events as `chat/controller/v1/mute_user.go`.
              They are `Beta: true` and gated on `FeatureFlagEnabled -> app.ModerationV2Enabled()`, which defaults
              on (`moderation_enabled` unset means enabled); an app explicitly pinned to the v1 flow gets
              `"this endpoint needs a feature flag"`.

            - **A method answers with whatever the call actually carries.** `muteUser` and `unmuteUser` return
              the ids that matched no user; the flag methods return the review-queue item the flag created.
              Three hand-written models in `core/models/response/` carry them, exported from the barrel, and
              `ModerationClient` returns them unchanged rather than discarding them. Widening a `Result<void>`
              this way is not a source break, because `void` is a top type and `Result` is covariant: every
              existing call site in this repo compiled untouched.

            - **The rest answer with nothing worth returning, and stay `Result<void>`.** `ban` and `unban`
              answer with only `duration`, which is group 02's envelope-only precedent. `unmuteChannel` reuses the same
              response type as `unmuteUser` but the handler never fills it in, so it is an envelope too. The
              rest is blocked rather than unwanted: `mute.mutes`, `mute.ownUser` and everything on
              `muteChannel` need `UserResponse` and `ChannelResponse` mapped first, which is groups 09 and 11
              — and the `User` shape is group 01's to decide, not this group's. No `UserResponse` mapper
              exists yet, so nothing here could have been mapped without pre-empting that decision.

            - **`removeShadowBan` is removed outright, without a deprecation cycle.** Unlike the unflag
              pair, neither this package nor the backend ever deprecated it: v10.4.0 shipped it as plain
              public API, and `unflag` is the only moderation route the server marks `Deprecated: true`
              (`lib/chat/controller/v1/unflag.go:23`). Keeping it as a deprecated alias was tried and
              rejected — it does nothing `unbanUser` does not, so a cycle would only prolong the suggestion
              that shadow bans are lifted differently. A v10 caller gets a compile error and one Symbol Map
              row rather than a release of ambiguity.

            - **`unflagMessage` and `unflagUser` are removed, not migrated.** `POST /moderation/unflag` has no v2
              operation and is a chat-v1-only route the server no longer acts on: it validates the request,
              answers successfully, and leaves the flag in place. Both were already deprecated here for that
              reason, in a released version.

            - **`banUser`'s `Map<String, Object?> options` becomes typed parameters**, mirroring the generated
              `BanRequest`. This drops `remove_future_channels_ban` and `reason` on *unban*, which chat v1
              accepted and the moderation v2 `UnbanRequest` does not, and it fixes `Channel.banMember` /
              `unbanMember`, which sent the `type` + `id` pair chat v1 deprecates in favour of `channel_cid`.
              `timeout` is a `Duration` raised to at least one minute, because the value the conversion would
              otherwise truncate to means no expiry at all.

            - **`deleteMessages` is a hand-written `DeleteType`, not the generated enum.** The generated
              `DeleteMessages` (once the per-request `BanRequestDeleteMessages`) is already a correct extension
              type over `String` with the same three values, so this is not about quality — it is about the
              name. `DeleteMessages` names the action rather than the kind of delete it takes, and the type is
              what hovers show. This follows `PushProvider`, which group 02 first adopted from the
              generated side and [#3004](https://github.com/GetStream/stream-chat-flutter/pull/3004) replaced
              with a hand-written one for exactly that reason, and it settles the rule group 02 left open:
              **adopt a generated type only when its name names the concept.** It also leaves the barrel with
              no generated exports, which is what `--check` asserts.

            - **`ipBan` is kept although the endpoint discards it.** `lib/chat/controller/v1/ban_user.go:198`
              passed it through; the v2 handler at `lib/moderation/controller/ban.go:87-94` builds its action
              from `Timeout`, `Reason`, `Shadow` and `DeleteMessages` only, so the flag is accepted and
              dropped. The parameter and the dartdoc that describes it are kept by decision, so that the day
              the handler wires it through nothing here changes. A channel-scoped ban never honoured it
              either — `ban_user.go:107-108` rejects `ip_ban` together with a channel outright.

            - **`StreamChannelListController.muteChannel` and `unmuteChannel` return `Result<void>`.** They
              were `Future<void>` awaiting a call that now answers with a `Result`, so a caller's `try`/`catch`
              stopped firing with no compile error. Returning the `Result` makes the failure reachable again.
              It is breaking rather than a fix: the controller is subclassable, and an override declared
              `Future<void>` no longer satisfies the base.

            - **`nonExistingUsers` is on the plural methods only.** The handler answers with the ids that
              matched no user, but only ever some of them: if none match it fails instead
              (`lib/moderation/controller/mute.go:106`). A single-id call therefore either succeeds with an
              empty list or fails, so `muteUser` and `unmuteUser` return `Result<void>` and only `muteUsers`
              and `unmuteUsers` answer with the model. Swift draws the same line — its singular calls return
              nothing and its plural ones return a response — and its demo app renders the field after a
              batch mute, so this is a field with a demonstrated consumer rather than one exposed on spec.

            - **Users are batched, channels are not.** `muteUsers` and `unmuteUsers` take a list, because
              the endpoints have always been batch endpoints — `target_ids` is a list validated
              `required,max=1000` — and because the response names the ids that matched no user, which is only
              worth reading when more than one was sent. The singular methods stay as they are. Swift exposes
              the same pair and no channel equivalent, and `muteChannel` answers with nothing we keep, so a
              plural there would return `Result<void>` and be sugar for a loop. Do not add one for symmetry.

            - **The type is named `DeleteType`, not for the ban parameter that first needed it.** Soft,
              pruning and hard are how thoroughly anything is deleted, not something about bans: the backend
              declares them once as `DeleteType` in `lib/core/event/delete_type.go` and reuses them for user
              deletion, message deletion and the `user.deleted` event, and the JS client exports the same
              `DeleteType` union. The generated client already carries four copies of the same three values —
              on `BanRequest`, `BanOptions`, `BanActionRequestPayload` and `DeleteUserMessagesRequestPayload`
              — each named after the request it hangs off. One hand-written type covers all four, so the
              later groups that migrate message and user deletion reuse it instead of adding their own.

            - **None of the other generated operations are exposed, and not because they are server-side.**
              That was the original reason recorded here and it is wrong: the spec this client is generated
              from is built with `-clientside`, which drops every route the backend marks `ServerSideOnly`.
              Moderation's genuinely server-side surfaces — moderation logs, queue and moderator stats, flag
              counts, rules and tasks — are filtered out before generation, so nothing reachable through
              `DefaultApi` needs a secret. The remaining 28 are callable from an app; a caller without the
              permission gets refused at runtime, per user, which is a different gate from this one.

              **This group ships the nine methods it migrated and nothing more**, pending agreement with the
              other SDK teams on what a chat client should carry. The surfaces disagree today: two of them
              publish the whole generated moderation API, one publishes part of it, and two publish none of
              it, so there is no shared answer to copy. That conversation decides the scope, and it has not
              happened yet.

              The cost is not the method count either. Each operation needs its own hand-written model here —
              queues, moderation configs and action configs alone are around a dozen model families — and
              eight of the operations embed `UserResponse`, `ChannelResponse` or `MessageResponse`, so they
              wait on groups 09, 10 and 11 exactly as [14](14-banned-users.md) does. Whether that cost applies
              at all depends on whether this package keeps mapping generated responses to its own models;
              settle that before sizing a group around these operations.
            """),
        risks=[
            '~~`query_banned_users` may omit the `created_at_after` / `created_at_before` filters our request '
            'sends~~ — resolved. It did, at `openapi-v237.2.0`: the server reads them off an embedded '
            '`*types.BansPager` in `GetPager()` and the spec did not flatten the embed. `openapi-v239.10.0` does, '
            'so `QueryBannedUsersPayload` now carries all four cursors. Regenerating also added `unban`, without '
            'which `banUser` would have migrated while `unbanUser` did not.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='09', slug='users', title='Users',
        hand=['user_api.dart'],
        match=owns('/api/v2/users', unless=('/api/v2/users/block', '/api/v2/users/unblock'),
                   unless_ops=('POST /api/v2/users', 'PATCH /api/v2/users')),
        goal='`User` is the most widely referenced public model in the SDK; this is where keep-vs-adopt costs the '
             'most. [18](18-unread-counts.md) split the current user\'s unread counts out of it, '
             '[19](19-user-blocking.md) blocking users, and [20](20-user-updates.md) updating users.',
        decisions=[
            '`User` and `OwnUser` are public, persisted, and embedded in nearly every other response. This group '
            'restructures them, last: the mappers in `users_mapper.dart` already map the generated types onto the '
            'current class for every group before it, and stay. See [01-foundation](01-foundation.md).',
            '`PrivacySettings` and the push-preference sub-shapes — decide per type.',
            'Expose `MarkReadResponse.event`, and decide its public type. [17](17-read-receipts.md) dropped it, and '
            'since [07](07-threads-and-drafts.md) maps threads the only missing piece is its `user`, a '
            '`UserResponseCommonFields` that `users_mapper.dart` has no mapper for; the mapper marks it with a TODO.',
            '`UserFilterField.bypassModeration` reads `custom`, which no generated user has a field to fill.',
            '**`User` and `OwnUser` move to freezed without changing the current user\'s merge rules.** freezed\'s '
            '`copyWith` clears a field passed `null` where today\'s keeps it, and it can\'t generate one for '
            '`OwnUser` while it takes `User`\'s fields through super-parameters. `OwnUser.merge` builds through the '
            'constructor and states each field\'s rule (keep a nullable value the other user leaves out, except '
            '`deactivatedAt`, `deletedAt` and `shadowBanned`, taken as they are, and `banExpires`, always kept); '
            'keep those rules in a dedicated merge, and run `copywith_audit.py` on both models for every other '
            'call site, such as the `user.updated` handler\'s preserve list.',
            '`queryUsers` answers `FullUserResponse`, which [20](20-user-updates.md) already maps to `User`; the '
            'caller\'s own entry could map to `OwnUser` once `Mute`, `ChannelMute` and `PrivacySettings` have '
            'response mappers.',
        ],
        risks=[
            'Every other group depends on the `User` decision.',
            'User data arrives over the WebSocket on nearly every event.',
            'A user mapped from `UserResponse` and the same user decoded from v1 JSON compare unequal: the v1 '
            'decode keeps `invisible`, `shadowBanned` and `banExpires`, which `UserResponse` does not carry.',
            'Landing `UserResponse` -> `User` unblocks the two fields [08](08-moderation-and-blocklists.md) '
            'had to drop from `MuteUsersResponse`: the `mutes` the call created and the `ownUser` it left '
            'behind. Adding them is additive for anyone reading the response, so revisit them here rather '
            'than leaving them dropped for good.',
        ],
        done=DONE + (
            '- [ ] Temporary adapters owned by this group (`DeviceV1JsonConverter`) are deleted and removed from\n'
            '      the table in `README.md`.\n'
            '- [ ] `users_mapper.dart` maps onto the restructured `User`, and its `TODO(openapi-migration)` note is\n'
            '      gone.\n'
            '- [ ] A user mapped from `UserResponse` and the same user decoded from v1 / WebSocket JSON compare equal.\n'
            '- [x] `users_mapper.dart` has no `_shadowedCustomKeys`: `User.custom` is the wire\'s `custom`, verbatim, and\n'
            '      no typed field is written into it.\n'
        ),
    ),
    dict(
        num='10', slug='messages', title='Messages & Search',
        hand=['message_api.dart'],
        match=owns('/api/v2/chat/messages',
                   unless=('/api/v2/chat/messages/{message_id}/polls',
                           '/api/v2/chat/messages/{message_id}/reminders',
                           '/api/v2/chat/messages/{id}/reaction',
                           '/api/v2/chat/messages/{id}/action'),
                   unless_ops=('GET /api/v2/chat/messages/{id}',
                               'GET /api/v2/chat/messages/{parent_id}/replies',
                               'POST /api/v2/chat/messages/{id}/transcribe',
                               'POST /api/v2/chat/messages/{id}/translate',
                               'POST /api/v2/chat/messages/{id}',
                               'PUT /api/v2/chat/messages/{id}',
                               'DELETE /api/v2/chat/messages/{id}',
                               'POST /api/v2/chat/messages/{id}/marks',
                               'POST /api/v2/chat/messages/{id}/marks/query')),
        goal='The core of the SDK, and the group with the most customisation pressure on its models.',
        decisions=[
            '`Message` is public, persisted, WebSocket-delivered and the most customised type in the SDK. Keep '
            'ours; treat the generated `MessageResponse` as a mapping source only.',
        ],
        risks=[],
        taken=textwrap.dedent("""\
            The models `Message` embeds become plain ahead of the endpoints, one PR each, leaves first. None routes
            an endpoint, so the definition of done below stays open.

            - **`Moderation` is a plain `@freezed` model.** It loses `fromJson`, `toJson` and `Equatable`; equality
              is unchanged. `Message.moderation` decodes through `moderationFromV1Json`, a temporary decode-only
              function in `v1_json_converters.dart`: `Message.toJson` never writes the field. It keeps the
              `moderation_details` fallback and the legacy `MESSAGE_RESPONSE_ACTION_*` names, and reads a missing
              `platform_circumvented` as `false`. `stream_chat_persistence` does not store moderation, so no codec
              is needed. `ModerationAction` keeps its `fromJson`/`toJson` statics, as `MessageType` does, until
              `Message` stops decoding v1 JSON. `ModerationV2Response` maps beside the message, in
              `messages_mapper.dart`.
            - **`ReactionGroup` is a plain `@freezed` model.** It loses `fromJson`, `toJson` and `Equatable`;
              equality is unchanged. Its constructor stays non-const, defaulting both dates to now, and it takes
              freezed's `copyWith` (audited: no site passes a `null` date). `Message.reactionGroups` decodes through
              `reactionGroupsFromV1Json`,
              decode-only; `reactionGroupsFromCounts` builds the groups from `reaction_counts` and
              `reaction_scores` when `reaction_groups` is missing. Dates go through `StreamDateTimeConverter`.
              `messages.reaction_groups` and `pinned_messages.reaction_groups` store the groups through the
              temporary `@DataSerializable` codec, whose output is byte-identical to v10's `toJson`, so no
              `schemaVersion` bump.
            - **`Action` is a plain `@freezed` model,** ahead of `Attachment` rather than with it. It loses
              `fromJson` and `toJson`, gains `copyWith` and `const`, and compares by value where v10 compared by
              identity, so attachments holding equal actions now compare equal. `Attachment.actions` reads and
              writes through `ActionV1JsonConverter`: `Attachment.toJson` sends the actions and `toData` stores
              them, and the converter writes the same keys v10 did, `value` included when null, so requests and
              the stored `attachments` columns are unchanged. `Action` needs no codec of its own.
            - **`Reaction` is a plain `@freezed` model.** It loses `fromJson`, `toJson` and `Equatable`; equality
              is unchanged. Its constructor stays non-const (`userId` from `user`, dates default to now) and it
              takes freezed's `copyWith` (audited: `merge` keeps a `null` message id, user, user id and emoji code
              with `??`, and `sendReaction` keeps the reaction's user when there is no current user).
              `Reaction.topLevelFields` is removed; the converter owns the key list. `ReactionV1JsonConverter` reads
              and writes a reaction everywhere v1 JSON carries one: the message's latest and own reactions,
              `Event.reaction`, the two hand-written reaction responses, and the `sendReaction` body, which keeps
              v10's request shape (type, score, emoji code, custom data at the root). `stream_chat_persistence`
              stores reactions as table rows, so no codec is needed.
            - **`Location` is a plain `@freezed` model.** It loses `fromJson`, `toJson` and `Equatable`; equality
              is unchanged. Its constructor stays non-const (`endAt` normalised to UTC, dates default to now) and
              it takes freezed's `copyWith` (audited: no site changes). Its `channel` and `message`
              stay json_serializable `ChannelModel` and `Message`, which `LocationV1JsonConverter` decodes through
              their own `fromJson`; the API nests them only in active live locations, one level deep, so the
              message-location cycle ends there. The converter reads and writes `Message.sharedLocation` (the write
              keeps v10's request shape: coordinates, device and end date), `ChannelState.activeLiveLocations`,
              `GetActiveLiveLocationsResponse` and `updateLiveLocation`'s response. `stream_chat_persistence` stores
              locations as table rows, so no codec is needed.
            - **`messages_mapper.dart` maps `MessageResponse` onto today's json_serializable `Message`** through
              its constructor, with the generated attachment, reaction,
              reaction group, moderation, shared location, reminder, draft and draft payload types, each mapped in
              its own file (`attachments_mapper.dart`, `reactions_mapper.dart`, `locations_mapper.dart`,
              `drafts_mapper.dart`, `reminders_mapper.dart`), the moderation beside the message itself. Its first
              consumer is [06](06-reminders.md). `Message.fromJson` and the mapper share the type and state
              derivation and the reaction groups built from counts and scores when a payload has none
              (`lib/src/core/util/message_decoding.dart`, internal).
            - **`Message`, `Attachment`, `Reaction` and `DraftMessage` rename `extraData` to `custom`** (README
              rule 9), since these mappers are the first to map them. The response mappers copy the generated
              `custom` as is; the v1 decoders keep splitting flat JSON by `topLevelFields` (the reaction converter
              owns its key list, as `Reaction` has no JSON), and the v1 writers leave out a custom entry named like
              a key. Persistence renames the `extra_data` columns `custom`.
            - **The values v10 parked in `extraData` that the spec types are fields:** `Message.cid`, `html`, `mml`
              and `deletedReplyCount`, with persistence columns (`cid` reads the message's channel), and
              `Attachment.giphy`, stored through the attachment's `toData`. `Message.toJson` writes none of the
              message's; `Attachment.toJson` writes `giphy`, so an edited Giphy message keeps its renditions.
            - **What the SDK has no feature for stays out:** `image_labels` and `mentioned_channel_members` on a
              message, and `html` and `mml` on a draft message, which iOS and Android drop too. The mappers leave
              them out; the v1 decoders split flat JSON by `topLevelFields` alone, so they keep them in `custom`,
              as v10 did.
            - **A reaction's emoji code arrives in `custom`,** which keeps it, and also maps to `Reaction.emojiCode`.
            - **Moderation actions go through `ModerationAction.fromJson`,** so legacy names read as current ones.
            - **Attachments map at parity with `Attachment.fromJson`:** each gets a new local `id`, and the id the
              attachment was sent with stays in `custom`; `giphy` and `fields` are written in their v1 JSON shape,
              which `GiphyInfo` and the UI read. Making `Attachment` plain, and typing the renditions and
              `fields`, is left to this group.
            - **A reminder or location nests its message one level deep,** so the recursion ends there.
            - **`MessageWithChannelResponse` gets its mapper with its first consumer** (getMessage, search), not
              ahead of it.
            - **`stream_chat_persistence` owns its stored format.** The temporary `@DataSerializable` typedef is
              deleted, and with it `fromData`/`toData` on `UserGroup`, `UserGroupMember`, `ReactionGroup`,
              `PollOption` and `ChannelConfig`, which were new in v11, and on `Attachment`, which v10 had (removed
              as a break, approved). Persistence writes and reads each model through hand-written codecs in
              `lib/src/codec/` (dedicated tables were considered and rejected). The stored bytes are unchanged,
              so `schemaVersion` stays; literal-map tests pin every format.
            - **`Message`, `Attachment`, `Draft` and `DraftMessage` are plain models.** They lose `fromJson`,
              `toJson`, `topLevelFields` and `Equatable`; equality is unchanged. The copyWith audit, run on a probe
              with only their JSON stripped, found that freezed cannot generate the `copyWith` of `Message`,
              `DraftMessage` or `Attachment` (`type` is a `String` parameter over a typed field, and the dates, the
              quoted message id and the poll id are backed by other fields), so those three are
              `@Freezed(copyWith: false, equal: false)` with their hand-written `copyWith` and `==` (approved).
              `Draft` takes freezed's `copyWith` and equality (audit clean). The v1 converters only these models
              used are deleted; the channel ones `OwnUser` still reaches through `ChannelMute` move to
              [09](09-users.md).
            - **The composer restores its message through `MessageComposerRestorationCodec`,** a private codec in
              `stream_chat_flutter_core`, instead of `Message.toJson`/`fromJson` (approved). It restores what the
              JSON round trip did, mentions pruned against the text included, except that custom data named
              like a field is kept and a command saved without text comes back without a trailing `null`.
            - **`Attachment.giphy` is a `GiphyImages`,** seven required `GiphyImageData` renditions with `String`
              values, as the backend always sends them (approved). `giphyInfo` returns null for a rendition
              without an address or with a size that is not a number, where it threw on an empty one.
            - **`MarkGroup`, `MessageMarker`, `OwnMark`, `MessageMark`, `AttachmentFile`, `UploadState`,
              `MessageState` and `MessageDeleteScope` lose their JSON** (approved). Persistence stores the states and marks through
              its own codecs, in the same format.
            - **`Read` and `ScheduledMessageFailure` lose `Equatable`** (approved); nothing decoded `Read` from JSON
              since the WebSocket moved to v2. `Read` takes freezed's `copyWith` (audited: `merge` and the local
              unread state keep the last delivery and last read message with `??`, as v10 did).
              `ScheduledMessageFailure` stays an open class hierarchy with hand-written equality, as its kinds can
              grow.
            - **Left as they are, for a later decision:** the `fromJson`/`toJson` statics on `MessageType`,
              `AttachmentType` and `ModerationAction`, which the request mappers still use.
            """),
    ),
    dict(
        num='10a', slug='reactions', title='Reactions',
        hand=['message_api.dart::sendReaction', 'message_api.dart::deleteReaction',
              'message_api.dart::getReactions', 'message_api.dart::queryReactions'],
        match=only_ops('POST /api/v2/chat/messages/{id}/reaction',
                       'DELETE /api/v2/chat/messages/{id}/reaction/{type}',
                       'GET /api/v2/chat/messages/{id}/reactions',
                       'POST /api/v2/chat/messages/{id}/reactions'),
        goal='Split out of [10](10-messages.md): sending, removing and listing the reactions on a message, '
             'which answer `Reaction` and `Message` through mappers that already exist.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **The v2 routes are the v1 handlers.** `lib/chat/routes.go` mounts all four in the shared `coreRoutes`;
              none is gated or in beta. Only the JSON options differ: v2 reads custom data from `custom` alone and
              silently drops flat keys, which v10 sent.
            - **Moved off `MessageApi`:** `sendReaction`, `deleteReaction`, `getReactions` and `queryReactions`, each a
              `StreamChatClient` method over `MessagesRepository` (it mirrors `message_api.dart`). `Channel`'s
              reaction methods return a `Result` too: `sendReaction` and `deleteReaction` keep the optimistic update
              and roll it back on a failure, and still throw a `StateError` on an uninitialized channel.
            - **The emoji code travels in `custom`** (approved). The request has no field for it and the backend
              stores it as plain custom data, which the response mapper already reads back out of `custom`; the
              `emojiCode` field replaces a custom entry of the same name. The dates, user and message are not sent,
              as in v10.
            - **`deleteReaction` answers a new `DeleteReactionResponse`** (message and reaction), and **`getReactions`
              the spec-named `GetReactionsResponse`** (approved) where v10 shared `QueryReactionsResponse` between the
              two reads. `SendReactionResponse` and `QueryReactionsResponse` keep their names, become immutable, and
              `SendReactionResponse` no longer extends `MessageResponse` (approved; the base class stays for the
              message reads).
            - **`getReactions` takes `limit` and `offset`, `queryReactions` `limit`, `next` and `prev`** instead of
              `PaginationParams` (approved). The backend reads only those; neither sends a limit when none is given,
              so the backend's defaults still apply. `QueryReactionsResponse` gains `prev`.
            - **`ReactionV1JsonConverter` keeps both directions** for `Message.latestReactions` / `ownReactions` and
              `Event.reaction`, which still decode v1 JSON and `Event.toJson` still writes; only its uses on the
              two responses and the `sendReaction` body are gone.
            - **`StreamReactionListController` consumes the `Result`** as `StreamDraftListController` does; its public
              API is unchanged.
            """),
        done=DONE.replace('- [ ]', '- [x]'),
        risks=[
            'A flat reaction body sent to v2 loses its custom data with no error, so only the request mapper may '
            'build one.',
        ],
    ),
    dict(
        num='10b', slug='message-reads', title='Message Reads & Search',
        hand=['message_api.dart::getMessage', 'message_api.dart::getMessagesById',
              'message_api.dart::getReplies', 'message_api.dart::translateMessage',
              'general_api.dart::searchMessages'],
        match=only_ops('GET /api/v2/chat/messages/{id}',
                       'GET /api/v2/chat/channels/{type}/{id}/messages',
                       'GET /api/v2/chat/messages/{parent_id}/replies',
                       'POST /api/v2/chat/messages/{id}/translate',
                       'GET /api/v2/chat/search'),
        goal='Split out of [10](10-messages.md): fetching, translating and searching messages, which answer '
             '`Message` through the mappers group 06 added, and `ChannelModel` through group 15\'s.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **The v2 routes are the v1 handlers.** `lib/chat/routes.go` mounts all five in the shared
              `coreRoutes`; none is gated or in beta. Only the JSON options differ: v2 nests custom data and
              writes dates as integers.
            - **`getManyMessages` belongs here, not in [11](11-channels-and-members.md),** although its path is
              under `/channels`: its hand-written method is `MessageApi.getMessagesById`, and it answers messages
              only. It is renamed after the spec (`getMessagesById` → `getManyMessages`, approved). The server
              puts each message's channel into its custom data, which the mapper keeps, as v10 did, in its v2
              shape.
            - **Moved off `MessageApi` and `GeneralApi`:** `getMessage`, `getManyMessages`, `getReplies`,
              `translateMessage` and `search`, each a `StreamChatClient` method over `MessagesRepository`.
              `Channel`'s versions return a `Result` too; `getReplies` and `translateMessage` apply the response
              to the channel state on success only, and the offline replies come back in a `'0ms'` envelope.
              `StreamChannel.getMessage` and `getReplies` return a `Result` (approved).
            - **`getReplies` takes a required `limit` and the reply ids `idLt`, `idLte`, `idGt`, `idGte` and
              `idAround`** (the spec's names, as the user group cursors use) instead of `PaginationParams`
              (approved). The backend ignores a cursor sent without a limit, and
              never read the date or offset fields. `ChatPersistenceClient.getReplies` keeps its
              `PaginationParams`.
            - **`search` takes `limit`, `offset` and `next`** instead of `PaginationParams`, and keeps v10's
              `SearchMessagesResponse` (approved). Its results are a new `SearchMessageResult` (message and
              channel), since a result has no `duration`; a result without a message is left out. The search
              controller and widgets follow, and the tile's `messageResponse` is renamed `searchResult` (approved).
            - **`translateMessage` takes a hand-written `TranslationLanguage`** (README rule 6, approved).
            - **`GetMessageResponse.channel` is non-nullable** (approved): the spec requires it and the backend
              always sends it.
            - **`MessageWithChannelResponse` and `SearchResultMessage` copy their fields into a generated
              `MessageResponse`** and reuse its mapper, since the three share no type. To re-evaluate if the
              generator gives them a common interface.
            """),
        done=DONE.replace('- [ ]', '- [x]'),
        risks=[
            'A reply cursor sent without a limit is ignored by the backend, so `getReplies` requires one.',
        ],
    ),
    dict(
        num='10c', slug='message-writes', title='Message Writes',
        hand=['message_api.dart::sendMessage', 'message_api.dart::updateMessage',
              'message_api.dart::partialUpdateMessage', 'message_api.dart::deleteMessage',
              'message_api.dart::sendAction', 'message_api.dart::sendMessageMark',
              'message_api.dart::queryMessageMarks'],
        match=only_ops('POST /api/v2/chat/channels/{type}/{id}/message',
                       'POST /api/v2/chat/messages/{id}',
                       'PUT /api/v2/chat/messages/{id}',
                       'DELETE /api/v2/chat/messages/{id}',
                       'POST /api/v2/chat/messages/{id}/action',
                       'POST /api/v2/chat/messages/{id}/marks',
                       'POST /api/v2/chat/messages/{id}/marks/query'),
        goal='Split out of [10](10-messages.md): sending, updating and deleting messages and running their '
             'actions, with the optimistic state and the offline retry queue around them.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **The v2 routes are the v1 handlers.** `lib/chat/routes.go` mounts all seven in the shared
              `coreRoutes`; none is gated or in beta. Only the JSON options differ: v2 reads custom data from
              `custom` alone and silently drops flat keys, which v10 sent.
            - **`sendMessage` belongs here, not in [11](11-channels-and-members.md),** although its path is under
              `/channels`: its hand-written method is `MessageApi.sendMessage`, and it answers a message.
            - **Moved off `MessageApi`:** `sendMessage`, `updateMessage`, `updateMessagePartial`, `deleteMessage`
              (and `deleteMessageForMe`), `sendAction`, `sendMessageMark` and `queryMessageMarks`, each a `StreamChatClient` method over
              `MessagesRepository`; `pinMessage` and `unpinMessage` go through `updateMessagePartial`. `Channel`'s
              versions, `sendStaticLocation` and `startLiveLocationSharing` return a `Result` too and keep the
              optimistic update, the failed states and the retry scheduling; they still throw a `StateError` on an
              uninitialized channel. In `sendMessage` and `updateMessage`, which still signal an upload failure, an
              invalid message or a cancelled upload by throwing internally, a private `_runCatching` turns what is
              thrown into a failure, so the failed state is applied as v10's `catch` did; a non-Stream error comes
              back in a `StreamClientException` carrying it. `MessageApi`, `StreamChatApi.message` and the `MessageResponse`
              base class are deleted, and `sendPoll` calls `sendMessage` directly.
            - **`partialUpdateMessage` is renamed `updateMessagePartial`** (spec name, approved) and answers
              `UpdateMessagePartialResponse`, as `pinMessage` and `unpinMessage` do.
            - **`sendAction` keeps its name and `SendActionResponse`** (approved over the spec's
              `runMessageAction` and `MessageActionResponse`). `formData` becomes `Map<String, String>`, and the
              client's `channelId` and `channelType` go, since the request carries only the form data (approved).
            - **A delete answers `DeleteMessageResponse`**, and a local or bounced message deleted without a call
              answers one with a `'0ms'` duration (approved).
            - **`retryMessage` returns `Future<Result<Object>>`** (approved): the retried call's envelope.
              `RetryQueue` keeps `rate_limiter`'s `backOff`, which retries only a call that throws: inside its
              closure a failure is thrown as its error, so attempts, stop conditions and delays are v10's.
            - **`MessageDeleteScope` stays** (approved), closing group 10's `DeleteType` risk: the endpoint takes a
              `hard` and a `delete_for_me` flag and has no pruning delete, so `DeleteType` would let a caller ask
              for a delete it cannot perform, and would change the persisted `deletingFailed` state for nothing.
            - **The request carries what v10's `Message.toJson` sent** (`MessageRequestMapper`, with
              `LocationRequestMapper` and the existing `AttachmentRequestMapper`): custom data verbatim in `custom`, a
              command written into the text (`/giphy null` when there is no text, as v10), mentions pruned by the same
              `removeMentionsIfNotIncluded` (moved to the internal `message_mentions.dart` so both share it), and only
              a regular or system type. `mml` and `pinnedAt` go out as null: v10 never sent them, and the backend
              stamps the pin time itself. One difference: a custom entry named like a message field, which v10
              dropped, is now sent inside `custom`.
            - **`StreamMessageComposer` maps the send or update `Result` to the sent message** and no longer wraps
              the integrator's `onMessageSent` in its `try`, so an exception from it propagates.
            - **The plain models and the storage codec replacement are planned separately,** not here.
            """),
        risks=[
            'Message send has offline and retry paths through `stream_chat_persistence` that must keep working.',
            'A flat message body sent to v2 loses its custom data with no error, so only the request mapper may '
            'build one.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='11', slug='channels-and-members', title='Channels, Members & Sync',
        hand=['channel_api.dart', 'general_api.dart::sync', 'general_api.dart::queryMembers'],
        match=owns('/api/v2/chat/channels', '/api/v2/chat/members', '/api/v2/chat/sync',
                   unless=('/api/v2/chat/channels/{type}/{id}/draft',
                           '/api/v2/chat/channels/{type}/{id}/file',
                           '/api/v2/chat/channels/{type}/{id}/image'),
                   unless_ops=('PATCH /api/v2/chat/channels/{type}/{id}',
                               'PATCH /api/v2/chat/channels/{type}/{id}/member',
                               'POST /api/v2/chat/channels/{type}/{id}/hide',
                               'POST /api/v2/chat/channels/{type}/{id}/show',
                               'DELETE /api/v2/chat/channels/{type}/{id}',
                               'POST /api/v2/chat/channels/{type}/{id}/read',
                               'POST /api/v2/chat/channels/{type}/{id}/unread',
                               'POST /api/v2/chat/channels/read',
                               'POST /api/v2/chat/channels/delivered',
                               'GET /api/v2/chat/channels/{type}/{id}/messages',
                               'POST /api/v2/chat/channels/{type}/{id}/message',
                               'POST /api/v2/chat/channels/{type}/{id}/event')),
        goal='The biggest group, and the one every controller above it reads through `ChannelState`. '
             '[15](15-partial-updates.md) split the partial channel and member updates out of it, '
             '[16](16-channel-lifecycle.md) hiding, showing and deleting a channel, '
             '[17](17-read-receipts.md) the read and delivery receipts, and '
             '[25](25-sending-events.md) sending events.',
        decisions=[
        ],
        risks=[
            '**A member request\'s `custom` is stored as an entry named `custom`.** The generated '
            '`ChannelMemberRequest` always sends `custom`, and the server keeps it as one custom key rather than as '
            'the member\'s custom data, so every member v11 adds reads back with `custom: {\'custom\': null}` '
            '(or its entries nested under it). Accepted and documented in the migration guide; the fix is the '
            'server reading it as the custom data, or the generator omitting nulls.',
            '`queryChannels` drives the channel list controllers and the offline cache; a shape change here is '
            'felt everywhere.',
            '**A zero timestamp decodes differently on v2.** v1 sends Go\'s zero time as '
            '`0001-01-01T00:00:00Z`; v2 encodes timestamps as epoch nanoseconds and sends `0`, which decodes as '
            '1970-01-01. A truncated channel shows it: its `last_message_at` is zero time, so the same channel '
            'answers year 1 from a v1 query or WebSocket event and 1970 from `/api/v2/chat/channels`. Nothing '
            'in the SDK behaves differently today, since both precede `createdAt` (`lastUpdatedAt` falls back '
            'to it, and the read fallback and the `max` against new messages agree), but the two sources disagree on '
            'the value. `channels_mapper.dart` reads v2\'s zero `last_message_at` as `null`; the v1 WebSocket '
            'decode still answers year 1 until it moves to v2.',
            '[08](08-moderation-and-blocklists.md)\'s `muteChannel` drops `channelMute`, `channelMutes` and '
            '`ownUser` because the generated `ChannelMute` carries a `ChannelResponse?` and a `UserResponse?` '
            'where ours needs a non-nullable `ChannelModel` and `User`. `channels_mapper.dart` covers the '
            'channel side now; it needs 09 as well. '
            'Decide the null case there too — ours are non-nullable, the generated ones are not, the same '
            'question [14](14-banned-users.md) records for `BanResponse.user`.',
        ],
        taken=textwrap.dedent("""\
            - **The generated channel and member types map onto today's classes.**
              `lib/src/repository/mapper/channels_mapper.dart` maps `ChannelResponse`, `ChannelConfigWithInfo`,
              `ChannelMemberResponse`, `Command` and `ChatPreferences` onto `ChannelModel`, `ChannelConfig`,
              `Member`, `Command` and `ChatPreferences`, the way `users_mapper.dart` does for `User`.
              [15](15-partial-updates.md) used it first; groups 06, 07 and 14 reuse it. This group adds the
              channel-state, query and update envelopes beside them.
            - **Every field `ChannelResponse` and `ChannelMemberResponse` declare is reachable on ours,** as a
              field: [15](15-partial-updates.md) promoted the ones v10 parked in `extraData` and renamed it `custom`.
              Three are left out: the channel's `hide_messages_before`, which the server returns on the
              channel-state entry rather than on the channel, its `mute_expires_at`, since a mute's expiry is
              read from `ChannelMute.expires`, and the member's `role`, which neither the iOS nor the Android
              SDK models. The nested config types drop `ChatPreferences.distinctChannelMessages` and
              `Command`'s `createdAt` / `updatedAt`, which ours do not model.
            - **The mapper copies `custom` verbatim** (README rule 9). A mapped channel or member still differs from
              a v1 decode in one way: `truncatedBy`, `createdBy` and each member's user go through
              `users_mapper.dart`, which drops the user fields `User` does not model, for group 09 to settle.
            - **The mapper is tested through the client,** by [15](15-partial-updates.md)'s
              `updateChannelPartial` tests and this group's one client test file per method.
            - **The v2 routes are the v1 handlers.** `lib/chat/routes.go` mounts every operation of this group in
              the shared `coreRoutes`; none is gated, in beta or deprecated. v1's `GET /channels?payload=` is a
              v1-only wrapper that hands its payload to the same `QueryChannels` handler.
            - **Moved off `ChannelApi` and `GeneralApi`:** `queryChannel`, `queryChannels`, `updateChannel`,
              `acceptChannelInvite`, `rejectChannelInvite`, `inviteChannelMembers`, `addMembers`, `removeMembers`,
              `truncateChannel` and `queryMembers`, each a `StreamChatClient` method over `ChannelsRepository`.
              The repository does the routing: `getOrCreateChannel` calls the generated `getOrCreateChannel` when
              given an id and `getOrCreateDistinctChannel` otherwise, and the update, member and invite calls each
              build their own `UpdateChannelRequest`. `sync` moved over `GeneralRepository` with the WebSocket's move to v2.
            - **A single-channel query answers `ChannelStateResponse`,** a freezed envelope holding the
              `ChannelState`, from `queryChannel`, `watchChannel` and `Channel.query`, `watch` and `create`; the
              unused v10 class of that name goes. An answer read from the offline storage carries a `'0ms'`
              duration.
            - **`queryChannelsOnline` returns a `Result`;** `queryChannels` and `queryChannelsWithResult` stay
              streams and still report a failure as a stream error.
            - **The membership calls answer `UpdateChannelResponse`** and keep their v10 names, since they share
              one operation: `AcceptInviteResponse`, `RejectInviteResponse`, `InviteMembersResponse`,
              `AddMembersResponse` and `RemoveMembersResponse` are removed. Its `channel` is nullable and its
              `members` non-nullable, as the spec declares them. Truncating answers `TruncateChannelResponse`.
            - **`queryMembers` keeps v10's `QueryMembersResponse`** over the spec's `MembersResponse`, which sits
              beside `QueryChannelsResponse` and the other query envelopes.
            - **`PaginationParams` stays on every call,** and each request carries only what the server reads:
              `limit` and `offset` for `queryChannels`; the message cursors for a channel query's messages, and
              `limit` and `offset` for its members and watchers; `limit`, `offset` and the four `created_at`
              cursors for `queryMembers`.
            - **The channel data is typed:** `CreateChannelData` (the `Channel` constructor and
              `StreamChatClient.channel` take it as `data`, the channel queries as `channelData`) and
              `UpdateChannelData` (`updateChannel`, `Channel.update`) replace the untyped map, named per operation so
              a create-only field never has to sit unused on the update type; `ChannelMemberData` replaces member
              ids in the members, invites, `addMembers` and `inviteMembers`. They hold `members`, `invites`, `team`,
              `frozen`, `disabled` and `custom`. `filter_tags` is left out as not meant for integrators, and
              `config_overrides` and the auto-translation settings because a client cannot set them (401/403 live).
            - **`ChannelState.merge`** folds a newer state in, keeping the fields it leaves out, for
              `ChannelClientState.updateChannelState`; the one-off merges elsewhere stay explicit.
            - **`ChannelState`, `ChannelModel`, `Member`, `ChannelConfig` and `PredefinedFilter` become plain
              freezed models,** with freezed's `copyWith`: each call site that relied on `null` keeping a value
              merges explicitly. `ChannelModel` and `Member` keep a v1 decoder for the WebSocket, keyed by the
              fields the spec's `ChannelResponse` and `ChannelMemberResponse` declare, so a declared field the
              model leaves out never lands in `custom` on either path. `ChannelConfig` gets the storage codec
              (rule 8).
            - **Left out:** `hide_messages_before`, on the channel-state entry and on the channel; the member's
              `role`, which v10 never read either (`Member.copyWith(role:)` goes); a channel state's `threads`.
              `name` and `image` stay in `custom`.
            - **`ChannelConfig` keeps its v10 fields.** The ones only `ChannelConfigWithInfo` carries
              (`allowedFlagReasons`, `automodBehavior`, `automodThresholds`, `blocklist`, `blocklistBehavior`,
              `blocklists`, `countMessages`, `customEvents`, `grants`, `name`, `partitionSize`, `partitionTtl`,
              `quotes`, `reminders`) stay out, as on v1; exposing them later is additive. The mapper's TODO stays.
            - **`stopWatching` moves after a generator fix.** The generated `stopWatchingChannel` sent no body,
              which that endpoint rejects (400 "invalid json data"); the Dart generator now sends `{}` for any
              `POST`, `PUT` or `PATCH` whose request model has no fields, as the Kotlin one does
              ([GetStream/chat#23048](https://github.com/GetStream/chat/pull/23048)). The regenerated client
              changes `showChannel`, `stopWatchingChannel`, `unban` and `deleteQueue` only, and each was checked
              live with `{}`. `StreamChatClient.stopChannelWatching` becomes `stopWatchingChannel`, returning
              `Result<void>`, over `ChannelsRepository`; `Channel.stopWatching` keeps its name.
            - **The hand-written HTTP layer goes with it.** `ChannelApi` was the last hand-written API, so
              `StreamChatApi`, `StreamHttpClient`, `StreamHttpClientOptions`, `EmptyResponse`, `ErrorResponse` and
              `StreamChatClient(chatApi:)` are removed. `chatApiInterceptors`, `httpClientAdapter`,
              `kDefaultConnectTimeout` and `kDefaultReceiveTimeout` stay, now on the client.
            - **Not exposed, and not planned:** `getChannel`, `getPinnedMessages`, `queryChannelBans`,
              `groupedQueryChannels` and `deleteChannels`, and the beta `forkChannel`, `forkMessageIDs` and
              `rewindChannel`. The SDK never offered them; adding one later is additive.
        """),
        done=DONE.replace('- [ ]', '- [x]') + (
            '- [x] `stopWatching` moves: the generated `stopWatchingChannel` sends the `{}` body the endpoint\n'
            '      requires — by a generator fix and a regen, or by a transport rule for body-less `POST`s — a\n'
            '      live call returns a success, `StreamChatClient.stopChannelWatching` becomes `stopWatchingChannel`\n'
            '      over `ChannelsRepository`, and `ChannelApi` and `StreamChatApi.channel` are deleted.\n'
            '- [x] `channels_mapper.dart` has no `_shadowedCustomKeys`: `ChannelModel.custom` is the wire\'s `custom`,\n'
            '      verbatim, and no flag is written into it.\n'
        ),
    ),
    dict(
        num='12', slug='uploads-cdn', title='Uploads (CDN)',
        hand=['attachment_file_uploader.dart'],
        match=owns('/api/v2/uploads', '/api/v2/chat/channels/{type}/{id}/file',
                   '/api/v2/chat/channels/{type}/{id}/image'),
        goal='Move file and image uploads to v2 behind a hand-written retrofit multipart client.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **The eight methods stay hand-written, over a hand-written multipart client.** The generated
              `uploadFile`, `uploadImage`, `uploadChannelFile` and `uploadChannelImage` take a JSON `@Body()`
              with no progress or cancellation, because the Dart `operation.tpl` ignores
              `Operation.RequestContentType`. `lib/src/cdn/cdn_api.dart` mirrors the generated operations —
              names, paths, parameters, and each request model's fields as parts — adding only the file part,
              progress and cancellation, so a template that emits multipart can replace it as is. It leaves
              out the `user` part, which only a server-side request sets.
              `StreamAttachmentFileUploader` calls it instead of `StreamHttpClient.postFile`.
            - **The v2 routes are the v1 handlers.** `lib/chat/routes.go` mounts the channel routes in the shared
              `coreRoutes` under both surfaces, and `lib/core/api/routes_saas.go` does the same for `/uploads`;
              only the JSON encoder differs. None is gated, in beta or deprecated.
            - **The public shape stays v10's.** `AttachmentFileUploader` keeps its eight methods, chat's
              `AttachmentFile` and its parameters, including the `extraData` neither surface reads; only the
              return types change, to `Result`. Taking `stream_core`'s `CdnClient` and `AttachmentFile` is
              deliberately left out; see [`core-migration/09`](../core-migration/09-uploads.md#design-worked-out-for-a-later-pr).
            - **The provider receives the client's `Dio`.** `StreamHttpClient`'s `Dio` is `@visibleForTesting`
              and is not the one `DefaultApi` uses, so `AttachmentFileUploaderProvider` takes the `Dio` the
              generated client runs on, and the uploader moves from `StreamChatApi` to `StreamChatClient`.
            - **Uploads answer `stream_core`'s `UploadedFile`** (`fileUrl`, `thumbUrl`) instead of v10's five
              response types. A break beyond the domain-model list, taken here because every upload call site
              already changes for `Result` — replacing the types later would break the same lines twice — and
              because it is what core's `CdnClient` and feeds' `FeedsCdnClient` answer. `duration` goes with
              them; it is server timing no integrator acts on, the reasoning behind `Result<void>` for
              duration-only writes.
            - **A file that cannot be read answers a `Failure`,** through `runSafely` around the multipart
              conversion.
            """),
        risks=[
            'Attachment upload is the highest-traffic path in the SDK; a regression is immediately visible to end '
            'users.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='13', slug='push-preferences', title='Push Preferences',
        hand=['push_preferences_api.dart'],
        match=owns('/api/v2/push_preferences'),
        goal='Migrate the one method group 02 left behind — last, because its dependencies are group 11\'s, '
             'not group 02\'s.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **The server sends `null` where the spec does not allow it, and the SDK does not work around it.**
              Captured live on both the v1 and v2 paths: a channel-only upsert answers
              `"user_preferences":{"<user>":null}`. The handler lists every user named in the request
              (`upsert_push_preferences.go`, `AllUserIDs()`) and writes `NewPushPreferencesResponse(nil)` for a user
              who sent only channel preferences. The spec is right: `user_preferences` is meant to always hold the
              user's current preferences. The backend team acknowledged it as a server bug and will return the stored
              preferences, or `{}` when none are stored, with no spec change. Until that is deployed, a channel-only
              `setPushPreferences` returns a `Failure(StreamClientException)` caused by a `TypeError`, after the
              server applied the write. A response interceptor that dropped the `null` entries was written and
              live-tested, then removed at the user's request to keep it out of the history; re-test a channel-only
              update once the fix is deployed. `{}` decodes to a `PushPreference` with every field null.
            - **`callLevel` is removed** from `PushPreferenceInput` and `PushPreference`, with `CallLevel`.
              `call_level` is tagged `openapi:"products=video"` on both payloads, so the chat spec has it on
              neither, and the connect path stopped filling it with the WebSocket v2 move. Keeping the field
              would silently send nothing. A break, approved.
            - **The client keeps applying the response to its own state,** on success only, as v10 did:
              `PushPreferenceUpdatedEvent` for the current user's preferences and a
              `ChannelPushPreferenceUpdatedEvent` per changed channel, through `handleEvent`. The repository only
              maps. Approved.
            - **`UpsertPushPreferencesResponse` keeps its name** (the spec's too) as a `@freezed` envelope with a
              non-null `duration` and both maps defaulting to empty.
            - **`PushPreferenceInput` moves to `request/`** as `@Freezed(copyWith: false)`: it loses `toJson`
              (README rule 2) and gains value equality, and keeps both constructors. `copyWith` stays off because
              the unnamed constructor fixes `channelCid` to null and the channel one fixes `schedule` and
              `removeSchedule`, so freezed cannot generate one.
            - **The empty-list `ArgumentError` is gone, and no guard replaces it.** Whether an empty list is an
              error is the API's call: today it answers 400 (checked live), which arrives as a `Failure`, and if
              that is ever relaxed the SDK needs no change. Approved.
            - **A snooze in local time is fixed.** v10 encoded `disabledUntil` with `toIso8601String()`, which
              leaves out the zone of a local `DateTime`; the API rejected it with a 400 (reproduced live on
              v10.8.0). The generated request converts to UTC first. It also needs fixing on v10.
            - **`PushPreference`, `ChannelPushPreference`, `PushSchedule`, `QuietHoursRule` and `ChatPreferences`
              keep their JSON** for now: `OwnUser` (group 09) and `ChannelConfig` (group 11) still decode and
              persist them, and making them plain belongs to those groups.
            """),
        risks=[
            '`ChannelConfig.chatPreferences` **is** persisted, inside the `channels.config` JSON blob, which is why '
            '`ChatPreferences` keeps its JSON here and moves with group 11.',
            '`PushPreference` / `ChannelPushPreference` ride on `Event`, `OwnUser.pushPreferences` and '
            '`ChannelState.pushPreferences`; this group only drops `callLevel` from the first.',
            '`ChannelState.pushPreferences` is **not** persisted — checked, no entity, DAO or mapper.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='14', slug='banned-users', title='Banned Users',
        hand=['moderation_api.dart::queryBannedUsers'],
        match=owns('/api/v2/chat/query_banned_users'),
        goal='Migrate the one method group 08 left behind — the only moderation call that answers with a model.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **This is a group, not an asterisk on [08](08-moderation-and-blocklists.md).** Every other
              moderation method answers with nothing we keep, so they needed no mapping and moved together.
              This one cannot move until the shapes it embeds are decided, and a group that is *mostly* done
              hides that from the next reader. Splitting it keeps both records honest.
            - **`BannedUser` stays, mapped from `BanResponse`** (README rule 2). It becomes `@freezed`, loses
              `fromJson`, `toJson` and `Equatable`, and keeps its v10 fields. Its `User` and `ChannelModel` come
              from the mappers every migrated group already shares (`UserResponseMapper`,
              `ChannelResponseMapper`), so group 09 restructuring `User` later changes nothing here, and
              `BannedUserFilter` / `BannedUserSort` keep their type parameter.
            - **`BannedUser.user` stays non-null, and a ban that comes without its user is left out of the
              page.** The spec marks `BanResponse.user` optional only because the Go field is a pointer
              (`tools/openapi/spec/spec.go`, `FieldRequiredResponse`); the handler always sets it
              (`query_user_bans.go`, `NewBansResponse`), and hard-deleting a user deletes the bans they are the
              target or creator of. Leaving such a ban out keeps `ban.user.id` at every call site, where a
              nullable type would make each one handle a `null` the endpoint does not send; failing the page
              would hide every other ban for one bad row. Approved.
            - **`BannedUser.shadow` stays a non-null `bool` defaulting to `false`,** with an absent flag mapped to
              `false`: a ban without the flag is not a shadow ban, so `null` would carry nothing `false` does not.
            - **`BannedUser.createdAt` is a required, non-null `DateTime`,** as the spec has it. v10 typed it
              nullable; every ban has a creation time, so a caller no longer has to handle a `null` that never
              comes. A break, approved.
            - **`QueryBannedUsersResponse` keeps its name** as a `@freezed` envelope with a non-null `duration`;
              it matches the spec's.
            - **The method stays on `StreamChatClient` and `Channel`,** not on `ModerationClient`, as group 08
              promised in the guide; only the return type changes, to `Result`.
            - **Pagination sends what the payload carries:** `limit`, `offset` and the four `created_at_*`
              bounds. v10 sent every `PaginationParams` field, but the endpoint's pager
              (`lib/core/types/pager.go`, `BansPager`) reads only those six, so dropping `next`, the `id_*`
              cursors, `idAround` and `createdAtAround` changes nothing the server does.
            - **`excludeExpiredBans` is exposed** on both methods, a non-null `bool` defaulting to `false`, so
              a caller can leave out bans whose expiry has passed. It is additive.
            """),
        risks=[
            '`BannedUser` is the type parameter for `BannedUserFilter` and `BannedUserSort`, whose fields read '
            'values off it (`it.user.id`, `it.bannedBy?.id`, `it.channel?.cid`, `it.createdAt`). Retyping the '
            'response would retype that registry too, which is why the model is kept.',
            'A ban\'s users must keep their `name` and `image`. `UserResponseMapper` maps both onto `User`\'s own '
            'fields (group 20), and the client test asserts `name` on both users of a ban.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='15', slug='partial-updates', title='Partial Updates',
        hand=[],
        match=only_ops('PATCH /api/v2/chat/channels/{type}/{id}', 'PATCH /api/v2/chat/channels/{type}/{id}/member'),
        goal='Move the partial channel and member updates ahead of [11](11-channels-and-members.md): they answer a '
             'channel and its members through the mappers group 11 needs, without touching `ChannelState`, the '
             'channel list or the offline cache.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **Split out of [11](11-channels-and-members.md), ahead of it.** The partial updates read nothing
              into client state — the `channel.updated` and `member.updated` events do that — so they can move
              before the queries and prove `channels_mapper.dart` on real calls.
            - **The full update stays in 11, so the pair is split on purpose.** `updateChannel` takes and
              answers a `Message`, and the generated `UpdateChannelRequest.message` / `UpdateChannelResponse.message`
              need the `MessageRequest` and `MessageResponse` mappers [10](10-messages.md) writes; its `data` is
              a typed `ChannelInputRequest` rather than a map, too. Until then `updateChannel` and
              `Channel.update` still throw while the partial update returns a `Result`, and
              `migrations/v11-migration.md` says so.
            - **Moved off `ChannelApi`:** `updateChannelPartial`, `enableSlowdown`, `disableSlowdown` and
              `updateMemberPartial`, each now a `StreamChatClient` method over `ChannelsRepository`.
            - **`enableSlowdown` and `disableSlowdown` move with it, renamed `enableSlowMode` and
              `disableSlowMode`** to match the `Channel` helpers and `ChannelCapability.slowMode`. Both are
              `updateChannelPartial` with a fixed `cooldown`, so they call the repository's one method rather than
              an operation of their own. `disableSlowMode` sets `cooldown` to 0: unsetting it is refused on v1 and
              v2, as it is a reserved field.
            - **The v2 route is the v1 handler.** `lib/chat/routes.go` mounts `UpdateChannelPartial` in the
              shared `coreRoutes`; it is neither gated nor in beta. On v2 it also accepts `custom.<field>` paths
              in `set` and `unset`, and still takes flat keys, so `{'name': …}` updates the same field.
            - **The envelopes and the member method take the spec's names:** `PartialUpdateChannelResponse` becomes
              `UpdateChannelPartialResponse`, `PartialUpdateMemberResponse` becomes `UpdateMemberPartialResponse`,
              and `StreamChatClient.partialMemberUpdate` becomes `updateMemberPartial`. Hard renames, as
              `GetAppSettingsResponse` → `AppSettingsResponse` was: every call site changes for `Result` anyway,
              and the channel and member calls now share one naming scheme.
              The other helpers with no spec counterpart keep their names (`pinChannel`, `archiveChannel`,
              `Channel.pin` and the rest); the slow-mode pair is renamed above.
            - **The envelopes are freezed, in `models/response/`.** `UpdateChannelPartialResponse.channel` and
              `UpdateMemberPartialResponse.channelMember` are nullable, as the spec declares them, where v10 typed
              them non-null. `UpdateChannelPartialResponse.members` is non-nullable, as the spec requires it, where
              v10 typed it nullable: the server answers `[]` for a channel with no members.
            - **`Channel.pin`, `unpin`, `archive` and `unarchive` answer the envelope,** where v10 returned the
              bare `Member`: a write returns its envelope.
            - **The v2 member route is a different handler from v1's, with the same behaviour.** v1 calls
              `/member/{user_id}` (`UpdateMemberPartialDeprecated`), v2 calls `/member` (`UpdateMemberPartial`).
              For a client-side request both take the user from the token, refuse `channel_role`, and run the same
              update; checked live for pin, unpin, archive, unarchive and a custom field.
            - **`MemberUpdatePayload` and `MemberUpdateType` are removed.** They only built the `set` and `unset`
              values for pin and archive, named two of the fields the server accepts, and carried a public
              `toJson` and an enum the model rules retire. The client writes `{'pinned': true}` / `['pinned']`.
            - **The request always sends `set` and `unset`, `null` when not given,** where v1 left the key out.
              The server reads both the same, and still rejects a call with neither.
            - **`ChannelModel` and `Member` promote the fields v10 parked in `extraData`, and rename it `custom`**
              (README rule 9), since these calls are the first to map them. `ChannelModel.disabled`, `hidden`,
              `muted`, `blocked`, `truncatedAt`, `truncatedBy`, `autoTranslationEnabled` and
              `autoTranslationLanguage`, and `Member.notificationsMuted`, `status`, `banFromFutureChannels`,
              `futureChannelBanExpires` and `deletedAt`, are fields with persistence columns; `truncatedBy` is
              read back through the users table. `toJson` leaves them out: nothing in the SDK sends a channel
              or member as JSON. `Channel.extraData`, `extraDataStream`, and the `extraData` argument of the
              `Channel` constructor and of `StreamChatClient.channel` are renamed with it.
            - **`custom` is the wire's, verbatim,** and the v1 writers leave out a custom entry named like a key,
              so it cannot overwrite the field.
            - **`ChannelModel.merge` keeps a flag the incoming channel leaves out, and turns auto translation off
              when it is missing,** as before. Checked live on v1 and v2: queries always send `hidden` and
              `blocked`; events leave them out, except the `channel.hidden` a block sends; `muted` is never sent on
              a channel; `truncated_at` and `truncated_by` come on every event once the channel is truncated;
              `disabled` and `frozen` always. A client token cannot set `auto_translation_*`, so that rule rests
              on the backend leaving the keys out when false or empty.
            """),
        risks=[
            'Until [11](11-channels-and-members.md) moves `updateChannel`, the partial and full updates report '
            'failures differently: a caller using both reads a `Result` from one and catches an exception from the '
            'other.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='16', slug='channel-lifecycle', title='Channel Lifecycle',
        hand=[],
        match=only_ops('POST /api/v2/chat/channels/{type}/{id}/hide',
                       'POST /api/v2/chat/channels/{type}/{id}/show',
                       'DELETE /api/v2/chat/channels/{type}/{id}'),
        goal='Move hiding, showing and deleting a channel ahead of '
             '[11](11-channels-and-members.md): they answer only a `duration` or a channel '
             '[15](15-partial-updates.md) already maps, so they need none of the message mappers.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **Split out of [11](11-channels-and-members.md), ahead of it.** None of the three reads anything
              into client state — the `channel.hidden`, `channel.visible` and `channel.deleted` events do that —
              and the one channel they answer goes through `channels_mapper.dart`.
            - **The v2 routes are the v1 handlers.** `lib/chat/routes.go` mounts hide, show and delete in the
              shared `coreRoutes`; none is gated, in beta or deprecated.
            - **Moved off `ChannelApi`:** `hideChannel`, `showChannel` and `deleteChannel`, each now a
              `StreamChatClient` method over `ChannelsRepository`.
            - **Each write answers its own envelope,** where v10 answered `EmptyResponse`: `HideChannelResponse`,
              `ShowChannelResponse` and `DeleteChannelResponse`, freezed, in `models/response/`, with the spec's
              names. `DeleteChannelResponse.channel` is nullable, as the spec declares it. `Channel.hide`, `show`
              and `delete` keep their names.
            - **`StreamChannelListController.deleteChannel` returns the `Result`,** as `muteChannel` does.
            - **`hard_delete` is not exposed.** The server refuses it from a client-side token, and v10 never sent it.
            - **Show sends no body,** where v1 sent `{}`; the server accepts both. Hide still sends `clear_history`.
            - **The read and delivery receipts are left to their own slice,
              [17](17-read-receipts.md).** `markRead` and its siblings share endpoints with the thread read calls,
              fabricate a response on the local-unread path, and feed `MessageListUnreadController` and the public
              `ChannelDeliveryReporter`, which relied on a throw.
            """),
        risks=[
            'A `try`/`catch` around `hideChannel`, `showChannel`, `deleteChannel` or their `Channel` and '
            '`StreamChannelListController` counterparts still compiles but no longer catches a failed call.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='17', slug='read-receipts', title='Read Receipts',
        hand=[],
        match=only_ops('POST /api/v2/chat/channels/{type}/{id}/read',
                       'POST /api/v2/chat/channels/{type}/{id}/unread',
                       'POST /api/v2/chat/channels/read',
                       'POST /api/v2/chat/channels/delivered'),
        goal='Move marking channels and threads read and unread, and the delivery receipts, ahead of '
             '[11](11-channels-and-members.md): they answer only a `duration` and a read event, and the event can '
             'wait for [10](10-messages.md).',
        decisions=[],
        taken=textwrap.dedent("""\
            - **Split out of [11](11-channels-and-members.md), ahead of it.** None of the calls reads anything into
              client state — the `message.read`, `notification.mark_unread` and `message.delivered` events do that.
            - **The v2 routes are the v1 handlers.** `lib/chat/routes.go` mounts all four in the shared
              `coreRoutes`; none is gated, in beta or deprecated. A live run answered the same on v1 and v2 for
              every call, with the generated requests' explicit `null`s.
            - **Moved off `ChannelApi`:** `markRead`, `markUnread`, `markUnreadByTimestamp`, `markThreadRead`,
              `markThreadUnread`, `markAllRead` and `markChannelsDelivered`, each now a `StreamChatClient` method
              over `ChannelsRepository`. The v10 names stay: seven calls share four operations, so the spec's
              names cannot tell most of them apart.
            - **Marking read answers `MarkReadResponse`, carrying only `duration`.** The spec's `event` holds a
              `ThreadResponse` whose `parentMessage` is a `MessageResponse`, which needs group 10's mappers.
              Exposing it later is additive; the mapper marks it with a TODO.
            - **Marking unread answers `DurationResponse`, so it returns `Result<void>`.** The delivery receipts
              answer `MarkDeliveredResponse`.
            - **`markAllRead` sends an empty `MarkChannelsReadRequest`.** `read_by_channel: null` marks every channel
              read, as v1's `{}` did. The handler refuses a request with no body (400 "invalid json data"), but
              the generated operation always sends one: it writes `{}` when given no request.
            - **`Channel`'s guards return a failure.** A missing read-events capability, and on the local-unread
              path a message `markUnread` cannot find, were thrown `StreamClientException`s; they are failures
              now. An uninitialized channel still throws a `StateError`.
            - **The local-unread path answers `MarkReadResponse(duration: '0ms')`** from `Channel.markRead`, where
              v10 built an empty `EmptyResponse`, so it keeps the type of the remote path.
            - **`MarkChannelsDelivered` returns `Future<Result<void>>`.** `ChannelDeliveryReporter` relied on a
              throw to keep the receipts of a failed send; it now reads the failure. Changing the public typedef
              is a break, approved for this group.
            - **`MessageDelivery` moves to `models/request/`** as a freezed class without `toJson`.
            """),
        risks=[
            'A `try`/`catch` around a read, unread or delivery call on `StreamChatClient` or `Channel` still '
            'compiles but no longer catches a failed call.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='18', slug='unread-counts', title='Unread Counts',
        hand=[],
        match=only_ops('GET /api/v2/chat/unread'),
        goal='Move reading the current user\'s unread counts ahead of [09](09-users.md): it takes no parameters, '
             'answers only counts, and needs none of the `User` restructuring.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **Split out of [09](09-users.md), ahead of it.** Nothing persists the response, and it embeds no
              `User`.
            - **The v2 route is the v1 handler.** `lib/chat/routes.go` mounts `/unread` and `/api/v2/chat/unread`
              on the same `v1.UnreadCounts` in the shared `coreRoutes`. It is gated by
              `ClassicUnreadCountsEnabled` on both, so the switch changes nothing about who may call it. It is
              not in beta or deprecated.
            - **Moved off `UserApi`:** `getUnreadCount`, now a `StreamChatClient` method over a new
              `UsersRepository`, mirroring `UserApi`.
            - **The v10 names stay:** `getUnreadCount` and `GetUnreadCountResponse`, rather than the spec's
              `unreadCounts` and `WrappedUnreadCountsResponse`. The first is a noun where the client's methods
              are verbs, and `Wrapped` names how the API packages the response, not what it holds.
            - **`GetUnreadCountResponse` and the `UnreadCounts*` models are freezed plain models,** with v10's
              fields and nullability; the generated types match them field for field. `duration` is non-null.
            - **The current user's counts are updated only on success,** through `Result.onSuccess`, as v10 did
              by throwing before it reached the update.
            """),
        risks=[
            'A `try`/`catch` around `getUnreadCount` still compiles but no longer catches a failed call.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='19', slug='user-blocking', title='User Blocking',
        hand=[],
        match=only_ops('POST /api/v2/users/block', 'GET /api/v2/users/block', 'POST /api/v2/users/unblock'),
        goal='Move blocking and unblocking a user, and listing the blocked users, ahead of [09](09-users.md): they '
             'embed `User` only through the existing `users_mapper.dart`, and nothing persists them.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **Split out of [09](09-users.md), ahead of it, as one slice.** Blocking and unblocking are a pair,
              and the list refreshes the same `OwnUser.blockedUserIds`. No WebSocket or persisted model embeds
              `UserBlock`, so it needs no converter and no storage codec.
            - **The v2 routes are the v1 handlers.** `lib/chat/routes.go` mounts one `userBlockRoutes` table
              (`v1.BlockUsers`, `v1.UnblockUsers`, `v1.GetBlockedUsers`) both at the root and under `/api/v2/`;
              only the JSON encoding differs. None is gated, in beta or deprecated.
            - **Moved off `UserApi`:** `blockUser`, `unblockUser` and `queryBlockedUsers`, now `StreamChatClient`
              methods over `UsersRepository`.
            - **`blockUser` and `unblockUser` keep their names,** rather than the spec's `blockUsers` and
              `unblockUsers`: each takes one user id, and a method that takes several would be added beside them.
            - **Their envelopes take singular names,** `BlockUserResponse` (renamed from `UserBlockResponse`) and
              `UnblockUserResponse` (new; v10 returned `EmptyResponse`, but the generated response is a named one),
              rather than the spec's `BlockUsersResponse` and `UnblockUsersResponse`: each call takes one user id and
              answers one block in flat fields, so a call that blocks several users would need its own type anyway.
            - **`queryBlockedUsers` is renamed `getBlockedUsers`,** answering `GetBlockedUsersResponse` (renamed
              from `BlockedUsersResponse`), as the spec names them: the call takes no filter, sort or pagination.
            - **`UserBlock` is a freezed plain model with every field non-nullable,** following the wire rather
              than v10, which typed `blockedUser`, `userId`, `blockedUserId` and `createdAt` nullable. The
              server always sends them; the break is approved for this group.
            - **`OwnUser.blockedUserIds` is updated only on success,** through `Result.onSuccess`, as v10 did by
              throwing before it reached the update. A failure is returned to the caller, not logged.
            """),
        risks=[
            'A `try`/`catch` around `blockUser`, `unblockUser` or `getBlockedUsers` still compiles but no longer '
            'catches a failed call.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='20', slug='user-updates', title='User Updates',
        hand=[],
        match=only_ops('POST /api/v2/users', 'PATCH /api/v2/users'),
        goal='Move creating, updating and partially updating users ahead of [09](09-users.md): the response maps '
             'onto the current `User`, and nothing persists it.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **Split out of [09](09-users.md), ahead of it.** `updateUser`, `updateUsers`, `partialUpdateUser` and
              `partialUpdateUsers` read nothing into client state, as in v10; the `user.updated` event does.
            - **The v2 routes are the v1 handlers.** `lib/core/api/users/routes.go` mounts `UpdateUsers` and
              `UpdateUsersPartial` in the common routes, at the root and under `/api/v2/`; only the JSON encoding
              differs. Neither is gated, in beta or deprecated.
            - **The upsert sends `User.toRequest()`.** v10 sent the whole user flattened, and v1 stored every key
              its request does not declare as custom data: the user's `online`, `banned` and timestamps, and an own
              user's devices, mutes and unread counts. v2 drops unknown keys, so that stops, as it did for guests
              in [04](04-roles-guest-and-app.md). An `OwnUser` decoded from the connection keeps `unread_count`,
              `total_unread_count_by_team` and `latest_hidden_channels` in `custom`, so an upsert of it still
              stores them as custom data, as v10 did. `role`, `teams` and `teams_role` are no longer sent: a
              client-side token never stores them, and a different role was refused.
            - **Moved off `UserApi`:** `updateUsers` and `partialUpdateUsers`, now `StreamChatClient` methods over
              `UsersRepository`.
            - **Explicit `null`s are not a regression.** The generated request sends `language: null` and
              `invisible: null` where v10 left the keys out; the server reads a null or missing language as empty,
              and a null or missing `invisible` as unchanged.
            - **The partial updates take the API's names,** `updateUserPartial` and `updateUsersPartial`, with
              `UpdateUserPartialRequest` (renamed from `PartialUpdateUserRequest`, freezed, without `toJson`), as
              the channel and member partial updates already do. `updateUserPartial` keeps v10's arguments.
            - **`UpdateUsersResponse` keeps its name** and maps each `FullUserResponse` to a `User`. No public
              full-user type: a client-side caller can only update itself, the server blanks the private fields
              for anyone else, and the caller's own are on `currentUser`. `membership_deletion_task_id` is always
              empty and stays out.
            - **`User` and `OwnUser` promote the fields v10 parked in `extraData`, and rename it `custom`**
              (README rule 9), since these calls are the first to map a user. `User.name`, `image`,
              `deactivatedAt`, `deletedAt` and `shadowBanned` are fields with persistence columns;
              `blockedUserIds` moves up from `OwnUser`. `OwnUser` doesn't model `unread_count`,
              `total_unread_count_by_team` or `latest_hidden_channels`, which no event keeps current. The mappers
              leave the keys the SDK doesn't model out; a v1 user keeps them in `custom`, as a v1 member keeps
              `role`.
              Each generated user mapper fills the ones its response carries (`UserResponse` has no
              `shadowBanned`).
            - **`User.name` is nullable and has no fallback to `id`;** `User.nameOrId` has it, for a missing or
              empty name, as v10's `name` did. Name and image are stored as given. The UI names a user by
              `nameOrId` everywhere except avatar initials, which show the placeholder icon for an unnamed user,
              and filters and sorts, which read the raw `name`; the avatar treats an empty image as none.
            - **`custom` is the wire's, verbatim,** and the v1 writers leave out a custom entry named like a key,
              so it cannot overwrite the field. `OwnUser.fromUser` copies the user's fields and no longer reads an
              own user's fields out of the custom data.
            - **`OwnUser.merge` takes the other user's fields,** as before. For the current user, the `user.updated`
              handler rebuilds the event's user through JSON as an `OwnUser`, so the privacy settings it carries replace
              theirs, as in v10 — a temporary adapter (README) for the WebSocket v2 move to replace.
            """),
        risks=[
            'A `try`/`catch` around `updateUser`, `updateUsers`, `updateUserPartial` or `updateUsersPartial` still '
            'compiles but no longer catches a failed call.',
            'A string interpolation of `User.name` still compiles now that it is nullable, and prints `null` for a '
            'user with no name; `nameOrId` gives the old output.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='21', slug='custom-data', title='Custom Data Check',
        hand=[],
        match=owns(),
        goal='Check that no model was missed: every public model\'s custom data is named `custom` and is exactly the '
             'wire\'s `custom`.',
        decisions=[
            '**What replaces `topLevelFields` and `Serializer`.** The v1 decoders still split flat JSON by a key '
            'list until the WebSocket moves to v2. A model that loses its JSON drops `topLevelFields` and its '
            'converter owns the list, as polls did; decide where `Serializer` goes once the last decoder does.',
        ],
        taken=textwrap.dedent("""\
            - **Renames nothing of its own.** Each group renames the models it maps and their persistence
              columns, and promotes the fields they park, as it goes (README rule 9); polls went first. A model
              this check finds still saying `extraData` goes back to the group that maps it.
            """),
        done=textwrap.dedent("""\
            - [ ] No mapper under `lib/src/repository/mapper/` filters `custom`: `grep -rn _shadowedCustomKeys` is empty.
            - [ ] No model writes a typed field into `extraData`, and no getter reads a typed field out of it.
            - [ ] No public model exposes `topLevelFields`; each v1 decoder owns its key list.
            - [ ] Every public model names its custom data the same way, in the models, the mappers, the v1
                  decoders and the persistence columns.
            - [ ] Decisions recorded in this file, and the status box ticked in `README.md`.
            """),
        risks=[
            '`Serializer`, the models\' `topLevelFields` and the persistence `extra_data` columns name the '
            'concept too.',
            'Runs last, after every group that maps a model.',
        ],
    ),
    dict(
        num='22', slug='voice-transcription', title='Voice Transcription',
        hand=[],
        match=only_ops('POST /api/v2/chat/messages/{id}/transcribe'),
        goal='Move voice message transcription, which landed on `master` after the migration began, onto the '
             'generated client in one piece: the request, the transcript on an attachment and the channel flag '
             'that enables it.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **Split out of [10](10-messages.md), ahead of it.** `transcribeMessage` lived in
              `message_api.dart`, which 10 claims, but nothing else in 10 depends on it, and the merge from
              `master` that brought it in had left messages loaded through the generated client without their
              transcripts.
            - **`transcribeMessage` on `StreamChatClient` and `Channel` returns
              `Result<TranscribeMessageResponse>`.** The response carries `duration` and the message, which
              the spec requires, so `message` is non-nullable. It routes through a new `MessagesRepository`, and
              `MessageApi.transcribeMessage` is deleted.
            - **`Channel.transcribeMessage` keeps its optimistic state.** It marks the recordings without a
              transcript pending before the request and puts the message back when the result is a `Failure`,
              branching on the `Result` instead of catching. On `Success` it applies the returned message, as
              `master`'s #3311 does, unless a recording in it is still pending: a pending one keeps getting its
              transcript from `message.updated`, which may already have arrived.
            - **The v2 route is the v1 handler.** `lib/chat/routes.go` mounts `TranscribeMessage` once; it is
              gated by the app's `VoiceTranscription` feature on both paths, so the switch changes who can call it
              for no one.
            - **`AttachmentTranscript` and `TranscriptLanguage` are plain `@freezed` models,** ahead of
              `Attachment`, as `Action` was. They lose `fromJson`, `toJson` and `Equatable`, and gain `copyWith`.
              `Attachment.voiceTranscript` reads and writes through `AttachmentTranscriptV1JsonConverter`, which
              stores the bytes v10 stored (`languages` always, `text` and `error` only when set), so no
              `schemaVersion` bump.
            - **A transcript with no status is failed when it carries an error, and completed otherwise,** in
              the mapper and the converter alike. Transcripts stored before the status existed still arrive
              without one, and they are always final: completed with text, or failed with an error.
            - **`ChannelConfig.voiceTranscription` is mapped** from `ChannelConfigWithInfo`, which the merge
              from `master` had left out.
            """),
        risks=[
            '[10](10-messages.md) adds its own `MessagesRepository` methods and turns `Attachment` plain; '
            'it deletes `AttachmentTranscriptV1JsonConverter` with the other attachment converters.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='25', slug='sending-events', title='Sending Events',
        hand=[],
        match=only_ops('POST /api/v2/chat/channels/{type}/{id}/event'),
        goal='Move sending events — typing indicators, the AI stop event and custom events — ahead of '
             '[11](11-channels-and-members.md): the call reads nothing into client state and answers only a '
             '`duration` and an echo of the event.',
        decisions=[],
        taken=textwrap.dedent("""\
            - **Split out of [11](11-channels-and-members.md), ahead of it.** Watchers learn of an event through the
              WebSocket; the call itself reads nothing into client state.
            - **The v2 route is the v1 handler.** `lib/chat/routes.go` mounts `SendEvent` in the shared `coreRoutes`;
              it is not gated, in beta or deprecated. A live run delivered the same events to another user on v1 and
              v2 for every SDK path that sends one.
            - **`sendEvent` takes the request's fields instead of an `Event`:** `type`, `parentId` and `custom`, on
              `StreamChatClient` and `Channel`. v2 reads custom data only from `custom`; watchers still receive it at
              the root of the event.
            - **`sendEvent` answers `EventResponse`, carrying only `duration`.** The spec's `event` is the whole
              `WSEvent` union, with no list of what this endpoint echoes; mapping it onto `Event` belongs with the
              WebSocket's move to v2. Exposing it later is additive; the mapper marks it with a TODO.
            - **The convenience calls answer `Result<void>`:** `startTyping`, `stopTyping`, `keyStroke` and
              `stopAIResponse`. The echo carries nothing the caller does not already have. With typing events
              disabled the typing calls send nothing and return a success.
            - **`KeyStrokeHandler`'s callbacks and its call return `Result<void>`,** so `keyStroke` and the composer's
              `onError` still see a failed typing event. Changing the public types is a break, approved for this
              group.
            - **`Channel.dispose` sends the typing stop before dropping its state.** It used to drop the state first,
              which disabled the typing check, so the stop was never sent.
            - **A failed typing start cancels only its own scheduled stop,** not one a later key stroke scheduled
              since; that later key stroke's `keyStroke` used to hang and its stop was never sent. An error a
              `KeyStrokeHandler` callback throws completes the handler's call with it, as before.
            - **Serializers left without a caller are removed:** `toJson` on `Event`, `ChannelState`, `Read`, `Draft`,
              `DraftMessage` and `ChannelPushPreference`, and the encoding half of the poll, poll vote, reaction,
              reminder and thread v1 converters, which become decode-only functions. `Member.toJson` stays: the
              hand-written `queryMembers` still encodes members.
            """),
        risks=[
            'A `try`/`catch` around `sendEvent`, a typing call or `stopAIResponse` still compiles but no longer '
            'catches a failed call.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='23', slug='scheduled-messages', title='Scheduled Messages',
        hand=['scheduled_messages_api.dart'],
        match=owns('/api/v2/chat/scheduled_messages'),
        goal='Move scheduling, listing, editing, sending now and deleting scheduled messages onto the generated '
             'client, ahead of closing [10](10-messages.md): `ScheduledMessagesApi` is the last hand-written path '
             'that decodes `Message` and sends it through `Message.toJson`, which the close deletes. Scheduling '
             'has no operation of its own: it is the generated `sendMessage` with `scheduledAt` set, already '
             'routed by [10c](10c-message-writes.md).',
        decisions=[],
        taken=textwrap.dedent("""\
            - **The v2 routes are the v1 handlers.** `lib/chat/routes.go` mounts the update, delete, query and
              send-now handlers in the shared `coreRoutes`, and scheduling is `SendMessage` with `scheduled_at`, the
              route [10c](10c-message-writes.md) already uses. None is gated, in beta or deprecated. A live run gave
              the same results, errors and `scheduled_message.*` events on v1 and v2.
            - **`ScheduledMessagesRepository`** makes the five calls; scheduling goes through the generated
              `sendMessage` with `scheduledAt`, reusing 10c's `Message.toRequest()`. `ScheduledMessagesApi`,
              `StreamChatApi.scheduledMessages` and the five `responses.dart` envelopes are deleted.
            - **The envelopes keep their v10 names,** freezed in `models/response/`, with v10's nullability: the spec
              requires `scheduledMessages` and each `scheduledMessage`. `ScheduleMessageResponse` has no spec
              counterpart; `api.SendMessageResponse.toScheduleMessageResponse()` builds it, since `toModel()` on
              that type already answers `SendMessageResponse`.
            - **`ScheduledMessage` is `@Freezed(copyWith: false, equal: false)`** with its hand-written `copyWith`
              and equality: the audit found `createdAt` / `updatedAt` backed by `remoteCreatedAt` /
              `remoteUpdatedAt`, and a channel summary compares only by its custom data because `ChannelModel` dates
              itself on construction. It loses `fromJson`, json_serializable and `Equatable`.
            - **`ScheduledMessagesQuery` is freezed in `models/request/`,** taking freezed's `copyWith`.
            - **Every call returns `Result`,** `loadScheduledMessages` and `resendScheduledMessage` included (an
              approved break beyond the sanctioned list). `StateError` and `ArgumentError` for a misuse stay thrown;
              refusals, upload failures and canceled uploads are failures. A failure whose error is not a
              `StreamException` reaches the caller as a `StreamClientException` with it as the cause.
            - **`ScheduledMessageManager` moved in two steps in one PR:** first the public contract behind one
              boundary over the unchanged throwing internals, verified; then the internals onto `Result`, verified
              with the same, unchanged tests and the same live run.
            - **The UI and the sample app read the `Result`.** The composer's schedule action and the scheduled
              message list view handle it; the sample app unwraps with `getOrThrow()`.
            - **The client is regenerated from spec v241.28.0 in this group,** by the user's choice, because v240.1.0
              had no `quoted_message` on a scheduled message's content: v1 returned it, so v2 would have dropped the
              quoted message the scheduled message list shows. It is mapped onto `Message.quotedMessage`. The same
              spec makes the channel summary's `member_count` and `members` required, now mapped onto the summary's
              `ChannelModel`. The operations the spec added are claimed by their prefix owners ([08](08-moderation-and-blocklists.md),
              [10](10-messages.md)) or by [24](24-new-in-v241.md).
            - **Only a failed scheduled message has a failure,** as `ScheduledMessage.failure` documents; the
              mapper used to read one from any `failure_reason`.
            """),
        risks=[
            'Scheduling decodes the preview message through the generated `MessageResponse`, whose fields are '
            'required; a preview the server builds without one of them would fail to decode. The live run decoded '
            'every preview it got.',
            'A `try`/`catch` around any scheduled-message call still compiles but no longer catches a failed call.',
        ],
        done=DONE.replace('- [ ]', '- [x]'),
    ),
    dict(
        num='24', slug='new-in-v241', title='New in the v241 spec',
        hand=[],
        match=only_ops('GET /api/v2/hook/events', 'POST /api/v2/chat/search/all'),
        goal='Hold the operations the v241.28.0 spec added, which no hand-written method covers, until it is decided '
             'whether the SDK exposes them.',
        decisions=[
            '**`searchAll`** runs one free-text query across messages, users and channels. Whether the SDK exposes '
            'it, and beside or instead of `search`, is a product decision.',
            '**`getHookEvents`** lists the events an app can send to its hooks. It configures the app rather than '
            'a chat session, so it may stay out of a client SDK.',
        ],
        risks=[],
    ),
]



def hand_for(group, hand):
    """Methods this group owns. 'file.dart::method' claims one; 'file.dart' claims the
    remainder of that file after every explicit claim elsewhere."""
    explicit = {e.split('::')[1] for g in GROUPS for e in g['hand'] if '::' in e}
    out = []
    for entry in group['hand']:
        if '::' in entry:
            f, name = entry.split('::')
            out += [(f, n, r) for n, r in hand.get(f, []) if n == name]
        else:
            out += [(entry, n, r) for n, r in hand.get(entry, []) if n not in explicit]
    return out


def render(g, hand, ops):
    hand_methods = hand_for(g, hand)
    gops = [o for o in ops if g['match'](o[0], o[1])]
    L = [
        f"# {g['num']} — {g['title']}\n",
        f"**Goal:** {g['goal']}\n",
        f"**Size:** {len(hand_methods)} hand-written method(s) across "
        f"{len({f for f, _, _ in hand_methods})} file(s) → {len(gops)} generated operation(s).\n",
        '> This whole file is generated by `openapi-migration/tool/generate_plan.py`, prose included.\n'
        '> Edit its `GROUPS` entry and re-run the script — edits made here are lost on the next run.\n',
        '## Scope\n',
        '### Hand-written today\n',
        '| File | Method | Returns |',
        '| --- | --- | --- |',
    ]
    L += [f'| `{f}` | `{n}` | `{r}` |' for f, n, r in hand_methods]
    L += ['\n### Generated operations that cover it\n',
          '| Verb | Path | Operation | Response |', '| --- | --- | --- | --- |']
    L += [f'| `{verb}` | `{path}` | `{name}` | `{ret}` |' for verb, path, ret, name in
          [(v, p, r, n) for v, p, r, n in gops]]
    if g['decisions']:
        L.append('\n## Decisions to make\n')
        L += [f'- {d}' for d in g['decisions']]
    if g.get('taken'):
        L.append('\n## Decisions taken\n')
        L.append(g['taken'].strip())
    L.append('\n## Risks\n')
    L += [f'- {r}' for r in g['risks']]
    L.append('\n## Definition of done\n')
    L.append(g.get('done', DONE))
    return '\n'.join(L)


def generated_exports():
    """Barrel lines that export the generated client."""
    return [
        line.strip()
        for line in BARREL.read_text().splitlines()
        if re.match(r"export\s+'open_api/", line.strip())
    ]


def generated_imports():
    """(file, line) for every consumer file importing the generated client."""
    out = []
    for root in CONSUMERS:
        for f in sorted(root.rglob('*.dart')):
            for line in f.read_text().splitlines():
                if 'package:stream_chat/open_api/' in line:
                    out.append((f, line.strip()))
    return out


def stale_adapters():
    """(file, group) for every temporary adapter whose removing group is done."""
    readme = (OUT / 'README.md').read_text()
    done = set(re.findall(r'^\| \[(\d+)\]\([^)]*\) \|.*\| ☑ \|$', readme, re.MULTILINE))
    out = []
    for f in sorted(PKG.glob('lib/**/*.dart')):
        for m in ADAPTER_TODO.finditer(f.read_text()):
            if m.group(1) in done:
                out.append((f, m.group(1)))
    return out


def main():
    check_only = '--check' in sys.argv
    if not GENERATED_API.exists():
        sys.exit(f'{GENERATED_API} not found — run from the repo root.')

    hand, ops = read_handwritten(), read_generated()

    if not check_only:
        for g in GROUPS:
            (OUT / f"{g['num']}-{g['slug']}.md").write_text(render(g, hand, ops))

    claimed_ops = {}
    claimed_methods = {}
    for g in GROUPS:
        for o in [o for o in ops if g['match'](o[0], o[1])]:
            claimed_ops.setdefault((o[0], o[1]), []).append(g['num'])
        for f, n, _ in hand_for(g, hand):
            claimed_methods.setdefault((f, n), []).append(g['num'])

    all_methods = {(f, n) for f, ms in hand.items() for n, _ in ms}
    problems = []
    for k, v in claimed_ops.items():
        if len(v) > 1:
            problems.append(f'operation claimed by {v}: {k[0]} {k[1]}')
    for o in ops:
        if (o[0], o[1]) not in claimed_ops:
            problems.append(f'operation unclaimed: {o[0]} {o[1]}')
    for k, v in claimed_methods.items():
        if len(v) > 1:
            problems.append(f'method claimed by {v}: {k[0]}::{k[1]}')
    for k in sorted(all_methods - set(claimed_methods)):
        problems.append(f'method unclaimed: {k[0]}::{k[1]}')
    for spec in sorted(EXACT_OPS - {f'{o[0]} {o[1]}' for o in ops}):
        problems.append(f'exact operation matches nothing in the generated client: {spec}')
    for line in generated_exports():
        problems.append(f'barrel exports the generated client: {line}')
    for f, line in generated_imports():
        problems.append(f'{f} imports the generated client: {line}')
    for f, group in stale_adapters():
        problems.append(f'{f} keeps an adapter group {group} was meant to remove')

    print(f'groups: {len(GROUPS)}')
    print(f'hand-written methods: {len(all_methods)} across {len(hand)} files')
    print(f'generated operations: {len(ops)}')
    print(f'problems: {len(problems)}')
    for p_ in problems:
        print(f'  {p_}')
    return 1 if problems else 0


if __name__ == '__main__':
    sys.exit(main())

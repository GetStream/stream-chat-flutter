# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

> **Before writing or reviewing code, read [`STYLE_GUIDE.md`](STYLE_GUIDE.md).** It is
> the source of truth for coding conventions, documentation style, testing, changelog
> policy, and repo-specific rules that diverge from the Flutter / Dart defaults. See
> [`TESTING.md`](TESTING.md) for guidance on writing effective tests, and
> [`EFFECTIVE_DART_DOC.md`](EFFECTIVE_DART_DOC.md) — a vendored copy of Effective Dart's
> documentation guide — before writing any dartdoc; the style guide wins where they
> disagree. This file is a repo overview; the style guide is the rulebook.

## Overview

This is a Dart/Flutter monorepo for Stream Chat's official Flutter SDK, managed with [Melos](https://pub.dev/packages/melos). All packages live under `packages/`.

## Common Commands

### Setup
```bash
melos bootstrap          # Fetch and link all dependencies (equivalent to pub get for all packages)
```

### Testing
```bash
melos run test:all       # Run all Dart & Flutter tests
melos run test:dart      # Run Dart-only tests
melos run test:flutter   # Run Flutter tests
# Run tests in a specific package:
cd packages/stream_chat_flutter && flutter test
cd packages/stream_chat_flutter && flutter test test/src/path/to/test_file.dart
```

See [`TESTING.md`](TESTING.md) for guidance on writing effective tests.

### Golden Tests
```bash
melos run update:goldens    # Regenerate all golden image files
# In CI, CI goldens are used; locally, platform goldens are used (configured via alchemist)
```

### Linting & Formatting
```bash
melos run lint:all       # Run analyze + format
melos run analyze        # Run dart analyze --fatal-infos on all packages
melos run format   # Check formatting (page width: 120)
```

### Code Generation
```bash
melos run generate:all      # Run build_runner for all packages
melos run generate:flutter  # Run build_runner for Flutter packages only
melos run generate:dart     # Run build_runner for Dart packages only
```

### Versioning
```bash
melos run version:update    # Regenerate version.dart from pubspec.yaml (runs automatically after bootstrap)
```

## Package Architecture

The SDK is layered. `stream_chat_persistence` is an optional sibling of the Flutter
layers, not a required layer between them:

```text
stream_chat                        # Pure Dart, no Flutter dependency
├── stream_chat_persistence        # Optional Drift-backed disk cache
└── stream_chat_flutter_core       # Flutter business logic, no UI
    └── stream_chat_flutter        # Full UI component library
        └── stream_chat_localizations  # i18n for UI components
```

### `stream_chat`
Low-level Dart client. Key types:
- `StreamChatClient` — central API client, manages WebSocket, REST, and state
- `Channel` — represents a chat channel, has its own state and streaming APIs
- Models in `lib/src/core/models/`: `Message`, `User`, `Member`, `Reaction`, `Poll`, `Event`, `Attachment`, `Draft`, etc.
- Generated code (`.g.dart`, `.freezed.dart`) for JSON serialization/immutable models — do not edit manually

### `stream_chat_flutter_core`
Business logic layer. Key types:
- `StreamChatCore` — root widget, manages app lifecycle, WebSocket reconnection, and connectivity
- `StreamChannel` — provides a `Channel` to the widget tree via `StreamChannel.of(context)`
- `PagedValueNotifier<Key, Value>` — base class for all list controllers
- Controllers: `StreamChannelListController`, `StreamMessageListController` (via `MessageListCore`), `StreamUserListController`, `StreamMemberListController`, `StreamThreadListController`, `StreamDraftListController`, `StreamMessageReminderListController`, `StreamPollController`
- `BetterStreamBuilder<T>` — efficient StreamBuilder that only rebuilds when data changes

### `stream_chat_flutter`
Full UI package. Key architectural points:

**Root widget hierarchy:**
`StreamChat` → `StreamChatTheme` → `StreamChatConfiguration` → `StreamChatCore` → app content

**Theming:** `StreamChatThemeData` (accessed via `StreamChatTheme.of(context)`) contains per-component theme data objects. Components read their theme from context. `StreamChatConfigurationData` holds non-theme UI config.

**Widget tree integration pattern:**
- `StreamChat.of(context)` — get the chat state (current user, client)
- `StreamChannel.of(context)` — get the current channel state
- `StreamChatTheme.of(context)` — get current theme data

**Key UI components:**
- `StreamChannelListView` + `StreamChannelListTile` — channel list using `StreamChannelListController`
- `StreamMessageListView` — message list with floating date dividers, unread indicators, thread separators
- `StreamMessageComposer` (full-featured) / `StreamChatMessageInput` (new design system, UI-only) — message composition
- `StreamMessageWidget` — renders individual messages with attachments, reactions, threads
- Scroll views in `lib/src/scroll_view/` — generic paged scroll views for channels, threads, members, users, drafts, polls

**New design system components** (`lib/src/components/`):
- `StreamUserAvatar`, `StreamChannelAvatar`, `StreamUserAvatarGroup` — avatar components; these are chat-domain wrappers around the base components in `stream_core_flutter`
- `StreamChatMessageInput` — new composer using `MessageComposerFactory` for custom layouts

**Golden tests:** Use `alchemist` package. Platform goldens used locally, CI goldens used in CI (detected via `CI`/`GITHUB_ACTIONS` env vars). Goldens stored alongside tests in `goldens/` subdirectories.

### `stream_chat_localizations`
Provides `StreamChatLocalizations` — Flutter localizations delegate with translations for all UI strings.

### `stream_chat_persistence`
Optional local persistence using Drift (SQLite). Implements `ChatPersistenceClient` from `stream_chat`.

## Code Style

- Line length: **120 characters** for code (configured in `analysis_options.yaml`); wrap
  docs and comments at **80**
- Imports: inside a package's own `lib/`, use relative imports (`prefer_relative_imports`); use
  `package:` imports for anything from another package
- All public APIs **must** have doc comments (`public_member_api_docs`) — see
  [Writing dartdoc](#writing-dartdoc) below, because that lint only checks one exists
- Sort constructors first, unnamed constructors before named
- Prefer `const` constructors, `final` locals, single quotes
- Trailing commas: `preserve` (formatter setting)
- Generated files (`.g.dart`, `.freezed.dart`) are excluded from analysis

### Writing dartdoc

`public_member_api_docs` only checks a doc **exists** — a placeholder passes
`melos run analyze`. Nothing in CI reads what a doc says, so read
[`STYLE_GUIDE.md` § Documentation](STYLE_GUIDE.md#documentation) and
[`EFFECTIVE_DART_DOC.md`](EFFECTIVE_DART_DOC.md) before writing any. Two rules break
most often:

**Never restate the signature, and describe behaviour rather than listing parameters.**
A paragraph per parameter, each starting with that parameter's name, is `@param` with
the tag deleted — it reads like Java. Weave them into sentences about what happens, the
way `dart:core` does (*"Creates a new string with the first occurrence of [from]
replaced by [to]"*), using "If [x] …" for conditions and "The [x] …" for constraints:

```dart
// BAD:
/// Mutes the user with the given [userId] for the current user.
///
/// [timeout] expires the mute, applied in whole minutes. Omitted, it lasts until
/// removed.

// GOOD:
/// Mutes [userId] for the current user.
///
/// The mute lasts until it is removed. A [timeout] expires it after that long,
/// applied in whole minutes and never less than one.
```

One paragraph per distinct concern — avoiding the roll call is not a reason to merge
unrelated behaviours into one block.

**No server or transport details**, in dartdoc or in `//` comments: no endpoints or
paths, no wire field names, no claims about what "the server" does or whether
something is deprecated, beta or feature-flagged. An integrator cannot verify any of
it and it goes stale the moment the API changes — describe what the caller observes
instead. That information belongs in `CHANGELOG.md`, `migrations/*.md` and the PR
body, which are read once next to a version. See
[`STYLE_GUIDE.md`](STYLE_GUIDE.md#no-server-or-transport-details-in-docs-or-comments).

## Breaking Changes

This is a published SDK: every symbol exported from a package's barrel
(`lib/<package>.dart`) is public API that customers may already depend on.

**Always ask the user for explicit permission before making a change that could break
customer code.** Propose the change, name what breaks and who it affects, offer a
non-breaking alternative if one exists, and wait for a decision. Do not assume a change
is acceptable because it is small, "unlikely to be used", or internally more correct.

Treat all of the following as potentially breaking, even when the diff looks trivial:

- Removing, renaming, or moving a public class, method, getter, typedef, or extension
- Changing a constructor parameter's type, name, or nullability — including changing a
  callback signature (e.g. `void Function(String?)` → `void Function()`)
- Adding a `required` parameter to an existing public constructor or method
- Adding a member to, or changing a member's signature on, an interface customers
  implement or subclass (e.g. `Translations`, `ChatPersistenceClient`, theme data classes)
- Changing a default value, or changing which widget/behaviour a public widget renders
- Making a public widget stop reading state it used to read (a customer's override or
  wrapper may silently stop taking effect — a *behavioural* break with no compile error)
- Changing the semantics of an existing field without changing its type

Behavioural breaks deserve the same scrutiny as compile breaks; they are worse, because
customers get no compiler warning.

When a breaking change is approved:

- Prefer the non-breaking path where it exists: add the new API alongside the old one,
  `@Deprecated('Use X instead.')` the old one, and keep it for at least one minor release.
- Make new parameters optional with a default that preserves the previous behaviour.
- Use `refactor(scope)!:` / `feat(scope)!:` in the commit and PR title.
- Record it in the package's `CHANGELOG.md` under `🔄 Changed` (or `⚠️ Deprecated`),
  spelling out the migration for customers.
- If a translation key or theme property stops being used, deprecate it rather than
  leaving it silently dead.

## PR & Commit Conventions

PR titles follow [Conventional Commits](https://www.conventionalcommits.org/):
- `fix(scope): description` — bug fix
- `feat(scope): description` — new feature
- `refactor(scope)!: description` — breaking change
- `chore(scope): description`, `docs:`, `test:`, etc.

After modifying any package, update its `CHANGELOG.md`.

## CI Runners

The `GetStream` organization's IP allow list refuses every GitHub API call made with a token from GitHub's standard
runners, reads included, and pushes with git. Checking out and OIDC (Codecov, the web deploys) work there. So jobs that
only check out, build and test run on `ubuntu-latest`; jobs that call the API or push run on the static-IP group
(`github-public-amd64`), billed per minute, and stay small — do the heavy work in a free job and hand the result over.
Path gates use stream-core-flutter's reusable `detect_changes.yml`; a gate's dependent job still runs when the gate
fails, since a skipped required check passes. `update_goldens` commits through stream-core-flutter's
`commit_artifact.yml`. Every action except stream-core-flutter's own (called at `@main`) is pinned to a commit SHA with its version in a comment, which Dependabot keeps
current on `master`, `v11` and `v9`.

## Figma Designs

UI designs for this SDK are in two Figma projects: the [Chat SDK Design System](https://www.figma.com/design/Us73erK1xFNcB5EH3hyq6Y/Chat-SDK-Design-System) for chat-specific components, and the [SDK Design System](https://www.figma.com/design/BJppI3JYlPy3XeEu5MZY1E/SDK-Design-System) for the core components in `stream_core_flutter`. Use the Figma MCP server to look up designs when implementing or updating UI components.

## Sibling SDK Alignment

Stream ships the same product on other platforms — **stream-chat-swift**, **stream-chat-android**, **stream-chat-react-native**. Check how they name and shape an equivalent API before inventing one here, and prefer their vocabulary over a name derived only from Flutter code or design tokens.

That alignment belongs in the **PR description**, never in the SDK's own docs or code comments. A comment that justifies a decision with "the SwiftUI and React Native SDKs do it this way" tells a reader nothing about what this code guarantees, and goes stale the moment those SDKs change — an integrator reading the dartdoc cannot verify it and has no reason to care. Describe the behavior and the trade-off directly; put the cross-platform argument, where it is genuinely persuasive, in the PR. See [`STYLE_GUIDE.md`](STYLE_GUIDE.md#no-cross-framework-justification-in-comments).

## `stream_core_flutter` (external sibling repo)

Basic UI components that can be shared across Stream products live in the `stream_core_flutter` package in the **stream-core-flutter** repository (a sibling repo, not inside this monorepo). These components:
- Never depend on chat domain models (`Channel`, `Message`, `User`, etc.)
- Provide primitive building blocks: avatars, layout primitives, theming tokens, etc.

Components in this repo can be wrappers around those base components, adding chat domain models and extra logic on top. For example, `StreamChannelAvatar` wraps the base `StreamAvatarGroup` from `stream_core_flutter` and adds channel-specific member resolution logic.

`stream_core_flutter` types used here are re-exported via a `show` allowlist in `lib/stream_chat_flutter.dart`. When adding a new type from `stream_core_flutter`, add it to that allowlist.

## Dependency Management

Dependencies are centrally managed in `melos.yaml` under `command.bootstrap.dependencies`. Do **not** edit version constraints directly in individual `pubspec.yaml` files — update `melos.yaml` and run `melos bootstrap`.

> Note: `stream_chat_flutter` uses a local path dependency to `stream_core_flutter` (pointing to the sibling repo) when making changes to both repos together. Use a git dependency when no local changes to `stream_core_flutter` are needed.

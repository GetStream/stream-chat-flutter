import 'dart:async';

import 'package:flutter/material.dart';

import '../../stream_chat_flutter.dart';
import '../scroll_view/channel_scroll_view/stream_channel_list_skeleton_loading.dart';
import 'unified_search_tiles.dart';

/// Signature for [StreamUnifiedSearchView.onChannelTap].
typedef StreamUnifiedSearchChannelTapCallback =
    void Function(BuildContext context, StreamUnifiedSearchChannelTapDetails details);

/// Signature for [StreamUnifiedSearchView.onMessageTap].
typedef StreamUnifiedSearchMessageTapCallback =
    void Function(BuildContext context, StreamUnifiedSearchMessageTapDetails details);

/// Signature for [StreamUnifiedSearchView.onUserTap].
typedef StreamUnifiedSearchUserTapCallback =
    void Function(BuildContext context, StreamUnifiedSearchUserTapDetails details);

/// Signature for [StreamUnifiedSearchView.onSeeAllTap].
///
/// Returns whether the tap was handled; when false, the section opens in a
/// [StreamUnifiedSearchSectionView].
typedef StreamUnifiedSearchSeeAllTapCallback =
    FutureOr<bool> Function(BuildContext context, StreamUnifiedSearchSeeAllTapDetails details);

/// The channel picked from a unified search.
///
/// See also:
///
///  * [StreamUnifiedSearchView.onChannelTap], which receives it.
@immutable
final class StreamUnifiedSearchChannelTapDetails {
  /// Creates the details of a picked channel.
  const StreamUnifiedSearchChannelTapDetails({required this.channel});

  /// The channel to open.
  ///
  /// It may not be watched yet; a screen that shows it, such as one under a
  /// [StreamChannel], watches it when needed.
  final Channel channel;
}

/// The message picked from a unified search.
///
/// See also:
///
///  * [StreamUnifiedSearchView.onMessageTap], which receives it.
@immutable
final class StreamUnifiedSearchMessageTapDetails {
  /// Creates the details of a picked message.
  const StreamUnifiedSearchMessageTapDetails({required this.channel, required this.message});

  /// The channel the message was sent in.
  ///
  /// It may not be watched yet; a screen that shows it, such as one under a
  /// [StreamChannel], watches it when needed.
  final Channel channel;

  /// The message that matched the search.
  final Message message;
}

/// The user picked from a unified search.
///
/// See also:
///
///  * [StreamUnifiedSearchView.onUserTap], which receives it.
@immutable
final class StreamUnifiedSearchUserTapDetails {
  /// Creates the details of a picked user.
  const StreamUnifiedSearchUserTapDetails({required this.user});

  /// The user that was picked.
  final User user;
}

/// The section whose "see all" link was tapped in a unified search.
///
/// See also:
///
///  * [StreamUnifiedSearchView.onSeeAllTap], which receives it.
@immutable
final class StreamUnifiedSearchSeeAllTapDetails {
  /// Creates the details of a tapped "see all" link.
  const StreamUnifiedSearchSeeAllTapDetails({required this.section});

  /// The section to list in full.
  final SearchAllEntity section;
}

/// A screen that searches several kinds of result at once.
///
/// Shows the first [previewItemCount] results of each searched section, in
/// the order people, channels, messages. People are searched only when
/// [StreamUnifiedSearchOptions.sections] includes [SearchAllEntity.users].
///
/// A section with more results has a "see all" link, which opens a
/// [StreamUnifiedSearchSectionView] unless [onSeeAllTap] handles it.
///
/// ```dart
/// StreamUnifiedSearchView(
///   controller: searchController,
///   onChannelTap: (context, details) => openChannel(context, details.channel),
///   onMessageTap: (context, details) => openChannel(
///     context,
///     details.channel,
///     initialMessageId: details.message.id,
///   ),
/// )
/// ```
///
/// ## Customizing the rows
///
/// To change how results look, in this view and in
/// [StreamUnifiedSearchSectionView], consider registering builders with
/// [streamChatComponentBuilders]:
///
/// ```dart
/// StreamChat(
///   client: client,
///   componentBuilders: StreamComponentBuilders(
///     extensions: streamChatComponentBuilders(
///       unifiedSearchUserItem: (context, props) => StreamListTile(
///         leading: StreamUserAvatar(user: props.user),
///         title: Text(props.user.name),
///         subtitle: Text(props.user.role ?? ''),
///         onTap: props.onTap,
///         enabled: props.onTap != null,
///       ),
///     ),
///   ),
///   child: child,
/// )
/// ```
///
/// `unifiedSearchChannelItem` and `unifiedSearchMessageItem` replace the
/// channel and message rows.
///
/// See also:
///
///  * [StreamUnifiedSearchController], which runs the search.
///  * [StreamUnifiedSearchAnchor], which opens this view from a search bar.
///  * [StreamUnifiedSearchSectionView], which lists a whole section.
class StreamUnifiedSearchView extends StatelessWidget {
  /// Creates a unified search view.
  const StreamUnifiedSearchView({
    super.key,
    required this.controller,
    this.onChannelTap,
    this.onMessageTap,
    this.onUserTap,
    this.onSeeAllTap,
    this.onBack,
    this.previewItemCount = defaultUnifiedSearchPreviewItemCount,
    this.autofocus = true,
  }) : assert(previewItemCount > 0, 'previewItemCount must be positive, got $previewItemCount.');

  /// The controller of the search whose results are shown.
  ///
  /// The view does not dispose it.
  final StreamUnifiedSearchController controller;

  /// Called when a channel is picked.
  ///
  /// When null, channel results cannot be picked.
  final StreamUnifiedSearchChannelTapCallback? onChannelTap;

  /// Called when a message is picked.
  ///
  /// When null, message results cannot be picked.
  final StreamUnifiedSearchMessageTapCallback? onMessageTap;

  /// Called when a user is picked.
  ///
  /// When null, user results cannot be picked. The current user's own result
  /// is never pickable.
  final StreamUnifiedSearchUserTapCallback? onUserTap;

  /// Called when a section's "see all" link is tapped.
  ///
  /// When null, or when it returns false, the link opens a
  /// [StreamUnifiedSearchSectionView] of the section. To show a section
  /// another way, consider creating its controller with
  /// [StreamUnifiedSearchController.createUsersController] or its siblings,
  /// and disposing it once the section is closed.
  final StreamUnifiedSearchSeeAllTapCallback? onSeeAllTap;

  /// Called when the back button is pressed, or null to leave it out.
  final VoidCallback? onBack;

  /// The number of results each section shows before its "see all" link.
  ///
  /// Must be positive, and defaults to 3. A section never shows more than the
  /// 10 results of its first page.
  final int previewItemCount;

  /// Whether the search field takes the focus when the view is first shown.
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return StreamScaffold(
      body: SafeArea(
        // The lists make room for the navigation bar themselves.
        bottom: false,
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            _SearchHeader(controller: controller, autofocus: autofocus, onBack: onBack),
            _QueryLimitWarning(textFieldController: controller.textFieldController),
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: controller,
                builder: (context, search, _) => _Results(view: this, search: search),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleSeeAllTap(BuildContext context, SearchAllEntity section) async {
    if (onSeeAllTap case final onSeeAllTap?) {
      final handled = await onSeeAllTap(context, StreamUnifiedSearchSeeAllTapDetails(section: section));
      if (handled || !context.mounted) return;
    }
    return _openSection(context, section);
  }

  // Lists the whole of [section] on a screen of its own until it is closed.
  Future<void> _openSection(BuildContext context, SearchAllEntity section) async {
    final sectionController = switch (section) {
      .messages => controller.createMessagesController(),
      .users => controller.createUsersController(),
      .channels => controller.createChannelsController(),
      _ => null,
    };
    if (sectionController == null) return;

    final navigator = Navigator.of(context);
    final themes = InheritedTheme.capture(from: context, to: navigator.context);
    final route = MaterialPageRoute<void>(
      builder: (_) => themes.wrap(
        StreamUnifiedSearchSectionView(
          controller: sectionController,
          onChannelTap: onChannelTap,
          onMessageTap: onMessageTap,
          onUserTap: onUserTap,
        ),
      ),
    );
    await navigator.push(route);
    await route.completed;
    sectionController.dispose();
  }
}

class _Results extends StatelessWidget {
  const _Results({required this.view, required this.search});

  static const List<SearchAllEntity> _sectionOrder = [.users, .channels, .messages];

  final StreamUnifiedSearchView view;
  final StreamUnifiedSearchValue search;

  // The searched sections, in the order they are shown.
  Iterable<SearchAllEntity> get _sections => _sectionOrder.where(view.controller.options.sections.contains);

  @override
  Widget build(BuildContext context) {
    final translations = context.translations;
    final icons = context.streamIcons;

    if (search.text.isEmpty) {
      return _Centered(
        child: StreamEmptyState(
          icon: Icon(icons.messageBubble),
          description: Text(translations.unifiedSearchEmptyQueryText),
        ),
      );
    }

    if (search.isLoading) {
      return ListView(
        physics: const NeverScrollableScrollPhysics(),
        children: [
          for (final section in _sections) ...[
            StreamListSectionHeader(title: Text(unifiedSearchSectionTitle(context, section))),
            ..._skeletonRows(section),
          ],
        ],
      );
    }

    final shown = [
      for (final section in _sections)
        if (search.section(section) case final results? when results.isVisible) (section, results),
    ];
    final everySectionFailed = shown.isNotEmpty && shown.every((it) => it.$2.error != null && !it.$2.isReloading);

    if (search.error != null || everySectionFailed) {
      return _Centered(
        child: StreamEmptyState(
          icon: Icon(icons.messageBubble),
          title: Text(translations.unifiedSearchFailedTitle),
          description: Text(translations.unifiedSearchFailedDescription),
          action: StreamButton(
            style: .secondary,
            type: .outline,
            onPressed: view.controller.retry,
            child: Text(translations.tryAgainLabel),
          ),
        ),
      );
    }

    if (search.hasNoResults) {
      return _Centered(
        child: StreamEmptyState(
          icon: Icon(icons.messageBubble),
          title: Text(translations.unifiedSearchNoResultsTitle(search.text)),
          description: Text(translations.unifiedSearchNoResultsDescription),
        ),
      );
    }

    return CustomScrollView(
      keyboardDismissBehavior: .onDrag,
      slivers: [
        SliverSafeArea(
          top: false,
          sliver: SliverMainAxisGroup(
            slivers: [
              for (final (section, results) in shown) _buildSection(context, section, results),
            ],
          ),
        ),
      ],
    );
  }

  // A section's header, which stays pinned while its results scroll under it,
  // followed by its first results, its placeholders or its error.
  Widget _buildSection(BuildContext context, SearchAllEntity section, StreamUnifiedSearchSection<Object?> results) {
    final translations = context.translations;
    final title = unifiedSearchSectionTitle(context, section);
    final hasMoreThanPreview = results.items.length > view.previewItemCount || results.hasMore;

    final header = StreamListSectionHeader(
      title: Text(title),
      action: switch (results.error == null && hasMoreThanPreview) {
        true => StreamInlineLink(
          label: Text(
            translations.unifiedSearchSeeAllLabel,
            semanticsLabel: translations.accessibility.unifiedSearchSeeAllLabel(section: title),
          ),
          onPressed: () => view._handleSeeAllTap(context, section),
        ),
        false => null,
      },
    );

    final body = switch ((results.isReloading, results.error)) {
      (true, _) => SliverList.list(children: _skeletonRows(section)),
      (false, final error?) => SliverToBoxAdapter(
        child: _SectionError(
          title: switch (section) {
            .messages => translations.unifiedSearchMessagesFailedTitle,
            .users => translations.unifiedSearchPeopleFailedTitle,
            _ => translations.unifiedSearchChannelsFailedTitle,
          },
          onRetry: error.isRetryable ? () => view.controller.retrySection(section) : null,
        ),
      ),
      (false, null) => SliverList.list(
        children: [
          for (final item in results.items.take(view.previewItemCount)) ...[
            UnifiedSearchResultTile(
              item: item,
              query: search.text,
              onChannelTap: view.onChannelTap,
              onMessageTap: view.onMessageTap,
              onUserTap: view.onUserTap,
            ),
            if (section != .users) const StreamChannelListSeparator(),
          ],
        ],
      ),
    };

    return SliverMainAxisGroup(
      slivers: [
        PinnedHeaderSliver(child: header),
        body,
      ],
    );
  }

  List<Widget> _skeletonRows(SearchAllEntity section) {
    return [
      for (var i = 0; i < view.previewItemCount; i++)
        if (section == .users)
          StreamSkeletonLoading(child: const _UserSkeleton())
        else ...[
          StreamSkeletonLoading(child: const StreamChannelListItemSkeleton()),
          const StreamChannelListSeparator(),
        ],
    ];
  }
}

class _SearchHeader extends StatelessWidget {
  const _SearchHeader({required this.controller, required this.autofocus, this.onBack});

  final StreamUnifiedSearchController controller;
  final bool autofocus;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;

    return Padding(
      padding: .all(spacing.sm),
      child: Row(
        spacing: spacing.xs,
        children: [
          if (onBack case final onBack?) StreamBackButton(onPressed: onBack),
          Expanded(
            child: StreamSearchInput(
              controller: controller.textFieldController,
              autofocus: autofocus,
            ),
          ),
        ],
      ),
    );
  }
}

// Shown while the text is longer than the part that is searched for.
class _QueryLimitWarning extends StatelessWidget {
  const _QueryLimitWarning({required this.textFieldController});

  final TextEditingController textFieldController;

  @override
  Widget build(BuildContext context) {
    const maxLength = StreamUnifiedSearchController.maxTextLength;

    return ValueListenableBuilder(
      valueListenable: textFieldController,
      builder: (context, value, _) {
        if (value.text.trim().runes.length <= maxLength) return const SizedBox.shrink();

        final spacing = context.streamSpacing;

        return Padding(
          padding: .fromLTRB(spacing.md, 0, spacing.md, spacing.sm),
          child: StreamInlineNotification(
            type: .warning,
            title: Text(context.translations.unifiedSearchQueryLimitText(maxLength)),
          ),
        );
      },
    );
  }
}

// A placeholder for a user row while the search runs.
class _UserSkeleton extends StatelessWidget {
  const _UserSkeleton();

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;
    final radius = BorderRadius.all(context.streamRadius.max);

    return Padding(
      padding: .symmetric(horizontal: spacing.md, vertical: spacing.xs),
      child: Row(
        spacing: spacing.sm,
        children: [
          const StreamSkeletonBox.circular(radius: 16),
          Column(
            crossAxisAlignment: .start,
            spacing: spacing.xxs,
            children: [
              StreamSkeletonBox(width: 200, height: 16, borderRadius: radius),
              StreamSkeletonBox(width: 80, height: 12, borderRadius: radius),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionError extends StatelessWidget {
  const _SectionError({required this.title, this.onRetry});

  final String title;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;
    final translations = context.translations;

    return Padding(
      padding: .all(spacing.md),
      child: Column(
        crossAxisAlignment: .start,
        spacing: spacing.sm,
        children: [
          StreamInlineNotification(
            type: .error,
            title: Text(title),
            description: Text(translations.unifiedSearchSectionFailedDescription),
          ),
          if (onRetry case final onRetry?)
            StreamButton(
              style: .secondary,
              type: .outline,
              onPressed: onRetry,
              child: Text(translations.tryAgainLabel),
            ),
        ],
      ),
    );
  }
}

class _Centered extends StatelessWidget {
  const _Centered({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        keyboardDismissBehavior: .onDrag,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(child: child),
        ),
      ),
    );
  }
}

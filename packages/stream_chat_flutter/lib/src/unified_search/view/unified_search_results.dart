import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../../stream_chat_flutter.dart';
import '../../localization/translations.dart';
import 'unified_search_result_item.dart';

/// The results of a unified search, or the state it is in.
@internal
class UnifiedSearchResults extends StatelessWidget {
  /// Creates the results of a unified search.
  const UnifiedSearchResults({
    super.key,
    required this.controller,
    required this.previewItemCount,
    this.onChannelTap,
    this.onMessageTap,
    this.onUserTap,
    this.onSeeAllTap,
  });

  /// The number of results each section shows before its "see all" link.
  final int previewItemCount;

  /// The controller of the search whose results are shown.
  final StreamUnifiedSearchController controller;

  /// Called when a channel result is tapped.
  final StreamUnifiedSearchChannelTapCallback? onChannelTap;

  /// Called when a message result is tapped.
  final StreamUnifiedSearchMessageTapCallback? onMessageTap;

  /// Called when a user result is tapped.
  final StreamUnifiedSearchUserTapCallback? onUserTap;

  /// Called when a section's "see all" link is tapped.
  ///
  /// When null, the link is disabled.
  final StreamUnifiedSearchSeeAllTapCallback? onSeeAllTap;

  @override
  Widget build(BuildContext context) {
    final translations = context.translations;

    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, search, _) {
        if (search.query.isEmpty) {
          return _StatusMessage(
            description: Text(translations.unifiedSearchEmptyQueryText),
          );
        }

        if (search.isLoading) {
          return _LoadingResults(
            sections: controller.options.sections,
            itemCount: previewItemCount,
          );
        }

        if (search.hasFailed) {
          return _StatusMessage(
            title: Text(translations.unifiedSearchFailedTitle),
            description: Text(translations.unifiedSearchFailedDescription),
            action: _TryAgainButton(onPressed: controller.retry),
          );
        }

        if (search.hasNoResults) {
          return _StatusMessage(
            title: Text(translations.unifiedSearchNoResultsTitle(search.query)),
            description: Text(translations.unifiedSearchNoResultsDescription),
          );
        }

        return CustomScrollView(
          keyboardDismissBehavior: .onDrag,
          slivers: [
            SliverSafeArea(
              sliver: SliverMainAxisGroup(
                slivers: [
                  if (search.users case final users? when users.isVisible)
                    _SliverSection(
                      entity: .users,
                      section: users,
                      previewItemCount: previewItemCount,
                      onSeeAllTap: onSeeAllTap,
                      onRetry: () => controller.retrySection(.users),
                      itemBuilder: (context, index) {
                        final user = users.items[index];
                        return UnifiedSearchUserResult(
                          query: search.query,
                          user: user,
                          onTap: onUserTap,
                        );
                      },
                    ),
                  if (search.channels case final channels? when channels.isVisible)
                    _SliverSection(
                      entity: .channels,
                      section: channels,
                      previewItemCount: previewItemCount,
                      onSeeAllTap: onSeeAllTap,
                      onRetry: () => controller.retrySection(.channels),
                      itemBuilder: (context, index) {
                        final channel = channels.items[index];
                        return UnifiedSearchChannelResult(
                          query: search.query,
                          channel: channel,
                          onTap: onChannelTap,
                        );
                      },
                    ),
                  if (search.messages case final messages? when messages.isVisible)
                    _SliverSection(
                      entity: .messages,
                      section: messages,
                      previewItemCount: previewItemCount,
                      onSeeAllTap: onSeeAllTap,
                      onRetry: () => controller.retrySection(.messages),
                      itemBuilder: (context, index) {
                        final message = messages.items[index];
                        return UnifiedSearchMessageResult(
                          query: search.query,
                          result: message,
                          onTap: onMessageTap,
                        );
                      },
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

extension on StreamUnifiedSearchValue {
  /// Whether there is nothing to show but errors.
  bool get hasFailed {
    if (error != null) return true;

    final visible = [messages, users, channels].nonNulls.where((it) => it.isVisible);
    return visible.isNotEmpty && visible.every((it) => it.error != null && !it.isReloading);
  }
}

// One section of the results, whose header stays pinned while its rows scroll
// under it.
class _SliverSection extends StatelessWidget {
  const _SliverSection({
    required this.entity,
    required this.section,
    required this.previewItemCount,
    required this.itemBuilder,
    required this.onSeeAllTap,
    required this.onRetry,
  });

  final SearchAllEntity entity;
  final StreamUnifiedSearchSection<Object?> section;
  final int previewItemCount;
  final IndexedWidgetBuilder itemBuilder;
  final StreamUnifiedSearchSeeAllTapCallback? onSeeAllTap;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final hasMore = section.hasMore || section.items.length > previewItemCount;
    final canSeeAll = section.error == null && hasMore;

    return SliverMainAxisGroup(
      slivers: [
        PinnedHeaderSliver(
          child: _SectionHeader(
            entity: entity,
            action: canSeeAll ? _SeeAllAction(entity: entity, onTap: onSeeAllTap) : null,
          ),
        ),
        _SliverSectionContent(
          entity: entity,
          section: section,
          previewItemCount: previewItemCount,
          itemBuilder: itemBuilder,
          onRetry: onRetry,
        ),
      ],
    );
  }
}

// The rows of a section, or its loading or error state.
class _SliverSectionContent extends StatelessWidget {
  const _SliverSectionContent({
    required this.entity,
    required this.section,
    required this.previewItemCount,
    required this.itemBuilder,
    required this.onRetry,
  });

  final SearchAllEntity entity;
  final StreamUnifiedSearchSection<Object?> section;
  final int previewItemCount;
  final IndexedWidgetBuilder itemBuilder;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (section.isReloading) {
      return SliverToBoxAdapter(
        child: _SectionPlaceholder(entity: entity, itemCount: previewItemCount),
      );
    }

    if (section.error case final error?) {
      return SliverToBoxAdapter(
        child: _SectionError(entity: entity, onRetry: error.isRetriable ? onRetry : null),
      );
    }

    final itemCount = math.min(section.items.length, previewItemCount);

    if (entity.separator case final separator?) {
      return SliverList.separated(
        itemCount: itemCount,
        itemBuilder: itemBuilder,
        separatorBuilder: (context, index) => separator,
      );
    }

    return SliverList.builder(
      itemCount: itemCount,
      itemBuilder: itemBuilder,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.entity,
    this.action,
  });

  final SearchAllEntity entity;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return StreamListSectionHeader(
      title: Text(entity.title(context.translations)),
      action: action,
    );
  }
}

class _SeeAllAction extends StatelessWidget {
  const _SeeAllAction({
    required this.entity,
    this.onTap,
  });

  final SearchAllEntity entity;
  final StreamUnifiedSearchSeeAllTapCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final translations = context.translations;

    VoidCallback? onPressed;
    if (onTap case final onTap?) {
      final details = StreamUnifiedSearchSeeAllTapDetails(section: entity);
      onPressed = () => onTap(context, details);
    }

    return StreamInlineLink(
      onPressed: onPressed,
      label: Text(
        translations.unifiedSearchSeeAllLabel,
        semanticsLabel: translations.accessibility.unifiedSearchSeeAllLabel(
          section: entity.title(translations),
        ),
      ),
    );
  }
}

class _SectionError extends StatelessWidget {
  const _SectionError({
    required this.entity,
    this.onRetry,
  });

  final SearchAllEntity entity;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;
    final translations = context.translations;

    return Padding(
      padding: .symmetric(horizontal: spacing.md, vertical: spacing.sm),
      child: Column(
        crossAxisAlignment: .start,
        spacing: spacing.sm,
        children: [
          StreamInlineNotification(
            type: .error,
            title: Text(entity.failedTitle(translations)),
            description: Text(translations.unifiedSearchSectionFailedDescription),
          ),
          if (onRetry case final onRetry?) _TryAgainButton(onPressed: onRetry),
        ],
      ),
    );
  }
}

// The searched sections while their results load.
class _LoadingResults extends StatelessWidget {
  const _LoadingResults({
    required this.sections,
    required this.itemCount,
  });

  final Set<SearchAllEntity> sections;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      children: [
        for (final entity in const <SearchAllEntity>[.users, .channels, .messages])
          if (sections.contains(entity)) ...[
            _SectionHeader(entity: entity),
            _SectionPlaceholder(entity: entity, itemCount: itemCount),
          ],
      ],
    );
  }
}

// The rows of a section while its results load.
class _SectionPlaceholder extends StatelessWidget {
  const _SectionPlaceholder({
    required this.entity,
    required this.itemCount,
  });

  final SearchAllEntity entity;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final row = StreamSkeletonLoading(
      child: switch (entity) {
        .users => const _UserSkeleton(),
        .messages => const _MessageSkeleton(),
        _ => const _ChannelSkeleton(),
      },
    );
    final rows = List<Widget>.filled(itemCount, row);

    return Column(
      crossAxisAlignment: .stretch,
      children: switch (entity.separator) {
        null => rows,
        final separator => rows.insertBetween(separator),
      },
    );
  }
}

class _UserSkeleton extends StatelessWidget {
  const _UserSkeleton();

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;
    final radius = BorderRadius.all(context.streamRadius.max);

    return Padding(
      padding: .symmetric(horizontal: spacing.xxs),
      child: Padding(
        padding: .symmetric(horizontal: spacing.sm, vertical: spacing.xs),
        child: Row(
          spacing: spacing.sm,
          children: [
            const StreamSkeletonBox.circular(radius: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                spacing: spacing.xxs,
                children: [
                  StreamSkeletonBox(width: 200, height: 16, borderRadius: radius),
                  StreamSkeletonBox(width: 80, height: 12, borderRadius: radius),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChannelSkeleton extends StatelessWidget {
  const _ChannelSkeleton();

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;
    final radius = BorderRadius.all(context.streamRadius.max);

    return Padding(
      padding: .all(spacing.md),
      child: Row(
        spacing: spacing.md,
        children: [
          const StreamSkeletonBox.circular(radius: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              spacing: spacing.xs,
              children: [
                Row(
                  spacing: spacing.md,
                  children: [
                    Expanded(child: StreamSkeletonBox(height: 16, borderRadius: radius)),
                    StreamSkeletonBox(width: 48, height: 16, borderRadius: radius),
                  ],
                ),
                StreamSkeletonBox(width: 200, height: 16, borderRadius: radius),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageSkeleton extends StatelessWidget {
  const _MessageSkeleton();

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;
    final radius = BorderRadius.all(context.streamRadius.max);

    return Padding(
      padding: .all(spacing.md),
      child: Row(
        spacing: spacing.md,
        children: [
          const StreamSkeletonBox.circular(radius: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              spacing: spacing.xs,
              children: [
                Row(
                  spacing: spacing.md,
                  children: [
                    Expanded(child: StreamSkeletonBox(height: 16, borderRadius: radius)),
                    StreamSkeletonBox(width: 48, height: 16, borderRadius: radius),
                  ],
                ),
                StreamSkeletonBox(width: 200, height: 16, borderRadius: radius),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// A message in place of the results, which scrolls when it doesn't fit.
class _StatusMessage extends StatelessWidget {
  const _StatusMessage({
    this.title,
    required this.description,
    this.action,
  });

  final Widget? title;
  final Widget description;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        keyboardDismissBehavior: .onDrag,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(
            child: StreamEmptyState(
              icon: Icon(context.streamIcons.messageBubble),
              title: title,
              description: description,
              action: action,
            ),
          ),
        ),
      ),
    );
  }
}

class _TryAgainButton extends StatelessWidget {
  const _TryAgainButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return StreamButton(
      style: .secondary,
      type: .outline,
      size: .small,
      onPressed: onPressed,
      child: Text(context.translations.tryAgainLabel),
    );
  }
}

/// The titles and separator of a section of a unified search.
@internal
extension UnifiedSearchSectionExtension on SearchAllEntity {
  /// The title of this section, such as "People".
  String title(Translations translations) {
    return switch (this) {
      .users => translations.unifiedSearchPeopleLabel,
      .messages => translations.unifiedSearchMessagesLabel,
      _ => translations.unifiedSearchChannelsLabel,
    };
  }

  /// The title shown when this section fails, such as "Couldn't load people".
  String failedTitle(Translations translations) {
    return switch (this) {
      .users => translations.unifiedSearchPeopleFailedTitle,
      .messages => translations.unifiedSearchMessagesFailedTitle,
      _ => translations.unifiedSearchChannelsFailedTitle,
    };
  }

  /// The line between two rows of this section, or null when it has none.
  Widget? get separator {
    return switch (this) {
      .channels => const StreamChannelListSeparator(),
      .messages => const StreamMessageSearchListSeparator(),
      _ => null,
    };
  }
}

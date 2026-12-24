import 'package:flutter/material.dart';

import '../../stream_chat_flutter.dart';
import '../misc/empty_widget.dart';
import '../scroll_view/channel_scroll_view/stream_channel_list_skeleton_loading.dart';
import '../utils/network_error_text.dart';
import 'view/unified_search_result_item.dart';
import 'view/unified_search_results.dart';

/// A screen that lists every result of one section of a unified search.
///
/// Shows the results of [controller] page by page, under a header that names
/// the section and the searched text.
///
/// {@tool snippet}
///
/// A screen of every matching message:
///
/// ```dart
/// final messagesController = searchController.createMessagesController();
///
/// StreamUnifiedSearchSectionView(
///   controller: messagesController,
///   onMessageTap: (context, details) => openChannel(
///     context,
///     details.channel,
///     initialMessageId: details.message.id,
///   ),
/// )
/// ```
/// {@end-tool}
///
/// See also:
///
///  * [StreamUnifiedSearchView.onSeeAllTap], from which it can be opened.
///  * [StreamUnifiedSearchController.createMessagesController] and its
///    siblings, which create the controller for a section.
class StreamUnifiedSearchSectionView extends StatelessWidget {
  /// Creates a screen of every result of a section.
  const StreamUnifiedSearchSectionView({
    super.key,
    required this.controller,
    this.onChannelTap,
    this.onMessageTap,
    this.onUserTap,
  });

  /// The controller that loads the results to show.
  ///
  /// This view does not dispose it.
  final StreamUnifiedSearchSectionController<Object?> controller;

  /// Called when a channel is tapped.
  ///
  /// When null, channel results ignore taps and look disabled.
  final StreamUnifiedSearchChannelTapCallback? onChannelTap;

  /// Called when a message is tapped.
  ///
  /// When null, message results ignore taps and look disabled.
  final StreamUnifiedSearchMessageTapCallback? onMessageTap;

  /// Called when a user is tapped.
  ///
  /// When null, user results ignore taps and look disabled. The current user's
  /// own result always does.
  final StreamUnifiedSearchUserTapCallback? onUserTap;

  @override
  Widget build(BuildContext context) {
    final translations = context.translations;
    final section = controller.section;
    final query = controller.query;

    final appbar = StreamAppBar(
      title: Text(section.title(translations)),
      subtitle: Text(
        translations.unifiedSearchResultsForText(query),
        maxLines: 1,
        overflow: .ellipsis,
      ),
    );

    return StreamScaffold(
      appBar: appbar,
      body: PagedValueListView<String, Object?>(
        controller: controller,
        keyboardDismissBehavior: .onDrag,
        separatorBuilder: (context, items, index) => section.separator ?? const Empty(),
        emptyBuilder: (context) => _EmptyResults(query: query),
        loadingBuilder: (context) => _LoadingResults(section: section),
        errorBuilder: (context, error) => _ResultsError(error: error, onRetry: controller.refresh),
        loadMoreIndicatorBuilder: (context) => const _LoadMoreIndicator(),
        loadMoreErrorBuilder: (context, error) => _LoadMoreError(section: section, onRetry: controller.retry),
        itemBuilder: (context, items, index) => _ResultItem(
          query: query,
          item: items[index],
          onChannelTap: onChannelTap,
          onMessageTap: onMessageTap,
          onUserTap: onUserTap,
        ),
      ),
    );
  }
}

// The row for one result, whichever kind it is.
class _ResultItem extends StatelessWidget {
  const _ResultItem({
    required this.query,
    required this.item,
    this.onChannelTap,
    this.onMessageTap,
    this.onUserTap,
  });

  final String query;
  final Object? item;
  final StreamUnifiedSearchChannelTapCallback? onChannelTap;
  final StreamUnifiedSearchMessageTapCallback? onMessageTap;
  final StreamUnifiedSearchUserTapCallback? onUserTap;

  @override
  Widget build(BuildContext context) {
    return switch (item) {
      final User user => UnifiedSearchUserResult(
        query: query,
        user: user,
        onTap: onUserTap,
      ),
      final ChannelState channel => UnifiedSearchChannelResult(
        query: query,
        channel: channel,
        onTap: onChannelTap,
      ),
      final SearchMessageResult result => UnifiedSearchMessageResult(
        query: query,
        result: result,
        onTap: onMessageTap,
      ),
      _ => const Empty(),
    };
  }
}

// What shows when nothing matched.
class _EmptyResults extends StatelessWidget {
  const _EmptyResults({required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: StreamScrollViewEmptyWidget(
        emptyIcon: Icon(context.streamIcons.messageBubble),
        emptyTitle: Text(context.translations.unifiedSearchNoResultsTitle(query)),
      ),
    );
  }
}

// What shows while the first page loads.
class _LoadingResults extends StatelessWidget {
  const _LoadingResults({required this.section});

  final SearchAllEntity section;

  @override
  Widget build(BuildContext context) {
    return switch (section) {
      .users => const Center(child: StreamScrollViewLoadingWidget()),
      _ => const StreamChannelListSkeletonLoading(),
    };
  }
}

// What shows when the first page failed to load.
class _ResultsError extends StatelessWidget {
  const _ResultsError({
    required this.error,
    required this.onRetry,
  });

  final StreamChatError error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final translations = context.translations;

    final text = resolveNetworkErrorText(
      context,
      error,
      fallbackTitle: translations.unifiedSearchFailedTitle,
      fallbackDescription: translations.unifiedSearchFailedDescription,
    );

    return Center(
      child: StreamScrollViewErrorWidget(
        errorTitle: Text(text.title),
        errorSubtitle: Text(text.description),
        retryButtonText: Text(translations.tryAgainLabel),
        onRetryPressed: onRetry,
      ),
    );
  }
}

// The end of the list while its next page loads.
class _LoadMoreIndicator extends StatelessWidget {
  const _LoadMoreIndicator();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: .all(context.streamSpacing.md),
        child: StreamLoadingSpinner(),
      ),
    );
  }
}

// The end of the list when its next page failed to load.
class _LoadMoreError extends StatelessWidget {
  const _LoadMoreError({
    required this.section,
    required this.onRetry,
  });

  final SearchAllEntity section;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final translations = context.translations;

    final error = switch (section) {
      .messages => translations.loadingMessagesError,
      .users => translations.loadingUsersError,
      _ => translations.loadingChannelsError,
    };

    return StreamScrollViewLoadMoreError.list(
      onTap: onRetry,
      error: Text(error),
    );
  }
}

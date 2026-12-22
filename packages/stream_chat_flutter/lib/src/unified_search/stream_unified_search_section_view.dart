import 'package:flutter/material.dart';

import '../../stream_chat_flutter.dart';
import '../scroll_view/channel_scroll_view/stream_channel_list_skeleton_loading.dart';
import '../utils/network_error_text.dart';
import 'unified_search_tiles.dart';

/// A screen that lists every result of one section of a unified search.
///
/// Shows the results of [controller] page by page, under a header that names
/// the section and the searched text.
///
/// {@tool snippet}
///
/// Show every matching message:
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
///  * [StreamUnifiedSearchView], which opens it from a section's "see all"
///    link.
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
  /// The view does not dispose it.
  final StreamUnifiedSearchSectionController<Object?> controller;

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

  @override
  Widget build(BuildContext context) {
    final translations = context.translations;
    final section = controller.section;
    final query = controller.text;

    return StreamScaffold(
      appBar: StreamAppBar(
        title: Text(unifiedSearchSectionTitle(context, section)),
        subtitle: Text(
          translations.unifiedSearchResultsForText(query),
          maxLines: 1,
          overflow: .ellipsis,
        ),
      ),
      body: PagedValueListView<String, Object?>(
        controller: controller,
        keyboardDismissBehavior: .onDrag,
        itemBuilder: (context, items, index) => UnifiedSearchResultTile(
          item: items[index],
          query: query,
          onChannelTap: onChannelTap,
          onMessageTap: onMessageTap,
          onUserTap: onUserTap,
        ),
        separatorBuilder: (context, items, index) => switch (section) {
          .users => const SizedBox.shrink(),
          _ => const StreamChannelListSeparator(),
        },
        emptyBuilder: (context) => Center(
          child: StreamScrollViewEmptyWidget(
            emptyIcon: Icon(context.streamIcons.messageBubble),
            emptyTitle: Text(translations.unifiedSearchNoResultsTitle(query)),
          ),
        ),
        loadingBuilder: (context) => switch (section) {
          .users => const Center(child: StreamScrollViewLoadingWidget()),
          _ => const StreamChannelListSkeletonLoading(),
        },
        errorBuilder: (context, error) {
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
              onRetryPressed: controller.refresh,
            ),
          );
        },
        loadMoreIndicatorBuilder: (context) => Center(
          child: Padding(
            padding: .all(context.streamSpacing.md),
            child: StreamLoadingSpinner(),
          ),
        ),
        loadMoreErrorBuilder: (context, error) => StreamScrollViewLoadMoreError.list(
          onTap: controller.retry,
          error: Text(switch (section) {
            .messages => translations.loadingMessagesError,
            .users => translations.loadingUsersError,
            _ => translations.loadingChannelsError,
          }),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../stream_chat_flutter.dart';
import '../misc/empty_widget.dart';
import '../scroll_view/channel_scroll_view/stream_channel_list_skeleton_loading.dart';
import '../utils/network_error_text.dart';
import 'view/unified_search_result_tile.dart';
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
    final query = controller.text;

    return StreamScaffold(
      appBar: StreamAppBar(
        title: Text(section.title(translations)),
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
        separatorBuilder: (context, items, index) => section.separator ?? const Empty(),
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

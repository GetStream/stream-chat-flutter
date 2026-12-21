import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../stream_chat_flutter.dart';
import '../scroll_view/channel_scroll_view/stream_channel_list_skeleton_loading.dart';
import 'unified_search_tiles.dart';

/// Signature for [StreamUnifiedSearchView.onChannelTap].
typedef StreamUnifiedSearchChannelCallback =
    void Function(BuildContext context, StreamUnifiedSearchChannelDetails details);

/// Signature for [StreamUnifiedSearchView.onMessageTap].
typedef StreamUnifiedSearchMessageCallback =
    void Function(BuildContext context, StreamUnifiedSearchMessageDetails details);

/// Signature for [StreamUnifiedSearchView.onUserTap] and
/// [StreamUnifiedSearchView.onStartChat].
typedef StreamUnifiedSearchUserCallback = void Function(BuildContext context, StreamUnifiedSearchUserDetails details);

/// The channel picked from a unified search.
///
/// See also:
///
///  * [StreamUnifiedSearchView.onChannelTap], which receives it.
@immutable
final class StreamUnifiedSearchChannelDetails {
  /// Creates the details of a picked channel.
  const StreamUnifiedSearchChannelDetails({required this.channel});

  /// The channel to open.
  ///
  /// It is not watched yet: the screen that shows it starts watching it.
  final Channel channel;
}

/// The message picked from a unified search.
///
/// See also:
///
///  * [StreamUnifiedSearchView.onMessageTap], which receives it.
@immutable
final class StreamUnifiedSearchMessageDetails {
  /// Creates the details of a picked message.
  const StreamUnifiedSearchMessageDetails({required this.channel, required this.message});

  /// The channel the message was sent in.
  ///
  /// It is not watched yet: the screen that shows it starts watching it.
  final Channel channel;

  /// The message that matched the search.
  final Message message;
}

/// The user picked from a unified search.
///
/// See also:
///
///  * [StreamUnifiedSearchView.onUserTap] and
///    [StreamUnifiedSearchView.onStartChat], which receive it.
@immutable
final class StreamUnifiedSearchUserDetails {
  /// Creates the details of a picked user.
  const StreamUnifiedSearchUserDetails({required this.user});

  /// The user that was picked.
  final User user;
}

/// A screen that searches messages, users and channels at once.
///
/// Shows the first [previewItemCount] results of each section of
/// [controller], with a "see all" link when the section has more. The link
/// lists the whole section in place, and going back shows every section
/// again.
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
/// See also:
///
///  * [StreamUnifiedSearchController], which runs the search.
///  * [StreamUnifiedSearchAnchor], which opens this view from a search bar.
class StreamUnifiedSearchView extends StatefulWidget {
  /// Creates a unified search view.
  const StreamUnifiedSearchView({
    super.key,
    required this.controller,
    required this.onChannelTap,
    required this.onMessageTap,
    this.onUserTap,
    this.onStartChat,
    this.onBack,
    this.previewItemCount = 3,
    this.autofocus = true,
  }) : assert(previewItemCount > 0, 'previewItemCount must be positive, got $previewItemCount.');

  /// The search whose results are shown.
  ///
  /// The view does not dispose it.
  final StreamUnifiedSearchController controller;

  /// Called when a channel, or a user's direct conversation, is picked.
  ///
  /// A user's direct conversation is passed here only when [onUserTap] is
  /// null.
  final StreamUnifiedSearchChannelCallback onChannelTap;

  /// Called when a message is picked.
  final StreamUnifiedSearchMessageCallback onMessageTap;

  /// Called when a user is picked.
  ///
  /// When null, the view looks up the current user's direct conversation with
  /// the picked user and calls [onChannelTap] with it, or [onStartChat] when
  /// there is none yet.
  final StreamUnifiedSearchUserCallback? onUserTap;

  /// Called when a user without a direct conversation is picked.
  ///
  /// Only called when [onUserTap] is null. Typically creates the conversation
  /// and opens it.
  final StreamUnifiedSearchUserCallback? onStartChat;

  /// Called when the back button is pressed, or null to leave it out.
  final VoidCallback? onBack;

  /// The number of results each section shows before its "see all" link.
  ///
  /// Defaults to 3.
  final int previewItemCount;

  /// Whether the search field takes the focus when the view is first shown.
  final bool autofocus;

  @override
  State<StreamUnifiedSearchView> createState() => _StreamUnifiedSearchViewState();
}

class _StreamUnifiedSearchViewState extends State<StreamUnifiedSearchView> {
  static const _shownSections = {SearchAllEntity.users, SearchAllEntity.channels, SearchAllEntity.messages};

  SearchAllEntity? _seeAllSection;
  StreamUnifiedSearchSectionController<Object?>? _seeAllController;

  // Set while the direct conversation of a picked user is looked up, so
  // another tap is ignored until the lookup finishes.
  bool _isOpeningUser = false;

  StreamUnifiedSearchController get _controller => widget.controller;

  @override
  void dispose() {
    _seeAllController?.dispose();
    super.dispose();
  }

  void _openSeeAll(SearchAllEntity section) {
    final controller = switch (section) {
      SearchAllEntity.messages => _controller.createMessagesController(),
      SearchAllEntity.users => _controller.createUsersController(),
      SearchAllEntity.channels => _controller.createChannelsController(),
      _ => null,
    };
    if (controller == null) return;
    setState(() {
      _seeAllSection = section;
      _seeAllController = controller;
    });
  }

  void _closeSeeAll() {
    _seeAllController?.dispose();
    setState(() {
      _seeAllSection = null;
      _seeAllController = null;
    });
  }

  void _openChannel(ChannelModel? model) {
    if (model == null) return;
    final client = StreamChat.of(context).client;
    final channel = client.channel(model.type, id: model.id);
    widget.onChannelTap(context, StreamUnifiedSearchChannelDetails(channel: channel));
  }

  void _openMessage(GetMessageResponse result) {
    final model = result.channel;
    if (model == null) return;
    final client = StreamChat.of(context).client;
    final channel = client.channel(model.type, id: model.id);
    widget.onMessageTap(context, StreamUnifiedSearchMessageDetails(channel: channel, message: result.message));
  }

  Future<void> _openUser(User user) async {
    final details = StreamUnifiedSearchUserDetails(user: user);
    if (widget.onUserTap case final onUserTap?) return onUserTap(context, details);
    if (_isOpeningUser) return;

    _isOpeningUser = true;
    final messenger = StreamSnackbarMessenger.maybeOf(context);
    final translations = context.translations;

    // Only a slow lookup shows it is opening, so a quick one doesn't flash.
    StreamSnackbarController? opening;
    final openingTimer = Timer(const Duration(milliseconds: 500), () {
      final snackbar = StreamSnackbar(message: Text(translations.openingText), variant: .loading);
      opening = messenger?.show(snackbar);
    });

    try {
      final channel = await _controller.findDirectChannel(user);
      if (!mounted) return;

      if (channel == null) return widget.onStartChat?.call(context, details);
      widget.onChannelTap(context, StreamUnifiedSearchChannelDetails(channel: channel));
    } on StreamChatError {
      if (!mounted) return;
      messenger?.show(
        StreamSnackbar(
          message: Text(translations.openFailedText),
          variant: .error,
          action: StreamSnackbarAction(
            label: Text(translations.tryAgainLabel),
            onPressed: () {
              if (mounted) _openUser(user);
            },
          ),
        ),
      );
    } finally {
      openingTimer.cancel();
      opening?.close();
      _isOpeningUser = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _seeAllSection == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _closeSeeAll();
      },
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          if ((_seeAllSection, _seeAllController) case (final section?, final controller?)) ...[
            _SeeAllHeader(title: _sectionTitle(context, section), onBack: _closeSeeAll),
            Expanded(
              child: _SeeAllList(section: section, controller: controller, itemBuilder: _buildRow),
            ),
          ] else ...[
            _SearchHeader(controller: _controller, autofocus: widget.autofocus, onBack: widget.onBack),
            _QueryLimitWarning(textFieldController: _controller.textFieldController),
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: _controller,
                builder: (context, search, _) => _buildResults(context, search),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildResults(BuildContext context, StreamUnifiedSearchValue search) {
    final translations = context.translations;
    final icons = context.streamIcons;

    if (search.text.isEmpty) {
      return _Centered(
        child: StreamEmptyState(icon: Icon(icons.search), description: Text(translations.unifiedSearchEmptyQueryText)),
      );
    }

    if (search.isLoading) return const StreamChannelListSkeletonLoading();

    if (search.error != null) {
      return _Centered(
        child: StreamEmptyState(
          icon: Icon(icons.exclamationCircle),
          title: Text(translations.unifiedSearchFailedTitle),
          description: Text(translations.unifiedSearchFailedDescription),
          action: StreamButton(
            style: .secondary,
            type: .outline,
            onPressed: _controller.retry,
            child: Text(translations.tryAgainLabel),
          ),
        ),
      );
    }

    if (search.hasNoResults) {
      return _Centered(
        child: StreamEmptyState(
          icon: Icon(icons.search),
          title: Text(translations.unifiedSearchNoResultsTitle(search.text)),
          description: Text(translations.unifiedSearchNoResultsDescription),
        ),
      );
    }

    return ListView(
      keyboardDismissBehavior: .onDrag,
      children: [
        for (final section in _controller.options.sections)
          if (_shownSections.contains(section))
            if (search.section(section) case final results? when results.isVisible)
              ..._buildSection(context, section, results, search.text),
      ],
    );
  }

  List<Widget> _buildSection(
    BuildContext context,
    SearchAllEntity section,
    StreamUnifiedSearchSection<Object?> results,
    String query,
  ) {
    final translations = context.translations;
    final title = _sectionTitle(context, section);
    final hasMoreThanPreview = results.items.length > widget.previewItemCount || results.hasMore;
    final showsSeeAll = results.error == null && hasMoreThanPreview;

    return [
      StreamListSectionHeader(
        title: Text(title),
        action: switch (showsSeeAll) {
          true => StreamInlineLink(
            label: Text(
              translations.seeAllLabel,
              semanticsLabel: translations.accessibility.unifiedSearchSeeAllLabel(title),
            ),
            onPressed: () => _openSeeAll(section),
          ),
          false => null,
        },
      ),
      if (results.error case final error?)
        _SectionError(
          title: _sectionFailedTitle(context, section),
          onRetry: error.isRetryable && !results.isReloading ? () => _controller.retrySection(section) : null,
        )
      else
        for (final item in results.items.take(widget.previewItemCount)) _buildRow(context, item, query),
    ];
  }

  Widget _buildRow(BuildContext context, Object? item, String query) {
    return switch (item) {
      final GetMessageResponse result => UnifiedSearchMessageTile(
        result: result,
        query: query,
        onTap: () => _openMessage(result),
      ),
      final User user => UnifiedSearchUserTile(
        user: user,
        onTap: user.id == StreamChat.of(context).currentUser?.id ? null : () => _openUser(user),
      ),
      final ChannelState channel => UnifiedSearchChannelTile(
        channelState: channel,
        onTap: () => _openChannel(channel.channel),
      ),
      _ => const SizedBox.shrink(),
    };
  }

  String _sectionTitle(BuildContext context, SearchAllEntity section) {
    final translations = context.translations;
    return switch (section) {
      SearchAllEntity.messages => translations.unifiedSearchMessagesLabel,
      SearchAllEntity.users => translations.unifiedSearchPeopleLabel,
      _ => translations.unifiedSearchChannelsLabel,
    };
  }

  String _sectionFailedTitle(BuildContext context, SearchAllEntity section) {
    final translations = context.translations;
    return switch (section) {
      SearchAllEntity.messages => translations.unifiedSearchMessagesFailedTitle,
      SearchAllEntity.users => translations.unifiedSearchPeopleFailedTitle,
      _ => translations.unifiedSearchChannelsFailedTitle,
    };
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
      padding: EdgeInsets.all(spacing.md),
      child: Row(
        spacing: spacing.xs,
        children: [
          if (onBack case final onBack?)
            StreamButton.icon(
              icon: Icon(context.streamIcons.chevronLeft),
              style: .secondary,
              type: .ghost,
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onPressed: onBack,
            ),
          Expanded(
            child: StreamSearchInput(
              controller: controller.textFieldController,
              autofocus: autofocus,
              inputFormatters: [LengthLimitingTextInputFormatter(StreamUnifiedSearchController.maxTextLength)],
            ),
          ),
        ],
      ),
    );
  }
}

// Shown while the text field holds the longest text that is searched for.
class _QueryLimitWarning extends StatelessWidget {
  const _QueryLimitWarning({required this.textFieldController});

  final TextEditingController textFieldController;

  @override
  Widget build(BuildContext context) {
    const maxLength = StreamUnifiedSearchController.maxTextLength;

    return ValueListenableBuilder(
      valueListenable: textFieldController,
      builder: (context, value, _) {
        if (value.text.characters.length < maxLength) return const SizedBox.shrink();

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: context.streamSpacing.md),
          child: StreamInlineNotification(
            type: .warning,
            title: Text(context.translations.unifiedSearchQueryLimitText(maxLength)),
          ),
        );
      },
    );
  }
}

class _SeeAllHeader extends StatelessWidget {
  const _SeeAllHeader({required this.title, required this.onBack});

  final String title;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;

    return Padding(
      padding: EdgeInsets.all(spacing.xs),
      child: Row(
        spacing: spacing.xs,
        children: [
          StreamButton.icon(
            icon: Icon(context.streamIcons.chevronLeft),
            style: .secondary,
            type: .ghost,
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: onBack,
          ),
          Expanded(
            child: Semantics(
              header: true,
              child: Text(title, style: context.streamTextTheme.headingSm),
            ),
          ),
        ],
      ),
    );
  }
}

class _SeeAllList extends StatelessWidget {
  const _SeeAllList({
    required this.section,
    required this.controller,
    required this.itemBuilder,
  });

  final SearchAllEntity section;
  final StreamUnifiedSearchSectionController<Object?> controller;
  final Widget Function(BuildContext context, Object? item, String query) itemBuilder;

  @override
  Widget build(BuildContext context) {
    final query = controller.text;
    final translations = context.translations;

    return PagedValueListView<String, Object?>(
      controller: controller,
      keyboardDismissBehavior: .onDrag,
      itemBuilder: (context, items, index) => itemBuilder(context, items[index], query),
      separatorBuilder: (context, items, index) => const SizedBox.shrink(),
      emptyBuilder: (context) => _Centered(
        child: StreamEmptyState(
          icon: Icon(context.streamIcons.search),
          title: Text(translations.unifiedSearchNoResultsTitle(query)),
        ),
      ),
      loadingBuilder: (context) => const StreamChannelListSkeletonLoading(),
      errorBuilder: (context, error) => _Centered(
        child: StreamEmptyState(
          icon: Icon(context.streamIcons.exclamationCircle),
          title: Text(translations.unifiedSearchFailedTitle),
          description: Text(translations.unifiedSearchFailedDescription),
          action: StreamButton(
            style: .secondary,
            type: .outline,
            onPressed: controller.refresh,
            child: Text(translations.tryAgainLabel),
          ),
        ),
      ),
      loadMoreIndicatorBuilder: (context) => const StreamScrollViewLoadMoreIndicator(),
      loadMoreErrorBuilder: (context, error) => StreamScrollViewLoadMoreError.list(
        onTap: controller.retry,
        error: Text(switch (section) {
          SearchAllEntity.messages => translations.loadingMessagesError,
          SearchAllEntity.users => translations.loadingUsersError,
          _ => translations.loadingChannelsError,
        }),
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
      padding: EdgeInsets.all(spacing.md),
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

import 'package:flutter/material.dart';

import '../../stream_chat_flutter.dart';
import 'view/unified_search_header.dart';
import 'view/unified_search_query_limit_notice.dart';
import 'view/unified_search_results.dart';

/// Signature for [StreamUnifiedSearchView.onChannelTap].
typedef StreamUnifiedSearchChannelTapCallback =
    void Function(
      BuildContext context,
      StreamUnifiedSearchChannelTapDetails details,
    );

/// Signature for [StreamUnifiedSearchView.onMessageTap].
typedef StreamUnifiedSearchMessageTapCallback =
    void Function(
      BuildContext context,
      StreamUnifiedSearchMessageTapDetails details,
    );

/// Signature for [StreamUnifiedSearchView.onUserTap].
typedef StreamUnifiedSearchUserTapCallback =
    void Function(
      BuildContext context,
      StreamUnifiedSearchUserTapDetails details,
    );

/// Signature for [StreamUnifiedSearchView.onSeeAllTap].
typedef StreamUnifiedSearchSeeAllTapCallback =
    void Function(
      BuildContext context,
      StreamUnifiedSearchSeeAllTapDetails details,
    );

/// The channel tapped in a unified search.
///
/// See also:
///
///  * [StreamUnifiedSearchView.onChannelTap], which receives it.
@immutable
final class StreamUnifiedSearchChannelTapDetails {
  /// Creates the details of a tapped channel.
  const StreamUnifiedSearchChannelTapDetails({required this.channel});

  /// The channel to open.
  ///
  /// It may not be watched yet. A [StreamChannel] given this channel watches
  /// it when needed.
  final Channel channel;
}

/// The message tapped in a unified search.
///
/// See also:
///
///  * [StreamUnifiedSearchView.onMessageTap], which receives it.
@immutable
final class StreamUnifiedSearchMessageTapDetails {
  /// Creates the details of a tapped message.
  const StreamUnifiedSearchMessageTapDetails({
    required this.channel,
    required this.message,
  });

  /// The channel the message was sent in.
  ///
  /// It may not be watched yet. A [StreamChannel] given this channel watches
  /// it when needed.
  final Channel channel;

  /// The message that matched the search.
  final Message message;
}

/// The user tapped in a unified search.
///
/// See also:
///
///  * [StreamUnifiedSearchView.onUserTap], which receives it.
@immutable
final class StreamUnifiedSearchUserTapDetails {
  /// Creates the details of a tapped user.
  const StreamUnifiedSearchUserTapDetails({required this.user});

  /// The user that was tapped.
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
/// A section with more results has a "see all" link. To list the whole
/// section, consider opening a [StreamUnifiedSearchSectionView] from
/// [onSeeAllTap].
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
///   onSeeAllTap: (context, details) => openSection(context, details.section),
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
/// ## Theming
///
/// The header takes its background color from [StreamAppBarTheme]. To keep the
/// search field readable on it, consider setting [StreamSearchInputTheme] too.
///
/// See also:
///
///  * [StreamUnifiedSearchController], which runs the search.
///  * [StreamUnifiedSearchAnchor], which opens this view from a search bar.
///  * [StreamUnifiedSearchSectionView], which lists a whole section.
class StreamUnifiedSearchView extends StatefulWidget {
  /// Creates a unified search view.
  const StreamUnifiedSearchView({
    super.key,
    required this.controller,
    this.onChannelTap,
    this.onMessageTap,
    this.onUserTap,
    this.onSeeAllTap,
    this.automaticallyImplyLeading = true,
    this.onBackPressed,
    this.previewItemCount = defaultPreviewItemCount,
    this.autofocus = true,
  }) : assert(previewItemCount > 0, 'previewItemCount must be positive, got $previewItemCount.');

  /// The default [previewItemCount].
  static const int defaultPreviewItemCount = 3;

  /// The controller of the search whose results are shown.
  ///
  /// The search field starts with the query of this controller and searches as
  /// the user types. A different controller replaces the text with its own
  /// query. Calling [StreamUnifiedSearchController.search] while the view is
  /// shown updates the results, but not the text.
  ///
  /// The field takes at most [StreamUnifiedSearchController.maxQueryLength]
  /// characters, and a notice shows once the text reaches that limit.
  ///
  /// This view does not dispose it.
  final StreamUnifiedSearchController controller;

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

  /// Called when a section's "see all" link is tapped.
  ///
  /// When null, the link is disabled.
  ///
  /// To list the whole section, consider opening a
  /// [StreamUnifiedSearchSectionView] with a controller from
  /// [StreamUnifiedSearchController.createSectionController], and disposing
  /// the controller once the section is closed.
  final StreamUnifiedSearchSeeAllTapCallback? onSeeAllTap;

  /// Whether the header shows a button to leave the search.
  ///
  /// The button only shows when the route can be popped. It is a cross in a
  /// full-screen dialog, and a back button otherwise. Defaults to true.
  final bool automaticallyImplyLeading;

  /// Called when the button to leave the search is pressed.
  ///
  /// Replaces the default action, which pops the current route. Never called
  /// while the button is hidden; see [automaticallyImplyLeading].
  final VoidCallback? onBackPressed;

  /// The number of results each section shows before its "see all" link.
  ///
  /// Must be positive, and defaults to 3. A section never shows more than the
  /// 10 results of its first page.
  final int previewItemCount;

  /// Whether the search field takes the focus when the view is first shown.
  ///
  /// Defaults to true.
  final bool autofocus;

  @override
  State<StreamUnifiedSearchView> createState() => _StreamUnifiedSearchViewState();
}

class _StreamUnifiedSearchViewState extends State<StreamUnifiedSearchView> {
  late TextEditingController _textEditingController;

  @override
  void initState() {
    super.initState();
    _textEditingController = _createTextEditingController();
  }

  @override
  void didUpdateWidget(StreamUnifiedSearchView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller == oldWidget.controller) return;

    _textEditingController.dispose();
    _textEditingController = _createTextEditingController();
  }

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  TextEditingController _createTextEditingController() {
    final query = widget.controller.value.query;
    final selection = TextSelection.collapsed(offset: query.length);
    final value = TextEditingValue(text: query, selection: selection);
    return TextEditingController.fromValue(value);
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;

    return StreamScaffold(
      appBarSurfaceStyle: .regular,
      appBar: UnifiedSearchHeader(
        autofocus: widget.autofocus,
        onBackPressed: widget.onBackPressed,
        automaticallyImplyLeading: widget.automaticallyImplyLeading,
        textEditingController: _textEditingController,
        onChanged: widget.controller.search,
      ),
      body: Column(
        children: [
          UnifiedSearchQueryLimitNotice(
            textEditingController: _textEditingController,
            padding: .fromSTEB(spacing.md, 0, spacing.md, spacing.sm),
          ),
          Expanded(
            child: UnifiedSearchResults(
              controller: widget.controller,
              previewItemCount: widget.previewItemCount,
              onChannelTap: widget.onChannelTap,
              onMessageTap: widget.onMessageTap,
              onUserTap: widget.onUserTap,
              onSeeAllTap: widget.onSeeAllTap,
            ),
          ),
        ],
      ),
    );
  }
}

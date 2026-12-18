import 'package:flutter/material.dart';

import '../../stream_chat_flutter.dart';

/// Signature for the widget a [StreamUnifiedSearchAnchor] shows in place.
typedef StreamUnifiedSearchAnchorBuilder = Widget Function(BuildContext context, StreamUnifiedSearchAnchorProps props);

/// The inputs of a [StreamUnifiedSearchAnchorBuilder].
@immutable
final class StreamUnifiedSearchAnchorProps {
  /// Creates the inputs of an anchor's builder.
  const StreamUnifiedSearchAnchorProps({required this.controller});

  /// The search the anchor opens, whose text it can show.
  final StreamUnifiedSearchController controller;
}

/// A widget that opens a [StreamUnifiedSearchView] when tapped.
///
/// The tapped widget comes from [builder]; [StreamUnifiedSearchAnchor.bar]
/// draws a search bar. The search runs on [searchController], or on one of
/// the anchor's own when it is null, and is kept while results opened from
/// it are shown.
///
/// {@tool snippet}
///
/// Open the search from the top of a channel list:
///
/// ```dart
/// StreamUnifiedSearchAnchor.bar(
///   onChannelTap: (context, details) => openChannel(context, details.channel),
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
///  * [StreamUnifiedSearchView], which it opens as its own screen.
///  * [StreamUnifiedSearchController], which runs the search.
class StreamUnifiedSearchAnchor extends StatefulWidget {
  /// Creates a unified search anchor drawn by [builder].
  const StreamUnifiedSearchAnchor({
    super.key,
    required this.builder,
    required this.onChannelTap,
    required this.onMessageTap,
    this.onUserTap,
    this.onStartChat,
    this.searchController,
    this.options = const StreamUnifiedSearchOptions(),
    this.viewOnOpen,
    this.viewOnClose,
  });

  /// Creates a unified search anchor drawn as a search bar.
  ///
  /// The bar shows [hintText], or "Search" when it is null.
  factory StreamUnifiedSearchAnchor.bar({
    Key? key,
    String? hintText,
    required StreamUnifiedSearchChannelCallback onChannelTap,
    required StreamUnifiedSearchMessageCallback onMessageTap,
    StreamUnifiedSearchUserCallback? onUserTap,
    StreamUnifiedSearchUserCallback? onStartChat,
    StreamUnifiedSearchController? searchController,
    StreamUnifiedSearchOptions options = const StreamUnifiedSearchOptions(),
    VoidCallback? viewOnOpen,
    VoidCallback? viewOnClose,
  }) {
    return StreamUnifiedSearchAnchor(
      key: key,
      onChannelTap: onChannelTap,
      onMessageTap: onMessageTap,
      onUserTap: onUserTap,
      onStartChat: onStartChat,
      searchController: searchController,
      options: options,
      viewOnOpen: viewOnOpen,
      viewOnClose: viewOnClose,
      builder: (context, props) => IgnorePointer(
        child: ExcludeSemantics(
          child: StreamSearchInput(
            controller: props.controller.textFieldController,
            hintText: hintText,
            readOnly: true,
          ),
        ),
      ),
    );
  }

  /// Builds the widget that opens the search when tapped.
  final StreamUnifiedSearchAnchorBuilder builder;

  /// Called when a channel is opened from the search.
  ///
  /// See [StreamUnifiedSearchView.onChannelTap].
  final StreamUnifiedSearchChannelCallback onChannelTap;

  /// Called when a message is opened from the search.
  ///
  /// See [StreamUnifiedSearchView.onMessageTap].
  final StreamUnifiedSearchMessageCallback onMessageTap;

  /// Called when a user is picked from the search.
  ///
  /// See [StreamUnifiedSearchView.onUserTap].
  final StreamUnifiedSearchUserCallback? onUserTap;

  /// Called when a user without a direct conversation is picked.
  ///
  /// See [StreamUnifiedSearchView.onStartChat].
  final StreamUnifiedSearchUserCallback? onStartChat;

  /// The search to run, or null to use one of the anchor's own.
  ///
  /// The anchor does not dispose a controller it is given.
  final StreamUnifiedSearchController? searchController;

  /// The settings of the anchor's own search.
  ///
  /// Ignored when [searchController] is given.
  final StreamUnifiedSearchOptions options;

  /// Called when the search screen opens.
  final VoidCallback? viewOnOpen;

  /// Called when the search screen closes.
  final VoidCallback? viewOnClose;

  @override
  State<StreamUnifiedSearchAnchor> createState() => _StreamUnifiedSearchAnchorState();
}

class _StreamUnifiedSearchAnchorState extends State<StreamUnifiedSearchAnchor> {
  StreamUnifiedSearchController? _internalController;

  // The open view keeps using the controller until it closes.
  bool _isViewOpen = false;

  StreamUnifiedSearchController get _controller {
    if (widget.searchController case final controller?) return controller;
    return _internalController ??= StreamUnifiedSearchController(
      client: StreamChat.of(context).client,
      options: widget.options,
    );
  }

  @override
  void didUpdateWidget(StreamUnifiedSearchAnchor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.options == oldWidget.options || _isViewOpen) return;
    _internalController?.dispose();
    _internalController = null;
  }

  @override
  void dispose() {
    if (!_isViewOpen) _internalController?.dispose();
    super.dispose();
  }

  Future<void> _openView() async {
    final navigator = Navigator.of(context);
    final controller = _controller;
    final themes = InheritedTheme.capture(from: context, to: navigator.context);

    widget.viewOnOpen?.call();
    _isViewOpen = true;
    await navigator.push(
      _StreamUnifiedSearchRoute(
        builder: (context) => themes.wrap(
          Builder(
            builder: (context) => Scaffold(
              backgroundColor: context.streamColorScheme.backgroundApp,
              body: SafeArea(
                child: StreamUnifiedSearchView(
                  controller: controller,
                  onChannelTap: widget.onChannelTap,
                  onMessageTap: widget.onMessageTap,
                  onUserTap: widget.onUserTap,
                  onStartChat: widget.onStartChat,
                  onBack: () => Navigator.of(context).maybePop(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    _isViewOpen = false;
    if (!mounted) return _internalController?.dispose();
    widget.viewOnClose?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: MaterialLocalizations.of(context).searchFieldLabel,
      onTap: _openView,
      child: GestureDetector(
        onTap: _openView,
        excludeFromSemantics: true,
        behavior: .opaque,
        child: widget.builder(context, StreamUnifiedSearchAnchorProps(controller: _controller)),
      ),
    );
  }
}

// A full-screen route that fades the search in over the current screen.
class _StreamUnifiedSearchRoute<T> extends PageRoute<T> {
  _StreamUnifiedSearchRoute({required this.builder});

  final WidgetBuilder builder;

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  bool get maintainState => true;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 300);

  @override
  Widget buildPage(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) {
    return Semantics(
      scopesRoute: true,
      namesRoute: true,
      explicitChildNodes: true,
      label: MaterialLocalizations.of(context).searchFieldLabel,
      child: builder(context),
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeTransition(opacity: animation, child: child);
  }
}

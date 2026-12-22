import 'package:flutter/material.dart';

import '../../stream_chat_flutter.dart';
import 'view/unified_search_results.dart';

/// Signature for [StreamUnifiedSearchAnchor.builder].
typedef StreamUnifiedSearchAnchorBuilder = Widget Function(BuildContext context, StreamUnifiedSearchAnchorProps props);

/// The inputs of a [StreamUnifiedSearchAnchorBuilder].
@immutable
final class StreamUnifiedSearchAnchorProps {
  /// Creates the inputs of an anchor's builder.
  const StreamUnifiedSearchAnchorProps({required this.controller});

  /// The controller of the search, whose text the built widget can show.
  final StreamUnifiedSearchController controller;
}

/// A widget that opens a [StreamUnifiedSearchView] when tapped.
///
/// The tapped widget comes from [builder]; [StreamUnifiedSearchAnchor.bar]
/// draws a search bar. The search runs on [searchController], which is kept
/// between openings, so the search screen opens again on the last results.
///
/// {@tool snippet}
///
/// Open the search from the top of a channel list:
///
/// ```dart
/// StreamUnifiedSearchAnchor.bar(
///   searchController: searchController,
///   onChannelTap: (context, details) => openChannel(context, details.channel),
///   onMessageTap: (context, details) => openChannel(
///     context,
///     details.channel,
///     initialMessageId: details.message.id,
///   ),
///   onSeeAllTap: (context, details) => openSection(context, details.section),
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
    required this.searchController,
    this.onChannelTap,
    this.onMessageTap,
    this.onUserTap,
    this.onSeeAllTap,
    this.viewOnOpen,
    this.viewOnClose,
    this.viewPreviewItemCount = kDefaultUnifiedSearchPreviewItemCount,
    this.viewAutofocus = true,
  }) : assert(viewPreviewItemCount > 0, 'viewPreviewItemCount must be positive, got $viewPreviewItemCount.');

  /// Creates a unified search anchor drawn as a search bar.
  ///
  /// The bar shows [barHintText], or a localized "Search" when it is null, and
  /// never the searched text.
  factory StreamUnifiedSearchAnchor.bar({
    Key? key,
    required StreamUnifiedSearchController searchController,
    String? barHintText,
    StreamUnifiedSearchChannelTapCallback? onChannelTap,
    StreamUnifiedSearchMessageTapCallback? onMessageTap,
    StreamUnifiedSearchUserTapCallback? onUserTap,
    StreamUnifiedSearchSeeAllTapCallback? onSeeAllTap,
    VoidCallback? viewOnOpen,
    VoidCallback? viewOnClose,
    int viewPreviewItemCount = kDefaultUnifiedSearchPreviewItemCount,
    bool viewAutofocus = true,
  }) {
    return StreamUnifiedSearchAnchor(
      key: key,
      onChannelTap: onChannelTap,
      onMessageTap: onMessageTap,
      onUserTap: onUserTap,
      onSeeAllTap: onSeeAllTap,
      searchController: searchController,
      viewOnOpen: viewOnOpen,
      viewOnClose: viewOnClose,
      viewPreviewItemCount: viewPreviewItemCount,
      viewAutofocus: viewAutofocus,
      builder: (context, _) => IgnorePointer(
        child: ExcludeSemantics(
          child: StreamSearchInput(hintText: barHintText, readOnly: true),
        ),
      ),
    );
  }

  /// Builds the widget that opens the search when tapped.
  ///
  /// A tap the built widget handles itself, such as on an enabled button,
  /// does not open the search.
  final StreamUnifiedSearchAnchorBuilder builder;

  /// Called when a channel is picked from the search.
  ///
  /// See [StreamUnifiedSearchView.onChannelTap].
  final StreamUnifiedSearchChannelTapCallback? onChannelTap;

  /// Called when a message is picked from the search.
  ///
  /// See [StreamUnifiedSearchView.onMessageTap].
  final StreamUnifiedSearchMessageTapCallback? onMessageTap;

  /// Called when a user is picked from the search.
  ///
  /// See [StreamUnifiedSearchView.onUserTap].
  final StreamUnifiedSearchUserTapCallback? onUserTap;

  /// Called when a section's "see all" link is tapped.
  ///
  /// See [StreamUnifiedSearchView.onSeeAllTap].
  final StreamUnifiedSearchSeeAllTapCallback? onSeeAllTap;

  /// The controller of the search the anchor opens.
  ///
  /// The anchor does not dispose it.
  final StreamUnifiedSearchController searchController;

  /// Called when the search screen opens.
  final VoidCallback? viewOnOpen;

  /// Called when the search screen starts to close.
  ///
  /// Not called if the anchor has left the tree by then.
  final VoidCallback? viewOnClose;

  /// The number of results each section shows before its "see all" link.
  ///
  /// See [StreamUnifiedSearchView.previewItemCount].
  final int viewPreviewItemCount;

  /// Whether the search field takes the focus when the search screen opens.
  ///
  /// See [StreamUnifiedSearchView.autofocus].
  final bool viewAutofocus;

  @override
  State<StreamUnifiedSearchAnchor> createState() => _StreamUnifiedSearchAnchorState();
}

class _StreamUnifiedSearchAnchorState extends State<StreamUnifiedSearchAnchor> {
  // Set from opening the view until it is gone, so it opens only once.
  bool _isViewOpen = false;

  // Hidden while the view covers it, from opening until it starts to close.
  bool _isHidden = false;

  final _anchorKey = GlobalKey();

  // False while the anchor is out of the tree, when it has no position.
  bool _isActive = true;

  @override
  void activate() {
    super.activate();
    _isActive = true;
  }

  @override
  void deactivate() {
    _isActive = false;
    super.deactivate();
  }

  Future<void> _openView() async {
    if (_isViewOpen) return;

    final navigator = Navigator.of(context);
    final controller = widget.searchController;
    final themes = InheritedTheme.capture(from: context, to: navigator.context);
    final route = _StreamUnifiedSearchRoute<void>(
      anchorRect: () => _rectIn(navigator),
      backgroundColor: context.streamColorScheme.backgroundApp,
      builder: (context) => themes.wrap(
        StreamUnifiedSearchView(
          controller: controller,
          onChannelTap: widget.onChannelTap,
          onMessageTap: widget.onMessageTap,
          onUserTap: widget.onUserTap,
          onSeeAllTap: widget.onSeeAllTap,
          previewItemCount: widget.viewPreviewItemCount,
          autofocus: widget.viewAutofocus,
        ),
      ),
    );

    widget.viewOnOpen?.call();
    _isViewOpen = true;
    setState(() => _isHidden = true);
    await navigator.push(route);
    if (mounted) {
      setState(() => _isHidden = false);
      widget.viewOnClose?.call();
    }

    await route.completed;
    _isViewOpen = false;
  }

  // Where the anchor is within [navigator], or null when it is not laid out.
  Rect? _rectIn(NavigatorState navigator) {
    if (!_isActive || !navigator.mounted) return null;

    final box = _anchorKey.currentContext?.findRenderObject();
    final navigatorBox = navigator.context.findRenderObject();
    if (box is! RenderBox || !box.hasSize || navigatorBox is! RenderBox) return null;
    return box.localToGlobal(Offset.zero, ancestor: navigatorBox) & box.size;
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
        child: AnimatedOpacity(
          key: _anchorKey,
          opacity: _isHidden ? 0 : 1,
          duration: const Duration(milliseconds: 150),
          child: widget.builder(context, StreamUnifiedSearchAnchorProps(controller: widget.searchController)),
        ),
      ),
    );
  }
}

// A full-screen route that grows the search out of the anchor's rectangle
// while it fades in, and shrinks it back into it on close.
class _StreamUnifiedSearchRoute<T> extends PopupRoute<T> {
  _StreamUnifiedSearchRoute({
    required this.anchorRect,
    required this.backgroundColor,
    required this.builder,
  });

  final Rect? Function() anchorRect;
  final Color backgroundColor;
  final WidgetBuilder builder;

  // The last known anchor rectangle, kept for when the anchor goes away.
  Rect? _lastAnchorRect;

  late final _curve = CurvedAnimation(
    parent: animation!,
    curve: Curves.easeInOutCubicEmphasized,
    reverseCurve: Curves.easeInOutCubicEmphasized.flipped,
  );

  late final _viewFade = CurvedAnimation(
    parent: animation!,
    curve: const Interval(0, 300 / 600),
    reverseCurve: const Interval(0, 300 / 600).flipped,
  );

  late final _contentFade = CurvedAnimation(
    parent: animation!,
    curve: const Interval(100 / 600, 200 / 600),
    reverseCurve: const Interval(100 / 600, 200 / 600).flipped,
  );

  @override
  bool get opaque => true;

  @override
  Color? get barrierColor => null;

  @override
  bool get barrierDismissible => false;

  @override
  String? get barrierLabel => null;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 600);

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
    return LayoutBuilder(
      builder: (context, constraints) => AnimatedBuilder(
        animation: _curve,
        builder: (context, child) {
          final mediaQuery = MediaQuery.of(context);
          final screen = Offset.zero & constraints.biggest;
          _lastAnchorRect = anchorRect() ?? _lastAnchorRect;
          final start = _lastAnchorRect ?? screen;
          final progress = _curve.value;
          final rect = Rect.lerp(start, screen, progress)!;
          // The status bar inset grows in as the box reaches the top.
          final padding = mediaQuery.padding.copyWith(top: mediaQuery.padding.top * progress);

          return FadeTransition(
            opacity: _viewFade,
            child: Align(
              alignment: .topLeft,
              child: Transform.translate(
                offset: rect.topLeft,
                child: SizedBox.fromSize(
                  size: rect.size,
                  child: Material(
                    clipBehavior: .antiAlias,
                    color: backgroundColor,
                    child: OverflowBox(
                      alignment: .topStart,
                      maxWidth: screen.width,
                      minWidth: 0,
                      fit: .deferToChild,
                      child: MediaQuery(
                        data: mediaQuery.copyWith(padding: padding),
                        child: FadeTransition(
                          opacity: _contentFade,
                          child: child,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
        child: child,
      ),
    );
  }

  @override
  void dispose() {
    _curve.dispose();
    _viewFade.dispose();
    _contentFade.dispose();
    super.dispose();
  }
}

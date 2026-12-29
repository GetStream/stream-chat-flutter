import 'package:flutter/material.dart';

import '../../stream_chat_flutter.dart';

/// Signature for [StreamUnifiedSearchAnchor.builder].
typedef StreamUnifiedSearchAnchorBuilder =
    Widget Function(
      BuildContext context,
      StreamUnifiedSearchAnchorProps props,
    );

/// The inputs of a [StreamUnifiedSearchAnchorBuilder].
@immutable
final class StreamUnifiedSearchAnchorProps {
  /// Creates the inputs of an anchor's builder.
  const StreamUnifiedSearchAnchorProps({
    required this.controller,
    required this.openView,
  });

  /// The controller of the search, whose query the built widget can show.
  final StreamUnifiedSearchController controller;

  /// Opens the search screen.
  ///
  /// Does nothing while it is already open.
  final VoidCallback openView;
}

/// A widget that opens a [StreamUnifiedSearchView].
///
/// The widget comes from [builder]; [StreamUnifiedSearchAnchor.bar] draws a
/// search bar. The search runs on [searchController], which is kept
/// between openings, so the search screen opens again on the last results.
///
/// {@tool snippet}
///
/// A search bar that opens the search, for the top of a channel list:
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
/// {@tool snippet}
///
/// A button that opens the search, for an app bar:
///
/// ```dart
/// StreamUnifiedSearchAnchor(
///   searchController: searchController,
///   builder: (context, props) => IconButton(
///     icon: const Icon(Icons.search),
///     tooltip: MaterialLocalizations.of(context).searchFieldLabel,
///     onPressed: props.openView,
///   ),
///   onChannelTap: (context, details) => openChannel(context, details.channel),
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
    this.viewPreviewItemCount = StreamUnifiedSearchView.defaultPreviewItemCount,
    this.viewAutofocus = true,
  }) : assert(viewPreviewItemCount > 0, 'viewPreviewItemCount must be positive, got $viewPreviewItemCount.');

  /// Creates a unified search anchor drawn as a search bar.
  ///
  /// The bar shows [barHintText], or a localized "Search" when it is null, and
  /// never the searched text. Screen readers announce the same text.
  StreamUnifiedSearchAnchor.bar({
    super.key,
    required this.searchController,
    String? barHintText,
    this.onChannelTap,
    this.onMessageTap,
    this.onUserTap,
    this.onSeeAllTap,
    this.viewOnOpen,
    this.viewOnClose,
    this.viewPreviewItemCount = StreamUnifiedSearchView.defaultPreviewItemCount,
    this.viewAutofocus = true,
  }) : assert(viewPreviewItemCount > 0, 'viewPreviewItemCount must be positive, got $viewPreviewItemCount.'),
       builder = ((_, props) => _SearchBar(hintText: barHintText, onTap: props.openView));

  /// Builds the widget that opens the search.
  ///
  /// It must call [StreamUnifiedSearchAnchorProps.openView] when tapped, and
  /// say what it does to screen readers.
  final StreamUnifiedSearchAnchorBuilder builder;

  /// Called when a channel is tapped in the search.
  ///
  /// See [StreamUnifiedSearchView.onChannelTap].
  final StreamUnifiedSearchChannelTapCallback? onChannelTap;

  /// Called when a message is tapped in the search.
  ///
  /// See [StreamUnifiedSearchView.onMessageTap].
  final StreamUnifiedSearchMessageTapCallback? onMessageTap;

  /// Called when a user is tapped in the search.
  ///
  /// See [StreamUnifiedSearchView.onUserTap].
  final StreamUnifiedSearchUserTapCallback? onUserTap;

  /// Called when a section's "see all" link is tapped.
  ///
  /// See [StreamUnifiedSearchView.onSeeAllTap].
  final StreamUnifiedSearchSeeAllTapCallback? onSeeAllTap;

  /// The controller of the search this anchor opens.
  ///
  /// This anchor does not dispose it. If it is replaced while the search is
  /// open, the open search keeps the old one, which must not be disposed until
  /// the search closes.
  final StreamUnifiedSearchController searchController;

  /// Called when the search screen opens.
  final VoidCallback? viewOnOpen;

  /// Called when the search screen starts to close.
  ///
  /// Not called if this anchor has left the tree by then.
  final VoidCallback? viewOnClose;

  /// The number of results each section shows before its "see all" link.
  ///
  /// Defaults to 3. See [StreamUnifiedSearchView.previewItemCount].
  final int viewPreviewItemCount;

  /// Whether the search field takes the focus when the search screen opens.
  ///
  /// Defaults to true. See [StreamUnifiedSearchView.autofocus].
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
    final props = StreamUnifiedSearchAnchorProps(
      controller: widget.searchController,
      openView: _openView,
    );

    return AnimatedOpacity(
      key: _anchorKey,
      opacity: _isHidden ? 0 : 1,
      duration: const Duration(milliseconds: 150),
      child: widget.builder(context, props),
    );
  }
}

// A search field that is tapped as a button instead of typed in.
class _SearchBar extends StatelessWidget {
  const _SearchBar({
    required this.hintText,
    required this.onTap,
  });

  final String? hintText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: hintText ?? MaterialLocalizations.of(context).searchFieldLabel,
      onTap: onTap,
      child: GestureDetector(
        onTap: onTap,
        excludeFromSemantics: true,
        behavior: .opaque,
        child: IgnorePointer(
          child: ExcludeSemantics(
            child: StreamSearchInput(hintText: hintText, readOnly: true),
          ),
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
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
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
                      maxHeight: screen.height,
                      minWidth: 0,
                      minHeight: 0,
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

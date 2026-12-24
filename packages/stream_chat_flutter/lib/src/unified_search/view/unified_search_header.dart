import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../../stream_chat_flutter.dart';

/// The app bar of a unified search, which holds the search field.
///
/// It also shows a button to leave the search when the route can be popped.
@internal
class UnifiedSearchHeader extends StatelessWidget implements PreferredSizeWidget {
  /// Creates the app bar of a unified search.
  const UnifiedSearchHeader({
    super.key,
    required this.textEditingController,
    required this.onChanged,
    required this.autofocus,
    required this.automaticallyImplyLeading,
    this.onBackPressed,
  });

  /// The controller of the search field's text.
  final TextEditingController textEditingController;

  /// Called with the text of the search field when the user edits or clears it.
  final ValueChanged<String> onChanged;

  /// Whether the search field takes the focus when it is first shown.
  final bool autofocus;

  /// Whether a button to leave the search shows when the route can be popped.
  final bool automaticallyImplyLeading;

  /// Called when the button to leave the search is pressed.
  ///
  /// When null, the button pops the current route.
  final VoidCallback? onBackPressed;

  @override
  Size get preferredSize => const Size.fromHeight(kStreamToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;

    final style = context.streamAppBarTheme.style;

    final effectivePadding = style?.padding ?? .all(spacing.sm);
    final effectiveSpacing = style?.spacing ?? spacing.sm;

    final impliesDismissal = ModalRoute.of(context)?.impliesAppBarDismissal ?? false;
    final showsLeading = automaticallyImplyLeading && impliesDismissal;

    // Not a [StreamToolbar], which would center the field between two equal
    // gaps.
    Widget bar = Container(
      height: kStreamToolbarHeight,
      padding: effectivePadding,
      child: Row(
        spacing: effectiveSpacing,
        children: [
          if (showsLeading) _LeaveButton(onPressed: onBackPressed),
          Expanded(
            // The largest text that fits the height of the bar.
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 2,
              child: StreamSearchInput(
                controller: textEditingController,
                onChanged: onChanged,
                autofocus: autofocus,
              ),
            ),
          ),
        ],
      ),
    );

    bar = SafeArea(bottom: false, child: bar);

    bar = Semantics(
      container: true,
      child: Semantics(explicitChildNodes: true, child: bar),
    );

    // Lets the leading button float when the app bars of the app do.
    return StreamToolbarScope(
      surfaceStyle: StreamAppBar.resolveSurfaceStyle(context),
      child: bar,
    );
  }
}

// The button to leave the search, which pops the route unless [onPressed] is
// set.
class _LeaveButton extends StatelessWidget {
  const _LeaveButton({this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final icons = context.streamIcons;
    final localizations = MaterialLocalizations.of(context);

    final route = ModalRoute.of(context);
    final useCloseIcon = route is PageRoute && route.fullscreenDialog;
    final backIcon = switch (Theme.of(context).platform) {
      .iOS || .macOS => icons.chevronLeft,
      _ => icons.arrowLeft,
    };

    final button = StreamToolbarButton.icon(
      tooltip: useCloseIcon ? localizations.closeButtonTooltip : localizations.backButtonTooltip,
      icon: Icon(useCloseIcon ? icons.xmark : backIcon),
      onPressed: onPressed ?? Navigator.of(context).maybePop,
    );

    final leadingStyle = context.streamAppBarTheme.style?.leadingStyle;
    if (leadingStyle == null) return button;

    return StreamButtonTheme(
      data: .all(.all(leadingStyle)),
      child: button,
    );
  }
}

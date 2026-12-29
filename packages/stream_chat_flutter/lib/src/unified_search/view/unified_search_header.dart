import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
    final icons = context.streamIcons;

    final style = context.streamAppBarTheme.style;
    final defaults = _UnifiedSearchHeaderStyleDefaults(context);

    final effectiveSurfaceStyle = StreamAppBar.resolveSurfaceStyle(context);

    final effectiveBackgroundColor = style?.backgroundColor ?? defaults.backgroundColor;
    final effectivePadding = style?.padding ?? defaults.padding;
    final effectiveSpacing = style?.spacing ?? defaults.spacing;
    final effectiveLeadingStyle = style?.leadingStyle ?? defaults.leadingStyle;

    Widget? leading;
    if (automaticallyImplyLeading) {
      final parentRoute = ModalRoute.of(context);
      if (parentRoute != null && parentRoute.impliesAppBarDismissal) {
        final backIcon = switch (Theme.of(context).platform) {
          .iOS || .macOS => icons.chevronLeft,
          _ => icons.arrowLeft,
        };
        final useCloseIcon = parentRoute is PageRoute && parentRoute.fullscreenDialog;
        final localizations = MaterialLocalizations.of(context);
        leading = StreamToolbarButton.icon(
          tooltip: useCloseIcon ? localizations.closeButtonTooltip : localizations.backButtonTooltip,
          icon: Icon(useCloseIcon ? icons.xmark : backIcon),
          onPressed: onBackPressed ?? Navigator.of(context).maybePop,
        );
      }
    }

    if (leading != null && effectiveLeadingStyle != null) {
      leading = StreamButtonTheme(
        data: .all(.all(effectiveLeadingStyle)),
        child: leading,
      );
    }

    // Not a [StreamToolbar], which would center the field between two equal
    // gaps.
    Widget bar = Container(
      height: kStreamToolbarHeight,
      padding: effectivePadding,
      child: Row(
        spacing: effectiveSpacing,
        children: [
          ?leading,
          Expanded(
            // The largest text that fits the height of the bar.
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 2,
              child: StreamSearchInput(
                controller: textEditingController,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(StreamUnifiedSearchController.maxQueryLength),
                ],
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
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: switch (effectiveSurfaceStyle) {
            .floating => null,
            .regular => effectiveBackgroundColor,
          },
        ),
        child: Semantics(explicitChildNodes: true, child: bar),
      ),
    );

    // Lets the leading button float when the app bars of the app do.
    return StreamToolbarScope(surfaceStyle: effectiveSurfaceStyle, child: bar);
  }
}

// Default style values for [UnifiedSearchHeader].
class _UnifiedSearchHeaderStyleDefaults extends StreamAppBarStyle {
  _UnifiedSearchHeaderStyleDefaults(this._context);

  final BuildContext _context;

  late final StreamColorScheme _colorScheme = _context.streamColorScheme;
  late final StreamSpacing _spacing = _context.streamSpacing;

  @override
  Color get backgroundColor => _colorScheme.backgroundApp;

  @override
  double get spacing => _spacing.sm;

  @override
  EdgeInsetsGeometry get padding => .all(_spacing.sm);
}

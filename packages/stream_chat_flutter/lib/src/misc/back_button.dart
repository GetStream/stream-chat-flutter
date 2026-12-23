import 'package:material_ui/material_ui.dart';

import '../../stream_chat_flutter.dart';

/// {@template streamBackButton}
/// A custom back button implementation
/// {@endtemplate}
class StreamBackButton extends StatelessWidget {
  /// {@macro streamBackButton}
  const StreamBackButton({
    super.key,
    this.onPressed,
    @Deprecated(
      "Use 'unreadIndicator: StreamUnreadIndicator()' instead. "
      'This will be removed in a future version.',
    )
    this.showUnreadCount = false,
    @Deprecated(
      "Use 'unreadIndicator: StreamUnreadIndicator.channels(cid: cid)' instead. "
      'This will be removed in a future version.',
    )
    this.channelId,
    this._unreadIndicator = _unset,
  });

  /// Callback for when button is pressed
  final VoidCallback? onPressed;

  /// Show unread count
  @Deprecated(
    "Use 'unreadIndicator: StreamUnreadIndicator()' instead. "
    'This will be removed in a future version.',
  )
  final bool showUnreadCount;

  /// Channel ID used to retrieve unread count
  @Deprecated(
    "Use 'unreadIndicator: StreamUnreadIndicator.channels(cid: cid)' instead. "
    'This will be removed in a future version.',
  )
  final String? channelId;

  /// The unread badge overlaid on the top-end corner of the button.
  ///
  /// Typically a [StreamUnreadIndicator]. The badge hides itself when its
  /// count is zero. Null when not explicitly set.
  ///
  /// The indicator ignores pointer events, so it never blocks taps on the
  /// button.
  Widget? get unreadIndicator => identical(_unreadIndicator, _unset) ? null : _unreadIndicator;

  final Widget? _unreadIndicator;

  @override
  Widget build(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);
    final backTooltip = localizations.backButtonTooltip;

    final iconData = switch (Theme.of(context).platform) {
      .iOS || .macOS => context.streamIcons.chevronLeft,
      _ => context.streamIcons.arrowLeft,
    };

    final surfaceStyle = StreamTheme.of(context).surfaceStyle;
    final toolbarSurfaceStyle = StreamToolbarScope.maybeOf(context);

    final effectiveIsFloating = toolbarSurfaceStyle?.isFloating ?? surfaceStyle.isFloating;

    Widget button = StreamButton.icon(
      type: effectiveIsFloating ? .outline : .ghost,
      isFloating: effectiveIsFloating,
      size: .medium,
      style: .secondary,
      tooltip: backTooltip,
      icon: Icon(iconData),
      onPressed: () {
        if (onPressed case final onPressed?) {
          return onPressed();
        }

        Navigator.maybePop(context);
      },
    );

    if (_effectiveUnreadIndicator case final indicator?) {
      // The indicator is childless here, so it renders only the bare badge
      // (or nothing when the count is zero). Overlay it on the top-end corner
      // of the button.
      button = Stack(
        clipBehavior: Clip.none,
        children: [
          button,
          Positioned.fill(
            child: IgnorePointer(
              child: FittedBox(
                fit: BoxFit.none,
                alignment: AlignmentDirectional.topEnd,
                child: indicator,
              ),
            ),
          ),
        ],
      );
    }

    return button;
  }

  Widget? get _effectiveUnreadIndicator {
    if (!identical(_unreadIndicator, _unset)) return _unreadIndicator;
    if (!showUnreadCount) return null;
    return switch (channelId) {
      final cid? => StreamUnreadIndicator.channels(cid: cid),
      _ => const StreamUnreadIndicator(),
    };
  }
}

class _WidgetSentinel extends Widget {
  const _WidgetSentinel();

  @override
  Element createElement() => throw StateError('_WidgetSentinel must never be built.');
}

const _unset = _WidgetSentinel();

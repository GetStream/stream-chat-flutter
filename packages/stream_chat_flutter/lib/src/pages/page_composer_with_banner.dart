import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../stream_chat_flutter.dart';

/// The [composer] of a [StreamChannelPage] or [StreamThreadPage], with a
/// [StreamScheduledMessagesBanner] above it.
///
/// The banner is shown while [controller] is not editing a message, unless
/// [StreamChatConfigurationData.scheduledMessagesEnabled] is false.
@internal
class PageComposerWithBanner extends StatelessWidget {
  /// Creates a page's [composer] with the banner of the channel, or of the
  /// thread of [parentId] when given, above it.
  const PageComposerWithBanner({
    super.key,
    required this.controller,
    required this.composer,
    this.parentId,
    this.onBannerTap,
  });

  /// The controller of [composer].
  final StreamMessageComposerController controller;

  /// The page's composer.
  final Widget composer;

  /// The id of the thread's parent message, or null for the channel.
  final String? parentId;

  /// Called when the banner is tapped.
  ///
  /// When null, the banner's link isn't shown.
  final VoidCallback? onBannerTap;

  @override
  Widget build(BuildContext context) {
    final isEnabled = StreamChatConfiguration.of(context).scheduledMessagesEnabled;
    if (!isEnabled) return composer;

    final spacing = context.streamSpacing;
    // A floating composer's own top padding spaces the banner from its pill.
    final isFloating = StreamMessageComposer.resolveSurfaceStyle(context).isFloating;
    final bottom = isFloating ? 0.0 : spacing.md;

    return Column(
      mainAxisSize: .min,
      children: [
        ValueListenableBuilder(
          valueListenable: controller.content,
          builder: (context, content, banner) {
            if (content.mode is! ComposingMode) return const SizedBox.shrink();
            return banner!;
          },
          // Built once, so typing doesn't rebuild it.
          child: StreamScheduledMessagesBanner(
            parentId: parentId,
            onTap: onBannerTap,
            margin: EdgeInsetsDirectional.fromSTEB(spacing.md, 0, spacing.md, bottom),
          ),
        ),
        composer,
      ],
    );
  }
}

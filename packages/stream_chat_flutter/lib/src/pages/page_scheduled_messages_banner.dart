import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../stream_chat_flutter.dart';

/// The scheduled messages banner above a page's composer.
///
/// Shown by [StreamChannelPage] and [StreamThreadPage]. Hidden while
/// [controller] edits a message, and when
/// [StreamChatConfigurationData.scheduledMessagesEnabled] is false.
@internal
class PageScheduledMessagesBanner extends StatelessWidget {
  /// Creates a page's scheduled messages banner.
  const PageScheduledMessagesBanner({
    super.key,
    required this.controller,
    this.parentId,
    this.onTap,
  });

  /// The controller of the page's composer, whose editing hides the banner.
  final StreamMessageComposerController controller;

  /// The ID of the message whose thread's scheduled replies the banner counts.
  ///
  /// When null, the banner counts the channel's scheduled messages.
  final String? parentId;

  /// Called when the banner is tapped.
  ///
  /// When null, the banner's link isn't shown.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isEnabled = StreamChatConfiguration.of(context).scheduledMessagesEnabled;
    if (!isEnabled) return const SizedBox.shrink();

    final spacing = context.streamSpacing;
    // A floating composer's own top padding spaces the banner from its pill.
    // The top margin spaces it from the list and its floating buttons the
    // same way.
    final isFloating = StreamMessageComposer.resolveSurfaceStyle(context).isFloating;
    final bottom = isFloating ? 0.0 : spacing.md;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, banner) => controller.isEditing ? const SizedBox.shrink() : banner!,
      // Built once, so typing doesn't rebuild it.
      child: StreamScheduledMessagesBanner(
        parentId: parentId,
        onTap: onTap,
        margin: EdgeInsetsDirectional.fromSTEB(spacing.md, spacing.md, spacing.md, bottom),
      ),
    );
  }
}

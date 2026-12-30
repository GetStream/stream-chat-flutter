import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show ValueNotifier;
import 'package:meta/meta.dart';
import 'package:stream_chat/stream_chat.dart';

import '../../paged_value_notifier.dart' show DisposeAwareValueNotifier;
import 'message_composer_capabilities.dart';

/// What the current user is allowed to do in a channel or thread.
///
/// It tracks the channel after [start] is called, and [refresh] recomputes
/// it right away. Before the channel is created, everything is allowed
/// except polls, locations and link previews.
@internal
class ComposerCapabilitiesTracker extends ValueNotifier<MessageComposerCapabilities> with DisposeAwareValueNotifier {
  /// Creates the capabilities of [channel], or of the thread of [parentId].
  ComposerCapabilitiesTracker(
    this.channel, {
    this.parentId,
  }) : super(const MessageComposerCapabilities()) {
    refresh();
  }

  /// The channel the capabilities are read from.
  final Channel channel;

  /// The id of the thread's parent message, or `null` for the channel.
  final String? parentId;

  StreamSubscription<void>? _channelStateSubscription;

  /// Starts tracking the channel.
  ///
  /// Does nothing while the channel doesn't exist, or if already started.
  void start() {
    final state = channel.state;
    if (state == null || _channelStateSubscription != null) return;
    final changes = state.channelStateStream;
    _channelStateSubscription = changes.listen((_) => refresh());
    refresh();
  }

  /// Recomputes the capabilities from the channel now.
  void refresh() {
    if (disposed) return;
    final state = channel.state;
    if (state == null) return;

    final isReply = parentId != null;
    final previewsOn = channel.config?.urlEnrichment ?? false;
    final pollsOn = channel.config?.polls ?? false;
    final locationsOn = channel.config?.sharedLocations ?? false;
    final cooldown = channel.canSkipSlowMode ? 0 : channel.cooldown;

    value = MessageComposerCapabilities(
      isFrozen: channel.frozen,
      isBanned: state.currentUserMember?.banned ?? false,
      canSendMessage: isReply ? channel.canSendReply : channel.canSendMessage,
      canUploadFile: channel.canUploadFile,
      canSendLinks: channel.canSendLinks,
      canPreviewLinks: channel.canSendLinks && previewsOn,
      canSendPoll: pollsOn && channel.canSendPoll,
      canShareLocation: locationsOn && channel.canShareLocation,
      canScheduleMessage: channel.canScheduleMessage,
      slowModeDuration: Duration(seconds: math.max(cooldown, 0)),
    );
  }

  @override
  void dispose() {
    unawaited(_channelStateSubscription?.cancel());
    super.dispose();
  }
}

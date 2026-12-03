import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show ValueNotifier;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_chat/stream_chat.dart';

import '../paged_value_notifier.dart' show DisposeAwareValueNotifier;
import 'stream_message_composer_controller.dart';

part 'message_composer_capabilities.freezed.dart';

/// What the current user may write in a composer's channel.
///
/// It follows the channel only, not the message being written; before the
/// channel is created, everything is allowed except polls, locations and link
/// previews, which its config turns on.
///
/// See also:
///
///  * [StreamMessageComposerController.capabilities], which holds the current
///    capabilities.
@freezed
final class MessageComposerCapabilities with _$MessageComposerCapabilities {
  /// Creates the capabilities of a composer.
  const MessageComposerCapabilities({
    this.isFrozen = false,
    this.isBanned = false,
    this.canSendMessage = true,
    this.canUploadFile = true,
    this.canSendLinks = true,
    this.canPreviewLinks = false,
    this.canSendPoll = false,
    this.canShareLocation = false,
    this.canScheduleMessage = true,
    this.slowModeDuration = Duration.zero,
  });

  /// Whether the channel is frozen, so nobody can write in it.
  @override
  final bool isFrozen;

  /// Whether the current user is banned from the channel.
  @override
  final bool isBanned;

  /// Whether the current user may send to the channel or thread.
  @override
  final bool canSendMessage;

  /// Whether the current user can write in the channel.
  ///
  /// True when the channel is not frozen, they are not banned, and they may
  /// send messages.
  bool get canWrite => !isFrozen && !isBanned && canSendMessage;

  /// Whether the current user may attach files.
  @override
  final bool canUploadFile;

  /// Whether messages may contain links.
  @override
  final bool canSendLinks;

  /// Whether the links written get a preview.
  ///
  /// True when links may be sent and the channel enriches them.
  @override
  final bool canPreviewLinks;

  /// Whether the channel has polls on and the current user may send them.
  @override
  final bool canSendPoll;

  /// Whether the current user may share their location.
  ///
  /// The channel must have location sharing on.
  @override
  final bool canShareLocation;

  /// Whether the current user may schedule messages to be sent later.
  @override
  final bool canScheduleMessage;

  /// How long slow mode makes the current user wait after each message.
  ///
  /// It is [Duration.zero] when slow mode is off or they may skip it.
  @override
  final Duration slowModeDuration;
}

/// What the current user may do in a channel or thread.
///
/// It follows the channel once [start]ed, and [refresh] recomputes it at
/// once. Before the channel is created, everything is allowed except polls,
/// locations and link previews.
@internal
class ComposerCapabilities extends ValueNotifier<MessageComposerCapabilities>
    with DisposeAwareValueNotifier<MessageComposerCapabilities> {
  /// Creates the capabilities of [channel], or of the thread of [parentId].
  ComposerCapabilities(
    this.channel, {
    this.parentId,
  }) : super(const MessageComposerCapabilities()) {
    refresh();
  }

  /// The channel the capabilities are read from.
  final Channel channel;

  /// The id of the message whose thread is written to, if any.
  final String? parentId;

  StreamSubscription<void>? _channelStateSubscription;

  /// Follows the channel, which must exist.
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

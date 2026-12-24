/// @docImport '../stream_message_composer_controller.dart';
library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_composer_capabilities.freezed.dart';

/// What the current user is allowed to send in a composer's channel.
///
/// Before the channel is created, everything is allowed except polls,
/// locations and link previews.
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

  /// Whether the channel is frozen, so nobody can send messages to it.
  final bool isFrozen;

  /// Whether the current user is banned from the channel.
  final bool isBanned;

  /// Whether the current user is allowed to send messages to the channel or
  /// thread.
  final bool canSendMessage;

  /// Whether the current user can write in the channel.
  ///
  /// True when the channel isn't frozen, the user isn't banned, and the user
  /// is allowed to send messages.
  bool get canWrite => !isFrozen && !isBanned && canSendMessage;

  /// Whether the current user is allowed to attach files.
  final bool canUploadFile;

  /// Whether messages are allowed to contain links.
  final bool canSendLinks;

  /// Whether links in the text get a preview.
  ///
  /// True when links are allowed and the channel has link previews turned
  /// on.
  final bool canPreviewLinks;

  /// Whether the current user is allowed to send polls.
  ///
  /// The channel must have polls turned on.
  final bool canSendPoll;

  /// Whether the current user is allowed to share their location.
  ///
  /// The channel must have location sharing turned on.
  final bool canShareLocation;

  /// Whether the current user is allowed to schedule messages to be sent
  /// later.
  final bool canScheduleMessage;

  /// How long slow mode makes the current user wait after each message.
  ///
  /// It is [Duration.zero] when slow mode is off, or the user is allowed to
  /// skip it.
  final Duration slowModeDuration;
}

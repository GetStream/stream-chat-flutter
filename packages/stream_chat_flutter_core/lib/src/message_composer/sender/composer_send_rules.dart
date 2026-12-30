/// @docImport '../stream_message_composer_controller.dart';
library;

import 'package:clock/clock.dart';
import 'package:meta/meta.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show findLinks;

import '../capabilities/composer_capabilities_tracker.dart';
import '../capabilities/composer_cooldown.dart';
import '../message_composer_value.dart';
import '../stream_message_composer_config.dart';
import 'message_composer_send_result.dart';

/// The rules a composer's message is checked against before it is sent.
///
/// Each check reads [capabilities] and [cooldown] as they are when it runs,
/// and changes nothing. It covers new messages, edits, scheduled messages
/// and polls.
@internal
final class ComposerSendRules {
  /// Creates the rules for messages sent to [channel].
  ///
  /// Messages are sent to the thread of [parentId] when given.
  ComposerSendRules({
    required this.channel,
    required this.capabilities,
    required this.cooldown,
    required this.config,
    this.parentId,
  });

  /// The channel that messages are sent to.
  final Channel channel;

  /// What the current user is allowed to do in [channel].
  final ComposerCapabilitiesTracker capabilities;

  /// The time left before slow mode allows the next message.
  final ComposerCooldown cooldown;

  /// The settings whose validator a message is checked against.
  final StreamMessageComposerConfig config;

  /// The id of the thread's parent message, or `null` for the channel.
  final String? parentId;

  /// Returns the reason [StreamMessageComposerController.sendMessage] would
  /// block [value], or `null` if it wouldn't.
  ///
  /// It is [SendBlockedReason.unavailable] while a message is being edited.
  SendBlockedReason? sendMessageBlockedReason(MessageComposerValue value) {
    if (value.mode is! ComposingMode) return .unavailable;
    return _newMessageBlockedReason(value);
  }

  /// Returns the reason [StreamMessageComposerController.updateMessage] would
  /// block [value], or `null` if it wouldn't.
  ///
  /// It is [SendBlockedReason.unavailable] unless a message in the channel is
  /// being edited. An edit of a stored message skips the checks for the right
  /// to send, slow mode and the location; an edit of a message that was never
  /// stored is checked as a new message.
  SendBlockedReason? updateMessageBlockedReason(MessageComposerValue value) {
    if (value.mode is! EditingMode) return .unavailable;
    if (value.editTarget == null) return _newMessageBlockedReason(value);
    if (_accessBlockedReason() case final reason?) return reason;
    return _messageContentBlockedReason(value, checkLocation: false);
  }

  /// Returns the reason [StreamMessageComposerController.sendPoll] would block
  /// a poll, or `null` if it wouldn't.
  ///
  /// It is [SendBlockedReason.unavailable] while editing, in a thread, or
  /// when polls are turned off, and [SendBlockedReason.noPermission] when the
  /// user isn't allowed to send one.
  SendBlockedReason? sendPollBlockedReason(MessageComposerValue value) {
    if (value.mode is! ComposingMode) return .unavailable;
    // A thread reply can't contain a poll.
    if (parentId != null) return .unavailable;
    if (_accessBlockedReason() case final reason?) return reason;
    final can = capabilities.value;
    if (!can.canSendPoll) {
      final pollsOn = channel.state != null && (channel.config?.polls ?? false);
      return pollsOn ? .noPermission : .unavailable;
    }
    if (!can.canSendMessage) return .noPermission;
    if (_isSlowModeActive) return .slowModeActive;
    return null;
  }

  /// Returns the reason [value] can't be scheduled, or `null` if it can.
  ///
  /// It is [SendBlockedReason.unavailable] while a message is being edited. A
  /// live location must last a minute past [scheduledAt], or past now when
  /// it is `null`.
  SendBlockedReason? scheduleMessageBlockedReason(
    MessageComposerValue value, {
    DateTime? scheduledAt,
  }) {
    if (value.mode is! ComposingMode) return .unavailable;
    return _scheduleBlockedReason(value, scheduledAt: scheduledAt);
  }

  /// Returns the reason saving the scheduled message edit in [value] would be
  /// blocked, or `null` if it wouldn't.
  ///
  /// It is [SendBlockedReason.unavailable] unless a pending scheduled message
  /// is being edited. The edit is checked at the scheduled message's time.
  SendBlockedReason? updateScheduledMessageBlockedReason(
    MessageComposerValue value,
  ) {
    final mode = value.mode;
    if (mode is! ScheduledEditingMode) return .unavailable;
    final scheduled = mode.scheduledMessage;
    return _scheduleBlockedReason(value, scheduledAt: scheduled.scheduledAt);
  }

  /// Returns the reason moving the scheduled message edited in [value] would
  /// be blocked, or `null` if it wouldn't.
  ///
  /// It is [SendBlockedReason.unavailable] unless a pending scheduled message
  /// is being edited. The edited content isn't checked.
  SendBlockedReason? rescheduleMessageBlockedReason(MessageComposerValue value) {
    final mode = value.mode;
    if (mode is! ScheduledEditingMode) return .unavailable;
    if (_accessBlockedReason() case final reason?) return reason;
    return _scheduleRightBlockedReason();
  }

  // The first failing check is the reason: access, the right to send, slow
  // mode, a typed command, then the content.
  SendBlockedReason? _newMessageBlockedReason(MessageComposerValue value) {
    if (_accessBlockedReason() case final reason?) return reason;
    if (!capabilities.value.canSendMessage) return .noPermission;
    if (_isSlowModeActive) return .slowModeActive;
    if (_hasBlockedTypedCommand(value)) return .commandNotAllowed;
    return _messageContentBlockedReason(value);
  }

  // Whether a new message starts with a typed (not selected) command it can't
  // use, such as a moderation one while quoting. An edit sent as a new message
  // isn't checked.
  bool _hasBlockedTypedCommand(MessageComposerValue value) {
    if (value.mode is! ComposingMode) return false;
    final command = _typedCommand(value.text);
    if (command == null) return false;
    return value.commandBlockedReason(command) != null;
  }

  static final _whitespace = RegExp(r'\s');

  // The channel's command that [text] starts with, or `null` if none.
  Command? _typedCommand(String text) {
    if (!text.startsWith('/')) return null;
    final name = text.substring(1).split(_whitespace).first;
    final commands = channel.config?.commands ?? const [];
    return commands.where((it) => it.name == name).firstOrNull;
  }

  // The first failing check is the reason: access, the right to schedule,
  // commands, the content (with its location checked at [scheduledAt]), then a
  // quote of a deleted message.
  SendBlockedReason? _scheduleBlockedReason(
    MessageComposerValue value, {
    DateTime? scheduledAt,
  }) {
    if (_accessBlockedReason() case final reason?) return reason;
    if (_scheduleRightBlockedReason() case final reason?) return reason;
    if (value.command != null) return .commandNotSchedulable;
    final message = value.toMessage(parentId: parentId);
    if (ScheduledMessageRules.isCommand(message, channel)) return .commandNotSchedulable;
    if (_messageContentBlockedReason(value, scheduledAt: scheduledAt) case final reason?) {
      return reason;
    }
    if (ScheduledMessageRules.quotesDeletedMessage(message, channel)) {
      return .quotedMessageDeleted;
    }
    return null;
  }

  SendBlockedReason? _accessBlockedReason() {
    final can = capabilities.value;
    if (can.isFrozen) return .frozen;
    if (can.isBanned) return .banned;
    return null;
  }

  SendBlockedReason? _scheduleRightBlockedReason() {
    final can = capabilities.value;
    if (!can.canSendMessage) return .noPermission;
    if (!can.canScheduleMessage) return .noPermission;
    return null;
  }

  bool get _isSlowModeActive => cooldown.value > Duration.zero;

  // The first failing check is the reason: content, location, the app's
  // validator, links, then files.
  SendBlockedReason? _messageContentBlockedReason(
    MessageComposerValue value, {
    bool checkLocation = true,
    DateTime? scheduledAt,
  }) {
    final can = capabilities.value;
    if (!value.hasContent) return .empty;

    final location = value.sharedLocation;
    if (checkLocation && location != null) {
      if (!can.canShareLocation) return .unavailable;
      if (_endsTooSoon(location, scheduledAt)) return .invalid;
    }

    final details = MessageComposerValidationDetails(value: value);
    if (config.validator?.call(details) case final reason?) return reason;

    final hasLink = findLinks(value.text).isNotEmpty;
    if (!can.canSendLinks && hasLink) return .linksNotAllowed;
    // Files selected before the channel was created, which may not allow them.
    if (!can.canUploadFile && value.attachments.any(_notUploaded)) {
      return .filesNotAllowed;
    }
    return null;
  }

  static const _minLiveLocation = Duration(minutes: 1);

  // A live location must last past the time the message is sent.
  bool _endsTooSoon(Location location, DateTime? scheduledAt) {
    final endAt = location.endAt;
    if (endAt == null) return false;
    final earliestEnd = (scheduledAt ?? clock.now()).add(_minLiveLocation);
    return endAt.isBefore(earliestEnd);
  }

  static bool _notUploaded(Attachment it) => it.file != null && !it.uploadState.isSuccess;
}

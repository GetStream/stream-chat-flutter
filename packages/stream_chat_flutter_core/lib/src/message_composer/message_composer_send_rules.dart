import 'package:meta/meta.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show findLinks, runSafelySync;

import '../stream_poll_controller.dart';
import 'message_composer_capabilities.dart';
import 'message_composer_cooldown.dart';
import 'message_composer_send_result.dart';
import 'message_composer_value.dart';
import 'stream_message_composer_config.dart';

/// Decides why a composer's message cannot be sent, scheduled or sent as a
/// poll.
///
/// Each check reads [capabilities] and [cooldown] as they are when it runs,
/// and changes nothing.
@internal
class ComposerSendRules {
  /// Creates the send rules of a composer on [channel], as [config] says.
  ///
  /// It checks for the thread of [parentId] when given, and reports a
  /// validator that throws to [onError].
  ComposerSendRules(
    this.channel,
    this.capabilities,
    this.cooldown,
    this.config, {
    this.parentId,
    this.onError,
  });

  /// The channel messages are sent to.
  final Channel channel;

  /// What the current user may do in [channel].
  final ComposerCapabilities capabilities;

  /// The wait slow mode puts before the next message.
  final ComposerCooldown cooldown;

  /// The validator and poll rules a message is checked against.
  final StreamMessageComposerConfig config;

  /// The id of the message whose thread messages are sent to, if any.
  final String? parentId;

  /// Called with what failed and the error, when the validator throws.
  final void Function(String, Object, StackTrace?)? onError;

  /// Why [value] cannot be sent now, or `null` if it can.
  SendBlockedReason? sendBlockedReason(MessageComposerValue value) {
    final isEdit = value.editTarget != null;
    return _channelBlockedReason(isEdit: isEdit) ?? _contentBlockedReason(value);
  }

  /// Why [value] cannot be scheduled, or `null` if it can.
  ///
  /// A live location is checked against [sentAt], when the message is sent,
  /// or else now.
  SendBlockedReason? scheduleBlockedReason(
    MessageComposerValue value, {
    DateTime? sentAt,
  }) {
    final capabilities = this.capabilities.value;
    if (capabilities.isFrozen) return SendBlockedReason.frozen;
    if (capabilities.isBanned) return SendBlockedReason.banned;
    if (!capabilities.canSendMessage || !capabilities.canScheduleMessage) {
      return SendBlockedReason.noPermission;
    }
    final mode = value.mode;
    if (mode is EditingMode) return SendBlockedReason.unavailable;
    if (value.command != null) return SendBlockedReason.commandNotAllowed;
    final message = value.toMessage(parentId: parentId);
    if (ScheduledMessageRules.isCommand(message, channel)) {
      return SendBlockedReason.commandNotAllowed;
    }
    if (_messageBlockedReason(value, sentAt: sentAt) case final reason?) return reason;
    // A message scheduled again leaves a deleted quote out instead.
    if (mode is ScheduledEditingMode && mode.needsNewTime) return null;
    if (ScheduledMessageRules.quotesDeletedMessage(message, channel)) {
      return SendBlockedReason.quotedMessageDeleted;
    }
    return null;
  }

  /// Why [poll] cannot be sent now, or `null` if it can.
  ///
  /// A poll cannot be sent while [isEditing].
  SendBlockedReason? pollBlockedReason(
    Poll poll, {
    required bool isEditing,
  }) {
    // A thread reply cannot carry a poll.
    if (parentId != null || isEditing) return SendBlockedReason.unavailable;
    if (!capabilities.value.canSendPoll) {
      // Polls turned on, but not allowed for the current user.
      final pollsOn = _channelExists && (channel.config?.polls ?? false);
      return pollsOn ? SendBlockedReason.noPermission : SendBlockedReason.unavailable;
    }
    if (_channelBlockedReason(isEdit: false) case final reason?) return reason;
    if (!_meetsPollConfig(poll)) return SendBlockedReason.invalid;
    return null;
  }

  bool get _channelExists => channel.state != null;

  SendBlockedReason? _channelBlockedReason({required bool isEdit}) {
    final capabilities = this.capabilities.value;
    if (capabilities.isFrozen) return SendBlockedReason.frozen;
    if (capabilities.isBanned) return SendBlockedReason.banned;
    // An edit needs the right to update the message instead, which
    // _contentBlockedReason checks.
    if (!capabilities.canSendMessage && !isEdit) return SendBlockedReason.noPermission;
    if (!isEdit && cooldown.value > Duration.zero) return SendBlockedReason.slowModeActive;
    return null;
  }

  SendBlockedReason? _contentBlockedReason(MessageComposerValue value) {
    if (_messageBlockedReason(value) case final reason?) return reason;
    if (value.editTarget case final edited? when !_canUpdate(edited)) {
      return SendBlockedReason.noPermission;
    }
    return null;
  }

  // A message scheduled is checked as of [sentAt], when it is sent; any
  // other as of now.
  SendBlockedReason? _messageBlockedReason(
    MessageComposerValue value, {
    DateTime? sentAt,
  }) {
    if (!value.hasContent) return SendBlockedReason.empty;
    if (_stagedBlockedReason(value, sentAt: sentAt) case final reason?) return reason;
    if (_validatorBlockedReason(value) case final reason?) return reason;
    final capabilities = this.capabilities.value;
    final hasLink = findLinks(value.text).isNotEmpty;
    if (!capabilities.canSendLinks && hasLink) {
      return SendBlockedReason.linksNotAllowed;
    }
    // Files picked before the channel was created, which may forbid them.
    bool notUploaded(Attachment it) => it.file != null && !it.uploadState.isSuccess;
    if (!capabilities.canUploadFile && value.attachments.any(notUploaded)) {
      return SendBlockedReason.filesNotAllowed;
    }
    return null;
  }

  // An edit of a sent message keeps its location, so it is not checked
  // again. A live location must last past the time the message is sent.
  SendBlockedReason? _stagedBlockedReason(
    MessageComposerValue value, {
    DateTime? sentAt,
  }) {
    if (value.mode is EditingMode) return null;
    if (value.sharedLocation case final location?) {
      if (!capabilities.value.canShareLocation) return SendBlockedReason.unavailable;
      final earliestEnd = (sentAt ?? DateTime.now()).add(_minLiveLocation);
      if (location.endAt case final endAt? when endAt.isBefore(earliestEnd)) {
        return SendBlockedReason.invalid;
      }
    }
    return null;
  }

  static const _minLiveLocation = Duration(minutes: 1);

  bool _meetsPollConfig(Poll poll) {
    final controller = StreamPollController(poll: poll, config: config.pollConfig);
    try {
      return controller.validate();
    } finally {
      controller.dispose();
    }
  }

  // The validator is the app's code, which may throw; a message it fails on
  // is invalid.
  SendBlockedReason? _validatorBlockedReason(MessageComposerValue value) {
    final validator = config.validator;
    if (validator == null) return null;
    final details = MessageComposerValidationDetails(value: value);
    return runSafelySync(() => validator(details)).getOrElse((error, stackTrace) {
      onError?.call('The message validator failed', error, stackTrace);
      return SendBlockedReason.invalid;
    });
  }

  bool _canUpdate(Message edited) {
    if (!_channelExists || channel.canUpdateAnyMessage) return true;
    final userId = channel.client.state.currentUser?.id;
    final isOwn = userId != null && edited.user?.id == userId;
    return channel.canUpdateOwnMessage && isOwn;
  }
}

/// @docImport 'stream_message_composer_controller.dart';
library;

import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show ListExtensions, findLinks;

import 'attachments/stream_attachment_validator.dart';
import 'stream_mention.dart';

part 'message_composer_value.freezed.dart';

/// The message being written in a composer.
///
/// It holds everything that goes into the message, including the text.
/// [toMessage] builds the message from it.
///
/// See also:
///
///  * [StreamMessageComposerController.value], which holds the current
///    value.
@freezed
final class MessageComposerValue with _$MessageComposerValue {
  /// Creates the value of a composer, by default an empty new message.
  const MessageComposerValue({
    this.id,
    this.text = '',
    this.quotedMessage,
    this.command,
    this.beforeCommand,
    this.mode = const ComposingMode(),
    this.attachments = const [],
    this.mentions = const [],
    this.linkPreview,
    this.skipLinkPreview = false,
    this.sharedLocation,
    this.alsoSendToChannel = false,
    this.custom = const {},
  });

  /// Creates a value from [message] (such as a message being edited, or a
  /// saved draft).
  ///
  /// It has the id of [message], and quotes [quotedMessage] if given. The link
  /// preview is kept separate from the other attachments; only the first link
  /// preview is kept.
  factory MessageComposerValue.fromMessage(
    Message message, {
    Message? quotedMessage,
    bool alsoSendToChannel = false,
  }) {
    final (previews, attachments) = message.attachments.partition(
      (it) => it.ogScrapeUrl != null,
    );
    return MessageComposerValue(
      id: message.id,
      text: message.text ?? '',
      quotedMessage: quotedMessage,
      attachments: attachments,
      linkPreview: previews.firstOrNull,
      sharedLocation: message.sharedLocation,
      mentions: [
        ...message.mentionedUsers.map((it) => StreamUserMention(user: it)),
        ...?message.mentionedRoles?.map((it) => StreamRoleMention(role: it)),
        ...?message.mentionedGroups?.map(
          (it) => StreamGroupMention(userGroup: it),
        ),
        if (message.mentionedHere ?? false) const StreamHereMention(),
        if (message.mentionedChannel ?? false) const StreamChannelMention(),
      ],
      alsoSendToChannel: alsoSendToChannel,
      custom: message.custom,
    );
  }

  /// The id of the message, or `null` if none was given.
  ///
  /// A composer controller gives every new message an id and keeps it while
  /// the message is being written, so [toMessage] returns the same id each
  /// time. An edit is sent with the id of the message being edited.
  final String? id;

  /// The text of the message.
  final String text;

  /// The message being replied to, or `null` when not replying.
  final Message? quotedMessage;

  /// The slash command set for the message (such as `/giphy`), or `null`.
  final Command? command;

  /// The message as it was before [command] was set.
  ///
  /// It is restored when the command is cleared.
  final MessageComposerValue? beforeCommand;

  /// The composer's mode: writing a new message, or editing one.
  final MessageComposerMode mode;

  /// The message being edited, or `null` when writing a new one.
  Message? get messageBeingEdited => switch (mode) {
    EditingMode(:final messageBeingEdited) => messageBeingEdited,
    ScheduledEditingMode(:final messageBeingEdited) => messageBeingEdited,
    _ => null,
  };

  /// The files, images and other attachments added to the message.
  ///
  /// The link preview is kept separately, in [linkPreview].
  final List<Attachment> attachments;

  /// The mentions selected so far, in the order they were selected.
  final List<StreamMention> mentions;

  /// The preview of the first link in the text, or `null` if none was found.
  ///
  /// It is set while typing, and cleared when the link is removed or the
  /// preview is dismissed.
  final Attachment? linkPreview;

  /// Whether the message is sent without a link preview.
  ///
  /// It is set when the user dismisses the preview, and no link preview is
  /// loaded until the first link in the text changes.
  final bool skipLinkPreview;

  /// The location shared in the message, or `null` if there is none.
  ///
  /// A live location lasts until its [Location.endAt].
  final Location? sharedLocation;

  /// Whether a thread reply is also shown in the channel.
  ///
  /// Only has an effect in a thread.
  final bool alsoSendToChannel;

  /// The app's custom fields sent with the message.
  ///
  /// An edit starts with the custom fields of the message being edited, and
  /// they follow that message's updates until they are changed here.
  final Map<String, Object?> custom;

  /// Whether there is something to send.
  ///
  /// That means text, attachments, a location, or an edit of a poll.
  bool get hasContent {
    if (text.trim().isNotEmpty) return true;
    if (attachments.isNotEmpty) return true;
    if (sharedLocation != null) return true;
    return messageBeingEdited?.pollId != null;
  }

  /// Builds the message this value describes, ready to be sent.
  ///
  /// A new message goes to the thread of [parentId] if given, and is also
  /// shown in the channel when [alsoSendToChannel] is set. An edit stays
  /// where the original message is.
  ///
  /// Mentions whose `@` text is no longer in [text] are left out, and the
  /// [linkPreview] is added as an attachment. For an edit, it returns the
  /// original message with the changes applied; its poll and
  /// [sharedLocation] stay as they are.
  Message toMessage({
    String? parentId,
  }) {
    final allAttachments = [...attachments, ?linkPreview];
    final mentionedUsers = [
      for (final it in mentions.whereType<StreamUserMention>()) it.user,
    ];
    final mentionedRoles = [
      for (final it in mentions.whereType<StreamRoleMention>()) it.role,
    ];
    final mentionedGroups = [
      for (final it in mentions.whereType<StreamGroupMention>()) it.userGroup,
    ];
    final mentionsHere = mentions.any((it) => it is StreamHereMention);
    final mentionsChannel = mentions.any((it) => it is StreamChannelMention);

    final built = switch (mode) {
      EditingMode(:final messageBeingEdited) ||
      ScheduledEditingMode(:final messageBeingEdited) => messageBeingEdited.copyWith(
        text: text,
        attachments: allAttachments,
        mentionedUsers: mentionedUsers,
        mentionedRoles: mentionedRoles,
        mentionedGroups: mentionedGroups,
        mentionedHere: mentionsHere,
        mentionedChannel: mentionsChannel,
        custom: custom,
      ),
      _ => Message(
        id: id,
        text: text,
        command: command?.name,
        attachments: allAttachments,
        parentId: parentId,
        showInChannel: parentId != null && alsoSendToChannel ? true : null,
        quotedMessageId: quotedMessage?.id,
        quotedMessage: quotedMessage,
        mentionedUsers: mentionedUsers,
        mentionedRoles: mentionedRoles,
        mentionedGroups: mentionedGroups,
        mentionedHere: mentionsHere ? true : null,
        mentionedChannel: mentionsChannel ? true : null,
        sharedLocation: sharedLocation,
        custom: custom,
      ),
    };

    return built.removeMentionsIfNotIncluded();
  }
}

/// The mode of a composer: writing a new message, or editing one.
///
/// More modes may be added, so a `switch` over one needs a default case.
///
/// See also:
///
///  * [ComposingMode], which writes a new message.
///  * [EditingMode], which edits a message in the channel.
///  * [ScheduledEditingMode], which edits a scheduled message.
abstract final class MessageComposerMode {
  /// Creates a mode.
  const MessageComposerMode();
}

/// The mode for writing a new message.
@freezed
final class ComposingMode extends MessageComposerMode with _$ComposingMode {
  /// Creates a mode for writing a new message.
  const ComposingMode();
}

/// The mode for editing [messageBeingEdited], a message in the channel.
///
/// Sending replaces the message, including its quote.
@freezed
final class EditingMode extends MessageComposerMode with _$EditingMode {
  /// Creates a mode for editing [messageBeingEdited].
  ///
  /// [beforeEdit] is restored when the edit ends. The controller sets it, in
  /// [StreamMessageComposerController.edit].
  @internal
  const EditingMode(
    this.messageBeingEdited, {
    required this.beforeEdit,
  });

  /// The message being edited, as it is in the channel.
  final Message messageBeingEdited;

  /// The message that was being written before the edit, restored when the
  /// edit ends.
  final MessageComposerValue beforeEdit;
}

/// The mode for editing [scheduledMessage], a message not sent yet.
@freezed
final class ScheduledEditingMode extends MessageComposerMode with _$ScheduledEditingMode {
  /// Creates a mode for editing [scheduledMessage].
  ///
  /// [beforeEdit] is restored when the edit ends. The controller sets it, in
  /// [StreamMessageComposerController.editScheduled].
  @internal
  const ScheduledEditingMode(
    this.scheduledMessage, {
    required this.beforeEdit,
  });

  /// The scheduled message being edited.
  final ScheduledMessage scheduledMessage;

  /// The message that was being written before the edit, restored when the
  /// edit ends.
  final MessageComposerValue beforeEdit;

  /// The message inside [scheduledMessage], which is the one being edited.
  Message get messageBeingEdited => scheduledMessage.message;
}

/// Whether a scheduled message can still be edited.
@internal
extension ComposerScheduledMessage on ScheduledMessage {
  /// Whether the message failed to send, which means it can't be edited.
  ///
  /// A message where only an edit failed can still be edited.
  bool get sendFailed {
    if (status != ScheduledMessageStatus.failed) return false;
    return failure is! ScheduledMessageUpdatingFailed;
  }
}

/// The reason a slash command can't be used right now.
///
/// The message composer shows the text of an app's own reason to the user, so
/// write it as a sentence in their language.
///
/// See also:
///
///  * [StreamMessageComposerController.commandBlockedReason], which returns it.
extension type const CommandBlockedReason(String _) implements String {
  /// A message is being edited, and an edit can't use a command.
  static const editing = CommandBlockedReason('editing');

  /// The message quotes another one.
  ///
  /// Moderation commands can't be used with a quote.
  static const quoting = CommandBlockedReason('quoting');
}

/// A command that can't be used with the message being written.
///
/// Its [reason] says why.
///
/// See also:
///
///  * [StreamMessageComposerController.commandBlockedReason], which gives the
///    [reason].
final class CommandBlockedError implements Exception {
  /// Creates an error for a command blocked because of [reason].
  const CommandBlockedError(this.reason);

  /// Why the command can't be used.
  final CommandBlockedReason reason;

  @override
  String toString() => 'CommandBlockedError: $reason';
}

/// Starting and ending an edit, and reading its target.
@internal
extension ComposerValueEditing on MessageComposerValue {
  /// Starts editing [message], and sets aside the message being written.
  ///
  /// The quote and command are dropped; dropping the command first brings
  /// back the message set aside when it was set. Editing again during an
  /// edit keeps the message set aside before the first edit.
  MessageComposerValue withEdit(Message message) {
    final stash = _stashForEdit();
    final editing = EditingMode(message, beforeEdit: stash);
    return MessageComposerValue.fromMessage(message).copyWith(mode: editing);
  }

  /// Starts editing [scheduled].
  ///
  /// The message being written is set aside, the same as in [withEdit].
  MessageComposerValue withScheduledEdit(ScheduledMessage scheduled) {
    final stash = _stashForEdit();
    final editing = ScheduledEditingMode(scheduled, beforeEdit: stash);
    return MessageComposerValue.fromMessage(scheduled.message).copyWith(mode: editing);
  }

  MessageComposerValue _stashForEdit() {
    final before = withoutCommand();
    final stash = before.restored();

    assert(
      _isPlain(stash),
      'EditingMode.beforeEdit must not have a command or an edit of its own.',
    );

    return stash;
  }

  /// Ends the edit, and restores the message that was being written before
  /// it.
  MessageComposerValue withoutEdit() {
    if (mode is! ComposingMode) return restored();
    return this;
  }

  /// The stored message an edit replaces, or `null` for a new message.
  ///
  /// A message that was never stored (such as one bounced by moderation, or
  /// one that failed to send) is sent again as a new message when edited,
  /// under the rules for a new message.
  Message? get editTarget => switch (messageBeingEdited) {
    final edited? when _wasStored(edited) => edited,
    _ => null,
  };

  static bool _wasStored(Message message) {
    if (message.isBouncedWithError) return false;
    return message.remoteCreatedAt != null;
  }
}

/// Adding and removing the quote.
@internal
extension ComposerValueQuote on MessageComposerValue {
  /// Quotes [message], ending any edit first.
  ///
  /// A command that can't be used with a quote is dropped.
  MessageComposerValue withQuote(Message message) {
    final quoted = withoutEdit().copyWith(quotedMessage: message);
    final command = quoted.command;
    if (command == null) return quoted;
    if (quoted.commandBlockedReason(command) == null) return quoted;
    return quoted.withoutCommand();
  }

  /// Removes the quote.
  ///
  /// An edit has no quote of its own to remove, since its quote belongs to
  /// the message being edited.
  MessageComposerValue withoutQuote() {
    if (quotedMessage == null) return this;
    return copyWith(quotedMessage: null);
  }
}

/// Setting, clearing and checking a command.
@internal
extension ComposerValueCommand on MessageComposerValue {
  // Matches the `/query` typed to select a command. It isn't restored when
  // the command is cleared.
  static final _commandQueryPattern = RegExp(r'(^|\s)/\S*$');

  /// Sets [command], and sets aside the message being written.
  ///
  /// The message set aside leaves out the `/query` typed to select the
  /// command.
  ///
  /// Does nothing while editing, since an edit can't use a command. Setting
  /// another command keeps the message set aside before the first one.
  MessageComposerValue withCommand(Command command) {
    if (mode is! ComposingMode) return this;
    final withoutQuery = text.replaceFirstMapped(_commandQueryPattern, (match) => match[1]!);
    final before = beforeCommand ?? copyWith(text: withoutQuery, command: null);

    assert(
      _isPlain(before),
      'MessageComposerValue.beforeCommand must not have a command or an edit of its own.',
    );

    return MessageComposerValue(
      id: id,
      alsoSendToChannel: alsoSendToChannel,
      quotedMessage: quotedMessage,
      command: command,
      beforeCommand: before,
    );
  }

  /// Clears the command, and brings back the message set aside when it was
  /// set.
  ///
  /// A quote added while the command was set replaces the one set aside.
  MessageComposerValue withoutCommand() {
    if (command == null) return this;
    return (beforeCommand ?? this).copyWith(
      id: id,
      alsoSendToChannel: alsoSendToChannel,
      quotedMessage: quotedMessage,
      command: null,
      beforeCommand: null,
    );
  }

  /// Returns the reason [command] can't be used with this value, or `null`
  /// if it can.
  ///
  /// An edit can't use a command, and a reply can't use a moderation
  /// command.
  CommandBlockedReason? commandBlockedReason(Command command) {
    if (mode is! ComposingMode) return CommandBlockedReason.editing;
    if (quotedMessage != null && command.set == CommandSet.moderation) {
      return CommandBlockedReason.quoting;
    }
    return null;
  }
}

/// Adding and removing mentions.
@internal
extension ComposerValueMentions on MessageComposerValue {
  /// Adds [mention], unless it was already added.
  MessageComposerValue withMention(StreamMention mention) {
    final key = _keyOf(mention);
    if (mentions.any((it) => _keyOf(it) == key)) return this;
    return copyWith(mentions: [...mentions, mention]);
  }

  /// Removes [mention], keeping its text.
  MessageComposerValue withoutMention(StreamMention mention) {
    final key = _keyOf(mention);
    if (!mentions.any((it) => _keyOf(it) == key)) return this;
    return copyWith(mentions: [...mentions.where((it) => _keyOf(it) != key)]);
  }

  // Who [mention] notifies. Other details of a user or group (such as whether
  // the user is online) change on their own, so they don't count. A custom
  // mention type is compared with `==`.
  static Object _keyOf(StreamMention mention) => switch (mention) {
    StreamUserMention(:final user) => (StreamUserMention, user.id),
    StreamRoleMention(:final role) => (StreamRoleMention, role),
    StreamGroupMention(:final userGroup) => (StreamGroupMention, userGroup.id),
    _ => mention,
  };
}

/// Adding attachments and the link preview, within the limit.
@internal
extension ComposerValueAttachments on MessageComposerValue {
  /// The number of attachments the message is sent with.
  ///
  /// The link preview counts as one.
  int get attachmentCount => attachments.length + (linkPreview == null ? 0 : 1);

  /// Returns the [incoming] attachments this value doesn't have yet, with
  /// each id once.
  List<Attachment> newAttachmentsIn(List<Attachment> incoming) {
    final ids = {for (final it in attachments) it.id};
    return [...incoming.where((it) => ids.add(it.id))];
  }

  /// Returns this value with the [incoming] attachments that [validator]
  /// allows, and the validation result.
  ///
  /// An id already in this value is skipped, and all attachments are
  /// rejected while a command is set.
  (MessageComposerValue, AttachmentsResult) withAttachmentsAdded(
    List<Attachment> incoming,
    StreamAttachmentValidator validator,
  ) {
    final fresh = newAttachmentsIn(incoming);
    if (fresh.isEmpty) return (this, const AttachmentsResult());
    if (command != null) {
      const error = AttachmentNotAllowedWithCommandError();
      final refused = AttachmentsResult(
        rejected: [for (final it in fresh) RejectedAttachment(it, error)],
      );
      return (this, refused);
    }
    final result = validator.validate(fresh, alreadyAttached: attachmentCount);
    if (result.accepted.isEmpty) return (this, result);
    final added = copyWith(attachments: [...attachments, ...result.accepted]);
    return (added, result);
  }

  /// Returns this value with [text] as its text.
  ///
  /// A dismissed link preview stays dismissed until the first link in the text
  /// changes.
  MessageComposerValue withText(String text) {
    String? firstLinkIn(String source) => findLinks(source).firstOrNull?.text;

    final updated = copyWith(text: text);
    if (firstLinkIn(text) == firstLinkIn(this.text)) return updated;
    return updated.copyWith(skipLinkPreview: false);
  }

  /// Sets [preview] as the link preview, or removes it when `null`.
  ///
  /// No link preview is set when [validator] allows no more attachments,
  /// since a link preview is sent as an attachment.
  MessageComposerValue withLinkPreview(
    Attachment? preview, {
    required StreamAttachmentValidator validator,
  }) {
    if (preview == null) return copyWith(linkPreview: null);
    final result = validator.validate([preview], alreadyAttached: attachments.length);
    return copyWith(linkPreview: result.rejected.isEmpty ? preview : null);
  }
}

/// The message being written outside an edit or command, and when a draft
/// can be restored.
@internal
extension ComposerValueSending on MessageComposerValue {
  /// Returns the message being written, outside any edit or command.
  ///
  /// This is the message set aside when the edit or command started, or else
  /// this value.
  MessageComposerValue restored() => switch (mode) {
    EditingMode(:final beforeEdit) => beforeEdit,
    ScheduledEditingMode(:final beforeEdit) => beforeEdit,
    _ => beforeCommand ?? this,
  };

  /// Whether a restored draft can fill the composer holding this value.
  ///
  /// It can while a new message is being written and is empty: no text,
  /// attachments, location, quote or command.
  bool get isEmptyForDraft {
    if (mode is! ComposingMode) return false;
    if (quotedMessage != null || command != null) return false;
    return !hasContent;
  }
}

/// Keeping up with a quoted or edited message that changed elsewhere.
@internal
extension ComposerValueUpdates on MessageComposerValue {
  /// Returns this value with [updated] in place of the message with the same
  /// id.
  ///
  /// It replaces the quoted or edited message, including in the message set
  /// aside.
  MessageComposerValue withMessageUpdated(Message updated) {
    Message? patch(Message? message) {
      return message?.id == updated.id ? updated : message;
    }

    // Fields still unchanged from the edited message follow its update.
    final edited = mode is EditingMode ? messageBeingEdited : null;
    final isUpdated = edited?.id == updated.id;
    final isUnchanged = const DeepCollectionEquality().equals(custom, edited?.custom);
    final followsUpdate = isUpdated && isUnchanged;

    return copyWith(
      quotedMessage: patch(quotedMessage),
      custom: followsUpdate ? updated.custom : custom,
      mode: switch (mode) {
        EditingMode(:final messageBeingEdited, :final beforeEdit) => EditingMode(
          messageBeingEdited.id == updated.id ? updated : messageBeingEdited,
          beforeEdit: beforeEdit._withQuotePatched(patch),
        ),
        ScheduledEditingMode(:final scheduledMessage, :final beforeEdit) => ScheduledEditingMode(
          scheduledMessage,
          beforeEdit: beforeEdit._withQuotePatched(patch),
        ),
        final mode => mode,
      },
      beforeCommand: beforeCommand?._withQuotePatched(patch),
    );
  }

  /// Returns this value without the deleted message with [messageId].
  ///
  /// A quote of it is removed and an edit of it is canceled, including in the
  /// message set aside.
  MessageComposerValue withMessageDeleted(String messageId) {
    if (messageBeingEdited?.id == messageId) {
      return withoutEdit().withMessageDeleted(messageId);
    }
    Message? patch(Message? message) {
      return message?.id == messageId ? null : message;
    }

    return copyWith(
      quotedMessage: patch(quotedMessage),
      mode: switch (mode) {
        EditingMode(:final messageBeingEdited, :final beforeEdit) => EditingMode(
          messageBeingEdited,
          beforeEdit: beforeEdit._withQuotePatched(patch),
        ),
        ScheduledEditingMode(:final scheduledMessage, :final beforeEdit) => ScheduledEditingMode(
          scheduledMessage,
          beforeEdit: beforeEdit._withQuotePatched(patch),
        ),
        final mode => mode,
      },
      beforeCommand: beforeCommand?._withQuotePatched(patch),
    );
  }

  MessageComposerValue _withQuotePatched(
    Message? Function(Message? quoted) patch,
  ) {
    return copyWith(quotedMessage: patch(quotedMessage));
  }
}

// Whether [value] has no command, edit or message set aside of its own,
// which a message set aside must not have.
bool _isPlain(MessageComposerValue value) {
  if (value.command != null || value.beforeCommand != null) return false;
  return value.mode is ComposingMode;
}

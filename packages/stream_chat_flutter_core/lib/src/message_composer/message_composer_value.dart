import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show ListExtensions;

import 'stream_attachment_validator.dart';
import 'stream_mention.dart';

part 'message_composer_value.freezed.dart';

/// The message being written in a composer.
///
/// It holds everything that ends up in the message, its text included, and
/// [toMessage] builds the message from it.
///
/// See also:
///
///  * `StreamMessageComposerController.value`, which holds the current
///    value.
@freezed
final class MessageComposerValue with _$MessageComposerValue {
  /// Creates the value of a composer.
  ///
  /// By default, an empty new message.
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

  /// Creates the value of [message], such as one being edited or a saved draft.
  ///
  /// It has the id of [message] and quotes [quotedMessage] if given. Its link
  /// preview is kept apart from its other attachments; only the first is kept.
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
      custom: message.extraData,
    );
  }

  /// The id of the message, if one was given.
  ///
  /// A composer controller gives every new message an id and keeps it while
  /// the message is written, so [toMessage] gives the same id each time. An
  /// edit is sent with the id of the message being edited.
  @override
  final String? id;

  /// The text of the message.
  @override
  final String text;

  /// The message being replied to, or `null` when not replying.
  @override
  final Message? quotedMessage;

  /// The slash command the message runs, such as `/giphy`, or `null`.
  @override
  final Command? command;

  /// What was written before [command] was set.
  ///
  /// It is put back when the command is cleared.
  @override
  final MessageComposerValue? beforeCommand;

  /// Whether a new message is written, or a stored or scheduled one edited.
  @override
  final MessageComposerMode mode;

  /// The message being edited, or `null` when writing a new one.
  Message? get messageBeingEdited => switch (mode) {
    EditingMode(:final messageBeingEdited) => messageBeingEdited,
    ScheduledEditingMode(:final messageBeingEdited) => messageBeingEdited,
    ComposingMode() => null,
  };

  /// The files, images and other attachments added to the message.
  ///
  /// A link preview is kept apart, in [linkPreview].
  @override
  final List<Attachment> attachments;

  /// The mentions picked so far, in the order they were picked.
  @override
  final List<StreamMention> mentions;

  /// The preview of the first link in the text, if one was found.
  ///
  /// It is filled in while typing and cleared when the link is removed or
  /// the preview is dismissed.
  @override
  final Attachment? linkPreview;

  /// Whether the message goes without a link preview.
  ///
  /// It is set when the user dismisses the preview, and none is loaded until
  /// the text is cleared.
  @override
  final bool skipLinkPreview;

  /// The location shared in the message, if any.
  ///
  /// A live one lasts until its `endAt`.
  @override
  final Location? sharedLocation;

  /// Whether a thread reply is also shown in the channel.
  ///
  /// Only has an effect in a thread.
  @override
  final bool alsoSendToChannel;

  /// The app's own fields sent with the message.
  ///
  /// An edit keeps the original message's fields and adds these.
  @override
  final Map<String, Object?> custom;

  /// Whether there is something to send.
  ///
  /// That is text, attachments, a location, or an edit of a poll.
  bool get hasContent {
    return text.trim().isNotEmpty ||
        attachments.isNotEmpty ||
        sharedLocation != null ||
        messageBeingEdited?.pollId != null;
  }

  /// Builds the message this value describes, ready to be sent.
  ///
  /// A new message goes to the thread of [parentId] if given, also shown in
  /// the channel when [alsoSendToChannel] is set; an edit stays where the
  /// original is.
  ///
  /// Mentions whose `@` text is no longer in [text] are left out, and the
  /// [linkPreview] is one of its attachments. For an edit, it is the
  /// original message with the changes; its poll and [sharedLocation] stay
  /// as they are.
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
        extraData: {...messageBeingEdited.extraData, ...custom},
      ),
      ComposingMode() => Message(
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
        extraData: custom,
      ),
    };

    return built.removeMentionsIfNotIncluded();
  }
}

/// Whether a composer writes a new message or edits one.
///
/// More modes may be added, so a `switch` over one needs a default case.
///
/// See also:
///
///  * [ComposingMode], which writes a new message.
///  * [EditingMode], which changes a message already in the channel.
///  * [ScheduledEditingMode], which changes a scheduled message.
sealed class MessageComposerMode {
  /// Creates a mode.
  const MessageComposerMode();
}

/// A new message is being written.
@freezed
final class ComposingMode extends MessageComposerMode with _$ComposingMode {
  /// Creates a mode for writing a new message.
  const ComposingMode();
}

/// The stored [messageBeingEdited] is being changed.
///
/// Sending replaces it, quote included.
@freezed
final class EditingMode extends MessageComposerMode with _$EditingMode {
  /// Creates a mode for changing [messageBeingEdited].
  ///
  /// [beforeEdit] is put back when the edit ends.
  const EditingMode(
    this.messageBeingEdited, {
    required this.beforeEdit,
  });

  /// The message being changed, as it is in the channel.
  @override
  final Message messageBeingEdited;

  /// What was written before the edit, put back when it ends.
  @override
  final MessageComposerValue beforeEdit;
}

/// The [scheduledMessage] is being changed.
///
/// Sending saves it at its time, and scheduling at a new one, which one whose
/// send failed needs.
@freezed
final class ScheduledEditingMode extends MessageComposerMode with _$ScheduledEditingMode {
  /// Creates a mode for changing [scheduledMessage].
  ///
  /// [messageBeingEdited] is its message as the composer shows it, and
  /// [beforeEdit] is put back when the edit ends.
  const ScheduledEditingMode(
    this.scheduledMessage, {
    required this.messageBeingEdited,
    required this.beforeEdit,
  });

  /// The scheduled message being changed.
  @override
  final ScheduledMessage scheduledMessage;

  /// Its message as the composer shows it, after the interceptors opened it.
  @override
  final Message messageBeingEdited;

  /// What was written before the edit, put back when it ends.
  @override
  final MessageComposerValue beforeEdit;

  /// Whether saving it needs a new time.
  ///
  /// It does once its send failed, which leaves it unchangeable, so it is
  /// scheduled again as a new one. One whose edit alone failed does not.
  bool get needsNewTime {
    if (scheduledMessage.status != ScheduledMessageStatus.failed) return false;
    return scheduledMessage.failure is! ScheduledMessageUpdatingFailed;
  }
}

/// Why a slash command cannot be used right now.
///
/// More reasons may be added, so a `switch` over one needs a default case.
///
/// See also:
///
///  * [StreamMessageComposerController.validateCommand], which returns it.
extension type const CommandBlockedReason(String _) implements String {
  /// A message is being edited, and an edit cannot run a command.
  static const editing = CommandBlockedReason('editing');

  /// The message quotes another one.
  ///
  /// Moderation commands cannot be combined with a quote.
  static const quoting = CommandBlockedReason('quoting');
}

/// Setting and clearing an edit, and reading its target.
@internal
extension ComposerValueEditing on MessageComposerValue {
  /// Starts editing [message], setting aside what is written.
  ///
  /// The quote and command are dropped, the command putting back what it set
  /// aside. Editing again during an edit keeps what was written before the
  /// first.
  MessageComposerValue withEdit(Message message) {
    final stash = _stashForEdit();
    final editing = EditingMode(message, beforeEdit: stash);
    return MessageComposerValue.fromMessage(message).copyWith(mode: editing);
  }

  /// Starts editing [scheduled], with its message as [opened].
  ///
  /// What is written is set aside as for [withEdit].
  MessageComposerValue withScheduledEdit(
    ScheduledMessage scheduled,
    Message opened,
  ) {
    final stash = _stashForEdit();
    final editing = ScheduledEditingMode(scheduled, messageBeingEdited: opened, beforeEdit: stash);
    return MessageComposerValue.fromMessage(opened).copyWith(mode: editing);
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

  /// Stops editing, putting back what was written before.
  MessageComposerValue withoutEdit() {
    if (mode is! ComposingMode) return restored();
    return this;
  }

  /// The stored message an edit replaces, or `null` for a new message.
  ///
  /// A message that never reached the server, as one that moderation bounced
  /// or whose send failed, was never stored, so editing it sends it again as a
  /// new message, under a new message's rules.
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
  /// Quotes [message], after stopping an edit.
  ///
  /// A command that cannot run with a quote is dropped.
  MessageComposerValue withQuote(Message message) {
    final quoted = withoutEdit().copyWith(quotedMessage: message);
    final command = quoted.command;
    if (command == null) return quoted;
    if (quoted.commandBlockedReason(command) == null) return quoted;
    return quoted.withoutCommand();
  }

  /// Removes the quote.
  ///
  /// An edit has none of its own, as its quote belongs to the message being
  /// edited.
  MessageComposerValue withoutQuote() {
    if (quotedMessage == null) return this;
    return copyWith(quotedMessage: null);
  }
}

/// Setting, clearing and checking a command.
@internal
extension ComposerValueCommand on MessageComposerValue {
  // Matches the `/query` typed to pick a command, which is not put back when
  // the command is cleared.
  static final _commandQueryPattern = RegExp(r'(^|\s)/\S*$');

  /// Runs [command], setting aside what is written.
  ///
  /// What is set aside leaves out the `/query` typed to pick the command.
  ///
  /// Does nothing while editing, as an edit cannot run a command. Setting
  /// another command keeps what was written before the first.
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

  /// Stops running a command, putting back what was written before it.
  ///
  /// The quote picked while the command was set wins over the one before.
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

  /// Why [command] cannot be run with this value, or `null` if it can.
  ///
  /// An edit cannot run a command, and a reply cannot run a moderation
  /// command.
  CommandBlockedReason? commandBlockedReason(Command command) {
    if (mode is! ComposingMode) return CommandBlockedReason.editing;
    if (quotedMessage != null && command.set == CommandSet.moderation) {
      return CommandBlockedReason.quoting;
    }
    return null;
  }
}

/// Recording and dropping mentions.
@internal
extension ComposerValueMentions on MessageComposerValue {
  /// Records [mention], keeping one already recorded once.
  MessageComposerValue withMention(StreamMention mention) {
    final key = _keyOf(mention);
    if (mentions.any((it) => _keyOf(it) == key)) return this;
    return copyWith(mentions: [...mentions, mention]);
  }

  /// Drops [mention], keeping its text.
  MessageComposerValue withoutMention(StreamMention mention) {
    final key = _keyOf(mention);
    if (!mentions.any((it) => _keyOf(it) == key)) return this;
    return copyWith(mentions: [...mentions.where((it) => _keyOf(it) != key)]);
  }

  // Who [mention] notifies. A user's or group's other details, such as
  // whether the user is online, change by themselves, so they do not count.
  static Object _keyOf(StreamMention mention) => switch (mention) {
    StreamUserMention(:final user) => (StreamUserMention, user.id),
    StreamRoleMention(:final role) => (StreamRoleMention, role),
    StreamGroupMention(:final userGroup) => (StreamGroupMention, userGroup.id),
    _ => mention.runtimeType,
  };
}

/// Adding attachments and the link preview, within the limit.
@internal
extension ComposerValueAttachments on MessageComposerValue {
  /// How many attachments the message is sent with.
  ///
  /// Its link preview counts as one.
  int get attachmentCount => attachments.length + (linkPreview == null ? 0 : 1);

  /// The [incoming] attachments this value does not have yet, each id once.
  List<Attachment> newAttachmentsIn(List<Attachment> incoming) {
    final ids = {for (final it in attachments) it.id};
    return [...incoming.where((it) => ids.add(it.id))];
  }

  /// This value with the [incoming] attachments [validator] allows added.
  ///
  /// It returns the result too. An id already here is skipped.
  (MessageComposerValue, AttachmentsResult) withAttachmentsAdded(
    List<Attachment> incoming,
    StreamAttachmentValidator validator,
  ) {
    final fresh = newAttachmentsIn(incoming);
    if (fresh.isEmpty) return (this, const AttachmentsResult());
    final result = validator.validate(fresh, alreadyAttached: attachmentCount);
    if (result.accepted.isEmpty) return (this, result);
    final added = copyWith(attachments: [...attachments, ...result.accepted]);
    return (added, result);
  }

  /// This value with [text] written.
  ///
  /// Clearing the text lets a dismissed link preview come back.
  MessageComposerValue withText(String text) {
    final cleared = text.trim().isEmpty;
    return copyWith(text: text, skipLinkPreview: skipLinkPreview && !cleared);
  }

  /// Shows [preview] as the link preview, or none when `null`.
  ///
  /// None is shown either when [validator] allows no more attachments, as a
  /// preview is sent as one.
  MessageComposerValue withLinkPreview(
    Attachment? preview, {
    required StreamAttachmentValidator validator,
  }) {
    if (preview == null) return copyWith(linkPreview: null);
    final result = validator.validate([preview], alreadyAttached: attachments.length);
    return copyWith(linkPreview: result.rejected.isEmpty ? preview : null);
  }
}

/// What is written, and what the composer holds after a send.
@internal
extension ComposerValueSending on MessageComposerValue {
  /// What is being written apart from an edit or a command.
  ///
  /// It is what was set aside for one, or else this value.
  MessageComposerValue restored() => switch (mode) {
    EditingMode(:final beforeEdit) => beforeEdit,
    ScheduledEditingMode(:final beforeEdit) => beforeEdit,
    ComposingMode() => beforeCommand ?? this,
  };

  /// Whether a restored draft may fill the composer holding this value.
  ///
  /// It may while a new message is written with nothing in it: no text,
  /// attachments, location, quote or command.
  bool get isEmptyForDraft {
    if (mode is! ComposingMode) return false;
    if (quotedMessage != null || command != null) return false;
    return !restored().hasContent;
  }

  /// What the composer holds once this value is sent.
  ///
  /// It is what was written before an edit, or else an empty new message.
  MessageComposerValue afterSend() {
    if (mode is! ComposingMode) return restored();
    return const MessageComposerValue();
  }

  /// Whether this value holds the same writing as [other].
  ///
  /// Each value gets its own id, and a link preview loads by itself, so neither
  /// counts.
  bool hasSameWritingAs(MessageComposerValue other) {
    final writing = copyWith(id: null, linkPreview: null);
    return writing == other.copyWith(id: null, linkPreview: null);
  }
}

/// Keeping up with a quoted or edited message changed elsewhere.
@internal
extension ComposerValueUpdates on MessageComposerValue {
  /// This value with [updated] in place of the message with its id.
  ///
  /// It replaces the message it quotes or edits, what is set aside included.
  MessageComposerValue withMessageUpdated(Message updated) {
    Message? patch(Message? message) {
      return message?.id == updated.id ? updated : message;
    }

    return copyWith(
      quotedMessage: patch(quotedMessage),
      mode: switch (mode) {
        EditingMode(:final messageBeingEdited, :final beforeEdit) => EditingMode(
          messageBeingEdited.id == updated.id ? updated : messageBeingEdited,
          beforeEdit: beforeEdit._withQuotePatched(patch),
        ),
        final ScheduledEditingMode mode => mode.copyWith(
          beforeEdit: mode.beforeEdit._withQuotePatched(patch),
        ),
        final ComposingMode mode => mode,
      },
      beforeCommand: beforeCommand?._withQuotePatched(patch),
    );
  }

  /// This value without the message with [messageId], once deleted.
  ///
  /// Its quote is removed and its edit canceled, what is set aside included.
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
        final ScheduledEditingMode mode => mode.copyWith(
          beforeEdit: mode.beforeEdit._withQuotePatched(patch),
        ),
        final ComposingMode mode => mode,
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

// Whether [value] holds no command, edit or set-aside of its own, as what is
// set aside must.
bool _isPlain(MessageComposerValue value) {
  if (value.command != null || value.beforeCommand != null) return false;
  return value.mode is ComposingMode;
}

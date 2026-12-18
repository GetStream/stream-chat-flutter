/// @docImport 'autocomplete/stream_autocomplete_trigger.dart';
library;

import 'dart:async';

import 'package:flutter/foundation.dart' show ValueListenable, ValueNotifier;
import 'package:flutter/services.dart' show TextEditingValue, TextSelection;
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show ListExtensions;

import '../message_text_field_controller.dart';
import '../paged_value_notifier.dart' show DisposeAwareValueNotifier;
import '../value_listenable_select.dart';
import 'attachments/stream_attachment_validator.dart';
import 'autocomplete/composer_autocomplete_tracker.dart';
import 'autocomplete/stream_autocomplete_value.dart';
import 'capabilities/composer_capabilities_tracker.dart';
import 'capabilities/composer_cooldown.dart';
import 'capabilities/message_composer_capabilities.dart';
import 'drafts/composer_draft_tracker.dart';
import 'link_preview/composer_link_preview_tracker.dart';
import 'message_composer_value.dart';
import 'sender/composer_send_rules.dart';
import 'sender/composer_sender.dart';
import 'sender/message_composer_send_result.dart';
import 'stream_mention.dart';
import 'stream_message_composer_config.dart';

/// A controller for the message being written to a channel or thread.
///
/// The draft is restored into an empty composer, saved when [updateDraft] is
/// called, and deleted when a message is sent. `StreamMessageComposer` saves
/// it when the composer is removed. Whoever creates the controller must
/// dispose it.
///
/// ```dart
/// final composer = StreamMessageComposerController(channel: channel);
///
/// TextField(controller: composer.textEditingController);
/// ListenableBuilder(
///   listenable: composer,
///   builder: (context, _) => IconButton(
///     onPressed: composer.canSend ? composer.sendMessage : null,
///     icon: const Icon(Icons.send),
///   ),
/// );
/// ```
///
/// See also:
///
///  * [MessageComposerValue], which is the message being written.
///  * [StreamMessageComposerConfig], which holds the settings it uses.
final class StreamMessageComposerController extends ValueNotifier<MessageComposerValue> with DisposeAwareValueNotifier {
  /// Creates a controller for [channel], or for the thread of [parentId].
  ///
  /// It starts with [value], such as the value of another controller.
  /// Without a [config], it uses the default [StreamMessageComposerConfig],
  /// not the settings the app shares across its composers.
  ///
  /// Text in [textEditingController] that matches a pattern in
  /// [textPatternStyle] gets that pattern's style.
  factory StreamMessageComposerController({
    required Channel channel,
    String? parentId,
    StreamMessageComposerConfig config = const StreamMessageComposerConfig(),
    MessageComposerValue value = const MessageComposerValue(),
    Map<RegExp, TextStyleBuilder>? textPatternStyle,
  }) {
    assert(
      config.autocompleteTriggers.map((it) => it.character).toSet().length == config.autocompleteTriggers.length,
      'Each of StreamMessageComposerConfig.autocompleteTriggers needs its own character.',
    );
    final capabilities = ComposerCapabilitiesTracker(channel, parentId: parentId);
    final cooldown = ComposerCooldown(channel, capabilities);
    final rules = ComposerSendRules(
      channel: channel,
      capabilities: capabilities,
      cooldown: cooldown,
      config: config,
      parentId: parentId,
    );

    return StreamMessageComposerController._(
      channel: channel,
      parentId: parentId,
      config: config,
      value: value.copyWith(id: value.id ?? _newMessageId()),
      textEditingController: .fromValue(_textEditingValueOf(value), textPatternStyle: textPatternStyle),
      capabilities: capabilities,
      cooldown: cooldown,
      linkPreviewTracker: .new(channel, capabilities, config: config.linkPreviews),
      draftTracker: .new(channel, config, parentId: parentId),
      rules: rules,
      sender: .new(channel, parentId: parentId),
    );
  }

  StreamMessageComposerController._({
    required this.channel,
    required this.parentId,
    required this.config,
    required MessageComposerValue value,
    required this.textEditingController,
    required this._capabilities,
    required this._cooldown,
    required this._linkPreviewTracker,
    required this._draftTracker,
    required this._rules,
    required this._sender,
  }) : super(value) {
    // Registered first, so the text field is up to date before any other
    // listener runs.
    addListener(_syncTextField);
    textEditingController.addListener(_handleTextChanged);
    // Created after the text listener, so a search reads the updated value.
    _suggestions = ComposerAutocompleteTracker(
      controller: this,
      triggers: config.autocompleteTriggers,
    );
    _linkPreviewTracker.addListener(_applyLinkPreview);
    addListener(_updateLinkPreview);
    _updateLinkPreview();
    _draftTracker.addListener(_applyRestoredDraft);
    _channelEventSubscription = channel.on().listen(_handleChannelEvent);
    // Last, because tracking a channel that exists restores its draft, which
    // sets the value.
    if (channel.state != null) {
      _startChannelTrackingIfReady();
    } else {
      // A channel's first successful init adds it to the client's channels,
      // even after an earlier attempt failed.
      _channelCreatedSubscription = channel.client.state.channelsStream
          .where((_) => channel.state != null)
          .take(1)
          .listen((_) => _startChannelTrackingIfReady());
    }
  }

  StreamSubscription<Object?>? _channelCreatedSubscription;

  StreamSubscription<Event>? _channelEventSubscription;

  /// The channel that messages are sent to.
  final Channel channel;

  /// The id of the thread's parent message, or `null` for the channel.
  final String? parentId;

  /// The settings this controller uses.
  final StreamMessageComposerConfig config;

  /// The controller for the composer's text field.
  ///
  /// Its text always matches the text of [value]: typing updates [value], and
  /// setting [value] updates the text.
  final MessageTextFieldController textEditingController;

  final ComposerLinkPreviewTracker _linkPreviewTracker;
  final ComposerDraftTracker _draftTracker;

  final ComposerSendRules _rules;
  final ComposerSender _sender;

  /// The message being written.
  ///
  /// It notifies listeners on every keystroke; to listen to only one part of
  /// it, consider [ValueListenableSelect.select]. Setting it updates
  /// [textEditingController], and a value without an id is given a new one.
  @override
  set value(MessageComposerValue newValue) {
    super.value = switch (newValue.id) {
      null => newValue.copyWith(id: _newMessageId()),
      _ => newValue,
    };
  }

  static TextEditingValue _textEditingValueOf(MessageComposerValue value) {
    final text = value.text;
    return TextEditingValue(
      text: text,
      selection: .collapsed(offset: text.length),
    );
  }

  void _syncTextField() {
    if (text == value.text) return;
    // Text set through the value isn't typed, so it doesn't open suggestions.
    _suggestions.ignoreText(value.text);
    textEditingValue = _textEditingValueOf(value);
  }

  void _handleTextChanged() {
    final text = this.text;
    if (disposed || text == value.text) return;
    value = value.withText(text);
    _sendTypingEvent(text);
  }

  void _updateLinkPreview() => _linkPreviewTracker.update(value);

  // A restored draft is applied only to an empty composer.
  void _applyRestoredDraft() {
    final restored = _draftTracker.restored;
    if (restored == null) return;
    if (!value.isEmptyForDraft) return _draftTracker.decline();
    value = restored;
  }

  void _applyLinkPreview() {
    final preview = _linkPreviewTracker.preview;
    final validator = resolveAttachmentValidator();
    value = value.withLinkPreview(preview, validator: validator);
  }

  // Whether a typing event was sent since the last message, so the channel
  // may be showing the current user as typing.
  var _typing = false;

  void _sendTypingEvent(String text) {
    if (!config.typingEventsEnabled || channel.state == null) return;
    // No typing events while editing a scheduled message, which isn't in the
    // channel yet.
    if (value.mode is ScheduledEditingMode) return;
    if (text.trim().isEmpty) return;
    channel.keyStroke(parentId).ignore();
    _typing = true;
  }

  /// The current text.
  ///
  /// A shorthand for the text of [textEditingController]. Setting it replaces
  /// the text, the same as setting `TextEditingController.text`.
  String get text => textEditingController.text;
  set text(String value) => textEditingController.text = value;

  /// The selection in the text field.
  ///
  /// A shorthand for the selection of [textEditingController].
  TextSelection get selection => textEditingController.selection;
  set selection(TextSelection value) => textEditingController.selection = value;

  /// The text, selection and composing range of the text field.
  ///
  /// A shorthand for the value of [textEditingController]. The composer's
  /// [value] holds only the text.
  TextEditingValue get textEditingValue => textEditingController.value;
  set textEditingValue(TextEditingValue value) => textEditingController.value = value;

  /// What the current user is allowed to send in the channel.
  ///
  /// It changes only when the channel does, so it notifies far less often
  /// than [value].
  ValueListenable<MessageComposerCapabilities> get capabilities => _capabilities;
  final ComposerCapabilitiesTracker _capabilities;

  /// The reason the message can't be sent right now, or `null` if it can.
  ///
  /// A new message is sent with [sendMessage], an edit with [updateMessage],
  /// and an edit of a scheduled message with [updateScheduledMessage]. Slow
  /// mode doesn't block an edit of a stored or scheduled message.
  SendBlockedReason? get sendBlockedReason {
    final sending = value;
    return switch (sending.mode) {
      ComposingMode() => _rules.sendMessageBlockedReason(sending),
      EditingMode() => _rules.updateMessageBlockedReason(sending),
      ScheduledEditingMode() => _rules.updateScheduledMessageBlockedReason(sending),
      _ => SendBlockedReason.unavailable,
    };
  }

  /// Whether the message being written can be sent right now.
  ///
  /// See [sendBlockedReason] for which method sends it. It can become true
  /// when [cooldown] ends, without this controller notifying.
  bool get canSend => sendBlockedReason == null;

  /// Whether slow mode is making the current user wait to send the next
  /// message.
  bool get isSlowModeActive => _cooldown.value > Duration.zero;

  /// Whether slow mode is blocking the message being written.
  ///
  /// True while [isSlowModeActive] for a new message, or for an edit of a
  /// message that was never stored (such as a bounced message, or one that
  /// failed to send). Unlike [sendBlockedReason], it ignores every other
  /// reason a send can be blocked. It can become false when [cooldown] ends,
  /// without this controller notifying.
  bool get isHeldBySlowMode {
    if (!isSlowModeActive) return false;
    return switch (value.mode) {
      ComposingMode() => true,
      EditingMode() => value.editTarget == null,
      _ => false,
    };
  }

  /// The message being written, notifying only when something other than its
  /// text changes.
  ///
  /// Such changes include the attachments, the quote, or an edit. Its value is
  /// always the current [value], text included.
  late final ValueListenable<MessageComposerValue> content = select(
    (value) => value,
    equals: (previous, next) => previous._equalsIgnoringText(next),
  );

  /// The time left before slow mode allows the next message, or
  /// [Duration.zero] when there is no wait.
  ValueListenable<Duration> get cooldown => _cooldown;
  final ComposerCooldown _cooldown;

  /// Whether a thread reply is also shown in the channel.
  ///
  /// Only has an effect in a thread. It resets to false after a message is
  /// sent.
  bool get alsoSendToChannel => value.alsoSendToChannel;
  set alsoSendToChannel(bool alsoSend) => value = value.copyWith(alsoSendToChannel: alsoSend);

  /// Adds [mention] to the mentions sent with the message.
  ///
  /// Adding the same mention twice has no effect. Code that writes a mention
  /// into the text (such as an autocomplete) adds it here.
  void addMention(StreamMention mention) => value = value.withMention(mention);

  /// Removes [mention] from the mentions sent with the message.
  ///
  /// A mention whose text was deleted is dropped on send anyway, so this is
  /// only needed to drop a mention but keep its text.
  void removeMention(StreamMention mention) => value = value.withoutMention(mention);

  /// Starts a reply that quotes [message].
  ///
  /// Quoting while editing cancels the edit, like [cancelEdit]. A moderation
  /// command can't be used with a quote, so an active one is cleared, like
  /// [clearCommand].
  void quote(Message message) => value = value.withQuote(message);

  /// Removes the quote, keeping the text and any command.
  ///
  /// Does nothing while editing, where the quote belongs to the message
  /// being edited.
  void clearQuote() => value = value.withoutQuote();

  /// Sets [command] (such as `/giphy`) for the message being written.
  ///
  /// The message being written is set aside without the typed `/name`, and
  /// comes back when [clearCommand] is called.
  ///
  /// Returns `null` if the command was set, or the reason it couldn't be (see
  /// [commandBlockedReason]).
  CommandBlockedReason? setCommand(Command command) {
    final reason = commandBlockedReason(command);
    if (reason != null) return reason;
    value = value.withCommand(command);
    return null;
  }

  /// Removes the command from the message being written.
  ///
  /// The message as it was before the command was set comes back.
  void clearCommand() => value = value.withoutCommand();

  /// Returns the reason [command] can't be used with the message being
  /// written, or `null` if it can.
  CommandBlockedReason? commandBlockedReason(Command command) => value.commandBlockedReason(command);

  /// The open autocomplete query and its suggestions, or `null` when none are
  /// open.
  ///
  /// It is `null` while no trigger is typed, and after [dismissSuggestions]
  /// until the text changes. It tracks the first of
  /// [StreamMessageComposerConfig.autocompleteTriggers] typed at the cursor.
  ///
  /// Unlike [value], it doesn't notify for text typed outside a trigger. It
  /// doesn't depend on focus.
  ValueListenable<StreamAutocompleteValue<Object>?> get suggestions => _suggestions;
  late final ComposerAutocompleteTracker _suggestions;

  /// Selects [option] from the open suggestions.
  ///
  /// It hands [option] to the open trigger's
  /// [StreamAutocompleteTrigger.select], which decides what selecting it does,
  /// including whether the suggestions close. Does nothing when no
  /// suggestions are open or [option] isn't one of their options.
  ///
  /// See also:
  ///
  ///  * [acceptSuggestion], which a trigger calls to write the selected
  ///    option.
  void selectSuggestion(Object option) {
    final current = _suggestions.value;
    if (current == null || !current.options.contains(option)) return;
    current.trigger.select(option, this);
  }

  /// Replaces the open query with [text], and closes the suggestions.
  ///
  /// Meant for a trigger's [StreamAutocompleteTrigger.select], to write the
  /// selected option's text. To select an option, consider
  /// [selectSuggestion].
  ///
  /// A space is added after [text] unless one is already there, and the
  /// cursor moves after it. If [keepTrigger] is false, the trigger character
  /// is replaced too. Does nothing when no suggestions are open or [text] is
  /// empty.
  void acceptSuggestion(String text, {bool keepTrigger = true}) {
    _suggestions.accept(text, keepTrigger: keepTrigger);
  }

  /// Closes the suggestions until the text changes.
  ///
  /// Moving the cursor alone doesn't reopen them.
  void dismissSuggestions() => _suggestions.dismiss();

  /// Searches the open query again right away.
  ///
  /// The options stay selectable during the search, the error is cleared,
  /// and the results of earlier searches are ignored. Does nothing when the
  /// suggestions are closed or this controller is disposed.
  void refreshSuggestions() => _suggestions.refresh();

  /// Whether a sent or scheduled message is being edited.
  bool get isEditing => value.mode is! ComposingMode;

  /// Starts editing [message].
  ///
  /// The message being written is set aside, and comes back when the edit is
  /// canceled or sent.
  void edit(Message message) => value = value.withEdit(message);

  /// Cancels the edit, and restores the message that was being written
  /// before it.
  ///
  /// Does nothing when no message is being edited.
  void cancelEdit() => value = value.withoutEdit();

  /// Clears the composer, including the quote and any command.
  ///
  /// During an edit, the edit continues with an empty message. Otherwise the
  /// next message written is a new one, and the copies of the removed files
  /// are deleted.
  void clear() {
    if (isEditing) {
      value = MessageComposerValue(id: value.id, mode: value.mode, custom: value.custom);
      return;
    }
    final dropped = [...value.attachments, ...?value.beforeCommand?.attachments];
    _startNewMessage();
    _deleteAttachmentCopies(dropped);
  }

  // Starts a new message. The file copies of the previous message are kept,
  // since a send may still be uploading them.
  void _startNewMessage() => value = const MessageComposerValue();

  /// Removes the link preview, so the message is sent without one.
  ///
  /// No other link preview is loaded for this message until its text is
  /// cleared.
  void dismissLinkPreview() {
    value = value.copyWith(linkPreview: null, skipLinkPreview: true);
  }

  /// Shows [preview] as the link preview, and returns whether it is shown.
  ///
  /// The preview stays only while the text contains the link in its
  /// [Attachment.ogScrapeUrl]. It isn't shown when the message has no room
  /// for another attachment.
  bool setLinkPreview(Attachment preview) {
    final validator = resolveAttachmentValidator();
    value = value.withLinkPreview(preview, validator: validator);
    return value.linkPreview != null;
  }

  /// Shares [location] in the message, live until [until] if given.
  ///
  /// A live location is updated from the device with the id
  /// [createdByDeviceId].
  ///
  /// Does nothing while editing.
  void shareLocation(
    LocationCoordinate location, {
    DateTime? until,
    String? createdByDeviceId,
  }) {
    if (isEditing) return;
    final shared = Location(
      latitude: location.latitude,
      longitude: location.longitude,
      endAt: until,
      createdByDeviceId: createdByDeviceId,
    );
    value = value.copyWith(sharedLocation: shared);
  }

  /// Removes the location from the message.
  void removeSharedLocation() => value = value.copyWith(sharedLocation: null);

  /// Adds [attachment] if it passes the attachment rules.
  Future<AttachmentsResult> addAttachment(Attachment attachment) => addAttachments([attachment]);

  /// Adds the [attachments] that the upload rules allow, and returns which
  /// were added.
  ///
  /// All are rejected while a command is set, or when the current user can't
  /// upload files. Otherwise they are checked by [resolveAttachmentValidator],
  /// skipping ids already in the message. With a
  /// [StreamMessageComposerConfig.fileStore], each file is copied first so it
  /// stays readable until it is uploaded.
  ///
  /// If a copy throws, the error is rethrown and none of [attachments] are
  /// added.
  Future<AttachmentsResult> addAttachments(List<Attachment> attachments) async {
    final fresh = value.newAttachmentsIn(attachments);
    if (fresh.isEmpty) return const AttachmentsResult();
    if (value.command != null) {
      return _rejectAll(fresh, const AttachmentNotAllowedWithCommandError());
    }
    if (!_capabilities.value.canUploadFile) {
      return _rejectAll(fresh, const AttachmentUploadNotAllowedError());
    }

    // Checked before copying, so a file the upload rules reject is never copied.
    final validator = resolveAttachmentValidator();
    final checked = validator.validate(fresh, alreadyAttached: value.attachmentCount);
    final allowed = checked.accepted;
    final copies = await _copyAttachmentFiles(allowed);
    if (disposed) {
      _deleteAttachmentCopies(copies);
      return const AttachmentsResult();
    }

    // Checked again: the message may have changed while the files were
    // copied, and a copy has its real size, which the attachment given may not.
    final (added, result) = value.withAttachmentsAdded(copies, validator);
    value = added;
    final refused = result.rejected.map((it) => it.attachment);
    _deleteAttachmentCopies(refused);
    return AttachmentsResult(
      accepted: result.accepted,
      rejected: [...checked.rejected, ...result.rejected],
    );
  }

  static AttachmentsResult _rejectAll(
    List<Attachment> attachments,
    StreamAttachmentValidationError error,
  ) {
    return AttachmentsResult(
      rejected: [for (final it in attachments) RejectedAttachment(it, error)],
    );
  }

  /// Returns the validator that [addAttachments] checks against.
  ///
  /// This is [StreamMessageComposerConfig.attachmentValidator] when it is
  /// set, or else a validator with the app's current upload rules.
  StreamAttachmentValidator resolveAttachmentValidator() {
    final custom = config.attachmentValidator;
    if (custom != null) return custom;

    return StreamAttachmentValidator.fromAppSettings(channel.client.appSettings);
  }

  /// Removes the attachments with [ids], and the copies of their files.
  ///
  /// An id that matches no attachment in the message is ignored.
  void removeAttachments(Iterable<String> ids) {
    final removed = ids.toSet();
    final (gone, kept) = value.attachments.partition(
      (it) => removed.contains(it.id),
    );
    value = value.copyWith(attachments: kept);
    _deleteAttachmentCopies(gone);
  }

  /// Removes the attachment with [id], and the copy of its file.
  void removeAttachment(String id) => removeAttachments([id]);

  // Copies the files of [attachments] that aren't uploaded yet.
  Future<List<Attachment>> _copyAttachmentFiles(List<Attachment> attachments) async {
    final store = config.fileStore;
    if (store == null) return attachments;

    Future<Attachment> copyOne(Attachment attachment) async {
      final file = attachment.file;
      if (file == null || attachment.uploadState.isSuccess) return attachment;
      final copy = await store.copy(attachment.id, file);
      return attachment.copyWith(file: copy);
    }

    // If one copy fails, the copies already made are deleted, since nothing
    // will add them.
    return Future.wait(
      attachments.map(copyOne),
      cleanUp: (copy) => _deleteAttachmentCopies([copy]),
    );
  }

  // Deletes the copies of the files of [attachments], without waiting.
  void _deleteAttachmentCopies(Iterable<Attachment> attachments) {
    final store = config.fileStore;
    if (store == null) return;

    for (final attachment in attachments) {
      if (attachment.file == null) continue;
      unawaited(store.delete(attachment.id));
    }
  }

  /// Sends the message being written, and clears the composer right away.
  ///
  /// The send is blocked while a message is being edited, and when
  /// [sendBlockedReason] isn't `null`; the composer is then left as it is. A
  /// send that fails, including failing to create the channel, ends as a
  /// [SendFailed]. If the channel couldn't be created, the message is
  /// restored, unless something new was written in the meantime.
  ///
  /// If [skipPush] is true, the message is sent without a push notification.
  Future<MessageComposerSendResult> sendMessage({
    bool skipPush = false,
  }) async {
    final sending = value;

    final reason = _rules.sendMessageBlockedReason(sending);
    if (reason != null) return SendBlocked(reason);

    _startNewMessage();
    _discardDraft();
    _typing = false;

    final result = await _sender.sendMessage(sending, skipPush: skipPush);

    _startChannelTrackingIfReady();
    _putBackIfChannelNotCreated(sending, result);

    return result;
  }

  // Restores [sending] after a send whose channel couldn't be created. If the
  // composer is disposed or holds something new, the copies of its files are
  // deleted instead, since nothing will send them.
  void _putBackIfChannelNotCreated(
    MessageComposerValue sending,
    MessageComposerSendResult result,
  ) {
    if (result is! SendFailed || channel.state != null) return;
    if (disposed || !value.isEmptyForDraft) {
      final dropped = [...sending.attachments, ...?sending.beforeCommand?.attachments];
      return _deleteAttachmentCopies(dropped);
    }
    value = sending;
  }

  /// Saves the edit of a sent message, and ends the edit right away.
  ///
  /// The message that was being written before the edit is restored. A
  /// message that was never stored (such as a bounced message, or one that
  /// failed to send) is sent again as a new message instead.
  ///
  /// The update is blocked unless a sent message is being edited, and when
  /// [sendBlockedReason] isn't `null`; the edit then continues. A failed
  /// update ends as a [SendFailed].
  ///
  /// If [skipPush] is true, the message is updated without a push
  /// notification.
  Future<MessageComposerSendResult> updateMessage({
    bool skipPush = false,
  }) async {
    final sending = value;

    final reason = _rules.updateMessageBlockedReason(sending);
    if (reason != null) return SendBlocked(reason);

    // The draft still holds the message from before the edit, so it is kept.
    value = sending.withoutEdit();
    _typing = false;

    final result = await _sender.updateMessage(sending, skipPush: skipPush);

    _startChannelTrackingIfReady();

    return result;
  }

  /// Creates [poll] and sends it in a message of its own.
  ///
  /// The message being written is left as it is, and isn't checked.
  ///
  /// The poll is blocked with [SendBlockedReason.unavailable] while editing,
  /// in a thread, and when polls are turned off, and with
  /// [SendBlockedReason.noPermission] when they are on but the current user
  /// isn't allowed to send them. A frozen channel, a ban, a missing right
  /// to send, and slow mode then block it the same way they block
  /// [sendMessage].
  Future<MessageComposerSendResult> sendPoll(Poll poll) async {
    final reason = _rules.sendPollBlockedReason(value);
    if (reason != null) return SendBlocked(reason);

    final result = await _sender.sendPoll(poll);

    _startChannelTrackingIfReady();

    return result;
  }

  /// Schedules the message being written to be sent at [scheduledAt].
  ///
  /// It is blocked when [scheduleBlockedReason] isn't `null`, with a live
  /// location checked against [scheduledAt]; otherwise the composer is
  /// cleared right away. If the channel couldn't be created, the message is
  /// restored, unless something new was written in the meantime.
  ///
  /// If [skipPush] is true, the message is sent without a push notification.
  Future<MessageComposerSendResult> scheduleMessage({
    required DateTime scheduledAt,
    bool skipPush = false,
  }) async {
    final sending = value;

    final reason = _rules.scheduleMessageBlockedReason(
      sending,
      scheduledAt: scheduledAt,
    );
    if (reason != null) return SendBlocked(reason);

    _startNewMessage();
    _discardDraft();
    _typing = false;

    final result = await _sender.scheduleMessage(
      sending,
      scheduledAt: scheduledAt,
      skipPush: skipPush,
    );

    _startChannelTrackingIfReady();
    _putBackIfChannelNotCreated(sending, result);

    return result;
  }

  /// Saves the edited content of a scheduled message, keeping its time.
  ///
  /// It is blocked unless a pending scheduled message is being edited (as
  /// after [editScheduled]), and when [sendBlockedReason] isn't `null`; the
  /// edit then continues. Otherwise the edit ends right away, even if the
  /// save fails.
  Future<MessageComposerSendResult> updateScheduledMessage() async {
    final sending = value;

    final reason = _rules.updateScheduledMessageBlockedReason(sending);
    if (reason != null) return SendBlocked(reason);

    value = sending.withoutEdit();

    final result = await _sender.updateScheduledMessage(sending);

    _startChannelTrackingIfReady();

    return result;
  }

  /// Moves the scheduled message being edited to [scheduledAt].
  ///
  /// The edited content isn't saved, and the edit continues at the new time;
  /// [updateScheduledMessage] saves it. It is blocked unless a pending
  /// scheduled message is being edited, and in a frozen channel, for a
  /// banned user, or without the right to schedule.
  Future<MessageComposerSendResult> rescheduleMessage({
    required DateTime scheduledAt,
  }) async {
    final sending = value;

    final reason = _rules.rescheduleMessageBlockedReason(sending);
    if (reason != null) return SendBlocked(reason);

    final result = await _sender.rescheduleMessage(sending, scheduledAt: scheduledAt);

    _startChannelTrackingIfReady();
    if (result case SendScheduled(:final scheduledMessage)) _followRescheduled(scheduledMessage);

    return result;
  }

  // Moves the edit of a rescheduled message to its new time, if the edit is
  // still open.
  void _followRescheduled(ScheduledMessage rescheduled) {
    final mode = value.mode;
    if (mode is! ScheduledEditingMode) return;
    if (mode.scheduledMessage.id != rescheduled.id) return;
    value = value.copyWith(mode: mode.copyWith(scheduledMessage: rescheduled));
  }

  /// Returns the reason [scheduleMessage] can't schedule the message being
  /// written right now, or `null` if it can.
  ///
  /// It checks everything [sendMessage] checks except slow mode, plus the
  /// right to schedule. Commands, quotes of deleted messages and edits can't
  /// be scheduled. A live location is checked against [scheduledAt], or
  /// against now if it isn't given.
  SendBlockedReason? scheduleBlockedReason({
    DateTime? scheduledAt,
  }) {
    return _rules.scheduleMessageBlockedReason(
      value,
      scheduledAt: scheduledAt,
    );
  }

  /// Whether [scheduleMessage] can schedule the message being written right
  /// now.
  ///
  /// A live location is checked against [scheduledAt], or against now if it
  /// isn't given.
  bool canSchedule({
    DateTime? scheduledAt,
  }) {
    return scheduleBlockedReason(scheduledAt: scheduledAt) == null;
  }

  /// Whether a scheduled message is being edited.
  bool get isEditingScheduled => value.mode is ScheduledEditingMode;

  /// Starts editing [scheduledMessage].
  ///
  /// The message being written is set aside, and comes back when the edit is
  /// canceled or saved by [updateScheduledMessage]. Drafts are left alone,
  /// and no typing events are sent.
  ///
  /// Does nothing for a scheduled message that failed to send, since it
  /// can't be edited.
  void editScheduled(ScheduledMessage scheduledMessage) {
    if (scheduledMessage.sendFailed) return;
    value = value.withScheduledEdit(scheduledMessage);
  }

  // Deletes the draft when a message is sent; a failure is only logged.
  void _discardDraft() => _draftTracker.discardInBackground();

  /// Saves the message being written as the draft.
  ///
  /// This is the only way this controller saves the draft; [dispose] doesn't.
  ///
  /// When [value] has no text and no uploaded attachments, it deletes the
  /// draft, but only if this composer showed or saved it.
  Future<Result<void>> updateDraft() => _draftTracker.save(value);

  // Starts tracking the channel's capabilities, slow mode and draft, if the
  // channel exists. A second call, or a call after dispose, does nothing.
  void _startChannelTrackingIfReady() {
    final state = channel.state;
    if (disposed || state == null) return;

    _capabilities.start();
    _cooldown.start();
    _draftTracker.start();
  }

  void _handleChannelEvent(Event event) {
    // The channel isn't created yet, so no event belongs to it.
    if (channel.cid == null) return;
    if (event.type == EventType.messageUpdated) return _handleMessageUpdated(event);
    if (event.type == EventType.messageDeleted) return _handleMessageDeleted(event);
  }

  void _handleMessageUpdated(Event event) {
    final updated = event.message;
    if (updated == null) return;
    value = value.withMessageUpdated(updated);
  }

  void _handleMessageDeleted(Event event) {
    final deletedId = event.message?.id;
    if (deletedId == null) return;
    value = value.withMessageDeleted(deletedId);
  }

  static String _newMessageId() => const Uuid().v4();

  /// Stops the typing indicator, and releases this controller.
  ///
  /// It doesn't save the draft; consider calling [updateDraft] first. Called
  /// by whoever created the controller. A send already in progress still
  /// completes.
  @override
  void dispose() {
    if (disposed) return;
    if (_typing && channel.state != null) channel.stopTyping(parentId).ignore();
    unawaited(_channelEventSubscription?.cancel());
    unawaited(_channelCreatedSubscription?.cancel());
    _suggestions.dispose();
    _linkPreviewTracker.dispose();
    _draftTracker.dispose();
    _cooldown.dispose();
    textEditingController.dispose();
    _capabilities.dispose();
    super.dispose();
  }
}

extension on MessageComposerValue {
  bool _equalsIgnoringText(MessageComposerValue other) => copyWith(text: '') == other.copyWith(text: '');
}

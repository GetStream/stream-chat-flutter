import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart' show ValueListenable, ValueNotifier;
import 'package:flutter/services.dart' show TextEditingValue, TextSelection;
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show ListExtensions, runSafely;

import '../message_text_field_controller.dart';
import '../paged_value_notifier.dart' show DisposeAwareValueNotifier;
import '../value_listenable_select.dart';
import 'message_composer_capabilities.dart';
import 'message_composer_cooldown.dart';
import 'message_composer_draft_tracker.dart';
import 'message_composer_link_preview.dart';
import 'message_composer_send_result.dart';
import 'message_composer_sender.dart';
import 'message_composer_value.dart';
import 'stream_attachment_validator.dart';
import 'stream_mention.dart';
import 'stream_message_composer_config.dart';
import 'stream_message_composer_file_store.dart';
import 'stream_message_composer_interceptor.dart';

/// A controller for the message being written to a channel or thread.
///
/// It sends and edits the message, and follows its link preview, slow mode
/// and permissions. The draft is saved on [saveDraft] and [dispose], fills
/// the composer only while it is empty, and is deleted when a message is
/// sent. Whoever creates the controller disposes it.
///
/// An app may extend it to add behaviour; a subclass that overrides [dispose]
/// must call `super.dispose()`.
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
///  * [MessageComposerValue], the message being written.
///  * [StreamMessageComposerConfig], the hooks and settings it uses.
base class StreamMessageComposerController extends ValueNotifier<MessageComposerValue>
    with DisposeAwareValueNotifier<MessageComposerValue> {
  /// Creates a controller for [channel], or for the thread of [parentId].
  ///
  /// [value] seeds the composer, such as with what another controller held.
  /// Without [config], the controller uses the default
  /// [StreamMessageComposerConfig] rather than the settings an app shares
  /// across its composers, so the app's hooks, such as encryption, don't run.
  StreamMessageComposerController({
    required Channel channel,
    String? parentId,
    StreamMessageComposerConfig config = const StreamMessageComposerConfig(),
    MessageComposerValue value = const MessageComposerValue(),
    Map<RegExp, TextStyleBuilder>? textPatternStyle,
  }) : this._(
         channel: channel,
         parentId: parentId,
         config: config,
         value: value.copyWith(id: value.id ?? _newMessageId()),
         textPatternStyle: textPatternStyle,
         capabilities: ComposerCapabilities(channel, parentId: parentId),
       );

  StreamMessageComposerController._({
    required this.channel,
    required this.parentId,
    required this.config,
    required MessageComposerValue value,
    required Map<RegExp, TextStyleBuilder>? textPatternStyle,
    required ComposerCapabilities capabilities,
  }) : textEditingController = MessageTextFieldController.fromValue(
         _textEditingValueOf(value),
         textPatternStyle: textPatternStyle,
       ),
       _capabilities = capabilities,
       _cooldown = ComposerCooldown(channel, capabilities),
       _linkPreviewTracker = ComposerLinkPreviewTracker(
         channel,
         capabilities,
         config: config.linkPreviews,
       ),
       _draftTracker = ComposerDraftTracker(
         channel,
         config,
         parentId: parentId,
         onError: _logError,
       ),
       _content = ValueNotifier(value.copyWith(text: '')),
       super(value) {
    // The controller's own listeners come first, so the text field is in
    // step by the time any other listener is told.
    addListener(_syncTextField);
    addListener(_refreshContent);
    textEditingController.addListener(_handleTextChanged);
    _linkPreviewTracker.addListener(_showLinkPreview);
    addListener(_updateLinkPreview);
    _updateLinkPreview();
    _draftTracker.addListener(_showRestoredDraft);
    _channelEventSubscription = channel.on().listen(_handleEvent);
    // Last: a channel that exists restores its draft, which sets the value.
    if (channel.state != null) {
      _whenCreated();
    } else {
      channel.initialized.then((_) => _whenCreated(), onError: (_) {}).ignore();
    }
  }

  /// The channel messages are written to.
  final Channel channel;

  /// The id of the message whose thread messages are written to, if any.
  final String? parentId;

  /// The settings this controller uses.
  final StreamMessageComposerConfig config;

  /// The controller of the composer's `TextField`.
  ///
  /// Its text is the [value]'s text: typing changes the value, and setting
  /// the value changes the text.
  final MessageTextFieldController textEditingController;

  static const _logger = StreamLogger('SCh:Composer');

  final ComposerLinkPreviewTracker _linkPreviewTracker;
  final ComposerDraftTracker _draftTracker;

  late final _sender = ComposerSender(
    channel,
    _capabilities,
    _cooldown,
    config,
    parentId: parentId,
    onError: _logError,
  );

  /// The message being written.
  ///
  /// It notifies on every keystroke; [ValueListenableSelect.select] follows
  /// one part of it. Setting it updates [textEditingController], and a value
  /// without an id gets a new one.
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
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  void _syncTextField() {
    if (text == value.text) return;
    textEditingValue = _textEditingValueOf(value);
  }

  void _handleTextChanged() {
    final text = this.text;
    if (disposed || text == value.text) return;
    value = value.withText(text);
    _sendTypingEvent(text);
  }

  void _sendTypingEvent(String text) {
    if (!config.typingEventsEnabled || channel.state == null) return;
    // An edit of a scheduled message is not written in the channel now.
    if (value.mode is ScheduledEditingMode) return;
    if (text.trim().isEmpty) return;
    channel.keyStroke(parentId).ignore();
  }

  /// The text being written.
  ///
  /// Shorthand for the text of [textEditingController]. Setting it replaces
  /// the text, as `TextEditingController.text` does.
  String get text => textEditingController.text;
  set text(String value) => textEditingController.text = value;

  /// The selection of the text being written.
  ///
  /// Shorthand for the selection of [textEditingController].
  TextSelection get selection => textEditingController.selection;
  set selection(TextSelection value) => textEditingController.selection = value;

  /// The text, selection and composing range of the field.
  ///
  /// Shorthand for the value of [textEditingController]; the composer's own
  /// [value] holds only its text.
  TextEditingValue get textEditingValue => textEditingController.value;
  set textEditingValue(TextEditingValue value) => textEditingController.value = value;

  /// What the current user may write in the channel.
  ///
  /// Follows the channel only, so it changes far less often than [value].
  ValueListenable<MessageComposerCapabilities> get capabilities => _capabilities;
  final ComposerCapabilities _capabilities;

  /// Why [sendMessage] would not send what is written now.
  ///
  /// Returns `null` if it would.
  ///
  /// In the order [sendMessage] checks: a frozen channel, a ban, the right to
  /// send, slow mode, then what the message holds. An edit of a stored
  /// message needs the right to update it instead, and is not held back by
  /// slow mode.
  ///
  /// While a scheduled message is edited, it is [scheduleBlockedReason]. One
  /// whose send failed passes here, but [sendMessage] then reports
  /// [SendBlockedReason.rescheduleRequired].
  SendBlockedReason? get sendBlockedReason {
    // Its text is not in the composer yet.
    if (_editOpening) return SendBlockedReason.unavailable;
    if (value.mode is ScheduledEditingMode) return scheduleBlockedReason;
    return _sender.rules.sendBlockedReason(value);
  }

  /// Whether [sendMessage] would send what is written now.
  ///
  /// It can turn true when slow mode ends without this controller notifying,
  /// so listen to [cooldown] as well.
  bool get canSend => sendBlockedReason == null;

  /// Whether slow mode is waiting before the current user's next message.
  ///
  /// It changes without this controller notifying; listen to [cooldown].
  bool get isSlowModeActive => _cooldown.value > Duration.zero;

  /// The message being written, without its text.
  ///
  /// Notifies only when something other than the text changes, such as the
  /// attachments, the quote or an edit, so a part of the composer that does
  /// not show the text listens to this rather than to every keystroke. Its
  /// text is always empty; [text] has it.
  ValueListenable<MessageComposerValue> get content => _content;
  final ValueNotifier<MessageComposerValue> _content;

  void _refreshContent() => _content.value = value.copyWith(text: '');

  /// The wait before slow mode allows the next message.
  ///
  /// It is [Duration.zero] when there is none, and counts down every second.
  /// [canSend] and [isSlowModeActive] change when it ends without this
  /// controller notifying, so a send button listens to this as well.
  ValueListenable<Duration> get cooldown => _cooldown;
  final ComposerCooldown _cooldown;

  /// Whether a thread reply is also shown in the channel.
  ///
  /// Only has an effect in a thread. It goes back to false once a message is
  /// sent.
  bool get alsoSendToChannel => value.alsoSendToChannel;
  set alsoSendToChannel(bool alsoSend) => value = value.copyWith(alsoSendToChannel: alsoSend);

  /// Records [mention] so it is sent with the message.
  ///
  /// Recording the same mention twice has no effect. Whatever writes a
  /// mention into the text, such as an autocomplete, records it here.
  void addMention(StreamMention mention) => value = value.withMention(mention);

  /// Stops [mention] from being sent with the message.
  ///
  /// A mention whose text is deleted is dropped when the message is sent
  /// anyway, so this is only needed to drop a mention while keeping its text.
  void removeMention(StreamMention mention) => value = value.withoutMention(mention);

  /// Starts a reply that quotes [message].
  ///
  /// Quoting while editing cancels the edit, as [cancelEdit] does. A
  /// moderation command cannot be combined with a quote, so an active one is
  /// cleared, as [clearCommand] does.
  void quote(Message message) => value = value.withQuote(message);

  /// Removes the quote, keeping the text and any command.
  ///
  /// Does nothing while editing, where the quote belongs to the message
  /// being edited.
  void clearQuote() => value = value.withoutQuote();

  /// Makes the message run [command], such as `/giphy`.
  ///
  /// What was written is set aside, without the `/name` typed to pick it, and
  /// comes back on [clearCommand].
  ///
  /// Returns why [command] was not set, as [validateCommand] says, or `null`
  /// once it is.
  CommandBlockedReason? setCommand(Command command) {
    if (validateCommand(command) case final reason?) return reason;
    value = value.withCommand(command);
    return null;
  }

  /// Stops the message from running a command.
  ///
  /// What was written before the command was set is put back.
  void clearCommand() => value = value.withoutCommand();

  /// Why [command] cannot run with the message being written.
  ///
  /// Returns `null` if it can.
  CommandBlockedReason? validateCommand(Command command) => value.commandBlockedReason(command);

  /// Whether a message, sent or scheduled, is being changed.
  bool get isEditing => value.mode is! ComposingMode;

  // Counts edits and updates of the message being edited, so only the
  // latest one fills the composer.
  var _editCount = 0;

  // Whether the edit being started is still being opened.
  var _editOpening = false;

  /// Starts editing [message].
  ///
  /// What was being written is kept aside and comes back once the edit is
  /// canceled or sent.
  ///
  /// With [StreamMessageComposerConfig.interceptors], editing starts at once
  /// with no text, and the composer is filled with what their
  /// [StreamMessageComposerInterceptor.onStartEdit] returns, replacing what was
  /// typed meanwhile. If one throws, the edit is canceled. A later [edit] or
  /// [cancelEdit] wins.
  void edit(Message message) {
    _editCount += 1;
    final editCount = _editCount;
    if (config.interceptors.isEmpty) {
      value = value.withEdit(message);
      return;
    }
    value = value.withEdit(message).copyWith(text: '');
    _editOpening = true;
    _openEdit(message, editCount).ignore();
  }

  /// Stops editing, and puts back what was being written before [edit] or
  /// [editScheduled].
  ///
  /// Does nothing when no message is being edited.
  void cancelEdit() {
    _editCount += 1;
    _editOpening = false;
    value = value.withoutEdit();
  }

  Future<void> _openEdit(Message message, int editCount) async {
    final opened = await runSafely(() => _onStartEdit(message));
    if (disposed || editCount != _editCount) return;
    _editOpening = false;
    if (value.messageBeingEdited?.id != message.id) return;

    if (opened case Failure(:final error, :final stackTrace)) {
      _logError('Failed to open a message for editing', error, stackTrace);
      value = value.withoutEdit();
      return;
    }
    value = value.withEdit(opened.getOrThrow());
  }

  Future<Message> _onStartEdit(Message message) {
    return config.interceptors.entering(message, (interceptor, message) {
      final details = MessageComposerEditDetails(channel: channel, message: message);
      return interceptor.onStartEdit(details);
    });
  }

  /// Empties the composer.
  ///
  /// The quote and a command are dropped, along with what was set aside for
  /// the command. During an edit, the edit goes on with nothing written, and
  /// what was written before it comes back once it ends; only [cancelEdit] or
  /// a send ends it. Otherwise what is written next is a new message, with a
  /// new id.
  ///
  /// A saved draft is replaced or removed the next time the draft is saved.
  void clear() {
    if (isEditing) {
      value = MessageComposerValue(id: value.id, mode: value.mode);
      return;
    }
    value = const MessageComposerValue();
  }

  /// Removes the link preview, and sends the message without one.
  ///
  /// No other preview is loaded for this message until its text is cleared.
  void dismissLinkPreview() {
    value = value.copyWith(linkPreview: null, skipLinkPreview: true);
  }

  /// Shows [preview] as the link preview.
  ///
  /// It stays while its link is in the text; another link, or none, replaces
  /// it as usual. [dismissLinkPreview] removes it.
  ///
  /// A preview is sent as an attachment, so none is shown while the message
  /// has as many attachments as the attachment rules allow. Returns whether
  /// it is shown.
  bool setLinkPreview(Attachment preview) {
    final validator = resolveAttachmentValidator();
    value = value.withLinkPreview(preview, validator: validator);
    return value.linkPreview != null;
  }

  /// Shares [location] in the message.
  ///
  /// It is live until [until] if given, and comes from [createdByDeviceId],
  /// this device.
  ///
  /// A live location must end at least a minute after it is sent. Does
  /// nothing while editing, as an edit keeps the original's location.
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

  /// Adds the [attachments] the upload rules allow.
  ///
  /// Each is checked against [StreamMessageComposerConfig.attachmentValidator],
  /// or the app's upload settings when it is `null`, and all together against
  /// the attachment limit; past the limit, none are added. An id already in
  /// the message is skipped. Files upload when the message is sent.
  ///
  /// Their files are first copied with [StreamMessageComposerConfig.fileStore],
  /// if one is set, so they stay readable until they are uploaded. A rejected
  /// attachment keeps no copy, and one whose file cannot be copied is added
  /// as it is.
  Future<AttachmentsResult> addAttachments(List<Attachment> attachments) async {
    final fresh = value.newAttachmentsIn(attachments);
    if (fresh.isEmpty) return const AttachmentsResult();
    if (!_capabilities.value.canUploadFile) {
      const error = AttachmentUploadNotAllowedError();
      return AttachmentsResult(
        rejected: [for (final it in fresh) RejectedAttachment(it, error)],
      );
    }

    // Checked before copying, so a file the upload rules reject is never
    // copied.
    final validator = resolveAttachmentValidator();
    final checked = validator.validate(fresh, alreadyAttached: value.attachmentCount);
    final allowed = checked.accepted;
    final store = config.fileStore;
    final copies = await store?.copyAll(allowed, onError: _logError) ?? allowed;
    if (disposed) {
      store?.deleteAll(copies, onError: _logError);
      return const AttachmentsResult();
    }

    // Checked again: the message may have changed while the files were
    // copied, and a copy has its real size, which a picker may not give.
    final (added, result) = value.withAttachmentsAdded(copies, validator);
    value = added;
    final refused = result.rejected.map((it) => it.attachment);
    store?.deleteAll(refused, onError: _logError);
    return AttachmentsResult(
      accepted: result.accepted,
      rejected: [...checked.rejected, ...result.rejected],
    );
  }

  /// The validator [addAttachments] checks against.
  ///
  /// It is [StreamMessageComposerConfig.attachmentValidator] when given, or one
  /// with the upload rules in [settings], which default to the app's current
  /// ones.
  StreamAttachmentValidator resolveAttachmentValidator([AppSettings? settings]) {
    final custom = config.attachmentValidator;
    if (custom != null) return custom;

    final appSettings = settings ?? channel.client.appSettings;
    return StreamAttachmentValidator.fromAppSettings(appSettings);
  }

  /// Removes the attachments with [ids] from the message.
  ///
  /// The copies of their files are deleted too.
  ///
  /// An id the message has no attachment with is ignored.
  void removeAttachments(Iterable<String> ids) {
    final removed = ids.toSet();
    final (gone, kept) = value.attachments.partition(
      (it) => removed.contains(it.id),
    );
    value = value.copyWith(attachments: kept);
    config.fileStore?.deleteAll(gone, onError: _logError);
  }

  /// Removes the attachment with [id], and the copy of its file.
  void removeAttachment(String id) => removeAttachments([id]);

  /// Sends the message being written, emptying the composer at once.
  ///
  /// An edit updates the original message, and the composer gets back what
  /// was written before it. An edit of a bounced message is sent as a new
  /// one, or refused with [SendBlockedReason.editedMessageDeleted] if that
  /// message was deleted meanwhile.
  ///
  /// While a scheduled message is edited, the edit is saved at its time. One
  /// whose send failed is refused with
  /// [SendBlockedReason.rescheduleRequired], as only [scheduleMessage] can
  /// save it.
  ///
  /// When nothing reaches the channel, as when [capabilities], slow mode or
  /// [sendBlockedReason] stop it, an interceptor cancels it or the send fails,
  /// the content comes back, unless the composer was changed meanwhile. A
  /// save of a scheduled message that fails does not come back.
  ///
  /// Each interceptor's [StreamMessageComposerInterceptor.onSendResult] is told
  /// how it ended.
  Future<MessageComposerSendResult> sendMessage() async {
    final sending = value;
    final isEdit = sending.editTarget != null;
    final kind = switch (sending.mode) {
      ComposingMode() => MessageComposerSendKind.message,
      EditingMode() when isEdit => MessageComposerSendKind.edit,
      // An edit of a message that was never stored is sent as a new one.
      EditingMode() => MessageComposerSendKind.message,
      ScheduledEditingMode() => MessageComposerSendKind.scheduledEdit,
    };
    final result = kind == MessageComposerSendKind.scheduledEdit
        ? await _saveScheduled(sending)
        : await _sendMessage(sending, kind: kind);
    _sender.notifySendResult(kind, result);
    return result;
  }

  /// Schedules the message being written to be sent at [scheduledAt].
  ///
  /// It is checked with [scheduleBlockedReason], run through the interceptors
  /// and emptied from the composer as [sendMessage] does, and comes back if
  /// it is refused. The result is a [SendScheduled]. A [scheduledAt] that is
  /// not in the future is refused with a [SendFailed]; one that passes while
  /// the message is being scheduled may have it sent at once, as a
  /// [SendSucceeded].
  ///
  /// While a scheduled message is edited, the edit is saved at [scheduledAt]
  /// instead, and the draft is left alone. One whose send failed is scheduled
  /// again as a new message, without a quote of a deleted message, and the
  /// failed one is deleted once the new one is scheduled or sent.
  Future<MessageComposerSendResult> scheduleMessage(
    DateTime scheduledAt,
  ) async {
    final sending = value;
    if (sending.mode is ScheduledEditingMode) {
      const kind = MessageComposerSendKind.scheduledEdit;
      final result = await _saveScheduled(sending, scheduledAt: scheduledAt);
      _sender.notifySendResult(kind, result);
      return result;
    }

    const kind = MessageComposerSendKind.scheduledMessage;
    final result = await _schedule(sending, scheduledAt);
    _sender.notifySendResult(kind, result);
    return result;
  }

  /// Why [scheduleMessage] would not schedule what is written now.
  ///
  /// Returns `null` if it would. It checks the channel and the message as
  /// [sendMessage] does, except slow mode, and needs the right to schedule
  /// messages. An edit of a sent message, a command, or a quote of a deleted
  /// message cannot be scheduled.
  SendBlockedReason? get scheduleBlockedReason {
    return _sender.rules.scheduleBlockedReason(value);
  }

  /// Whether [scheduleMessage] would schedule what is written now.
  bool get canSchedule => scheduleBlockedReason == null;

  /// Whether a scheduled message is being changed.
  bool get isEditingScheduled => value.mode is ScheduledEditingMode;

  /// Starts editing [scheduledMessage].
  ///
  /// What was being written is kept aside and comes back once the edit is
  /// canceled or saved, and the interceptors open it as for [edit].
  ///
  /// [sendMessage] saves the edit at its time, and [scheduleMessage] at a new
  /// one, which one whose send failed needs. Either ends the edit at once,
  /// and it does not come back if saving fails. Drafts are left alone, and no
  /// typing events are sent.
  void editScheduled(ScheduledMessage scheduledMessage) {
    _editCount += 1;
    _editOpening = false;
    final editCount = _editCount;
    final editing = value.withScheduledEdit(scheduledMessage, scheduledMessage.message);
    if (config.interceptors.isEmpty) {
      value = editing;
      return;
    }
    value = editing.copyWith(text: '');
    _openScheduledEdit(scheduledMessage, editCount).ignore();
  }

  Future<void> _openScheduledEdit(
    ScheduledMessage scheduled,
    int editCount,
  ) async {
    final opened = await runSafely(() => _onStartEdit(scheduled.message));
    if (disposed || editCount != _editCount) return;
    if (value.mode is! ScheduledEditingMode) return;

    if (opened case Failure(:final error, :final stackTrace)) {
      _logError('Failed to open a scheduled message for editing', error, stackTrace);
      value = value.withoutEdit();
      return;
    }
    value = value.withScheduledEdit(scheduled, opened.getOrThrow());
  }

  Future<MessageComposerSendResult> _sendMessage(
    MessageComposerValue sending, {
    required MessageComposerSendKind kind,
  }) async {
    final edited = sending.messageBeingEdited;
    if (edited != null && _wasDeletedLocally(edited)) {
      value = sending.withoutEdit();
      return const SendBlocked(SendBlockedReason.editedMessageDeleted);
    }

    if (sendBlockedReason case final reason?) return SendBlocked(reason);

    return _sendOptimistically(sending, () {
      // An edit puts back what was written before it, which the saved draft
      // holds, so the draft stays.
      if (sending.mode is ComposingMode) _discardDraft();
      return _sender.sendMessage(sending, kind: kind);
    });
  }

  // Whether the bounced message being edited was deleted, checked as it is
  // sent so its edit is not sent as a new message; it is gone from the
  // channel's or its thread's messages once deleted.
  bool _wasDeletedLocally(Message edited) {
    if (!edited.isBouncedWithError) return false;
    final state = channel.state;
    if (state == null) return false;
    final messages = switch (edited.parentId) {
      final parentId? => state.threads[parentId] ?? const <Message>[],
      null => state.messages,
    };
    return messages.none((it) => it.id == edited.id);
  }

  Future<MessageComposerSendResult> _schedule(
    MessageComposerValue sending,
    DateTime scheduledAt,
  ) async {
    final reason = _sender.rules.scheduleBlockedReason(sending, sentAt: scheduledAt);
    if (reason != null) return SendBlocked(reason);

    return _sendOptimistically(sending, () {
      _discardDraft();
      return _sender.scheduleMessage(sending, scheduledAt: scheduledAt);
    });
  }

  // Saves the edit of the scheduled message in [sending], at [scheduledAt] if
  // given. Drafts are left alone.
  Future<MessageComposerSendResult> _saveScheduled(
    MessageComposerValue sending, {
    DateTime? scheduledAt,
  }) async {
    final mode = sending.mode as ScheduledEditingMode;
    final scheduled = mode.scheduledMessage;
    final rescheduling = mode.needsNewTime;
    if (rescheduling && scheduledAt == null) {
      return const SendBlocked(SendBlockedReason.rescheduleRequired);
    }
    final sentAt = scheduledAt ?? scheduled.scheduledAt;
    final reason = _sender.rules.scheduleBlockedReason(sending, sentAt: sentAt);
    if (reason != null) return SendBlocked(reason);

    // A save that fails leaves the edit all the same; the result says why.
    return _sendOptimistically(
      sending,
      () {
        if (!rescheduling) return _sender.updateScheduledMessage(sending, scheduledAt: scheduledAt);
        return _sender.scheduleMessageAgain(sending, scheduledAt: scheduledAt!);
      },
      keepsFailed: true,
    );
  }

  // Deletes the draft as a message is sent; a failure is only reported.
  void _discardDraft() {
    _logIfFailed('Failed to delete the draft', _draftTracker.discard());
  }

  // Clears the composer at once, and puts [sending] back if [send] doesn't
  // take it, or fails unless [keepsFailed], and nothing was written since.
  Future<MessageComposerSendResult> _sendOptimistically(
    MessageComposerValue sending,
    Future<MessageComposerSendResult> Function() send, {
    bool keepsFailed = false,
  }) async {
    value = sending.afterSend();
    final cleared = value;
    final result = await send();
    final taken = _wasTaken(result) || (keepsFailed && result is SendFailed);
    if (!taken && value == cleared) value = sending;
    // The send may have created the channel, which is followed once it is.
    _whenCreated();
    return result;
  }

  // Whether [result] took the content, so it does not come back.
  static bool _wasTaken(MessageComposerSendResult result) {
    return switch (result) {
      SendSucceeded() || SendScheduled() || SendFailedButQueued() => true,
      _ => false,
    };
  }

  /// Creates [poll] and sends it in a message of its own.
  ///
  /// What is being written is left as it is.
  ///
  /// It goes through the checks and interceptors of [sendMessage], and is
  /// refused in a thread, while editing, where polls are off or not allowed,
  /// and with [SendBlockedReason.invalid] when it breaks
  /// [StreamMessageComposerConfig.pollConfig].
  Future<MessageComposerSendResult> sendPoll(Poll poll) async {
    const kind = MessageComposerSendKind.poll;
    final result = await _sendPoll(poll);
    _sender.notifySendResult(kind, result);
    return result;
  }

  Future<MessageComposerSendResult> _sendPoll(Poll poll) async {
    final reason = _sender.rules.pollBlockedReason(poll, isEditing: isEditing);
    if (reason != null) return SendBlocked(reason);
    // Checked again as it goes out, while editing then.
    final result = await _sender.sendPoll(poll, isEditing: () => isEditing);
    // The send may have created the channel, which is followed once it is.
    _whenCreated();
    return result;
  }

  /// Saves what is written as the draft now.
  ///
  /// Otherwise it is saved only when this controller is disposed, whether or
  /// not it may be sent. A draft that has not changed is not saved again.
  /// When nothing is written, it deletes the draft only if this controller
  /// restored or saved it.
  Future<Result<void>> saveDraft() => _draftTracker.save(value);

  void _whenCreated() {
    final state = channel.state;
    if (disposed || state == null) return;
    _capabilities.start();
    _cooldown.start();
    _draftTracker.start();
  }

  StreamSubscription<Event>? _channelEventSubscription;

  void _handleEvent(Event event) {
    // Not created yet, so no event is this channel's.
    if (channel.cid == null) return;
    if (event.type == EventType.messageUpdated) {
      _handleMessageUpdated(event);
    } else if (event.type == EventType.messageDeleted) {
      _handleMessageDeleted(event);
    }
  }

  void _handleMessageUpdated(Event event) {
    final updated = event.message;
    if (updated == null) return;
    final edited = value.messageBeingEdited;
    if (edited?.id != updated.id || config.interceptors.isEmpty) {
      value = value.withMessageUpdated(updated);
      return;
    }
    // The stored copy is as the interceptors sent it, so it is opened the
    // way an edit is before it replaces the message being edited. Each update
    // supersedes the opens before it; one arriving while the edit opens is
    // opened as the edit itself.
    _editCount += 1;
    if (_editOpening) return _openEdit(updated, _editCount).ignore();
    _openUpdate(updated, _editCount).ignore();
  }

  Future<void> _openUpdate(Message updated, int editCount) async {
    final opened = await runSafely(() => _onStartEdit(updated));
    if (disposed || editCount != _editCount) return;
    if (value.messageBeingEdited?.id != updated.id) return;

    if (opened case Failure(:final error, :final stackTrace)) {
      _logError('Failed to open an updated message', error, stackTrace);
      return;
    }
    value = value.withMessageUpdated(opened.getOrThrow());
  }

  void _handleMessageDeleted(Event event) {
    final deletedId = event.message?.id;
    if (deletedId != null) value = value.withMessageDeleted(deletedId);
  }

  static void _logError(String message, Object error, [StackTrace? stackTrace]) {
    _logger.e(() => message, error: error, stackTrace: stackTrace);
  }

  void _logIfFailed(String message, Future<Result<Object?>> result) {
    result.then((it) => it.onFailure((error, trace) => _logError(message, error, trace))).ignore();
  }

  static String _newMessageId() => const Uuid().v4();

  /// Saves the draft, stops typing and releases this controller.
  ///
  /// Called by whoever created the controller. A send already in progress
  /// still completes.
  @override
  void dispose() {
    if (disposed) return;
    _logIfFailed('Failed to save the draft', saveDraft());
    final isScheduledEdit = value.mode is ScheduledEditingMode;
    final typed = config.typingEventsEnabled && value.hasContent && !isScheduledEdit;
    if (channel.state != null && typed) {
      channel.stopTyping(parentId).ignore();
    }
    unawaited(_channelEventSubscription?.cancel());
    _linkPreviewTracker.dispose();
    _draftTracker.dispose();
    _cooldown.dispose();
    textEditingController.dispose();
    _capabilities.dispose();
    _content.dispose();
    super.dispose();
  }

  void _updateLinkPreview() => _linkPreviewTracker.update(value);

  // A restored draft fills only a composer with nothing written.
  void _showRestoredDraft() {
    final restored = _draftTracker.restored;
    if (restored == null || !value.isEmptyForDraft) return;
    value = restored;
  }

  void _showLinkPreview() {
    final preview = _linkPreviewTracker.preview;
    final validator = resolveAttachmentValidator();
    value = value.withLinkPreview(preview, validator: validator);
  }
}

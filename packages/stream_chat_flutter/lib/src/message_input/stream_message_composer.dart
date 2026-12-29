import 'dart:async';

import 'package:clock/clock.dart';
import 'package:desktop_drop/desktop_drop.dart';
import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_core/stream_core.dart' show runSafely;

import '../../stream_chat_flutter.dart';
import '../misc/empty_widget.dart';
import 'audio_recorder/audio_recorder_announcer.dart';
import 'composer_attachment_announcer.dart';
import 'floating_composer_backdrop.dart';
import 'stream_chat_message_input.dart';

/// A widget for writing and sending messages in a channel.
///
/// It usually sits below a [StreamMessageListView] on the same page:
///
/// ```dart
/// class ChannelPage extends StatelessWidget {
///   const ChannelPage({super.key});
///
///   @override
///   Widget build(BuildContext context) {
///     return Scaffold(
///       appBar: const StreamChannelHeader(),
///       body: Column(
///         children: [
///           Expanded(
///             child: StreamMessageListView(
///               threadBuilder: (_, parent) => ThreadPage(parent: parent),
///             ),
///           ),
///           StreamMessageComposer(),
///         ],
///       ),
///     );
///   }
/// }
/// ```
///
/// Inactive state:
///
/// ![screenshot](https://raw.githubusercontent.com/GetStream/stream-chat-flutter/master/packages/stream_chat_flutter/screenshots/message_input.png)
/// ![screenshot](https://raw.githubusercontent.com/GetStream/stream-chat-flutter/master/packages/stream_chat_flutter/screenshots/message_input_paint.png)
///
/// Focused state:
///
/// ![screenshot](https://raw.githubusercontent.com/GetStream/stream-chat-flutter/master/packages/stream_chat_flutter/screenshots/message_input2.png)
/// ![screenshot](https://raw.githubusercontent.com/GetStream/stream-chat-flutter/master/packages/stream_chat_flutter/screenshots/message_input2_paint.png)
///
/// See also:
///
///  * [DefaultStreamMessageComposer], which it shows unless a component
///    builder for [StreamMessageComposerProps] is registered.
///  * [StreamMessageComposerController], which holds the message being
///    written.
class StreamMessageComposer extends StatelessWidget {
  /// Creates a message composer.
  StreamMessageComposer({
    super.key,
    StreamMessageComposerController? controller,
    String? parentId,
    StreamMessageComposerConfig? config,
    FocusNode? focusNode,
    StreamSurfaceStyle? surfaceStyle,
    MessageInputPlaceholderBuilder placeholderBuilder = StreamMessageComposerProps.defaultPlaceholderBuilder,
    bool? enableSafeArea,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    TextCapitalization textCapitalization = TextCapitalization.sentences,
    bool autofocus = false,
    bool autocorrect = true,
    FocusAfterSend focusAfterSend = FocusAfterSend.keepUnlessCommand,
    KeyEventPredicate sendMessageKeyPredicate = StreamMessageComposerProps.defaultSendMessageKeyPredicate,
    KeyEventPredicate clearQuotedMessageKeyPredicate = StreamMessageComposerProps.defaultClearQuotedMessageKeyPredicate,
    bool enableAttachments = true,
    List<AttachmentPickerType> allowedAttachmentPickerTypes = AttachmentPickerType.values,
    bool useSystemAttachmentPicker = false,
    AttachmentPickerOptionsBuilder? attachmentPickerOptionsBuilder,
    bool enableVoiceRecording = true,
    bool sendVoiceRecordingAutomatically = false,
    AudioRecorderFeedback voiceRecordingFeedback = const AudioRecorderFeedback(),
    bool enableAlsoSendToChannel = true,
    bool? enableScheduling,
    StreamComponentBuilder<StreamAutocompleteViewProps>? autocompleteBuilder,
    VoidCallback? onSendPressed,
    VoidCallback? onSendLongPress,
    MessageSentCallback? onMessageSent,
    ErrorListener? onError,
  }) : props = .new(
         controller: controller,
         parentId: parentId,
         config: config,
         focusNode: focusNode,
         surfaceStyle: surfaceStyle,
         placeholderBuilder: placeholderBuilder,
         enableSafeArea: enableSafeArea,
         keyboardType: keyboardType,
         textInputAction: textInputAction,
         textCapitalization: textCapitalization,
         autofocus: autofocus,
         autocorrect: autocorrect,
         focusAfterSend: focusAfterSend,
         sendMessageKeyPredicate: sendMessageKeyPredicate,
         clearQuotedMessageKeyPredicate: clearQuotedMessageKeyPredicate,
         enableAttachments: enableAttachments,
         allowedAttachmentPickerTypes: allowedAttachmentPickerTypes,
         useSystemAttachmentPicker: useSystemAttachmentPicker,
         attachmentPickerOptionsBuilder: attachmentPickerOptionsBuilder,
         enableVoiceRecording: enableVoiceRecording,
         sendVoiceRecordingAutomatically: sendVoiceRecordingAutomatically,
         voiceRecordingFeedback: voiceRecordingFeedback,
         enableAlsoSendToChannel: enableAlsoSendToChannel,
         enableScheduling: enableScheduling,
         autocompleteBuilder: autocompleteBuilder,
         onSendPressed: onSendPressed,
         onSendLongPress: onSendLongPress,
         onMessageSent: onMessageSent,
         onError: onError,
       );

  /// Creates a [StreamMessageComposer] from [props].
  ///
  /// Useful when the props are already assembled, so no field is repeated.
  const StreamMessageComposer.fromProps({
    super.key,
    required this.props,
  });

  /// The properties for the message composer.
  final StreamMessageComposerProps props;

  /// The surface style this composer renders with in [context].
  ///
  /// Precedence: the per-instance [surfaceStyle], then
  /// [StreamMessageComposerThemeData.surfaceStyle], then the ambient style.
  static StreamSurfaceStyle resolveSurfaceStyle(
    BuildContext context, {
    StreamSurfaceStyle? surfaceStyle,
  }) {
    final theme = StreamMessageComposerTheme.of(context);
    final effective = surfaceStyle ?? theme.surfaceStyle;
    return effective ?? context.streamSurfaceStyle;
  }

  @override
  Widget build(BuildContext context) {
    final builder = context.chatComponentBuilder<StreamMessageComposerProps>();
    if (builder != null) return StreamSnackbarPopup(child: builder(context, props));
    return StreamSnackbarPopup(child: DefaultStreamMessageComposer(props: props));
  }
}

/// Default implementation of [StreamMessageComposer].
///
/// To replace it, consider registering a [StreamComponentBuilder] for
/// [StreamMessageComposerProps].
class DefaultStreamMessageComposer extends StatefulWidget {
  /// Creates the default composer from [props].
  const DefaultStreamMessageComposer({super.key, required this.props});

  /// The properties for the message composer.
  final StreamMessageComposerProps props;

  @override
  State<DefaultStreamMessageComposer> createState() => _DefaultStreamMessageComposerState();
}

class _DefaultStreamMessageComposerState extends State<DefaultStreamMessageComposer>
    with SingleTickerProviderStateMixin {
  static const _pickerAnimationDuration = Duration(milliseconds: 200);
  static final _easeInOutTween = CurveTween(curve: Curves.easeInOut);

  late final _pickerAnimationController = AnimationController(duration: _pickerAnimationDuration, vsync: this);
  late final _pickerAnimation = _pickerAnimationController.drive(_easeInOutTween);

  StreamMessageComposerProps get props => widget.props;

  StreamMessageComposerController get _effectiveController => props.controller ?? _localController!;
  StreamMessageComposerController? _localController;

  FocusNode get _effectiveFocusNode => props.focusNode ?? _localFocusNode!;
  FocusNode? _localFocusNode;

  late final _audioRecorderController = StreamAudioRecorderController();

  // Read by the backdrop at paint time, so its fade never lags the composer.
  final _composerHeight = ValueNotifier<double>(0);

  // Open or opening.
  bool get _isAttachmentPickerOpen => _pickerAnimationController.isForwardOrCompleted;
  // Shown while open or animating closed.
  bool get _isAttachmentPickerShown => !_pickerAnimationController.isDismissed;

  @override
  void initState() {
    super.initState();
    _audioRecorderController.addListener(_handleRecordStateChanged);
    _pickerAnimationController.addStatusListener(_handlePickerAnimationStatusChanged);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (props.controller == null) {
      final channel = StreamChannel.of(context, listen: true).channel;
      if (_localController?.channel != channel) {
        unawaited(_localController?.updateDraft());
        _localController?.dispose();
        _localController = _createLocalController();
      }
    }

    if (props.focusNode == null) _localFocusNode ??= FocusNode();
    _effectiveFocusNode.removeListener(_handleFocusChanged);
    _effectiveFocusNode.addListener(_handleFocusChanged);
  }

  @override
  void didUpdateWidget(covariant DefaultStreamMessageComposer oldWidget) {
    super.didUpdateWidget(oldWidget);
    _updateController(oldWidget.props.controller, props.controller);
    _updateFocusNode(oldWidget.props.focusNode, props.focusNode);
  }

  @override
  void deactivate() {
    unawaited(_effectiveController.updateDraft());
    super.deactivate();
  }

  // Listens to the channel, so a change of channel replaces the controller.
  StreamMessageComposerController _createLocalController() {
    return StreamMessageComposerController(
      parentId: props.parentId,
      channel: StreamChannel.of(context, listen: true).channel,
      config: props.config ?? StreamChatConfiguration.of(context).messageComposer,
    );
  }

  // Disposes of the local controller when the app passes its own, and creates
  // one when the app stops passing it.
  void _updateController(
    StreamMessageComposerController? old,
    StreamMessageComposerController? current,
  ) {
    if ((old == null && current == null) || old == current) return;
    if (old == null) {
      unawaited(_localController?.updateDraft());
      _localController?.dispose();
      _localController = null;
    } else if (current == null) {
      _localController = _createLocalController();
    }
  }

  // Disposes of the local focus node when the app passes its own, and creates
  // one when the app stops passing it, keeping the listener on the one in use.
  void _updateFocusNode(
    FocusNode? old,
    FocusNode? current,
  ) {
    if ((old == null && current == null) || old == current) return;
    if (old == null) {
      _localFocusNode?.removeListener(_handleFocusChanged);
      _localFocusNode?.dispose();
      _localFocusNode = null;
    } else if (current == null) {
      old.removeListener(_handleFocusChanged);
      _localFocusNode = FocusNode();
    } else {
      old.removeListener(_handleFocusChanged);
    }
    _effectiveFocusNode.addListener(_handleFocusChanged);
  }

  void _handleFocusChanged() {
    if (_effectiveFocusNode.hasFocus && _isAttachmentPickerShown) {
      return _closeAttachmentPicker();
    }
  }

  void _handleRecordStateChanged() {
    if (_audioRecorderController.value is RecordStateRecordingLocked) {
      return _closeAttachmentPicker();
    }
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (props.sendMessageKeyPredicate(node, event)) {
      (props.onSendPressed ?? _handleSendPressed)();
      return KeyEventResult.handled;
    }

    if (!props.clearQuotedMessageKeyPredicate(node, event)) return KeyEventResult.ignored;

    final controller = _effectiveController;
    final value = controller.value;
    if (value.quotedMessage == null || value.text.isNotEmpty) return KeyEventResult.ignored;

    controller.clearQuote();
    return KeyEventResult.handled;
  }

  Future<void> _handleSendPressed() async {
    final controller = _effectiveController;
    // Closed first, because the suggestions are drawn above the snackbar.
    controller.dismissSuggestions();
    // A blocked message says why, and the picker stays open.
    final reason = controller.sendBlockedReason;
    if (reason != null) return _showSendResult(SendBlocked(reason));

    _closeAttachmentPicker();

    if (controller.isEditingScheduled) return _saveScheduledEdit(controller);

    // A channel that fails to reload keeps the message, to send again later.
    try {
      await _reloadChannelIfBehind();
    } catch (error, stackTrace) {
      return _reportError(error, stackTrace);
    }

    // Read before sending, since sending starts a new message.
    final ranCommand = controller.value.command != null;
    final sent = switch (controller.value.mode) {
      EditingMode() => controller.updateMessage(),
      _ => controller.sendMessage(),
    };
    _showSendResult(await sent);

    if (!mounted) return;
    _updateFocusAfterSend(ranCommand: ranCommand);
  }

  void _showSendResult(MessageComposerSendResult result) {
    // The send goes ahead regardless; a composer that was removed shows
    // nothing.
    if (!mounted) return;
    if (result case final SendSucceeded sent) {
      return props.onMessageSent?.call(context, MessageSentDetails(result: sent));
    }
    if (result case SendFailed(:final error, :final stackTrace)) {
      return _reportError(error, stackTrace);
    }
    // An empty message has nothing to explain.
    if (result case SendBlocked(:final reason) when reason != .empty) {
      return _reportError(SendBlockedError(reason));
    }
  }

  // A channel that isn't up to date is reloaded first, so the sent message
  // shows at the end of the list.
  Future<void> _reloadChannelIfBehind() async {
    final streamChannel = StreamChannel.maybeOf(context);
    final state = streamChannel?.channel.state;
    if (streamChannel == null || state == null || state.isUpToDate) return;

    await streamChannel.reloadChannel();
    await WidgetsBinding.instance.endOfFrame;
  }

  void _updateFocusAfterSend({required bool ranCommand}) {
    final keepFocus = switch (props.focusAfterSend) {
      FocusAfterSend.keep => true,
      FocusAfterSend.release => false,
      _ => !ranCommand,
    };

    final focusScope = FocusScope.of(context);
    if (keepFocus) return focusScope.requestFocus(_effectiveFocusNode);
    focusScope.unfocus();
  }

  bool get _canSchedule {
    final config = StreamChatConfiguration.maybeOf(context);
    final enableScheduling = props.enableScheduling ?? config?.scheduledMessagesEnabled ?? true;
    if (!enableScheduling) return false;

    final controller = _effectiveController;
    // Before the channel exists, the right to schedule is unknown.
    if (controller.channel.state == null) return false;
    return controller.capabilities.value.canScheduleMessage;
  }

  // Schedules the message for a time picked from the schedule sheet.
  Future<void> _handleSendLongPress() async {
    final controller = _effectiveController;
    // Closed first, because the suggestions are drawn above the snackbar.
    controller.dismissSuggestions();
    // A message that can't be scheduled says why before a time is picked.
    final reason = controller.scheduleBlockedReason();
    if (reason != null) return _reportScheduleError(SendBlockedError(reason));

    final channel = controller.channel;
    final message = controller.value.toMessage(parentId: controller.parentId);
    final scheduledAt = await showStreamScheduleMessageSheet(
      context: context,
      channel: channel,
      message: message,
    );

    if (!mounted || scheduledAt == null) return;

    _closeAttachmentPicker();
    final result = await controller.scheduleMessage(scheduledAt: scheduledAt);
    _showScheduleResult(result);
  }

  // Saves the edit of a scheduled message, which keeps its time.
  Future<void> _saveScheduledEdit(StreamMessageComposerController controller) async {
    final result = await controller.updateScheduledMessage();
    _showScheduleResult(result);
  }

  // Reports a message sent right away, as its time had passed, to
  // onMessageSent, and one that wasn't scheduled as an error.
  void _showScheduleResult(MessageComposerSendResult result) {
    if (result case SendSucceeded()) {
      if (!mounted) return;
      return props.onMessageSent?.call(context, MessageSentDetails(result: result));
    }
    if (result case SendFailed()) {
      return _reportScheduleError(result.error, result.stackTrace);
    }
    if (result case SendBlocked()) _reportScheduleError(SendBlockedError(result.reason));
  }

  void _toggleAttachmentPicker() {
    if (_isAttachmentPickerOpen) return _closeAttachmentPicker();
    _openAttachmentPicker();
  }

  void _openAttachmentPicker() {
    if (_isAttachmentPickerOpen) return;
    _effectiveController.dismissSuggestions();
    _effectiveFocusNode.unfocus();
    setState(() {
      _pickerAnimationController.forward();
    });
  }

  void _closeAttachmentPicker() {
    if (!_isAttachmentPickerOpen) return;
    setState(() {
      _pickerAnimationController.reverse();
    });
  }

  void _handlePickerAnimationStatusChanged(
    AnimationStatus status,
  ) => switch (status) {
    .completed || .reverse => null,
    .forward => _announceAttachmentPickerChange(isOpen: true),
    .dismissed => () {
      setState(() {}); // Rebuild without the picker.
      _announceAttachmentPickerChange(isOpen: false);
    }(),
  };

  void _announceAttachmentPickerChange({required bool isOpen}) {
    final a11y = context.translations.accessibility;
    StreamSemanticsAnnouncer.announce(
      context,
      assertiveness: .assertive,
      switch (isOpen) {
        true => a11y.attachmentPickerOpenedAnnouncement,
        false => a11y.attachmentPickerClosedAnnouncement,
      },
    );
  }

  // With a command set, the input takes focus to type its arguments.
  void _handleAttachmentPickerPop(bool didPop, Object? result) {
    if (didPop) return;
    _closeAttachmentPicker();
    if (_effectiveController.value.command == null) return;
    _dismissSnackbar();
    _effectiveFocusNode.requestFocus();
  }

  List<AttachmentPickerType> _availableAttachmentPickerTypes() {
    if (!props.enableAttachments) return const [];

    final controller = _effectiveController;
    final channel = controller.channel;
    final channelConfig = channel.state != null ? channel.config : null;
    final capabilities = controller.capabilities.value;
    final canUploadFile = capabilities.canUploadFile;
    final inThreadOrEdit = controller.parentId != null || controller.isEditing;
    final canSendPoll = capabilities.canSendPoll && !inThreadOrEdit;

    final pickerTypes = props.allowedAttachmentPickerTypes;
    final allowedTypes = pickerTypes.where(
      (type) => switch (type) {
        ImagesPickerType() || VideosPickerType() || AudiosPickerType() || FilesPickerType() => canUploadFile,
        PollPickerType() => canSendPoll,
        CommandPickerType() => channelConfig?.commands.isNotEmpty ?? false,
        CustomAttachmentPickerType() => true,
      },
    );

    return allowedTypes.toList(growable: false);
  }

  Future<bool> _addAttachments(List<Attachment> attachments) async {
    final result = await runSafely(
      () => _effectiveController.addAttachments(attachments),
    );

    return result.fold(
      onSuccess: (added) {
        final rejected = added.rejected.firstOrNull;
        if (rejected == null) return true;

        _reportError(rejected.reason);
        return false;
      },
      onFailure: (error, stackTrace) {
        _reportError(error, stackTrace);
        return false;
      },
    );
  }

  Future<void> _handleDragDone(DropDoneDetails details) async {
    final attachments = <Attachment>[];
    for (final file in details.files) {
      attachments.add(await file.toAttachment(type: AttachmentType.file));
    }

    if (attachments.isEmpty) return;
    await _addAttachments(attachments);
  }

  void _handleContentInserted(
    KeyboardInsertedContent content,
    List<AttachmentPickerType> allowedTypes,
  ) {
    // Commands carry no attachments.
    if (_effectiveController.value.command != null) return;
    if (!allowedTypes.contains(AttachmentPickerType.images)) return;

    // A failed read arrives as no data or empty data.
    final bytes = content.data;
    if (bytes == null || bytes.isEmpty) return;

    final file = AttachmentFile(
      size: bytes.length,
      bytes: bytes,
      name: _insertedContentFileName(content),
    );

    final image = Attachment(type: AttachmentType.image, file: file);
    unawaited(_addAttachments([image]));
  }

  String _insertedContentFileName(KeyboardInsertedContent content) {
    final extension = content.mimeType.split('/').last;
    // Resolved from a name rather than compared to content.mimeType directly,
    // so a non-standard type such as image/jpg still matches a .jpg name.
    final expected = 'file.$extension'.mediaType?.mimeType;

    final lastSegment = Uri.tryParse(content.uri)?.pathSegments.lastOrNull;
    if (lastSegment != null && lastSegment.mediaType?.mimeType == expected) return lastSegment;

    return 'keyboard_${clock.now().millisecondsSinceEpoch}.$extension';
  }

  void _handleSuggestionSelected(Object option) {
    if (option case StreamCommandOption(:final command)) {
      // Closed first, because the suggestions are drawn above the snackbar.
      _effectiveController.dismissSuggestions();
      return _handleCommandSelected(command);
    }

    _dismissSnackbar();
    _effectiveController.selectSuggestion(option);
  }

  void _handleCommandSelected(Command command) {
    final reason = _effectiveController.setCommand(command);
    if (reason != null) return _reportError(CommandBlockedError(reason));

    _dismissSnackbar();
    _closeAttachmentPicker();
    _effectiveFocusNode.requestFocus();
  }

  Future<void> _handlePollCreated(Poll poll) async {
    _closeAttachmentPicker();

    final result = await _effectiveController.sendPoll(poll);

    if (result case SendBlocked()) _reportError(SendBlockedError(result.reason));
    if (result case SendFailed()) return _reportError(result.error, result.stackTrace);
  }

  // Reports an error from a send or from one of the composer's own actions.
  void _reportError(Object error, [StackTrace? stackTrace]) {
    if (props.onError case final onError?) {
      return onError(error, stackTrace ?? StackTrace.current);
    }

    // A composer that was removed has nowhere to show the error.
    if (!mounted) return;

    final translations = context.translations;
    final controller = _effectiveController;

    final errorMessage = switch (error) {
      CommandBlockedError(reason: .editing) => translations.commandUnavailableWhileEditingError,
      CommandBlockedError(reason: .quoting) => translations.commandUnavailableWhileQuotingError,
      CommandBlockedError() => translations.commandUnavailableError,
      SendBlockedError(reason: .linksNotAllowed) => translations.linkDisabledDetails,
      SendBlockedError(reason: .commandNotAllowed) => translations.commandUnavailableWhileQuotingError,
      SendBlockedError(reason: .commandNotSchedulable) => translations.scheduleCommandRefusedError,
      SendBlockedError(reason: .filesNotAllowed) => translations.attachmentUploadNotAllowedError,
      SendBlockedError(reason: .banned || .noPermission) => translations.sendMessagePermissionError,
      SendBlockedError(reason: .quotedMessageDeleted) => translations.scheduleQuotedMessageDeletedError,
      SendBlockedError(reason: .slowModeActive) => translations.slowModeOnLabel(controller.cooldown.value.inSeconds),
      AttachmentBlockedError(:final fileExtension) => translations.fileTypeNotSupportedError(fileExtension),
      AttachmentTooLargeError(:final maxSize) => translations.fileTooLargeError(maxSize / (1024 * 1024)),
      AttachmentLimitExceededError(:final maxCount) => translations.attachmentLimitExceedError(maxCount),
      AttachmentUploadNotAllowedError() => translations.attachmentUploadNotAllowedError,
      AttachmentNotAllowedWithCommandError() => translations.attachmentNotAllowedWithCommandError,
      StreamAttachmentValidationError(:final message) => message,
      _ => translations.genericErrorText,
    };

    return _showSnackbar(errorMessage, variant: .error);
  }

  // Reports why a message wasn't scheduled, or its scheduled edit wasn't saved.
  void _reportScheduleError(Object error, [StackTrace? stackTrace]) {
    if (props.onError case final onError?) {
      return onError(error, stackTrace ?? StackTrace.current);
    }

    // A schedule blocked before sending says the same as a blocked send.
    if (error is SendBlockedError) return _reportError(error, stackTrace);

    // A composer that was removed has nowhere to show the error.
    if (!mounted) return;

    final translations = context.translations;
    final config = _effectiveController.channel.config;
    final maxPerChannel = config?.scheduledMessagesMaxPerChannel;
    final maxPerUser = config?.scheduledMessagesMaxPerUser;

    final errorMessage = switch (error) {
      ScheduledMessageRefusedError(reason: .scheduledMessageIsCommand) => translations.scheduleCommandRefusedError,
      ScheduledMessageRefusedError(reason: .scheduledMessageQuoteDeleted) =>
        translations.scheduleQuotedMessageDeletedError,
      ScheduledMessageRefusedError(reason: .scheduledAtTooFar) => translations.scheduleTooFarError,
      ScheduledMessageRefusedError(reason: .scheduledLimitChannel) when maxPerChannel != null =>
        translations.scheduleLimitReachedLabel(limit: maxPerChannel),
      ScheduledMessageRefusedError(reason: .scheduledLimitUser) when maxPerUser != null =>
        translations.scheduleUserLimitReachedError(limit: maxPerUser),
      ScheduledMessageRefusedError() => translations.scheduleMessageRefusedError,
      _ => translations.scheduleMessageError,
    };

    return _showSnackbar(errorMessage, variant: .error);
  }

  void _showSnackbar(String text, {required StreamSnackbarVariant variant}) {
    final messenger = StreamSnackbarMessenger.maybeOf(context);
    messenger?.show(StreamSnackbar(message: Text(text), variant: variant));
  }

  void _dismissSnackbar() => StreamSnackbarMessenger.maybeOf(context)?.hideCurrent();

  @override
  Widget build(BuildContext context) {
    final controller = _effectiveController;
    final effectiveSurfaceStyle = StreamMessageComposer.resolveSurfaceStyle(
      context,
      surfaceStyle: props.surfaceStyle,
    );

    // Typing doesn't rebuild this; the text field tracks the text itself.
    final input = ListenableBuilder(
      listenable: .merge([controller.content, controller.capabilities, controller.cooldown]),
      builder: (context, _) {
        final capabilities = controller.capabilities.value;
        final allowedTypes = _availableAttachmentPickerTypes();
        // Nothing is left to offer, for example after uploads are revoked while
        // the picker is open.
        if (_isAttachmentPickerOpen && allowedTypes.isEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _closeAttachmentPicker();
          });
        }
        final canDropFiles = allowedTypes.contains(AttachmentPickerType.files) && controller.value.command == null;
        return _buildMessageInput(
          context,
          isFloating: effectiveSurfaceStyle.isFloating,
          allowedTypes: allowedTypes,
          placeholder: props.placeholderBuilder(context, MessageInputPlaceholder.resolve(controller)),
          canRecordVoice: props.enableVoiceRecording && capabilities.canUploadFile,
          canDropFiles: canDropFiles,
        );
      },
    );

    // Inset inside, so the suggestions span the full width.
    final messageInput = _buildAutocomplete(context, _insetContent(context, input));

    final gate = ListenableBuilder(
      listenable: .merge([controller.capabilities, controller.content]),
      child: messageInput,
      builder: (context, messageInput) {
        // An edit keeps the input, so it can still be canceled.
        final capabilities = controller.capabilities.value;
        if (capabilities.canSendMessage || controller.isEditing) return messageInput!;
        return _insetContent(context, _buildNoPermissionMessage(context));
      },
    );

    final colorScheme = context.streamColorScheme;
    final content = Material(type: .transparency, child: gate);

    final composer = switch (effectiveSurfaceStyle) {
      .regular => DecoratedBox(
        decoration: BoxDecoration(
          color: colorScheme.backgroundElevation1,
          border: Border(top: BorderSide(color: colorScheme.borderDefault)),
        ),
        child: content,
      ),
      .floating => CustomPaint(
        painter: FloatingComposerBackdropPainter(
          animation: _pickerAnimation,
          restColor: colorScheme.backgroundElevation0,
          raisedColor: colorScheme.backgroundElevation1,
          fadeExtent: _composerHeight,
        ),
        child: content,
      ),
    };

    return ComposerAttachmentAnnouncer(
      controller: controller,
      child: AudioRecorderAnnouncer(
        controller: _audioRecorderController,
        assertiveness: Assertiveness.assertive,
        child: composer,
      ),
    );
  }

  Widget _insetContent(BuildContext context, Widget child) {
    final spacing = context.streamSpacing;
    final platform = Theme.of(context).platform;
    final padding = MediaQuery.paddingOf(context);
    final hasBottomInset = padding.bottom > 0;

    // Apple platforms rest on the bottom inset; elsewhere a margin clears it.
    final bottomSafeAreaMargin = switch (platform) {
      .iOS || .macOS when hasBottomInset => spacing.none,
      _ => spacing.md,
    };

    return switch (props.enableSafeArea) {
      false => Center(heightFactor: 1, child: child),
      _ => StreamSafeArea.driven(
        top: false,
        listenable: _pickerAnimation,
        // Only the bottom inset gives way to the picker; the side insets stay.
        to: .only(left: padding.left, right: padding.right),
        margin: .only(bottom: bottomSafeAreaMargin),
        child: Center(heightFactor: 1, child: child),
      ),
    };
  }

  Widget _buildNoPermissionMessage(BuildContext context) {
    const padding = EdgeInsets.symmetric(horizontal: 24, vertical: 15);
    return Padding(
      padding: padding,
      child: Text(
        context.translations.sendMessagePermissionError,
        style: context.streamTextInputTheme.style?.textStyle,
      ),
    );
  }

  Widget _buildMessageInput(
    BuildContext context, {
    required bool isFloating,
    required List<AttachmentPickerType> allowedTypes,
    required String? placeholder,
    required bool canRecordVoice,
    required bool canDropFiles,
  }) {
    final controller = _effectiveController;
    final canAlsoSendToChannel = props.enableAlsoSendToChannel && controller.parentId != null;

    final surface = DropTarget(
      enable: canDropFiles,
      onDragDone: _handleDragDone,
      child: Focus(
        skipTraversal: true,
        onKeyEvent: _handleKeyEvent,
        child: StreamChatMessageInput(
          controller: controller,
          onAttachmentButtonPressed: allowedTypes.isNotEmpty ? _toggleAttachmentPicker : null,
          isPickerOpen: _isAttachmentPickerOpen,
          placeholder: placeholder,
          focusNode: _effectiveFocusNode,
          onSendPressed: props.onSendPressed ?? _handleSendPressed,
          onAddAttachments: _addAttachments,
          onSendLongPress: props.onSendLongPress ?? (_canSchedule ? _handleSendLongPress : null),
          canAlsoSendToChannel: canAlsoSendToChannel,
          audioRecorderController: canRecordVoice ? _audioRecorderController : null,
          sendVoiceRecordingAutomatically: props.sendVoiceRecordingAutomatically,
          feedback: props.voiceRecordingFeedback,
          textInputAction: props.textInputAction,
          keyboardType: props.keyboardType,
          textCapitalization: props.textCapitalization,
          autofocus: props.autofocus,
          autocorrect: props.autocorrect,
          isFloating: isFloating,
          contentInsertionConfiguration: ContentInsertionConfiguration(
            onContentInserted: (content) => _handleContentInserted(content, allowedTypes),
          ),
        ),
      ),
    );

    return PopScope(
      canPop: !_isAttachmentPickerShown,
      onPopInvokedWithResult: _handleAttachmentPickerPop,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // The fade follows the composer, not the picker below it.
          HeightReporter(
            onHeightChanged: (height) => _composerHeight.value = height,
            child: surface,
          ),
          SizeTransition(
            sizeFactor: _pickerAnimation,
            alignment: Alignment.topLeft,
            child: _buildInlineAttachmentPicker(context, allowedTypes),
          ),
        ],
      ),
    );
  }

  Widget _buildInlineAttachmentPicker(
    BuildContext context,
    List<AttachmentPickerType> allowedTypes,
  ) {
    if (!_isAttachmentPickerShown || allowedTypes.isEmpty) return const Empty();

    final useSystemPicker = switch (CurrentPlatform.type) {
      _ when props.useSystemAttachmentPicker => true,
      PlatformType.android || PlatformType.ios => false,
      _ => true,
    };

    if (useSystemPicker) {
      return systemAttachmentPickerBuilder(
        context: context,
        controller: _effectiveController,
        allowedTypes: allowedTypes,
        optionsBuilder: props.attachmentPickerOptionsBuilder,
        onAddAttachments: _addAttachments,
        onPollCreated: _handlePollCreated,
        onError: _reportError,
      );
    }

    return tabbedAttachmentPickerBuilder(
      context: context,
      controller: _effectiveController,
      allowedTypes: allowedTypes,
      optionsBuilder: props.attachmentPickerOptionsBuilder,
      onAddAttachments: _addAttachments,
      onPollCreated: _handlePollCreated,
      onCommandSelected: _handleCommandSelected,
      onError: _reportError,
    );
  }

  Widget _buildAutocomplete(BuildContext context, Widget child) {
    final controller = _effectiveController;

    return StreamAutocomplete(
      focusNode: _effectiveFocusNode,
      suggestions: controller.suggestions,
      onSelect: _handleSuggestionSelected,
      onTapOutside: (_) => controller.dismissSuggestions(),
      autocompleteBuilder: props.autocompleteBuilder,
      child: child,
    );
  }

  @override
  void dispose() {
    _audioRecorderController.removeListener(_handleRecordStateChanged);
    _pickerAnimationController.removeStatusListener(_handlePickerAnimationStatusChanged);
    _pickerAnimationController.dispose();
    _audioRecorderController.dispose();
    _effectiveFocusNode.removeListener(_handleFocusChanged);
    _localController?.dispose();
    _localFocusNode?.dispose();
    _composerHeight.dispose();
    super.dispose();
  }
}

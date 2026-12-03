import 'dart:async';
import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:desktop_drop/desktop_drop.dart';
import 'package:flutter/material.dart';
// Needed for RenderProxyBox; it also re-exports the semantics library that
// Assertiveness comes from, which is why flutter/semantics.dart isn't imported.
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:meta/meta.dart';
import 'package:stream_core/stream_core.dart' show runSafely;

import '../../stream_chat_flutter.dart';
import '../misc/empty_widget.dart';
import 'audio_recorder/audio_recorder_announcer.dart';
import 'composer_attachment_announcer.dart';
import 'error_alert_sheet.dart';
import 'schedule_message/schedule_message_result.dart';
import 'stream_chat_message_input.dart';

const _kCommandTrigger = '/';
const _kMentionTrigger = '@';

/// Whether a composer keeps focus after a message is sent.
///
/// More modes may be added, so a `switch` over one needs a default case.
extension type const FocusAfterSend(String _) implements String {
  /// Keeps focus, so the keyboard stays open.
  static const keep = FocusAfterSend('keep');

  /// Releases focus, so the keyboard closes.
  static const release = FocusAfterSend('release');

  /// Keeps focus unless the message ran a command.
  static const keepUnlessCommand = FocusAfterSend('keepUnlessCommand');
}

/// Signature for [MessageComposerProps.onMessageSent].
typedef MessageSentCallback =
    void Function(
      BuildContext context,
      MessageSentDetails details,
    );

/// A message the composer sent.
final class MessageSentDetails {
  /// Creates the details of a send that ended in [result].
  const MessageSentDetails({required this.result});

  /// How the send ended.
  ///
  /// It is a [SendSucceeded], or a [SendFailedButQueued] whose message is in
  /// the channel, marked failed.
  final MessageComposerSendResult result;
}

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
/// Widget used to enter a message and add attachments:
///
/// ```dart
/// class ChannelPage extends StatelessWidget {
///   const ChannelPage({
///     Key? key,
///   }) : super(key: key);
///
///   @override
///   Widget build(BuildContext context) => Scaffold(
///         appBar: const StreamChannelHeader(),
///         body: Column(
///           children: <Widget>[
///             Expanded(
///               child: StreamMessageListView(
///                 threadBuilder: (_, parentMessage) => ThreadPage(
///                   parent: parentMessage,
///                 ),
///               ),
///             ),
///             const StreamMessageComposer(),
///           ],
///         ),
///       );
/// }
/// ```
///
/// You usually put this widget in the same page of a [StreamMessageListView]
/// as the bottom widget.
///
/// The widget renders the ui based on the first ancestor of
/// type [StreamChatTheme]. Modify it to change the widget appearance.
class StreamMessageComposer extends StatelessWidget {
  /// Instantiate a new StreamMessageComposer
  StreamMessageComposer({
    super.key,
    MessageSentCallback? onMessageSent,
    VoidCallback? onSendMessage,
    StreamScheduleMessageCallback? onScheduleMessage,
    bool? enableScheduling,
    StreamMessageComposerController? controller,
    FocusNode? focusNode,
    bool enableAttachments = true,
    bool enableAlsoSendToChannel = true,
    bool enableVoiceRecording = true,
    bool sendVoiceRecordingAutomatically = false,
    AudioRecorderFeedback voiceRecordingFeedback = const AudioRecorderFeedback(),
    @Deprecated('Use mentionItemBuilder instead') UserMentionTileBuilder? userMentionsTileBuilder,
    StreamMentionItemBuilder? mentionItemBuilder,
    Iterable<StreamAutocompleteTrigger> customAutocompleteTriggers = const [],
    bool mentionAllAppUsers = false,
    bool enableMentionsOverlay = true,
    ErrorListener? onError,
    List<AttachmentPickerType> allowedAttachmentPickerTypes = AttachmentPickerType.values,
    FocusAfterSend focusAfterSend = FocusAfterSend.keepUnlessCommand,
    bool? enableSafeArea,
    MessageInputPlaceholderBuilder placeholderBuilder = MessageComposerProps._defaultPlaceholderBuilder,
    bool useSystemAttachmentPicker = false,
    AttachmentPickerOptionsBuilder? attachmentPickerOptionsBuilder,
    KeyEventPredicate sendMessageKeyPredicate = MessageComposerProps._defaultSendMessageKeyPredicate,
    KeyEventPredicate clearQuotedMessageKeyPredicate = MessageComposerProps._defaultClearQuotedMessageKeyPredicate,
    TextInputAction? textInputAction,
    TextInputType? keyboardType,
    TextCapitalization textCapitalization = TextCapitalization.sentences,
    bool autofocus = false,
    bool autoCorrect = true,
    StreamSurfaceStyle? surfaceStyle,
  }) : props = .new(
         onMessageSent: onMessageSent,
         onSendMessage: onSendMessage,
         onScheduleMessage: onScheduleMessage,
         enableScheduling: enableScheduling,
         controller: controller,
         focusNode: focusNode,
         enableAttachments: enableAttachments,
         enableAlsoSendToChannel: enableAlsoSendToChannel,
         enableVoiceRecording: enableVoiceRecording,
         sendVoiceRecordingAutomatically: sendVoiceRecordingAutomatically,
         voiceRecordingFeedback: voiceRecordingFeedback,
         userMentionsTileBuilder: userMentionsTileBuilder,
         mentionItemBuilder: mentionItemBuilder,
         customAutocompleteTriggers: customAutocompleteTriggers,
         mentionAllAppUsers: mentionAllAppUsers,
         enableMentionsOverlay: enableMentionsOverlay,
         onError: onError,
         allowedAttachmentPickerTypes: allowedAttachmentPickerTypes,
         focusAfterSend: focusAfterSend,
         enableSafeArea: enableSafeArea,
         placeholderBuilder: placeholderBuilder,
         useSystemAttachmentPicker: useSystemAttachmentPicker,
         attachmentPickerOptionsBuilder: attachmentPickerOptionsBuilder,
         sendMessageKeyPredicate: sendMessageKeyPredicate,
         clearQuotedMessageKeyPredicate: clearQuotedMessageKeyPredicate,
         textInputAction: textInputAction,
         keyboardType: keyboardType,
         textCapitalization: textCapitalization,
         autofocus: autofocus,
         autoCorrect: autoCorrect,
         surfaceStyle: surfaceStyle,
       );

  /// Creates a [StreamMessageComposer] from a pre-built [MessageComposerProps].
  ///
  /// Use this constructor when you have already assembled a [MessageComposerProps]
  /// instance and want to avoid re-specifying every field individually.
  const StreamMessageComposer.fromProps({
    super.key,
    required this.props,
  });

  /// The properties for the message composer.
  final MessageComposerProps props;

  /// The surface style this composer renders with in [context].
  ///
  /// Precedence: the per-instance [surfaceStyle], then
  /// [StreamMessageComposerThemeData.surfaceStyle], then the ambient style.
  static StreamSurfaceStyle resolveSurfaceStyle(
    BuildContext context, {
    StreamSurfaceStyle? surfaceStyle,
  }) {
    final themeStyle = StreamMessageComposerTheme.of(context);
    final effective = surfaceStyle ?? themeStyle.surfaceStyle;
    return effective ?? context.streamSurfaceStyle;
  }

  @override
  Widget build(BuildContext context) {
    final builder = context.chatComponentBuilder<MessageComposerProps>();
    final composer = builder?.call(context, props) ?? DefaultStreamMessageComposer(props: props);
    return StreamSnackbarPopup(child: composer);
  }
}

/// Properties for [StreamMessageComposer] and [DefaultStreamMessageComposer].
final class MessageComposerProps {
  /// Creates a new instance of [MessageComposerProps].
  const MessageComposerProps({
    this.onMessageSent,
    this.onSendMessage,
    this.onScheduleMessage,
    this.enableScheduling,
    this.controller,
    this.focusNode,
    this.enableAttachments = true,
    this.enableAlsoSendToChannel = true,
    this.enableVoiceRecording = false,
    this.sendVoiceRecordingAutomatically = false,
    this.voiceRecordingFeedback = const AudioRecorderFeedback(),
    @Deprecated('Use mentionItemBuilder instead') this.userMentionsTileBuilder,
    this.mentionItemBuilder,
    this.customAutocompleteTriggers = const [],
    this.mentionAllAppUsers = false,
    this.enableMentionsOverlay = true,
    this.onError,
    this.allowedAttachmentPickerTypes = AttachmentPickerType.values,
    this.focusAfterSend = FocusAfterSend.keepUnlessCommand,
    this.enableSafeArea,
    this.placeholderBuilder = _defaultPlaceholderBuilder,
    this.useSystemAttachmentPicker = false,
    this.attachmentPickerOptionsBuilder,
    this.sendMessageKeyPredicate = _defaultSendMessageKeyPredicate,
    this.clearQuotedMessageKeyPredicate = _defaultClearQuotedMessageKeyPredicate,
    this.textInputAction,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.sentences,
    this.autofocus = false,
    this.autoCorrect = true,
    this.surfaceStyle,
  });

  /// Called once a message the composer sent is in the channel.
  ///
  /// That includes a message that failed and is queued to retry; see
  /// [MessageSentDetails.result].
  final MessageSentCallback? onMessageSent;

  /// Called when the send button is pressed, in place of sending.
  ///
  /// When null, the composer sends what is written with
  /// [StreamMessageComposerController.sendMessage].
  final VoidCallback? onSendMessage;

  /// Called once the user picks when to send, in place of scheduling.
  ///
  /// When null, the composer schedules what is written with
  /// [StreamMessageComposerController.scheduleMessage]. The time sheet shows
  /// the returned result: it closes once the message is scheduled, and shows
  /// why when it is not.
  final StreamScheduleMessageCallback? onScheduleMessage;

  /// Whether the composer offers scheduling.
  ///
  /// Where the current user may schedule messages, a long press of send
  /// schedules the message.
  ///
  /// When null, it follows
  /// [StreamChatConfigurationData.scheduledMessagesEnabled].
  final bool? enableScheduling;

  /// The controller for the message composer.
  ///
  /// If null, the composer creates one for the channel in scope, with the
  /// app's [StreamChatConfigurationData.composerConfig], and disposes it,
  /// which saves the draft.
  final StreamMessageComposerController? controller;

  /// The focus node associated to the TextField.
  final FocusNode? focusNode;

  /// Whether the user can add attachments.
  ///
  /// When false, the attachment button is hidden, and dropped files and
  /// keyboard images are refused.
  ///
  /// Defaults to true.
  final bool enableAttachments;

  /// Whether a thread reply offers to also send it to the channel.
  ///
  /// Defaults to true.
  final bool enableAlsoSendToChannel;

  /// Whether the voice recording button is shown.
  ///
  /// The button is only shown when the channel allows uploads.
  ///
  /// Defaults to false.
  final bool enableVoiceRecording;

  /// If True, the voice recording will be sent automatically after the user
  /// releases the microphone button.
  ///
  /// Defaults to false.
  final bool sendVoiceRecordingAutomatically;

  /// The feedback handler for voice recording interactions.
  ///
  /// Defaults to [AudioRecorderFeedback] with feedback enabled.
  ///
  /// To disable feedback:
  /// ```dart
  /// StreamMessageComposer(
  ///   voiceRecordingFeedback: const AudioRecorderFeedback.disabled(),
  /// )
  /// ```
  ///
  /// To customize feedback, extend [AudioRecorderFeedback] and override
  /// the desired methods:
  /// ```dart
  /// class CustomFeedback extends AudioRecorderFeedback {
  ///   @override
  ///   Future<void> onRecordStart(BuildContext context) async {
  ///     // Haptic feedback
  ///     await HapticFeedback.heavyImpact();
  ///     // Or system sound
  ///     // await SystemSound.play(SystemSoundType.click);
  ///   }
  /// }
  ///
  /// StreamMessageComposer(
  ///   voiceRecordingFeedback: CustomFeedback(),
  /// )
  /// ```
  final AudioRecorderFeedback voiceRecordingFeedback;

  /// Customize the tile for user mentions in the mention autocomplete
  /// overlay.
  ///
  /// Honoured only for user mentions, for backwards compatibility. Prefer
  /// [mentionItemBuilder] (or a globally-registered factory builder), which
  /// covers every mention kind.
  @Deprecated('Use mentionItemBuilder instead')
  final UserMentionTileBuilder? userMentionsTileBuilder;

  /// Per-instance builder for the suggestion item rendered for each mention
  /// in the `@` autocomplete overlay.
  ///
  /// Takes precedence over any builder registered globally for
  /// [StreamMentionItemProps] through [streamChatComponentBuilders]. When
  /// null, the global builder is consulted next, then [DefaultStreamMentionItem]
  /// is used as a fallback.
  final StreamMentionItemBuilder? mentionItemBuilder;

  /// List of triggers for showing autocomplete.
  final Iterable<StreamAutocompleteTrigger> customAutocompleteTriggers;

  /// When enabled mentions search users across the entire app.
  ///
  /// Defaults to false.
  final bool mentionAllAppUsers;

  /// Whether typing `@` offers mentions.
  ///
  /// Defaults to true.
  final bool enableMentionsOverlay;

  /// Called with the errors the composer meets.
  ///
  /// These are a file the upload rules refuse, a send that fails, or an
  /// attachment picker that fails.
  ///
  /// When null, a refused file is explained to the user in an alert, and
  /// anything else is forwarded to [FlutterError.reportError], so it stays
  /// visible to the console and to any handler the host app registered.
  final ErrorListener? onError;

  /// The attachment types the user can add.
  ///
  /// Applies to the attachment picker, dropped files and images inserted from
  /// the keyboard. A type is only accepted when the channel allows it.
  ///
  /// Defaults to [AttachmentPickerType.values].
  final List<AttachmentPickerType> allowedAttachmentPickerTypes;

  /// Whether the composer keeps focus after a message is sent.
  ///
  /// Defaults to [FocusAfterSend.keepUnlessCommand].
  final FocusAfterSend focusAfterSend;

  /// Wrap [StreamMessageComposer] with a [SafeArea widget]
  final bool? enableSafeArea;

  /// Resolves the placeholder text shown inside the input field.
  ///
  /// Receives the current [MessageInputPlaceholder] state (resolved from the
  /// active [StreamMessageComposerController]) and returns the string to display.
  /// Override this callback to provide custom placeholders for
  /// backend-defined commands or any other input state. More
  /// [MessageInputPlaceholder] cases may be added, so keep a default case:
  ///
  /// ```dart
  /// placeholderBuilder: (context, placeholder) {
  ///   final translations = context.translations;
  ///   return switch (placeholder) {
  ///     SlowModePlaceholder(:final cooldownTimeOut) => translations.slowModeOnLabel(cooldownTimeOut),
  ///     CommandPlaceholder(command: Command(name: 'weather')) =>
  ///       'Type a city name',
  ///     CommandPlaceholder() => translations.writeAMessageLabel,
  ///     AttachmentsPlaceholder() => translations.addACommentOrSendLabel,
  ///     _ => translations.writeAMessageLabel,
  ///   };
  /// }
  /// ```
  final MessageInputPlaceholderBuilder placeholderBuilder;

  /// If True, allows you to use the system's default media picker instead of
  /// the custom media picker provided by the library. This can be beneficial
  /// for several reasons:
  ///
  /// 1. Consistency: Provides a consistent user experience by using the
  /// familiar system media picker.
  /// 2. Permissions: Reduces the need for additional permissions, as the system
  /// media picker handles permissions internally.
  /// 3. Simplicity: Simplifies the implementation by leveraging the built-in
  /// functionality of the system media picker.
  final bool useSystemAttachmentPicker;

  /// Builder for customizing the attachment picker options.
  ///
  /// The builder receives the [BuildContext] and a list of default options
  /// that can be modified or extended.
  ///
  /// If not provided, the default options are presented.
  final AttachmentPickerOptionsBuilder? attachmentPickerOptionsBuilder;

  /// Predicate to determine if the current key event should trigger sending
  /// the message. Defaults to Enter on non-mobile platforms (without Shift).
  final KeyEventPredicate sendMessageKeyPredicate;

  /// Predicate to determine if the current key event should clear the quoted
  /// message. Defaults to Escape on non-mobile platforms.
  final KeyEventPredicate clearQuotedMessageKeyPredicate;

  /// The type of action button to use for the keyboard.
  final TextInputAction? textInputAction;

  /// The keyboard type assigned to the TextField.
  final TextInputType? keyboardType;

  /// {@macro flutter.widgets.editableText.textCapitalization}
  final TextCapitalization textCapitalization;

  /// Autofocus property passed to the TextField.
  final bool autofocus;

  /// Whether to enable autocorrect.
  ///
  /// Defaults to true.
  final bool autoCorrect;

  /// The surface style of the message composer.
  ///
  /// When null, falls back to [StreamMessageComposerThemeData.surfaceStyle],
  /// then the ambient [StreamSurfaceStyle].
  final StreamSurfaceStyle? surfaceStyle;

  /// Returns a copy of this [MessageComposerProps] with the given fields
  /// replaced with new values.
  MessageComposerProps copyWith({
    MessageSentCallback? onMessageSent,
    VoidCallback? onSendMessage,
    StreamScheduleMessageCallback? onScheduleMessage,
    bool? enableScheduling,
    StreamMessageComposerController? controller,
    FocusNode? focusNode,
    bool? enableAttachments,
    bool? enableAlsoSendToChannel,
    bool? enableVoiceRecording,
    bool? sendVoiceRecordingAutomatically,
    AudioRecorderFeedback? voiceRecordingFeedback,
    UserMentionTileBuilder? userMentionsTileBuilder,
    StreamMentionItemBuilder? mentionItemBuilder,
    Iterable<StreamAutocompleteTrigger>? customAutocompleteTriggers,
    bool? mentionAllAppUsers,
    bool? enableMentionsOverlay,
    ErrorListener? onError,
    List<AttachmentPickerType>? allowedAttachmentPickerTypes,
    FocusAfterSend? focusAfterSend,
    bool? enableSafeArea,
    MessageInputPlaceholderBuilder? placeholderBuilder,
    bool? useSystemAttachmentPicker,
    AttachmentPickerOptionsBuilder? attachmentPickerOptionsBuilder,
    KeyEventPredicate? sendMessageKeyPredicate,
    KeyEventPredicate? clearQuotedMessageKeyPredicate,
    TextInputAction? textInputAction,
    TextInputType? keyboardType,
    TextCapitalization? textCapitalization,
    bool? autofocus,
    bool? autoCorrect,
    StreamSurfaceStyle? surfaceStyle,
  }) {
    return MessageComposerProps(
      onMessageSent: onMessageSent ?? this.onMessageSent,
      onSendMessage: onSendMessage ?? this.onSendMessage,
      onScheduleMessage: onScheduleMessage ?? this.onScheduleMessage,
      enableScheduling: enableScheduling ?? this.enableScheduling,
      controller: controller ?? this.controller,
      focusNode: focusNode ?? this.focusNode,
      enableAttachments: enableAttachments ?? this.enableAttachments,
      enableAlsoSendToChannel: enableAlsoSendToChannel ?? this.enableAlsoSendToChannel,
      enableVoiceRecording: enableVoiceRecording ?? this.enableVoiceRecording,
      sendVoiceRecordingAutomatically: sendVoiceRecordingAutomatically ?? this.sendVoiceRecordingAutomatically,
      voiceRecordingFeedback: voiceRecordingFeedback ?? this.voiceRecordingFeedback,
      userMentionsTileBuilder: userMentionsTileBuilder ?? this.userMentionsTileBuilder,
      mentionItemBuilder: mentionItemBuilder ?? this.mentionItemBuilder,
      customAutocompleteTriggers: customAutocompleteTriggers ?? this.customAutocompleteTriggers,
      mentionAllAppUsers: mentionAllAppUsers ?? this.mentionAllAppUsers,
      enableMentionsOverlay: enableMentionsOverlay ?? this.enableMentionsOverlay,
      onError: onError ?? this.onError,
      allowedAttachmentPickerTypes: allowedAttachmentPickerTypes ?? this.allowedAttachmentPickerTypes,
      focusAfterSend: focusAfterSend ?? this.focusAfterSend,
      enableSafeArea: enableSafeArea ?? this.enableSafeArea,
      placeholderBuilder: placeholderBuilder ?? this.placeholderBuilder,
      useSystemAttachmentPicker: useSystemAttachmentPicker ?? this.useSystemAttachmentPicker,
      attachmentPickerOptionsBuilder: attachmentPickerOptionsBuilder ?? this.attachmentPickerOptionsBuilder,
      sendMessageKeyPredicate: sendMessageKeyPredicate ?? this.sendMessageKeyPredicate,
      clearQuotedMessageKeyPredicate: clearQuotedMessageKeyPredicate ?? this.clearQuotedMessageKeyPredicate,
      textInputAction: textInputAction ?? this.textInputAction,
      keyboardType: keyboardType ?? this.keyboardType,
      textCapitalization: textCapitalization ?? this.textCapitalization,
      autofocus: autofocus ?? this.autofocus,
      autoCorrect: autoCorrect ?? this.autoCorrect,
      surfaceStyle: surfaceStyle ?? this.surfaceStyle,
    );
  }

  static bool _defaultSendMessageKeyPredicate(FocusNode node, KeyEvent event) {
    // Do not handle the event if the user is using a mobile device.
    if (CurrentPlatform.isAndroid || CurrentPlatform.isIos) return false;

    // Do not send the message if the shift key is pressed. Generally, this
    // means the user is trying to add a new line.
    if (HardwareKeyboard.instance.isShiftPressed) return false;

    // Otherwise, send the message when the user presses the enter key.
    return event.logicalKey == .enter && event is KeyDownEvent;
  }

  static bool _defaultClearQuotedMessageKeyPredicate(FocusNode node, KeyEvent event) {
    // Do not handle the event if the user is using a mobile device.
    if (CurrentPlatform.isAndroid || CurrentPlatform.isIos) return false;

    // Otherwise, Clear the quoted message when the user presses the escape key.
    return event.logicalKey == .escape && event is KeyDownEvent;
  }

  static String? _defaultPlaceholderBuilder(
    BuildContext context,
    MessageInputPlaceholder placeholder,
  ) {
    final translations = context.translations;
    return switch (placeholder) {
      SlowModePlaceholder(:final cooldownTimeOut) => translations.slowModeOnLabel(cooldownTimeOut),
      CommandPlaceholder(command: Command(name: 'giphy')) => translations.searchGifLabel,
      CommandPlaceholder(command: Command(name: 'mute' || 'unmute' || 'ban' || 'unban')) =>
        translations.commandUsernameLabel,
      CommandPlaceholder() || AttachmentsPlaceholder() || WriteMessagePlaceholder() => translations.writeAMessageLabel,
    };
  }
}

/// Default implementation of [StreamMessageComposer].
///
/// Contains the full stateful implementation. To provide a custom composer,
/// register a [StreamComponentBuilder] for [MessageComposerProps] via
/// [StreamComponentFactory] instead of subclassing this widget.
class DefaultStreamMessageComposer extends StatefulWidget {
  /// Creates a new instance of [DefaultStreamMessageComposer].
  const DefaultStreamMessageComposer({super.key, required this.props});

  /// The properties for the message composer.
  final MessageComposerProps props;

  @override
  DefaultStreamMessageComposerState createState() => DefaultStreamMessageComposerState();
}

/// State of [DefaultStreamMessageComposer].
class DefaultStreamMessageComposerState extends State<DefaultStreamMessageComposer>
    with SingleTickerProviderStateMixin {
  bool get _commandEnabled => _effectiveController.value.command != null;

  // Whether the attachment picker is open, which it stays while it animates
  // closed.
  bool _isPickerVisible = false;

  late final _pickerAnimationController = AnimationController(
    duration: const Duration(milliseconds: 200),
    vsync: this,
  );
  late final _pickerAnimation = CurvedAnimation(
    parent: _pickerAnimationController,
    curve: Curves.easeInOut,
  );

  late final _audioRecorderController = StreamAudioRecorderController();

  FocusNode get _effectiveFocusNode => widget.props.focusNode ?? (_focusNode ??= FocusNode());
  FocusNode? _focusNode;

  StreamMessageComposerController get _effectiveController => widget.props.controller ?? _controller!;
  // The controller this composer creates when none is passed, for the
  // channel in scope.
  StreamMessageComposerController? _controller;

  // Saves the draft when the app goes to the background, where it may be
  // ended without this composer being disposed.
  AppLifecycleListener? _lifecycleListener;

  // Height of the floating pill, reported from layout and read back at paint
  // time by _FloatingComposerBackdropPainter. Layout always runs before paint,
  // so the backdrop's fade is never a frame behind the pill.
  final _pillHeight = ValueNotifier<double>(0);

  @override
  void initState() {
    super.initState();
    _lifecycleListener = AppLifecycleListener(
      onHide: () => _effectiveController.saveDraft().ignore(),
    );
    _effectiveFocusNode.addListener(_focusNodeListener);
    _audioRecorderController.addListener(() {
      if (_audioRecorderController.value is RecordStateRecordingLocked) {
        _hidePicker();
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _bindLocalController();
  }

  // Creates a controller for the channel in scope when none is passed, and
  // replaces it when the channel changes. Disposing the old one saves what
  // was written as that channel's draft.
  void _bindLocalController() {
    if (widget.props.controller != null) {
      _controller?.dispose();
      _controller = null;
      return;
    }

    final channel = StreamChannel.of(context).channel;
    if (_controller?.channel == channel) return;
    _controller?.dispose();
    _controller = StreamMessageComposerController(
      channel: channel,
      config: StreamChatConfiguration.of(context).composerConfig,
    );
  }

  @override
  void didUpdateWidget(covariant DefaultStreamMessageComposer oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldController = oldWidget.props.controller ?? _controller;
    _bindLocalController();
    // The picker is synced with one controller, so a new one closes it.
    if (oldController != _effectiveController) _hidePicker();

    if (widget.props.focusNode != oldWidget.props.focusNode) {
      (oldWidget.props.focusNode ?? _focusNode)?.removeListener(_focusNodeListener);
      (widget.props.focusNode ?? _focusNode)?.addListener(_focusNodeListener);
    }
  }

  void _focusNodeListener() {
    if (_effectiveFocusNode.hasFocus && _isPickerVisible) {
      _hidePicker();
    }
  }

  KeyEventResult _handleKeyPressed(FocusNode node, KeyEvent event) {
    if (widget.props.sendMessageKeyPredicate(node, event)) {
      sendMessage();
      return KeyEventResult.handled;
    }
    if (widget.props.clearQuotedMessageKeyPredicate(node, event)) {
      final value = _effectiveController.value;
      if (value.quotedMessage != null && value.text.isEmpty) {
        _effectiveController.clearQuote();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    // Without the right to send, the input gives way to a notice. An edit
    // keeps the input, so it can still be canceled; its send stays blocked.
    final controller = _effectiveController;
    final messageInput = ListenableBuilder(
      listenable: Listenable.merge([controller.capabilities, controller]),
      child: _buildAutocompleteMessageInput(context),
      builder: (context, messageInput) {
        final canSendMessage = controller.capabilities.value.canSendMessage;
        if (canSendMessage || controller.isEditing) return messageInput!;
        return _insetContent(context, _buildNoPermissionMessage(context));
      },
    );

    final content = Material(type: .transparency, child: messageInput);

    final colorScheme = context.streamColorScheme;
    final effectiveSurfaceStyle = _resolveSurfaceStyle(context);

    final composer = switch (effectiveSurfaceStyle) {
      .regular => DecoratedBox(
        decoration: BoxDecoration(
          color: colorScheme.backgroundElevation1,
          border: Border(top: BorderSide(color: colorScheme.borderDefault)),
        ),
        child: content,
      ),
      .floating => CustomPaint(
        painter: _FloatingComposerBackdropPainter(
          animation: _pickerAnimation,
          restColor: colorScheme.backgroundElevation0,
          raisedColor: colorScheme.backgroundElevation1,
          fadeExtent: _pillHeight,
        ),
        child: content,
      ),
    };

    return ComposerAttachmentAnnouncer(
      controller: _effectiveController,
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

    // Apple platforms rest on the bottom inset; elsewhere a margin clears it,
    // and stands in when there is none.
    final bottomSafeAreaMargin = switch (platform) {
      .iOS || .macOS when hasBottomInset => spacing.none,
      _ => spacing.md,
    };

    return switch (widget.props.enableSafeArea) {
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

  Widget _buildAutocompleteMessageInput(BuildContext context) {
    return StreamAutocomplete(
      focusNode: _effectiveFocusNode,
      controller: _effectiveController,
      // Inset inside the autocomplete so its suggestions span the full width.
      fieldViewBuilder: (context, controller, focusNode) {
        final messageInput = _buildMessageInput(context, controller, focusNode);
        return _insetContent(context, messageInput);
      },
      autocompleteTriggers: [
        ...widget.props.customAutocompleteTriggers,
        StreamAutocompleteTrigger(
          trigger: _kCommandTrigger,
          triggerOnlyAtStart: true,
          optionsViewBuilder: (context, autocompleteQuery, controller) {
            final query = autocompleteQuery.query;
            return ListenableBuilder(
              listenable: controller,
              builder: (context, _) => StreamCommandAutocompleteOptions(
                query: query,
                channel: StreamChannel.of(context).channel,
                commandValidator: controller.validateCommand,
                onCommandSelected: (command) {
                  StreamAutocomplete.of(context).closeSuggestions();
                  return _onCommandSelected(command);
                },
              ),
            );
          },
        ),
        if (widget.props.enableMentionsOverlay)
          StreamAutocompleteTrigger(
            trigger: _kMentionTrigger,
            optionsViewBuilder: (context, autocompleteQuery, controller) {
              final query = autocompleteQuery.query;
              return StreamMentionAutocompleteOptions(
                query: query,
                channel: StreamChannel.of(context).channel,
                mentionAllAppUsers: widget.props.mentionAllAppUsers,
                mentionItemBuilder: widget.props.mentionItemBuilder,
                mentionsTileBuilder: widget.props.userMentionsTileBuilder,
                onMentionTap: (mention) {
                  controller.addMention(mention);
                  StreamAutocomplete.of(context).acceptAutocompleteOption(mention.display);
                },
              );
            },
          ),
      ],
    );
  }

  StreamSurfaceStyle _resolveSurfaceStyle(BuildContext context) {
    return StreamMessageComposer.resolveSurfaceStyle(
      context,
      surfaceStyle: widget.props.surfaceStyle,
    );
  }

  // Without the upload-file capability the composer offers no way to add an
  // upload. A channel that isn't created yet allows uploads.
  Widget _buildMessageInput(
    BuildContext context,
    StreamMessageComposerController controller,
    FocusNode focusNode,
  ) {
    final isFloating = _resolveSurfaceStyle(context).isFloating;

    // The placeholder follows the slow mode countdown as well as the value.
    // Typing does not rebuild it: the text field follows the text itself.
    return ListenableBuilder(
      listenable: Listenable.merge([
        controller.content,
        controller.capabilities,
        controller.cooldown,
      ]),
      builder: (context, _) {
        final canUploadFile = controller.capabilities.value.canUploadFile;
        final canRecordVoice = widget.props.enableVoiceRecording && canUploadFile;
        final allowedTypes = _getAllowedAttachmentPickerTypes();
        final canOpenPicker = allowedTypes.isNotEmpty;
        final canDropFiles = allowedTypes.contains(AttachmentPickerType.files);

        // Extracted so the floating gradient can wrap just the pill, keeping
        // gradient height stable when the picker (a sibling) opens.
        final pill = DropTarget(
          enable: canDropFiles,
          onDragDone: (details) async {
            final attachments = <Attachment>[];
            for (final file in details.files) {
              attachments.add(await file.toAttachment(type: AttachmentType.file));
            }
            if (attachments.isNotEmpty) await _addAttachments(attachments);
          },
          onDragEntered: (_) {},
          onDragExited: (_) {},
          child: Focus(
            skipTraversal: true,
            onKeyEvent: _handleKeyPressed,
            // The long press follows what the current user may do.
            child: ValueListenableBuilder(
              valueListenable: controller.capabilities,
              builder: (context, _, _) => StreamChatMessageInput(
                controller: controller,
                onAttachmentButtonPressed: canOpenPicker ? _onAttachmentButtonPressed : null,
                isPickerOpen: _isPickerVisible,
                placeholder: _buildPlaceholder(context),
                focusNode: focusNode,
                onSendPressed: widget.props.onSendMessage ?? sendMessage,
                onSendLongPress: _sendLongPressOf(controller),
                canAlsoSendToChannel: _shouldShowSendToChannelCheckbox(),
                audioRecorderController: canRecordVoice ? _audioRecorderController : null,
                sendVoiceRecordingAutomatically: widget.props.sendVoiceRecordingAutomatically,
                feedback: widget.props.voiceRecordingFeedback,
                textInputAction: widget.props.textInputAction,
                keyboardType: widget.props.keyboardType,
                textCapitalization: widget.props.textCapitalization,
                autofocus: widget.props.autofocus,
                autocorrect: widget.props.autoCorrect,
                isFloating: isFloating,
                contentInsertionConfiguration: ContentInsertionConfiguration(
                  onContentInserted: (content) => _onContentInserted(content, allowedTypes),
                ),
              ),
            ),
          ),
        );

        return PopScope(
          canPop: !_isPickerVisible,
          onPopInvokedWithResult: (didPop, _) {
            if (didPop) return;
            _hidePicker();
            // A command picked in the picker is typed after next.
            if (_effectiveController.value.command == null) return;
            _dismissCommandUnavailableSnackbar();
            _effectiveFocusNode.requestFocus();
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Both the pill and the picker sit on one backdrop painted behind
              // the whole composer. Reporting the pill's height keeps that
              // backdrop's fade confined to the pill, so the fade grows with the
              // pill but never stretches when the picker opens or closes.
              if (isFloating)
                _ReportHeight(
                  onHeightChanged: (height) => _pillHeight.value = height,
                  child: pill,
                )
              else
                pill,
              SizeTransition(
                sizeFactor: _pickerAnimation,
                // ignore: deprecated_member_use, alternative is only available since Flutter 3.44
                axisAlignment: -1,
                child: _buildInlineAttachmentPicker(context, allowedTypes),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInlineAttachmentPicker(
    BuildContext context,
    List<AttachmentPickerType> allowedTypes,
  ) {
    if (!_isPickerVisible) return const Empty();

    // Nothing is left to offer, for example after uploads are revoked while
    // the picker is open.
    if (allowedTypes.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _hidePicker();
      });
      return const Empty();
    }

    final useSystemPicker = switch (CurrentPlatform.type) {
      _ when widget.props.useSystemAttachmentPicker => true,
      PlatformType.android || PlatformType.ios => false,
      _ => true,
    };

    if (useSystemPicker) {
      return systemAttachmentPickerBuilder(
        context: context,
        controller: _effectiveController,
        allowedTypes: allowedTypes,
        optionsBuilder: widget.props.attachmentPickerOptionsBuilder,
        onError: _reportError,
        onPollNotSent: _handlePollNotSent,
      );
    }

    return tabbedAttachmentPickerBuilder(
      context: context,
      controller: _effectiveController,
      allowedTypes: allowedTypes,
      optionsBuilder: widget.props.attachmentPickerOptionsBuilder,
      onError: _reportError,
      onPollNotSent: _handlePollNotSent,
    );
  }

  // A poll that did not reach the channel, its creator still open. The app's
  // onError, if set, takes a failure in place of the alert; a send the app's
  // hook canceled says nothing.
  void _handlePollNotSent(MessageComposerSendResult result) {
    if (result is SendCanceled) return;
    if (widget.props.onError case final onError?) {
      if (result case SendFailed(:final error, :final stackTrace)) {
        onError(error, stackTrace);
      }
      return;
    }
    final cooldown = _effectiveController.cooldown.value.inSeconds;
    if (result case SendBlocked(reason: SendBlockedReason.slowModeActive)) {
      return _showErrorAlert(context.translations.slowModeOnLabel(cooldown));
    }
    return _showErrorAlert();
  }

  // Validates [command]: on disabled, surfaces the "unavailable" snackbar and
  // bails. On valid, activates the command and closes the picker.
  void _onCommandSelected(Command command) {
    final reason = _effectiveController.validateCommand(command);
    if (reason != null) return _showCommandUnavailableSnackbar(reason);

    _dismissCommandUnavailableSnackbar();
    _effectiveController.setCommand(command);

    _hidePicker(); // Close the picker
    _effectiveFocusNode.requestFocus();
  }

  StreamSnackbarController? _commandUnavailableSnackbarController;
  void _showCommandUnavailableSnackbar(CommandBlockedReason reason) {
    final messenger = StreamSnackbarMessenger.maybeOf(context);
    if (messenger == null) return;

    final translations = context.translations;
    final message = switch (reason) {
      .editing => translations.commandUnavailableWhileEditingError,
      .quoting => translations.commandUnavailableWhileQuotingError,
      _ => translations.commandUnavailableError,
    };

    _commandUnavailableSnackbarController = messenger.show(
      StreamSnackbar(message: Text(message), variant: .error),
      replace: true,
    );
  }

  // Dismiss the "command unavailable" snackbar if it's currently shown.
  //
  // This is typically useful to prevent stale error messages from lingering after the user has
  // taken an action that resolves the issue (e.g. selecting a different command, removing the quoted message, etc.).
  void _dismissCommandUnavailableSnackbar() {
    _commandUnavailableSnackbarController?.close();
    _commandUnavailableSnackbarController = null;
  }

  bool _shouldShowSendToChannelCheckbox() {
    if (!widget.props.enableAlsoSendToChannel) return false;
    return _effectiveController.parentId != null;
  }

  Widget _buildNoPermissionMessage(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
      child: Text(
        context.translations.sendMessagePermissionError,
        style: context.streamTextInputTheme.style?.textStyle,
      ),
    );
  }

  // Returns the attachment picker types the user can add right now, from the
  // composer's capabilities, the channel configuration and context.
  List<AttachmentPickerType> _getAllowedAttachmentPickerTypes() {
    if (!widget.props.enableAttachments) return const [];

    final controller = _effectiveController;
    final capabilities = controller.capabilities.value;
    final channel = controller.channel;
    final channelConfig = channel.state != null ? channel.config : null;
    final inThreadOrEdit = controller.parentId != null || controller.isEditing;

    final allowedTypes = widget.props.allowedAttachmentPickerTypes.where(
      (type) => switch (type) {
        ImagesPickerType() ||
        VideosPickerType() ||
        AudiosPickerType() ||
        FilesPickerType() => capabilities.canUploadFile,
        // Polls are not sent to threads, as edits or before the channel is
        // created, and need the channel's permission.
        PollPickerType() => capabilities.canSendPoll && !inThreadOrEdit,
        CommandPickerType() => channelConfig?.commands.isNotEmpty ?? false,
        CustomAttachmentPickerType() => true,
      },
    );

    return allowedTypes.toList(growable: false);
  }

  /// Toggles the inline attachment picker visibility.
  void _onAttachmentButtonPressed() => _isPickerVisible ? _hidePicker() : _showPicker();

  void _showPicker() {
    if (_isPickerVisible) {
      _pickerAnimationController.forward();
      return;
    }

    setState(() {
      _isPickerVisible = true;

      if (_effectiveFocusNode.hasFocus) {
        _effectiveFocusNode.unfocus();
      }
    });

    _pickerAnimationController.forward();
    _announcePickerStateChange(isOpen: true);
  }

  void _hidePicker() {
    if (!_isPickerVisible) return;

    _pickerAnimationController.reverse().then((_) {
      if (!mounted) return;
      setState(() => _isPickerVisible = false);
      _announcePickerStateChange(isOpen: false);
    });
  }

  void _announcePickerStateChange({required bool isOpen}) {
    final a11y = context.translations.accessibility;

    return StreamSemanticsAnnouncer.announce(
      context,
      assertiveness: .assertive,
      switch (isOpen) {
        true => a11y.attachmentPickerOpenedAnnouncement,
        false => a11y.attachmentPickerClosedAnnouncement,
      },
    );
  }

  String? _buildPlaceholder(BuildContext context) {
    final state = MessageInputPlaceholder.resolve(_effectiveController);
    return widget.props.placeholderBuilder.call(context, state);
  }

  // Adds [attachments] after copying their files, so they stay readable
  // until they are uploaded.
  //
  // When some are refused, only the first error is surfaced, to avoid
  // stacking error alerts; the allowed ones are still added.
  Future<void> _addAttachments(List<Attachment> attachments) async {
    final result = await runSafely(
      () => _effectiveController.addAttachments(attachments),
    );
    result.fold(
      onSuccess: (added) {
        final rejected = added.rejected.firstOrNull;
        if (rejected != null) _reportError(rejected.reason);
      },
      onFailure: _reportError,
    );
  }

  // Adds an image or GIF inserted from a keyboard such as Gboard. Accepted only
  // where the picker would accept an image, and validated the same way.
  void _onContentInserted(
    KeyboardInsertedContent content,
    List<AttachmentPickerType> allowedTypes,
  ) {
    // Commands carry no attachments.
    if (_commandEnabled) return;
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
    _addAttachments([image]).ignore();
  }

  // The name must carry an extension matching the keyboard's MIME type: the
  // attachment's MIME type, and so its upload validation, is derived from it.
  String _insertedContentFileName(KeyboardInsertedContent content) {
    final extension = content.mimeType.split('/').last;
    // Resolved from a name rather than compared to content.mimeType directly,
    // so a non-standard type such as image/jpg still matches a .jpg name.
    final expected = 'file.$extension'.mediaType?.mimeType;

    final lastSegment = Uri.tryParse(content.uri)?.pathSegments.lastOrNull;
    if (lastSegment != null && lastSegment.mediaType?.mimeType == expected) return lastSegment;

    return 'keyboard_${DateTime.now().millisecondsSinceEpoch}.$extension';
  }

  // Reports [error] to onError when set. Otherwise a refused file is
  // explained to the user, and anything else goes to FlutterError.reportError.
  void _reportError(Object error, [StackTrace? stackTrace]) {
    if (widget.props.onError case final onError?) {
      return onError(error, stackTrace ?? StackTrace.current);
    }

    if (error is CommandUnavailableError) return _showCommandUnavailableSnackbar(error.reason);
    if (error is StreamAttachmentValidationError) return _showErrorAlert(_describeAttachmentError(error));

    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stackTrace,
        library: 'stream_chat_flutter',
        context: ErrorDescription('in the message composer'),
        silent: error is StreamApiException || error is StreamNetworkException,
      ),
    );
  }

  String _describeAttachmentError(StreamAttachmentValidationError error) {
    final translations = context.translations;
    return switch (error) {
      AttachmentBlockedError(:final fileExtension) => translations.fileTypeNotSupportedError(fileExtension),
      AttachmentTooLargeError(:final maxSize) => translations.fileTooLargeError(maxSize / (1024 * 1024)),
      AttachmentLimitExceededError(:final maxCount) => translations.attachmentLimitExceedError(maxCount),
      _ => error.message,
    };
  }

  /// Sends the current message
  Future<void> sendMessage() async {
    final controller = _effectiveController;
    // A message that would not be sent is still handed to send, which says
    // why, without closing the picker or reloading the channel for it.
    if (!controller.canSend) return _handleSendResult(await controller.sendMessage());

    _hidePicker();

    if (controller.isEditingScheduled) return _saveScheduled(controller);

    // If the channel is not up to date, it is reloaded first, so the message
    // shows at the end of the list.
    if (StreamChannel.maybeOf(context) case final streamChannel?) {
      final state = streamChannel.channel.state;
      if (state != null && !state.isUpToDate) {
        await streamChannel.reloadChannel();

        // Waits for the frame with the reloaded channel before sending.
        await WidgetsBinding.instance.endOfFrame;
      }
    }

    _handleSendResult(await controller.sendMessage());

    if (mounted) {
      final keepFocus = switch (widget.props.focusAfterSend) {
        FocusAfterSend.keep => true,
        FocusAfterSend.release => false,
        _ => !_commandEnabled,
      };
      if (keepFocus) {
        FocusScope.of(context).requestFocus(_effectiveFocusNode);
      } else {
        FocusScope.of(context).unfocus();
      }
    }
  }

  // Whether scheduling is offered, by the props or else the app's
  // configuration.
  bool get _enableScheduling {
    final enableScheduling = widget.props.enableScheduling;
    if (enableScheduling != null) return enableScheduling;
    return StreamChatConfiguration.of(context).scheduledMessagesEnabled;
  }

  // A long press of send schedules the message, where the current user may.
  VoidCallback? _sendLongPressOf(StreamMessageComposerController controller) {
    if (!_enableScheduling) return null;
    // A channel not created yet can't tell, so it doesn't schedule until it
    // is.
    if (controller.channel.state == null) return null;
    if (!controller.capabilities.value.canScheduleMessage) return null;
    return _scheduleMessage;
  }

  // Schedules the message for a time picked from the schedule sheet, which
  // shows why when it isn't scheduled.
  Future<void> _scheduleMessage() async {
    final controller = _effectiveController;
    final showScheduleError = _scheduleErrorShower();
    // Hidden first, so the keyboard doesn't close as the sheet opens.
    _effectiveFocusNode.unfocus();
    final message = controller.value.toMessage(parentId: controller.parentId);
    MessageComposerSendResult? result;
    final scheduledAt = await showStreamScheduleMessageSheet(
      context: context,
      channel: controller.channel,
      message: message,
      onSchedule: (at) async => result = await _schedule(at),
    );
    if (scheduledAt == null) return;
    if (result case final result?) _handleScheduleResult(result, showScheduleError);
  }

  // Schedules the message at [scheduledAt] with the app's onScheduleMessage,
  // or else the controller.
  Future<MessageComposerSendResult> _schedule(DateTime scheduledAt) {
    if (mounted) _hidePicker();
    final onScheduleMessage = widget.props.onScheduleMessage;
    if (onScheduleMessage != null) return onScheduleMessage(scheduledAt);
    return _effectiveController.scheduleMessage(scheduledAt);
  }

  // Saves the edit of a scheduled message, at a time picked from the time
  // sheet when it needs a new one.
  Future<void> _saveScheduled(StreamMessageComposerController controller) async {
    // Saving ends the edit at once, which may remove the composer before the
    // save fails, so why it failed is shown on the screen.
    final showScheduleError = _scheduleErrorShower(onScreen: true);
    final saved = await controller.sendMessage();
    if (saved != const SendBlocked(SendBlockedReason.rescheduleRequired)) {
      return _handleScheduleResult(saved, showScheduleError);
    }
    if (!mounted) return;

    final message = controller.value.toMessage(parentId: controller.parentId);
    MessageComposerSendResult? result;
    final scheduledAt = await showStreamScheduleTimeSheet(
      context: context,
      channel: controller.channel,
      message: message,
      onSchedule: (at) async => result = await _schedule(at),
    );
    if (scheduledAt == null) return;
    if (result case final result?) _handleScheduleResult(result, showScheduleError);
  }

  // Says why a schedule ended without scheduling, where the sheet didn't.
  //
  // Its error is shown with [showScheduleError] even once the composer is
  // gone; the rest only while it is still shown.
  void _handleScheduleResult(
    MessageComposerSendResult result,
    _ScheduleErrorShower showScheduleError,
  ) {
    showScheduleError(result);
    if (!mounted) return;
    if (result case SendSucceeded()) {
      widget.props.onMessageSent?.call(context, MessageSentDetails(result: result));
    } else if (result case SendBlocked(reason: SendBlockedReason.linksNotAllowed)) {
      _showLinksNotAllowedSheet();
    }
  }

  // Shows why a schedule failed, with what that needs taken now.
  //
  // It shows on the screen when [onScreen], as the composer's own snackbars
  // go with it.
  _ScheduleErrorShower _scheduleErrorShower({bool onScreen = false}) {
    // This State is built inside the composer's popup, so the screen's
    // messenger is the one above it.
    final popup = onScreen ? context.findAncestorStateOfType<State<StreamSnackbarPopup>>() : null;
    final messenger = StreamSnackbarMessenger.maybeOf(popup?.context ?? context);
    final translations = context.translations;
    final channel = _effectiveController.channel;

    void show(String text) {
      // The composer's own messenger is gone once it is.
      if (!onScreen && !mounted) return;
      messenger?.show(StreamSnackbar(message: Text(text), variant: .error));
    }

    // Whether the scheduled message listed for [message] has an attachment
    // that failed to upload.
    bool hasFailedUpload(Message message) {
      final scheduledMessages = channel.client.state.scheduledMessages;
      final listed = scheduledMessages.where((it) => it.id == message.id).firstOrNull;
      final attachments = listed?.message.attachments ?? const <Attachment>[];
      return attachments.any((it) => it.uploadState.isFailed);
    }

    return (result) {
      if (result case SendBlocked(reason: SendBlockedReason.quotedMessageDeleted)) {
        show(translations.scheduleQuotedMessageDeletedError);
      } else if (result case SendFailedButQueued(:final message) when hasFailedUpload(message)) {
        // Listed as failed, it is retried from the scheduled messages.
        show(translations.scheduledMessageAttachmentUploadFailedText);
      } else if (result case SendFailed(:final error)) {
        show(scheduleErrorText(translations, channel, error));
      }
    };
  }

  void _handleSendResult(MessageComposerSendResult result) {
    // The message is sent anyway; a composer that is gone shows nothing.
    if (!mounted) return;
    switch (result) {
      case SendScheduled():
        break;
      case SendSucceeded():
        widget.props.onMessageSent?.call(context, MessageSentDetails(result: result));
      case SendBlocked(reason: SendBlockedReason.linksNotAllowed):
        _showLinksNotAllowedSheet();
      case SendBlocked() || SendCanceled():
        break;
      case SendFailedButQueued(:final error, :final stackTrace):
        widget.props.onMessageSent?.call(context, MessageSentDetails(result: result));
        _reportError(error, stackTrace);
      case SendFailed(:final error, :final stackTrace):
        _reportError(error, stackTrace);
    }
  }

  void _showLinksNotAllowedSheet() {
    if (!mounted) return;
    showInfoBottomSheet(
      context,
      icon: Icon(
        context.streamIcons.exclamationCircleFill,
        color: context.streamColorScheme.accentError,
        size: 24,
      ),
      title: context.translations.linkDisabledError,
      details: context.translations.linkDisabledDetails,
      okText: context.translations.okLabel,
    );
  }

  void _showErrorAlert([String? description]) {
    if (!mounted) return;
    showModalBottomSheet(
      backgroundColor: context.streamColorScheme.backgroundElevation1,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      builder: (context) => ErrorAlertSheet(errorDescription: description),
    );
  }

  @override
  void dispose() {
    _lifecycleListener?.dispose();
    _pickerAnimation.dispose();
    _pickerAnimationController.dispose();
    _audioRecorderController.dispose();
    // Disposing saves what was written as the draft.
    _controller?.dispose();
    _effectiveFocusNode.removeListener(_focusNodeListener);
    _focusNode?.dispose();
    _pillHeight.dispose();
    super.dispose();
  }
}

// Paints the floating composer's whole background in a single pass: a fade from
// transparent to the solid backdrop color across the top fadeExtent logical
// pixels (the height of the pill), then the solid color for the remaining height
// (the attachment picker and the safe-area zone).
//
// One paint rather than several abutting ones is what makes this seamless.
// Separate fills would each be antialiased where they meet, and because they
// composite in sequence their coverages don't sum to 1 — leaving a hairline of
// the message list visible between them.
//
// fadeExtent is read at paint time rather than baked in at build time, so the
// fade tracks the pill as it grows (attachments, a quoted message, wrapped
// text) while staying independent of the total height. That is what keeps the
// fade from stretching when the picker opens or closes.
class _FloatingComposerBackdropPainter extends CustomPainter {
  _FloatingComposerBackdropPainter({
    required this.animation,
    required this.restColor,
    required this.raisedColor,
    required this.fadeExtent,
  }) : super(repaint: Listenable.merge([animation, fadeExtent]));

  // Animation that drives the backdrop color from restColor to raisedColor as
  // the attachment picker opens.
  final Animation<double> animation;

  // The backdrop color at rest, with the picker closed.
  final Color restColor;

  // The backdrop color with the picker fully open.
  final Color raisedColor;

  final ValueNotifier<double> fadeExtent;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    final color = Color.lerp(restColor, raisedColor, animation.value)!;

    // The gradient runs bottom-to-top, so the solid run is measured from the
    // bottom and the fade occupies the top `extent` pixels.
    final extent = math.min(fadeExtent.value, size.height);
    final solidFraction = (1 - extent / size.height).clamp(0.0, 1.0);

    final rect = Offset.zero & size;
    final gradient = streamFloatingFadeLinearGradient(
      color: color,
      solidFraction: solidFraction,
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
    );

    canvas.drawRect(rect, Paint()..shader = gradient.createShader(rect));
  }

  @override
  bool shouldRepaint(_FloatingComposerBackdropPainter oldDelegate) {
    return oldDelegate.restColor != restColor ||
        oldDelegate.raisedColor != raisedColor ||
        oldDelegate.animation != animation ||
        oldDelegate.fadeExtent != fadeExtent;
  }
}

// Reports [child]'s laid-out height via [onHeightChanged] during layout.
//
// Used to feed the pill's height to [_FloatingComposerBackdropPainter]. The
// callback fires inside `performLayout`, which is safe for the listener to turn
// into a repaint: the framework flushes all layout before any painting, so the
// backdrop sees the current height in the same frame.
class _ReportHeight extends SingleChildRenderObjectWidget {
  const _ReportHeight({required this.onHeightChanged, required super.child});

  final ValueChanged<double> onHeightChanged;

  @override
  _RenderReportHeight createRenderObject(BuildContext context) {
    return _RenderReportHeight(onHeightChanged: onHeightChanged);
  }

  @override
  void updateRenderObject(BuildContext context, _RenderReportHeight renderObject) {
    renderObject.onHeightChanged = onHeightChanged;
  }
}

class _RenderReportHeight extends RenderProxyBox {
  _RenderReportHeight({required this.onHeightChanged});

  ValueChanged<double> onHeightChanged;

  @override
  void performLayout() {
    super.performLayout();
    onHeightChanged(size.height);
  }
}

/// Composer rules shared by the composer's widgets.
@internal
extension ComposerWriteAccessX on StreamMessageComposerController {
  /// Whether slow mode holds back what is being written.
  ///
  /// An edit of a stored message is not held back, but a bounced one is sent as
  /// a new message.
  bool get isHeldBySlowMode {
    if (!isSlowModeActive) return false;
    return value.messageBeingEdited?.isBouncedWithError ?? true;
  }
}

// Shows why a schedule failed.
typedef _ScheduleErrorShower = void Function(MessageComposerSendResult result);

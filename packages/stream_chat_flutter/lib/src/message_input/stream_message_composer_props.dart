import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../stream_chat_flutter.dart';

/// The focus a composer keeps or releases after a message is sent.
///
/// More modes may be added, so a `switch` over one needs a default case.
///
/// See also:
///
///  * [StreamMessageComposerProps.focusAfterSend], which takes one.
extension type const FocusAfterSend(String _) implements String {
  /// Keeps focus, so the keyboard stays open.
  static const keep = FocusAfterSend('keep');

  /// Releases focus, so the keyboard closes.
  static const release = FocusAfterSend('release');

  /// Keeps focus unless the message ran a command.
  static const keepUnlessCommand = FocusAfterSend('keepUnlessCommand');
}

/// Signature for [StreamMessageComposerProps.onMessageSent].
typedef MessageSentCallback = void Function(
  BuildContext context,
  MessageSentDetails details,
);

/// The details of a message the composer sent.
final class MessageSentDetails {
  /// Creates the details of a send that succeeded with [result].
  const MessageSentDetails({required this.result});

  /// The outcome of the send, which has the sent message.
  final SendSucceeded result;
}

/// Properties for [StreamMessageComposer] and [DefaultStreamMessageComposer].
final class StreamMessageComposerProps {
  /// Creates the props for a [StreamMessageComposer].
  const StreamMessageComposerProps({
    this.controller,
    this.parentId,
    this.config,
    this.focusNode,
    this.surfaceStyle,
    this.placeholderBuilder = defaultPlaceholderBuilder,
    this.enableSafeArea,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.sentences,
    this.autofocus = false,
    this.autocorrect = true,
    this.focusAfterSend = FocusAfterSend.keepUnlessCommand,
    this.sendMessageKeyPredicate = defaultSendMessageKeyPredicate,
    this.clearQuotedMessageKeyPredicate = defaultClearQuotedMessageKeyPredicate,
    this.enableAttachments = true,
    this.allowedAttachmentPickerTypes = AttachmentPickerType.values,
    this.useSystemAttachmentPicker = false,
    this.attachmentPickerOptionsBuilder,
    this.enableVoiceRecording = true,
    this.sendVoiceRecordingAutomatically = false,
    this.voiceRecordingFeedback = const AudioRecorderFeedback(),
    this.enableAlsoSendToChannel = true,
    this.enableScheduling,
    this.autocompleteBuilder,
    this.onSendPressed,
    this.onSendLongPress,
    this.onMessageSent,
    this.onError,
  }) : assert(
         controller == null || parentId == null,
         'Pass parentId to the controller instead, when a controller is given.',
       ),
       assert(
         controller == null || config == null,
         'Pass config to the controller instead, when a controller is given.',
       );

  /// The controller for the message composer.
  ///
  /// If `null`, the composer creates one for the channel in scope, with
  /// [parentId] and [config], and disposes it. The composer saves the draft
  /// when it is removed.
  final StreamMessageComposerController? controller;

  /// The id of the thread's parent message, for a composer that writes in a
  /// thread.
  ///
  /// Only for a composer without a [controller], which has its own
  /// [StreamMessageComposerController.parentId]. It is read when the composer
  /// creates its own controller, so a later change doesn't apply; give the
  /// composer a new [Key] to write in another thread.
  final String? parentId;

  /// The settings of the composer's own controller.
  ///
  /// A setting left out here is taken from
  /// [StreamChatConfigurationData.messageComposer].
  ///
  /// Only for a composer without a [controller]. It is read when the composer
  /// creates its own controller, so a later change doesn't apply; give the
  /// composer a new [Key] to use other settings.
  final StreamMessageComposerConfig? config;

  /// The focus node of the text field.
  ///
  /// Suggestions show only while the field has focus.
  final FocusNode? focusNode;

  /// The surface style of the message composer.
  ///
  /// When `null`, falls back to [StreamMessageComposerThemeData.surfaceStyle],
  /// then the ambient [StreamSurfaceStyle].
  final StreamSurfaceStyle? surfaceStyle;

  /// Builds the placeholder text for the composer's current
  /// [MessageInputPlaceholder].
  ///
  /// Defaults to [defaultPlaceholderBuilder]; see it for falling back to the
  /// defaults.
  final MessageInputPlaceholderBuilder placeholderBuilder;

  /// Whether the composer avoids the system insets.
  ///
  /// When `null`, it does.
  final bool? enableSafeArea;

  /// The keyboard type of the text field.
  ///
  /// When `null`, a multiline keyboard is used.
  final TextInputType? keyboardType;

  /// The type of action button to use for the keyboard.
  final TextInputAction? textInputAction;

  /// {@macro flutter.widgets.editableText.textCapitalization}
  final TextCapitalization textCapitalization;

  /// Whether the text field takes focus when the composer is first shown.
  ///
  /// Defaults to false.
  final bool autofocus;

  /// Whether the text field autocorrects the text.
  ///
  /// Defaults to true.
  final bool autocorrect;

  /// The focus the composer keeps or releases after a message is sent.
  ///
  /// Defaults to [FocusAfterSend.keepUnlessCommand].
  final FocusAfterSend focusAfterSend;

  /// Whether a key event sends the message.
  ///
  /// Defaults to [defaultSendMessageKeyPredicate], which matches Enter without
  /// Shift on platforms other than Android and iOS.
  final KeyEventPredicate sendMessageKeyPredicate;

  /// Whether a key event removes the quoted message.
  ///
  /// The quote is removed only while the text is empty. Defaults to
  /// [defaultClearQuotedMessageKeyPredicate], which matches Escape on
  /// platforms other than Android and iOS.
  final KeyEventPredicate clearQuotedMessageKeyPredicate;

  /// Whether the user can add attachments.
  ///
  /// When false, the attachment button is hidden, and dropped files and
  /// images inserted from the keyboard or clipboard are rejected. Voice notes
  /// are controlled by [enableVoiceRecording], and the picker's tabs by
  /// [allowedAttachmentPickerTypes].
  ///
  /// Defaults to true.
  final bool enableAttachments;

  /// The attachment types the user can add.
  ///
  /// Applies to the attachment picker, dropped files and images inserted from
  /// the keyboard. A type is only accepted when the channel allows it.
  ///
  /// Defaults to [AttachmentPickerType.values].
  final List<AttachmentPickerType> allowedAttachmentPickerTypes;

  /// Whether the platform's own picker is used for attachments.
  ///
  /// It needs fewer permissions than the composer's picker. Platforms other
  /// than Android and iOS always use it.
  ///
  /// Defaults to false.
  final bool useSystemAttachmentPicker;

  /// Builds the attachment picker's options from its default options.
  ///
  /// The builder can reorder, remove or add to the defaults. When `null`, the
  /// default options are shown.
  final AttachmentPickerOptionsBuilder? attachmentPickerOptionsBuilder;

  /// Whether the voice recording button is shown.
  ///
  /// The button is only shown when the channel allows uploads.
  ///
  /// Defaults to true.
  final bool enableVoiceRecording;

  /// Whether a voice recording is sent as soon as it is finished.
  ///
  /// A recording is finished, for example, when the microphone is released.
  ///
  /// Defaults to false.
  final bool sendVoiceRecordingAutomatically;

  /// The feedback handler for voice recording interactions.
  ///
  /// Defaults to [AudioRecorderFeedback] with feedback enabled;
  /// [AudioRecorderFeedback.disabled] turns it off. To customize it, consider
  /// extending [AudioRecorderFeedback]:
  ///
  /// ```dart
  /// class CustomFeedback extends AudioRecorderFeedback {
  ///   @override
  ///   Future<void> onRecordStart(BuildContext context) async {
  ///     await HapticFeedback.heavyImpact();
  ///   }
  /// }
  ///
  /// StreamMessageComposer(
  ///   voiceRecordingFeedback: CustomFeedback(),
  /// )
  /// ```
  final AudioRecorderFeedback voiceRecordingFeedback;

  /// Whether a thread reply shows the option to also send it to the channel.
  ///
  /// Defaults to true.
  final bool enableAlsoSendToChannel;

  /// Whether the composer's own scheduling is offered.
  ///
  /// When the current user is allowed to schedule messages, a long press on
  /// the send button schedules the message. It has no effect when
  /// [onSendLongPress] is set.
  ///
  /// When `null`, it uses
  /// [StreamChatConfigurationData.scheduledMessagesEnabled].
  final bool? enableScheduling;

  /// Builds the suggestions shown while a trigger is typed.
  ///
  /// When `null`, a [StreamAutocompleteView] builds them. A builder that builds
  /// only some suggestions can return a [DefaultStreamAutocompleteView] for
  /// the rest, or a [StreamAutocompleteView] to keep an app-wide
  /// `autocompleteView`.
  ///
  /// Selecting a command that can't be used doesn't set it, whichever view
  /// builds the suggestions. The composer explains why in a snackbar, or
  /// reports a [CommandBlockedError] to [onError] when it is set.
  ///
  /// See also:
  ///
  ///  * [StreamMessageComposerConfig.autocompleteTriggers], which sets the
  ///    triggers that open suggestions.
  ///  * [StreamAutocomplete.autocompleteBuilder], which shows a sample.
  final StreamComponentBuilder<StreamAutocompleteViewProps>? autocompleteBuilder;

  /// Called when send is pressed, instead of the composer's own send.
  ///
  /// The send button, the send key and an automatic voice note send all call
  /// it. It reads the message from [controller], and the composer doesn't
  /// check, explain or clear anything;
  /// [StreamMessageComposerController.sendBlockedReason] says whether, and why,
  /// the message can't be sent. When `null`, the composer sends the message,
  /// and explains a message that can't be sent.
  final VoidCallback? onSendPressed;

  /// Called when the send button is long-pressed, instead of the composer's
  /// own scheduling.
  ///
  /// It reads the message from [controller], and the composer doesn't check,
  /// explain or clear anything;
  /// [StreamMessageComposerController.scheduleBlockedReason] says whether, and
  /// why, it can't be scheduled. When `null`, a long press schedules the
  /// message where [enableScheduling] is on and the current user is allowed to
  /// schedule, and explains a message that can't be scheduled.
  final VoidCallback? onSendLongPress;

  /// Called after a message sent by the composer is added to the channel.
  ///
  /// This includes polls and saved edits. A scheduled message, or an edit of
  /// one, isn't reported, unless its time had passed and it was sent right
  /// away.
  ///
  /// A send that fails, even one the channel queues for retry, isn't reported
  /// here; it goes to [onError].
  final MessageSentCallback? onMessageSent;

  /// Called with every problem the composer runs into.
  ///
  /// These are a file rejected by the upload rules, a selected command that
  /// can't be used (a [CommandBlockedError]), a send that is blocked (a
  /// [SendBlockedError]) or fails, and an attachment picker that fails.
  ///
  /// When set, the composer shows nothing for them; when `null`, it explains
  /// each one in a snackbar.
  ///
  /// A send can fail after the composer is removed, so check that a
  /// [BuildContext] is still mounted before using it here.
  final ErrorListener? onError;

  /// The default [sendMessageKeyPredicate].
  ///
  /// Matches Enter pressed without Shift, on platforms other than Android and
  /// iOS.
  static bool defaultSendMessageKeyPredicate(FocusNode node, KeyEvent event) {
    if (CurrentPlatform.isAndroid || CurrentPlatform.isIos) return false;

    // Shift+Enter adds a new line.
    if (HardwareKeyboard.instance.isShiftPressed) return false;

    return event.logicalKey == .enter && event is KeyDownEvent;
  }

  /// The default [clearQuotedMessageKeyPredicate].
  ///
  /// Matches Escape pressed, on platforms other than Android and iOS.
  static bool defaultClearQuotedMessageKeyPredicate(FocusNode node, KeyEvent event) {
    if (CurrentPlatform.isAndroid || CurrentPlatform.isIos) return false;

    return event.logicalKey == .escape && event is KeyDownEvent;
  }

  /// The default [placeholderBuilder].
  ///
  /// Returns [Translations.slowModeOnLabel] during slow mode,
  /// [Translations.searchGifLabel] for `/giphy`,
  /// [Translations.commandUsernameLabel] for `/mute`, `/unmute`, `/ban` and
  /// `/unban`, and [Translations.writeAMessageLabel] otherwise. To change one
  /// case and keep the rest, consider falling back to it:
  ///
  /// ```dart
  /// placeholderBuilder: (context, placeholder) => switch (placeholder) {
  ///   CommandPlaceholder(command: Command(name: 'weather')) =>
  ///     'Type a city name',
  ///   _ => StreamMessageComposerProps.defaultPlaceholderBuilder(
  ///     context,
  ///     placeholder,
  ///   ),
  /// },
  /// ```
  static String? defaultPlaceholderBuilder(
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

  /// Creates a copy of these props but with the given fields replaced with the
  /// new values.
  StreamMessageComposerProps copyWith({
    StreamMessageComposerController? controller,
    String? parentId,
    StreamMessageComposerConfig? config,
    FocusNode? focusNode,
    StreamSurfaceStyle? surfaceStyle,
    MessageInputPlaceholderBuilder? placeholderBuilder,
    bool? enableSafeArea,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    TextCapitalization? textCapitalization,
    bool? autofocus,
    bool? autocorrect,
    FocusAfterSend? focusAfterSend,
    KeyEventPredicate? sendMessageKeyPredicate,
    KeyEventPredicate? clearQuotedMessageKeyPredicate,
    bool? enableAttachments,
    List<AttachmentPickerType>? allowedAttachmentPickerTypes,
    bool? useSystemAttachmentPicker,
    AttachmentPickerOptionsBuilder? attachmentPickerOptionsBuilder,
    bool? enableVoiceRecording,
    bool? sendVoiceRecordingAutomatically,
    AudioRecorderFeedback? voiceRecordingFeedback,
    bool? enableAlsoSendToChannel,
    bool? enableScheduling,
    StreamComponentBuilder<StreamAutocompleteViewProps>? autocompleteBuilder,
    VoidCallback? onSendPressed,
    VoidCallback? onSendLongPress,
    MessageSentCallback? onMessageSent,
    ErrorListener? onError,
  }) {
    return StreamMessageComposerProps(
      controller: controller ?? this.controller,
      parentId: parentId ?? this.parentId,
      config: config ?? this.config,
      focusNode: focusNode ?? this.focusNode,
      surfaceStyle: surfaceStyle ?? this.surfaceStyle,
      placeholderBuilder: placeholderBuilder ?? this.placeholderBuilder,
      enableSafeArea: enableSafeArea ?? this.enableSafeArea,
      keyboardType: keyboardType ?? this.keyboardType,
      textInputAction: textInputAction ?? this.textInputAction,
      textCapitalization: textCapitalization ?? this.textCapitalization,
      autofocus: autofocus ?? this.autofocus,
      autocorrect: autocorrect ?? this.autocorrect,
      focusAfterSend: focusAfterSend ?? this.focusAfterSend,
      sendMessageKeyPredicate: sendMessageKeyPredicate ?? this.sendMessageKeyPredicate,
      clearQuotedMessageKeyPredicate: clearQuotedMessageKeyPredicate ?? this.clearQuotedMessageKeyPredicate,
      enableAttachments: enableAttachments ?? this.enableAttachments,
      allowedAttachmentPickerTypes: allowedAttachmentPickerTypes ?? this.allowedAttachmentPickerTypes,
      useSystemAttachmentPicker: useSystemAttachmentPicker ?? this.useSystemAttachmentPicker,
      attachmentPickerOptionsBuilder: attachmentPickerOptionsBuilder ?? this.attachmentPickerOptionsBuilder,
      enableVoiceRecording: enableVoiceRecording ?? this.enableVoiceRecording,
      sendVoiceRecordingAutomatically: sendVoiceRecordingAutomatically ?? this.sendVoiceRecordingAutomatically,
      voiceRecordingFeedback: voiceRecordingFeedback ?? this.voiceRecordingFeedback,
      enableAlsoSendToChannel: enableAlsoSendToChannel ?? this.enableAlsoSendToChannel,
      enableScheduling: enableScheduling ?? this.enableScheduling,
      autocompleteBuilder: autocompleteBuilder ?? this.autocompleteBuilder,
      onSendPressed: onSendPressed ?? this.onSendPressed,
      onSendLongPress: onSendLongPress ?? this.onSendLongPress,
      onMessageSent: onMessageSent ?? this.onMessageSent,
      onError: onError ?? this.onError,
    );
  }
}

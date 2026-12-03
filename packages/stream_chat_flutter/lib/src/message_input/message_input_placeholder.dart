import 'package:flutter/widgets.dart';
import '../../stream_chat_flutter.dart';
import 'stream_message_composer.dart' show ComposerWriteAccessX;

/// Sealed hierarchy describing why a particular placeholder is shown in
/// [StreamMessageComposer].
///
/// The state is resolved once per rebuild from the current
/// [StreamMessageComposerController] using [MessageInputPlaceholder.resolve],
/// then handed to a [MessageInputPlaceholderBuilder] to produce the actual
/// placeholder string that gets passed down to the underlying
/// [StreamChatMessageInput].
///
/// Each case carries the contextual data relevant to that state — for example
/// [SlowModePlaceholder.cooldownTimeOut] for the remaining cooldown, or
/// [AttachmentsPlaceholder.attachments] for the pending attachments — so a
/// custom builder can use it to render rich, context-aware placeholders.
///
/// More cases may be added, so a `switch` over one needs a default case:
///
/// ```dart
/// String? myPlaceholderBuilder(
///   BuildContext context,
///   MessageInputPlaceholder placeholder,
/// ) {
///   final translations = context.translations;
///   return switch (placeholder) {
///     SlowModePlaceholder(:final cooldownTimeOut) =>
///       translations.slowModeOnLabel(cooldownTimeOut),
///     CommandPlaceholder(command: Command(name: 'giphy')) =>
///       translations.searchGifLabel,
///     CommandPlaceholder(command: Command(set: CommandSet.moderation)) =>
///       translations.commandUsernameLabel,
///     CommandPlaceholder(command: Command(name: 'weather')) =>
///       'Type a city name',
///     CommandPlaceholder() => translations.writeAMessageLabel,
///     AttachmentsPlaceholder() => translations.addACommentOrSendLabel,
///     _ => translations.writeAMessageLabel,
///   };
/// }
/// ```
sealed class MessageInputPlaceholder {
  /// Creates a new instance of [MessageInputPlaceholder].
  const MessageInputPlaceholder();

  /// Resolves the appropriate placeholder for the current state of the
  /// [controller].
  ///
  /// Precedence (highest to lowest):
  /// 1. [SlowModePlaceholder] when slow mode holds back the next message; an
  ///    edit of a sent message is not held back.
  /// 2. [CommandPlaceholder] when the message runs a command.
  /// 3. [AttachmentsPlaceholder] when there are pending attachments but no
  ///    text yet.
  /// 4. [WriteMessagePlaceholder] otherwise.
  factory MessageInputPlaceholder.resolve(
    StreamMessageComposerController controller,
  ) {
    if (controller.isHeldBySlowMode) {
      final seconds = controller.cooldown.value.inSeconds;
      return SlowModePlaceholder(cooldownTimeOut: seconds);
    }
    final value = controller.value;
    if (value.command case final command?) {
      return CommandPlaceholder(command: command);
    }
    if (value.attachments.isNotEmpty) {
      return AttachmentsPlaceholder(attachments: value.attachments);
    }
    return WriteMessagePlaceholder(isEditing: value.mode is! ComposingMode);
  }
}

/// Default placeholder shown when the input is idle and no other state
/// ([SlowModePlaceholder], [CommandPlaceholder], [AttachmentsPlaceholder])
/// applies.
///
/// [isEditing] is `true` when the input is editing an existing message rather
/// than composing a new one. Consumers can use this to swap the placeholder
/// text when in edit mode.
final class WriteMessagePlaceholder extends MessageInputPlaceholder {
  /// Creates a new instance of [WriteMessagePlaceholder].
  const WriteMessagePlaceholder({this.isEditing = false});

  /// Whether the input is editing an existing message.
  final bool isEditing;
}

/// Placeholder shown when the channel has slow mode active for the current
/// user.
///
/// The placeholder text typically tells the user how long they need to wait
/// before sending another message. The remaining cooldown is exposed both as
/// raw seconds via [cooldownTimeOut] and as a [Duration] via [cooldown] for
/// convenience when formatting timer strings.
final class SlowModePlaceholder extends MessageInputPlaceholder {
  /// Creates a new instance of [SlowModePlaceholder].
  const SlowModePlaceholder({required this.cooldownTimeOut});

  /// The remaining slow-mode cooldown in seconds.
  ///
  /// Mirrors [StreamMessageComposerController.cooldown], in whole seconds.
  final int cooldownTimeOut;

  /// The remaining slow-mode cooldown as a [Duration].
  Duration get cooldown => Duration(seconds: cooldownTimeOut);
}

/// Placeholder shown when the input has an active command.
///
/// Use the [command] to render command-specific guidance, for example
/// `@username` for `/mute` or `Search GIFs` for `/giphy`.
final class CommandPlaceholder extends MessageInputPlaceholder {
  /// Creates a new instance of [CommandPlaceholder].
  const CommandPlaceholder({required this.command});

  /// The command the message runs, such as `/giphy` or one the app defines.
  final Command command;
}

/// Placeholder shown when the input has pending attachments but no text yet.
///
/// The pending [attachments] are exposed so consumers can render a
/// context-aware placeholder (for example "Add a comment to your photo" when
/// the only attachment is an image).
final class AttachmentsPlaceholder extends MessageInputPlaceholder {
  /// Creates a new instance of [AttachmentsPlaceholder].
  const AttachmentsPlaceholder({required this.attachments});

  /// The pending attachments currently held by the input.
  ///
  /// OG link previews are still included here — filter them out via
  /// [Attachment.ogScrapeUrl] if you want only user-added attachments.
  final List<Attachment> attachments;
}

/// Returns the placeholder string shown inside [StreamMessageComposer]'s text
/// field.
///
/// Receives the current [MessageInputPlaceholder] state and may return a
/// localized string or `null` to show no placeholder.
typedef MessageInputPlaceholderBuilder = String? Function(BuildContext, MessageInputPlaceholder);

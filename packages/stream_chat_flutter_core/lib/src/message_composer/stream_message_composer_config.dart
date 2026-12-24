/// @docImport 'stream_message_composer_controller.dart';
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../stream_poll_controller.dart';
import 'attachments/stream_attachment_validator.dart';
import 'attachments/stream_message_composer_file_store.dart';
import 'autocomplete/stream_autocomplete_trigger.dart';
import 'autocomplete/triggers/stream_command_trigger.dart';
import 'autocomplete/triggers/stream_mention_trigger.dart';
import 'link_preview/message_composer_link_preview.dart';
import 'message_composer_value.dart';
import 'sender/message_composer_send_result.dart';

part 'stream_message_composer_config.freezed.dart';

/// The message a [MessageComposerValidator] checks.
///
/// See also:
///
///  * [StreamMessageComposerConfig.validator], which receives it.
@freezed
final class MessageComposerValidationDetails with _$MessageComposerValidationDetails {
  /// Creates the details for validating [value].
  const MessageComposerValidationDetails({
    required this.value,
  });

  /// The message being written.
  final MessageComposerValue value;
}

/// Signature for deciding whether a message can be sent.
///
/// Returns the reason it can't, or `null` if it can. An app can return a
/// reason of its own, and explain it to the user:
///
/// ```dart
/// validator: (details) {
///   if (details.value.text.length > 500) {
///     return const SendBlockedReason('tooLong');
///   }
///   return null;
/// },
/// ```
typedef MessageComposerValidator = SendBlockedReason? Function(MessageComposerValidationDetails details);

/// The settings and services a composer controller uses.
///
/// An app usually sets them once and shares them across its composers,
/// changing one for a single controller with `copyWith`:
///
/// ```dart
/// StreamMessageComposerController(
///   channel: channel,
///   config: appConfig.copyWith(draftsEnabled: false),
/// );
/// ```
///
/// See also:
///
///  * [StreamMessageComposerController], which takes them as its `config`.
@freezed
final class StreamMessageComposerConfig with _$StreamMessageComposerConfig {
  /// Creates composer settings.
  const StreamMessageComposerConfig({
    this.validator,
    this.draftsEnabled = true,
    this.typingEventsEnabled = true,
    this.linkPreviews = const LinkPreviewConfig(),
    this.attachmentValidator,
    this.fileStore,
    this.pollConfig = const PollConfig(),
    this.autocompleteTriggers = defaultAutocompleteTriggers,
  });

  /// The triggers used by default.
  ///
  /// They suggest commands after `/`, then mentions after `@`.
  static const defaultAutocompleteTriggers = <StreamAutocompleteTrigger>[
    StreamCommandTrigger(),
    StreamMentionTrigger(),
  ];

  /// The app's own check on the message being written.
  ///
  /// It runs after the channel, emptiness and location checks, and isn't
  /// called for polls.
  final MessageComposerValidator? validator;

  /// Whether unsent messages are saved as drafts and restored.
  ///
  /// A draft is restored only into an empty composer, and is deleted when a
  /// message is sent.
  final bool draftsEnabled;

  /// Whether typing sends typing events, so the channel shows the current
  /// user as typing.
  ///
  /// The channel's config also has to allow typing events.
  final bool typingEventsEnabled;

  /// How links in the message are previewed.
  ///
  /// Links aren't previewed when `null`.
  final LinkPreviewConfig? linkPreviews;

  /// The validator that checks attachments.
  ///
  /// When `null`, the composer uses [StreamAttachmentValidator.fromAppSettings]
  /// with the app's upload settings. A validator given here applies only its
  /// own upload rules.
  final StreamAttachmentValidator? attachmentValidator;

  /// The store that keeps picked files readable until they are uploaded.
  ///
  /// Files are added without being copied when `null`, the same as with
  /// [StreamMessageComposerFileStore.none].
  final StreamMessageComposerFileStore? fileStore;

  /// The options offered when a poll is created.
  ///
  /// They limit, for example, how many answers a poll can have.
  /// [StreamMessageComposerController.sendPoll] doesn't check a poll against
  /// them.
  final PollConfig pollConfig;

  /// The triggers that open suggestions, such as `@` for mentions.
  ///
  /// Each one needs its own [StreamAutocompleteTrigger.character]. When
  /// several match at the cursor, the first in this list is used. Nothing is
  /// suggested when the list is empty.
  final List<StreamAutocompleteTrigger> autocompleteTriggers;
}

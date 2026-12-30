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
/// reason of its own, which the message composer shows to the user:
///
/// ```dart
/// validator: (details) {
///   if (details.value.text.length > 500) {
///     return const SendBlockedReason('Use 500 characters or fewer');
///   }
///   return null;
/// },
/// ```
typedef MessageComposerValidator = SendBlockedReason? Function(MessageComposerValidationDetails details);

/// The settings and services a composer controller uses.
///
/// A setting that is `null` uses its default. An app usually shares one config
/// across its composers, and [merge] changes some settings for a single
/// controller:
///
/// ```dart
/// StreamMessageComposerController(
///   channel: channel,
///   config: appConfig.merge(
///     const StreamMessageComposerConfig(draftsEnabled: false),
///   ),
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
    this.draftsEnabled,
    this.typingEventsEnabled,
    this.linkPreviews,
    this.attachmentValidator,
    this.fileStore,
    this.pollConfig,
    this.autocompleteTriggers,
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
  /// called for polls. There is no such check when `null`.
  final MessageComposerValidator? validator;

  /// Whether unsent messages are saved as drafts and restored.
  ///
  /// A draft is restored only into an empty composer, and is deleted when a
  /// message is sent. Defaults to true.
  final bool? draftsEnabled;

  /// Whether typing sends typing events to the channel.
  ///
  /// They show the current user as typing. The channel's config also has to
  /// allow typing events. Defaults to true.
  final bool? typingEventsEnabled;

  /// How links in the message are previewed.
  ///
  /// Any link is previewed when `null`. Set [LinkPreviewConfig.enabled] to
  /// false to turn previews off.
  final LinkPreviewConfig? linkPreviews;

  /// The validator that checks attachments.
  ///
  /// When `null`, the composer uses [StreamAttachmentValidator.fromAppSettings]
  /// with the app's upload settings. A validator given here applies only its
  /// own upload rules.
  final StreamAttachmentValidator? attachmentValidator;

  /// The store that keeps picked files readable until they are uploaded.
  ///
  /// Use [StreamMessageComposerFileStore.none] to add files without copying
  /// them, which is also what a controller does when this is `null`.
  final StreamMessageComposerFileStore? fileStore;

  /// The options offered when a poll is created.
  ///
  /// They limit, for example, how many answers a poll can have.
  /// [StreamMessageComposerController.sendPoll] doesn't check a poll against
  /// them. The default [PollConfig] is used when `null`.
  final PollConfig? pollConfig;

  /// The triggers that open suggestions, such as `@` for mentions.
  ///
  /// They are tried in order, and the first one that matches the text at the
  /// cursor is used, even if it finds no options. Several can share a
  /// character: a trigger for `@` placed before [StreamMentionTrigger] replaces
  /// it wherever its [StreamAutocompleteTrigger.match] finds a query. Nothing
  /// is suggested when the list is empty.
  ///
  /// Defaults to [defaultAutocompleteTriggers].
  final List<StreamAutocompleteTrigger>? autocompleteTriggers;

  /// Returns these settings, with the ones set in [other] taking precedence.
  ///
  /// A setting that is `null` in [other] keeps its value here; use `copyWith`
  /// to clear one. Each setting is replaced as a whole: a [linkPreviews] set in
  /// [other] also replaces the filter of this one.
  StreamMessageComposerConfig merge(StreamMessageComposerConfig? other) {
    if (other == null) return this;
    return StreamMessageComposerConfig(
      validator: other.validator ?? validator,
      draftsEnabled: other.draftsEnabled ?? draftsEnabled,
      typingEventsEnabled: other.typingEventsEnabled ?? typingEventsEnabled,
      linkPreviews: other.linkPreviews ?? linkPreviews,
      attachmentValidator: other.attachmentValidator ?? attachmentValidator,
      fileStore: other.fileStore ?? fileStore,
      pollConfig: other.pollConfig ?? pollConfig,
      autocompleteTriggers: other.autocompleteTriggers ?? autocompleteTriggers,
    );
  }
}

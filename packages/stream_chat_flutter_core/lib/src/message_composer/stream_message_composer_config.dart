import 'package:freezed_annotation/freezed_annotation.dart';

import '../stream_poll_controller.dart';
import 'message_composer_link_preview.dart';
import 'message_composer_send_result.dart';
import 'message_composer_value.dart';
import 'stream_attachment_validator.dart';
import 'stream_message_composer_controller.dart';
import 'stream_message_composer_file_store.dart';
import 'stream_message_composer_interceptor.dart';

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
  @override
  final MessageComposerValue value;
}

/// What a send is of, as [MessageComposerSendDetails.kind] says.
///
/// More kinds may be added, so a `switch` over one needs a default case.
///
/// See also:
///
///  * [MessageComposerSendResultDetails], which carries it with the outcome.
///  * [StreamMessageComposerInterceptor], which reads it.
extension type const MessageComposerSendKind(String _) implements String {
  /// A new message written in the composer.
  ///
  /// It includes an edit sent as a new message, because the message being
  /// edited was bounced by moderation or never reached the server.
  static const message = MessageComposerSendKind('message');

  /// An edit of a message already sent, which replaces it.
  static const edit = MessageComposerSendKind('edit');

  /// A poll, sent as a message on its own.
  static const poll = MessageComposerSendKind('poll');

  /// A new message scheduled to be sent later.
  static const scheduledMessage = MessageComposerSendKind('scheduledMessage');

  /// An edit of a scheduled message, saved at its time or at a new one.
  ///
  /// One whose send failed is scheduled again as a new message.
  static const scheduledEdit = MessageComposerSendKind('scheduledEdit');
}

/// Signature for deciding whether a message may be sent.
///
/// Returns why it may not, or `null` if it may. An app can return a reason
/// of its own, which the UI can explain:
///
/// ```dart
/// validator: (details) {
///   if (details.value.text.length > 500) {
///     return const SendBlockedReason('tooLong');
///   }
///   return null;
/// },
/// ```
typedef MessageComposerValidator =
    SendBlockedReason? Function(
      MessageComposerValidationDetails details,
    );

/// The hooks and services a composer controller uses.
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
    this.interceptors = const [],
  });

  /// The check that decides whether a message may be sent.
  ///
  /// Its reason is reported after the channel's and [SendBlockedReason.empty],
  /// which come first. One that throws blocks the message with
  /// [SendBlockedReason.invalid]. Every message may be sent when `null`.
  ///
  /// It checks what is written, not polls or locations: [pollConfig] sets
  /// the rules a poll must meet, and an interceptor's
  /// [StreamMessageComposerInterceptor.onSend] can stop any send.
  @override
  final MessageComposerValidator? validator;

  /// Whether unsent messages are saved as drafts and restored.
  ///
  /// Defaults to true, and is the only switch: no channel setting turns
  /// drafts off. A draft is restored into an empty composer, saved on
  /// [StreamMessageComposerController.saveDraft] or dispose, and deleted
  /// once the message is sent.
  @override
  final bool draftsEnabled;

  /// Whether typing tells the channel the current user is typing.
  ///
  /// The channel's config also has to allow typing events.
  @override
  final bool typingEventsEnabled;

  /// How the links written in a message are previewed.
  ///
  /// Links are not previewed when `null`.
  @override
  final LinkPreviewConfig? linkPreviews;

  /// The validator that checks attachments.
  ///
  /// When `null`, the composer uses [StreamAttachmentValidator.fromAppSettings]
  /// with the app's upload settings. A validator given here applies only its
  /// own upload rules.
  @override
  final StreamAttachmentValidator? attachmentValidator;

  /// Keeps the files of picked attachments readable until they are uploaded.
  ///
  /// Files are added as they are when `null`, as with
  /// [StreamMessageComposerFileStore.none]. An app-wide configuration may put
  /// a store that copies the files in place of `null`.
  @override
  final StreamMessageComposerFileStore? fileStore;

  /// The rules a poll has to meet, such as how many options it has.
  ///
  /// A poll creator offers only what they allow, and
  /// [StreamMessageComposerController.sendPoll] refuses a poll that breaks
  /// them.
  @override
  final PollConfig pollConfig;

  /// The interceptors that change what the composer sends and saves.
  ///
  /// They also change what it fills itself with, such as a restored draft.
  /// They run in list order for a message leaving the composer, and in
  /// reverse order for one entering it.
  @override
  final List<StreamMessageComposerInterceptor> interceptors;
}

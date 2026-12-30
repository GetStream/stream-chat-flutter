// ignore_for_file: lines_longer_than_80_chars

import 'package:intl/intl.dart';
import 'package:jiffy/jiffy.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/date_formatter.dart';
import 'translations.dart';

/// Defines the accessibility (a11y) resource values used by the Stream Chat
/// widgets.
///
/// These values are attached to widgets via [Semantics], `tooltip:` params,
/// [Icon.semanticLabel], or dispatched imperatively via
/// [SemanticsService.announce]. They target screen readers and other
/// assistive technologies, and are surfaced through
/// [Translations.accessibility].
///
/// Labels that vary by who acted are split into one member per person rather
/// than composed from a word for "you". A locale that inflects its verb for
/// person cannot conjugate a name it is handed at runtime: German needs "Du
/// hast geantwortet" against "Han Solo hat geantwortet", and substituting "Du"
/// into the third-person form yields "Du hat geantwortet". The four reply
/// labels are the current example.
///
/// Every string has a US English default, so a subclass overrides only the
/// strings it translates.
///
/// See also:
///
///  * [DefaultAccessibilityTranslations], which provides only the US English
///    defaults.
///  * [Translations.accessibility], the getter that surfaces this on
///    [Translations].
abstract class AccessibilityTranslations {
  /// Creates the base [AccessibilityTranslations] with the given `localeName`.
  ///
  /// Subclasses forward the locale via `super.localeName` in their constructor.
  const AccessibilityTranslations({required this.localeName});

  /// The BCP-47 locale name of this translation, such as `'de'`.
  ///
  /// Only the strings a subclass overrides can format for it; the inherited
  /// defaults always format as US English.
  final String localeName;

  /// The tooltip for the send button in a [StreamMessageComposer].
  String get sendMessageTooltip => 'Send message';

  /// The tooltip for the send button in a [StreamMessageComposer] when
  /// editing an existing message.
  String get saveEditTooltip => 'Save edit';

  /// The tooltip for the send button in a [StreamMessageComposer] when
  /// sending a slash command.
  String get sendCommandTooltip => 'Send command';

  /// The tooltip for the slow-mode countdown button in a
  /// [StreamMessageComposer], showing the remaining `seconds` before the
  /// user can send another message.
  String slowModeTooltip({required int seconds}) {
    return Intl.plural(
      seconds,
      one: 'Slow mode: $seconds second',
      other: 'Slow mode: $seconds seconds',
      locale: 'en',
    );
  }

  /// The accessibility label for the voice-record button in a
  /// [StreamMessageComposer].
  String get recordVoiceRecordingLabel => 'Record voice message';

  /// The hint for long-pressing the send button of a [StreamMessageComposer]
  /// to schedule the message, such as "Schedule message".
  String get scheduleMessageHint => 'Schedule message';

  /// The tooltip for the cancel button while a voice recording is in
  /// progress.
  String get cancelRecordingTooltip => 'Cancel recording';

  /// The tooltip for the stop button while a voice recording is in
  /// progress.
  String get stopRecordingTooltip => 'Stop recording';

  /// The tooltip for the pause button of an ongoing voice recording.
  String get pauseRecordingTooltip => 'Pause recording';

  /// The tooltip for the resume button while a voice recording is paused.
  String get resumeRecordingTooltip => 'Resume recording';

  /// The tooltip for the send button on a completed voice recording.
  String get sendRecordingTooltip => 'Send recording';

  /// The accessibility label announcing the current recording `duration`
  /// on the locked-recording UI, e.g. 'Recording duration, 1 minute 23
  /// seconds' in United States English.
  String recordingDurationLabel({required Duration duration}) {
    return 'Recording duration, ${formatDuration(duration)}';
  }

  /// The accessibility label for the play button in a voice-recording
  /// preview (in the composer, before send), embedding the total
  /// `duration`.
  String voiceRecordingPreviewPlayLabel({required Duration duration}) {
    return 'Play voice recording, ${formatDuration(duration)}';
  }

  /// The accessibility label for the pause button in a voice-recording
  /// preview (in the composer, before send), embedding the total
  /// `duration`.
  String voiceRecordingPreviewPauseLabel({required Duration duration}) {
    return 'Pause voice recording, ${formatDuration(duration)}';
  }

  /// The tooltip for the attachment-picker button in a
  /// [StreamMessageComposer].
  String get attachmentPickerTooltip => 'Toggle attachment picker';

  /// The verbose hint read by VoiceOver on the attachment-picker toggle
  /// when the picker is closed (i.e. tapping will open it).
  String get attachmentPickerOpenHint => 'double tap to open attachment picker';

  /// The verbose hint read by VoiceOver on the attachment-picker toggle
  /// when the picker is open (i.e. tapping will close it).
  String get attachmentPickerCloseHint => 'double tap to close attachment picker';

  /// The `onTapHint` read by TalkBack on the attachment-picker toggle
  /// when the picker is closed. TalkBack prepends "double-tap to ".
  String get attachmentPickerOpenTapHint => 'open attachment picker';

  /// The `onTapHint` read by TalkBack on the attachment-picker toggle
  /// when the picker is open. TalkBack prepends "double-tap to ".
  String get attachmentPickerCloseTapHint => 'close attachment picker';

  /// The live-region announcement fired when the attachment picker opens.
  String get attachmentPickerOpenedAnnouncement => 'Attachment picker opened';

  /// The live-region announcement fired when the attachment picker closes.
  String get attachmentPickerClosedAnnouncement => 'Attachment picker closed';

  /// The accessibility label for a voice-recording attachment, including
  /// the `duration` when known.
  String voiceRecordingAttachmentLabel({Duration? duration}) {
    if (duration == null) return 'Voice message';
    return 'Voice message, ${formatDuration(duration)}';
  }

  /// The accessibility label for a video attachment, including the
  /// `title` when set.
  String videoAttachmentLabel({String? title}) {
    if (title == null || title.isEmpty) return 'Video';
    return 'Video, $title';
  }

  /// The accessibility label for a GIF attachment.
  String get gifAttachmentLabel => 'GIF';

  /// The accessibility label for a photo attachment, including the
  /// `title` when set.
  String imageAttachmentLabel({String? title}) {
    if (title == null || title.isEmpty) return 'Photo';
    return 'Photo, $title';
  }

  /// The screen-reader label for a quoted-message preview where the current
  /// user replied to their own message, e.g. `"You replied to your message"`.
  ///
  /// Combined with the quoted body as `"You replied to your message, see you
  /// tomorrow"`.
  String get outgoingReplyToOwnMessageLabel => 'You replied to your message';

  /// The screen-reader label for a quoted-message preview where the current
  /// user replied to [authorName]'s message, e.g. `"You replied to Leia's
  /// message"`.
  ///
  /// See [AccessibilityTranslations] for why the direction is part of the
  /// member rather than a substituted name. [authorName] is part of the string
  /// so every locale can form the possessive itself.
  String outgoingReplyToMessageLabel({required String authorName}) {
    return "You replied to $authorName's message";
  }

  /// The screen-reader label for a quoted-message preview where [replierName]
  /// replied to the current user's message, e.g. `"Han Solo replied to your
  /// message"`.
  ///
  /// [replierName] is the author of the message doing the quoting.
  String incomingReplyToOwnMessageLabel({required String replierName}) {
    return '$replierName replied to your message';
  }

  /// The screen-reader label for a quoted-message preview where [replierName]
  /// replied to [authorName]'s message, e.g. `"Han Solo replied to Leia's
  /// message"`.
  ///
  /// Both names are part of the string so every locale can form the possessive
  /// itself.
  String incomingReplyToMessageLabel({
    required String replierName,
    required String authorName,
  }) {
    return "$replierName replied to $authorName's message";
  }

  /// The screen-reader position of one attachment within a gallery, e.g.
  /// `"2 of 5"`.
  ///
  /// Combined with the type label as `"Photo, 2 of 5"`. [index] is 1-based.
  /// Only announced for galleries, where otherwise identical tiles need
  /// telling apart.
  String attachmentPositionLabel({required int index, required int total}) {
    return '$index of $total';
  }

  /// The tooltip for the play button on a sent voice-recording
  /// attachment.
  String get voiceRecordingPlayTooltip => 'Play';

  /// The tooltip for the pause button on a sent voice-recording
  /// attachment.
  String get voiceRecordingPauseTooltip => 'Pause';

  /// The tooltip shown while a voice-recording attachment is loading.
  String get voiceRecordingLoadingTooltip => 'Loading';

  /// The accessibility label for the channel-info affordance on a
  /// [StreamChannelHeader]'s avatar.
  String get channelInfoLabel => 'Channel info';

  /// The accessibility label for the message-actions icon in a message
  /// actions modal.
  String get messageActionsLabel => 'Message actions';

  /// The accessibility label for the send time of a scheduled message, with
  /// `scheduledAt` spelled out for screen-reader announcements.
  ///
  /// The `scheduledAt` is announced in local time.
  String scheduledMessageSendAtLabel({required DateTime scheduledAt}) {
    final date = formatDateTime(scheduledAt.toLocal());
    return 'Scheduled for $date';
  }

  /// The accessibility label for an image tile in the attachment-picker
  /// gallery, including a locale-aware timestamp for `createdAt` when
  /// provided.
  String galleryImageLabel({DateTime? createdAt}) {
    if (createdAt == null) return 'Photo';
    return 'Photo, ${formatDateTime(createdAt)}';
  }

  /// The accessibility label for a video tile in the attachment-picker
  /// gallery, including a locale-aware timestamp for `createdAt` and a
  /// spelled-out `duration` when provided.
  String galleryVideoLabel({
    DateTime? createdAt,
    Duration? duration,
  }) {
    final parts = <String>[
      'Video',
      if (duration != null) formatDuration(duration),
      if (createdAt != null) formatDateTime(createdAt),
    ];
    return parts.join(', ');
  }

  /// The `onTapHint` on [Semantics] for a gallery tile that would be
  /// selected on tap.
  String get selectMediaTapHint => 'select';

  /// The `onTapHint` on [Semantics] for a gallery tile that would be
  /// deselected on tap.
  String get deselectMediaTapHint => 'deselect';

  /// The screen-reader prefix for own last-message previews, e.g. `"You"`.
  ///
  /// Combined with the message body as `"You\n2 photos"`.
  String get outgoingMessagePreviewLabel => 'You';

  /// The screen-reader prefix for group-channel last-message previews from
  /// another user.
  ///
  /// Combined with the body as `"Alice\n2 photos"`, or `"Message\n2 photos"`
  /// when [senderName] is null.
  String incomingMessagePreviewLabel({String? senderName}) {
    return senderName ?? 'Message';
  }

  /// The screen-reader announcement for a message in the message list that the
  /// current user sent, e.g. `"You said, are we still meeting tomorrow"`.
  ///
  /// [body] is the already-composed message body — the message text, or a type
  /// label such as `"2 Photos"` for an attachment-only message. The sender and
  /// the body form a single translation unit so every locale can order and
  /// inflect the whole clause; some phrase it as "my message" rather than
  /// "you said".
  String outgoingMessageLabel({required String body}) => 'You said, $body';

  /// The screen-reader announcement for a message in the message list received
  /// from [senderName], e.g. `"Han Solo said, are we still meeting tomorrow"`.
  ///
  /// [senderName] is the sender's resolved, non-empty display name — callers
  /// omit the announcement entirely when there is no name to announce, so
  /// implementations can interpolate it directly. See [outgoingMessageLabel]
  /// for [body].
  String incomingMessageLabel({required String senderName, required String body}) {
    return '$senderName said, $body';
  }

  /// The screen-reader announcement for a message the current user deleted,
  /// e.g. `"You, Message deleted"`.
  ///
  /// [body] is the composed deleted-message placeholder. Phrased without
  /// "said" — the sender did not author the placeholder, they deleted what
  /// they had authored. See [outgoingMessageLabel] for why the body is part
  /// of the string.
  String outgoingDeletedMessageLabel({required String body}) => 'You, $body';

  /// The screen-reader announcement for a message [senderName] deleted, e.g.
  /// `"Han Solo, Message deleted"`.
  ///
  /// See [outgoingDeletedMessageLabel] for [body] and the phrasing.
  String incomingDeletedMessageLabel({required String senderName, required String body}) {
    return '$senderName, $body';
  }

  /// The screen-reader type label for a poll last-message preview, e.g.
  /// `"Poll"`.
  ///
  /// Prepended to the question so `"ee"` becomes `"Poll\nee"`.
  String get pollPreviewLabel => 'Poll';

  /// The screen-reader prefix for draft last-message previews, e.g.
  /// `"Draft"`.
  ///
  /// Combined with the draft body as `"Draft\nReply in progress"`.
  String get draftPreviewLabel => 'Draft';

  /// The screen-reader label for a message-delivery indicator while the
  /// message is sending, e.g. `"Sending"`.
  String get messageSendingStatusLabel => 'Sending';

  /// The screen-reader label for a message-delivery indicator once the
  /// message has been server-acknowledged but not delivered, e.g. `"Sent"`.
  String get messageSentStatusLabel => 'Sent';

  /// The screen-reader label for a message-delivery indicator once the
  /// message has been delivered but not read, e.g. `"Delivered"`.
  String get messageDeliveredStatusLabel => 'Delivered';

  /// The screen-reader label for a message-delivery indicator once the
  /// message has been read by the recipient, e.g. `"Read"`.
  String get messageReadStatusLabel => 'Read';

  /// The screen-reader label for a message that could not be sent, e.g.
  /// `"Message failed to send"`.
  ///
  /// Announced in place of a delivery status. The failure is shown as a badge
  /// on the bubble, which carries no text of its own, so this is the only way
  /// a screen reader learns the message did not go out.
  String get messageFailedStatusLabel => 'Message failed to send';

  /// The screen-reader phrasing for a batch of unread messages, e.g.
  /// `"9 unread messages"` / `"1 unread message"`.
  ///
  /// Only invoked when `count > 0`.
  String unreadMessagesLabel({required int count}) {
    return Intl.plural(
      count,
      one: '$count unread message',
      other: '$count unread messages',
      locale: 'en',
    );
  }

  /// The screen-reader label for the avatar on a group channel, e.g.
  /// `"Group"`.
  String get channelGroupLabel => 'Group';

  /// The screen-reader prefix for system / channel-event last-message
  /// previews, e.g. `"System"`.
  ///
  /// Combined with the event text as `"System\nAlice was added to the
  /// channel"`.
  String get systemMessagePreviewLabel => 'System';

  /// The screen-reader label for the muted-channel indicator on a channel
  /// list row.
  String get channelMutedLabel => 'muted';

  /// The screen-reader label for the pinned-channel indicator on a channel
  /// list row.
  String get channelPinnedLabel => 'pinned';

  /// The tooltip for the save-poll button in a poll creator.
  String get savePollTooltip => 'Save poll';

  /// The tooltip for the remove-option button in a poll option row,
  /// including the `optionText` when non-empty.
  String removePollOptionTooltip({String? optionText}) {
    final trimmed = optionText?.trim();
    if (trimmed == null || trimmed.isEmpty) return 'Remove option';
    return 'Remove option $trimmed';
  }

  /// The live-region announcement fired when a hold-to-record gesture
  /// begins.
  String get recordingStartedAnnouncement => 'Recording started. Slide left to cancel. Slide up to lock.';

  /// The live-region announcement fired when a recording is locked, i.e.
  /// the finger was released while sliding up.
  String get recordingLockedAnnouncement => 'Recording locked';

  /// The live-region announcement fired when the user stops a locked
  /// recording, entering the review/preview state (the recording is not
  /// yet attached to the composer).
  String get recordingStoppedAnnouncement => 'Recording stopped';

  /// The live-region announcement fired when a recording is paused.
  ///
  /// Also fired when an interruption, such as a phone call, pauses it.
  String get recordingPausedAnnouncement => 'Recording paused';

  /// The live-region announcement fired when a paused recording continues.
  String get recordingResumedAnnouncement => 'Recording resumed';

  /// The live-region announcement fired when a recording is cancelled.
  String get recordingCancelledAnnouncement => 'Recording cancelled';

  /// The live-region announcement fired when a recording is finalized
  /// and attached to the composer as a voice message.
  String get recordingCompletedAnnouncement => 'Recording complete';

  /// The live-region announcement fired when a single photo attachment is
  /// added to the composer.
  String get imageAttachmentAddedAnnouncement => 'Photo added';

  /// The live-region announcement fired when a single photo attachment is
  /// removed from the composer.
  String get imageAttachmentRemovedAnnouncement => 'Photo removed';

  /// The live-region announcement fired when a single video attachment is
  /// added to the composer.
  String get videoAttachmentAddedAnnouncement => 'Video added';

  /// The live-region announcement fired when a single video attachment is
  /// removed from the composer.
  String get videoAttachmentRemovedAnnouncement => 'Video removed';

  /// The live-region announcement fired when a single GIF attachment is
  /// added to the composer.
  String get gifAttachmentAddedAnnouncement => 'GIF added';

  /// The live-region announcement fired when a single GIF attachment is
  /// removed from the composer.
  String get gifAttachmentRemovedAnnouncement => 'GIF removed';

  /// The live-region announcement fired when a single file attachment is
  /// added to the composer.
  String get fileAttachmentAddedAnnouncement => 'File added';

  /// The live-region announcement fired when a single file attachment is
  /// removed from the composer.
  String get fileAttachmentRemovedAnnouncement => 'File removed';

  /// The live-region announcement fired when a single voice-recording
  /// attachment is added to the composer.
  String get voiceRecordingAttachmentAddedAnnouncement => 'Voice message added';

  /// The live-region announcement fired when a single voice-recording
  /// attachment is removed from the composer.
  String get voiceRecordingAttachmentRemovedAnnouncement => 'Voice message removed';

  /// The live-region announcement fired when a single attachment of
  /// unspecified type is added to the composer.
  String get attachmentAddedAnnouncement => 'Attachment added';

  /// The live-region announcement fired when a single attachment of
  /// unspecified type is removed from the composer.
  String get attachmentRemovedAnnouncement => 'Attachment removed';

  /// The live-region announcement fired when `count` attachments are
  /// added to the composer at once.
  String attachmentsAddedAnnouncement({required int count}) {
    return Intl.plural(
      count,
      one: '$count attachment added',
      other: '$count attachments added',
      locale: 'en',
    );
  }

  /// The live-region announcement fired when `count` attachments are
  /// removed from the composer at once.
  String attachmentsRemovedAnnouncement({required int count}) {
    return Intl.plural(
      count,
      one: '$count attachment removed',
      other: '$count attachments removed',
      locale: 'en',
    );
  }

  /// Formats `dateTime` as a locale-aware natural-language timestamp
  /// suitable for screen-reader announcements, e.g. 'March 15, 2026,
  /// 10:30 AM' in United States English.
  String formatDateTime(DateTime dateTime) {
    final jiffy = Jiffy.parseFromDateTime(dateTime);
    return '${jiffy.EEEE}, ${jiffy.yMMMMd}, ${jiffy.jm}';
  }

  /// Formats `date` as a locale-aware bucketed natural-language timestamp
  /// for screen-reader announcements, e.g. `"Just now"`, `"Today at 2:30 PM"`,
  /// `"Yesterday at 2:30 PM"`, `"Saturday at 2:30 PM"`, `"Jan 15 at 2:30 PM"`,
  /// or `"Jan 15, 2024 at 2:30 PM"` for older dates.
  ///
  /// Ordinals and compact abbreviations (`"15th"`, `"1m"`) are avoided —
  /// some TTS engines mispronounce them.
  String formatRecentDateTime(DateTime date) {
    if (date.isWithinLastMinute) return 'Just now';

    final localDate = date.toLocal();
    final jiffyDate = Jiffy.parseFromDateTime(localDate);
    final time = jiffyDate.jm;

    if (localDate.isToday) return 'Today at $time';
    if (localDate.isYesterday) return 'Yesterday at $time';
    if (localDate.isWithinLastWeek) return '${jiffyDate.EEEE} at $time';
    if (localDate.isInSameYear) {
      return '${jiffyDate.format(pattern: 'MMM d')} at $time';
    }
    return '${jiffyDate.format(pattern: 'MMM d, yyyy')} at $time';
  }

  /// Formats `duration` as a spelled-out natural-language string for
  /// screen-reader announcements, e.g. `"1 minute 23 seconds"`.
  String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    final parts = <String>[
      if (hours > 0) Intl.plural(hours, one: '$hours hour', other: '$hours hours', locale: 'en'),
      if (minutes > 0) Intl.plural(minutes, one: '$minutes minute', other: '$minutes minutes', locale: 'en'),
      if (seconds > 0 || (hours == 0 && minutes == 0))
        Intl.plural(seconds, one: '$seconds second', other: '$seconds seconds', locale: 'en'),
    ];
    return parts.join(', ');
  }
}

/// US English strings for the Stream Chat accessibility translations.
///
/// See also:
///
///  * [AccessibilityTranslations], which holds these strings.
///  * [Translations.accessibility], which returns this class by default.
class DefaultAccessibilityTranslations extends AccessibilityTranslations {
  /// Creates the US English [AccessibilityTranslations].
  const DefaultAccessibilityTranslations({super.localeName = 'en'});
}

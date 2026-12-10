// ignore_for_file: lines_longer_than_80_chars

import 'package:intl/intl.dart';
import 'package:jiffy/jiffy.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../message_list_view/message_list_view.dart';
import '../misc/connection_status_builder.dart';
import 'accessibility_translations.dart';

/// Translation strings for the Stream Chat widgets.
///
/// Every string has a US English default, so a subclass overrides only the
/// strings it translates.
///
/// See also:
///
///  * [DefaultTranslations], which is used when no [StreamChatLocalizations]
///    delegate is registered.
///  * [AccessibilityTranslations], which holds the screen-reader strings.
abstract class Translations {
  /// Creates a [Translations].
  const Translations();

  // The time of [dateTime], in 24-hour format with [use24HourFormat].
  String _formatTime(DateTime dateTime, {required bool use24HourFormat}) {
    final format = use24HourFormat ? DateFormat.Hm('en_US') : DateFormat.jm('en_US');
    return format.format(dateTime);
  }

  // The day of [dateTime] relative to today, such as "today" or "on Jan 5".
  String _getDay(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);

    final date = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (date == today) {
      return 'today';
    } else if (date == yesterday) {
      return 'yesterday';
    } else {
      return 'on ${Jiffy.parseFromDateTime(date).MMMd}';
    }
  }

  /// Accessibility (a11y) translation strings.
  ///
  /// Defaults to [DefaultAccessibilityTranslations].
  AccessibilityTranslations get accessibility => const DefaultAccessibilityTranslations();

  /// The error shown when a tapped link can't be opened
  String get launchUrlError => 'Cannot launch the url';

  /// The error shown when loading users fails
  String get loadingUsersError => 'Error loading users';

  /// The label for "retry" button
  String get retryLabel => 'Retry';

  /// The label for showing no users
  String get noUsersLabel => 'There are no users currently';

  /// The label for showing no photo or video
  String get noPhotoOrVideoLabel => 'There is no photo or video';

  /// The text for showing user is online
  String get userOnlineText => 'Online';

  /// The text for showing the last online of the user
  String get userLastOnlineText => 'Last online';

  /// The text shown when [users] starts typing
  String userTypingText(Iterable<User> users) {
    if (users.isEmpty) return '';
    final first = users.first;
    if (users.length == 1) {
      return '${first.nameOrId} is typing';
    }
    return '${first.nameOrId} and ${users.length - 1} more are typing';
  }

  /// The label for "thread reply"
  String get threadReplyLabel => 'Thread Reply';

  /// The label for the thread view header ("Thread").
  String get threadLabel => 'Thread';

  /// The text for showing if the message is only visible to you
  String get onlyVisibleToYouText => 'Only visible to you';

  /// The text for showing the thread reply count
  String threadReplyCountText(int count) {
    return Intl.plural(
      count,
      one: '$count reply',
      other: '$count replies',
      locale: 'en',
    );
  }

  /// The text for showing the attachments upload progress
  String attachmentsUploadProgressText({
    required int completed,
    required int total,
  }) => 'Uploaded $completed of $total ...';

  /// The text for showing who pinned the message
  String pinnedByUserText({
    required User pinnedBy,
    required User currentUser,
  }) {
    final pinnedByCurrentUser = currentUser.id == pinnedBy.id;
    if (pinnedByCurrentUser) return 'Pinned by You';
    return 'Pinned by ${pinnedBy.nameOrId}';
  }

  /// The text for showing there are empty messages
  String get emptyMessagesText => 'No messages yet';

  /// The text for showing generic error
  String get genericErrorText => 'Something went wrong';

  /// The error shown when loading messages fails
  String get loadingMessagesError => 'Error loading messages';

  /// The text for showing the result count in [StreamMessageSearchListView]
  String resultCountText(int count) {
    return Intl.plural(
      count,
      one: '$count result',
      other: '$count results',
      locale: 'en',
    );
  }

  /// The text for showing the message is deleted
  String get messageDeletedText => 'This message is deleted.';

  /// The label for message deleted
  String get messageDeletedLabel => 'Message deleted';

  /// The label for system message
  String get systemMessageLabel => 'System Message';

  /// The label for showing the message is edited
  String get editedMessageLabel => 'Edited';

  /// The mark on a message the other member has played.
  ///
  /// Shown in a channel with exactly two members. Reads "Played" in English.
  String get messagePlayedLabel => 'Played';

  /// The mark on a message [count] members have played.
  ///
  /// A [count] above 99 reads as "99+", such as "Played by 99+".
  String messagePlayedByLabel(int count) => 'Played by ${count > 99 ? '99+' : count}';

  /// The label for message reactions
  String get messageReactionsLabel => 'Message Reactions';

  /// The text for showing there are no chats
  String get emptyChatMessagesText => 'No chats here yet...';

  /// The text for showing the thread separator in case [StreamMessageListView]
  /// contains a parent message
  String threadSeparatorText(int replyCount) {
    return Intl.plural(
      replyCount,
      one: '$replyCount reply',
      other: '$replyCount replies',
      locale: 'en',
    );
  }

  /// The count-less unread separator text.
  ///
  /// No longer shown; kept so existing overrides compile.
  @Deprecated('No longer shown. Override unreadMessagesSeparatorLabel instead.')
  String unreadMessagesSeparatorText() => 'New messages';

  /// The label for the unread messages separator, such as "5 unread messages".
  String unreadMessagesSeparatorLabel({required int count}) {
    return Intl.plural(
      count,
      one: '$count unread message',
      other: '$count unread messages',
      locale: 'en',
    );
  }

  /// The label for "connected" in [StreamConnectionStatusBuilder]
  String get connectedLabel => 'Connected';

  /// The label for "disconnected" in [StreamConnectionStatusBuilder]
  String get disconnectedLabel => 'Disconnected';

  /// The label for "reconnecting" in [StreamConnectionStatusBuilder]
  String get reconnectingLabel => 'Reconnecting...';

  /// The label for also send
  /// as direct message "checkbox" in [StreamMessageComposer]
  String get alsoSendAsDirectMessageLabel => 'Also send in Channel';

  /// The label for search Gif
  String get searchGifLabel => 'Search GIFs';

  /// The label for the MessageInput hint when permission denied on sendMessage
  String get sendMessagePermissionError => "You don't have permission to send messages";

  /// The label for add a comment or send in case of
  /// attachments inside [StreamMessageComposer]
  String get addACommentOrSendLabel => 'Add a comment or send';

  /// The label for write a message in [StreamMessageComposer]
  String get writeAMessageLabel => 'Send a message';

  /// The placeholder shown in [StreamMessageComposer] while slow mode is
  /// active for the current user.
  ///
  /// [cooldownTimeOut] is the number of seconds remaining before the user
  /// can send another message. Defaults to `'Slow mode, wait ${cooldownTimeOut}s\u2026'`
  /// which renders as e.g. "Slow mode, wait 9s…".
  String slowModeOnLabel(int cooldownTimeOut) => 'Slow mode, wait ${cooldownTimeOut}s\u2026';

  /// The placeholder shown in the composer when a user-target command (for
  /// example `/mute`, `/unmute`, `/ban`, `/unban`) is active.
  ///
  /// Renders literally, for example as `@username`, to hint that the user
  /// should select or type a username.
  String get commandUsernameLabel => '@username';

  /// The label for instant commands in [StreamMessageComposer]
  String get instantCommandsLabel => 'Instant Commands';

  /// The error surfaced when the user taps a slash command while the
  /// composer is editing a message.
  String get commandUnavailableWhileEditingError => 'Not available while editing';

  /// The error surfaced when the user taps a moderation slash command
  /// (e.g. `/mute`, `/ban`) while the composer is quoting another message.
  String get commandUnavailableWhileQuotingError => 'Not available while replying';

  /// The generic error surfaced when a slash command is unavailable for a
  /// reason not covered by [commandUnavailableWhileEditingError] or
  /// [commandUnavailableWhileQuotingError].
  String get commandUnavailableError => 'Command not available';

  /// The error shown in case the file is too large even after compression
  /// while uploading via [StreamMessageComposer]
  String fileTooLargeAfterCompressionError(double limitInMB) =>
      'The file is too large to upload. '
      'The file size limit is $limitInMB MB. '
      'We tried compressing it, but it was not enough.';

  /// The error shown in case the file is too large
  /// while uploading via [StreamMessageComposer]
  String fileTooLargeError(double limitInMB) =>
      'The file is too large to upload. The file size limit is $limitInMB MB.';

  /// The error shown when a file's type (extension) is not allowed for upload.
  ///
  /// [extension] is the raw extension without a leading dot (e.g. `'exe'`),
  /// or `null` when the extension is unknown.
  String fileTypeNotSupportedError(String? extension) {
    if (extension != null) return "'.$extension' files are not supported for upload.";
    return 'This file type is not supported for upload.';
  }

  /// The error shown when the file being read has no bytes
  String get couldNotReadBytesFromFileError => 'Could not read bytes from file.';

  /// The label for "add a file"
  String get addAFileLabel => 'Add a file';

  /// The label for "upload a photo"
  String get uploadAPhotoLabel => 'Upload a photo';

  /// The label for "upload a video"
  String get uploadAVideoLabel => 'Upload a video';

  /// The label for "photo from camera"
  String get photoFromCameraLabel => 'Photo from camera';

  /// The label for "video from camera"
  String get videoFromCameraLabel => 'Video from camera';

  /// The label for "upload a file"
  String get uploadAFileLabel => 'Upload a file';

  /// The error shown when something went wrong
  String get somethingWentWrongError => 'Something went wrong';

  /// The title shown when there is no internet connection.
  String get connectionErrorTitle => 'No Internet Connection';

  /// The description shown when there is no internet connection.
  String get connectionErrorDescription => 'Please check your internet connection';

  /// The title shown when the connection is too slow or the request timed out.
  String get slowConnectionErrorTitle => 'Slow Internet Connection';

  /// The description shown when the connection is too slow or the request
  /// timed out.
  String get slowConnectionErrorDescription => 'There seems to be a problem with your internet connection';

  /// The title shown for a generic, uncategorised error.
  String get genericErrorTitle => 'Error';

  /// The description shown for a generic, uncategorised error.
  String get genericErrorDescription => 'Oops, something went wrong';

  /// The label for "OK"
  String get okLabel => 'OK';

  /// The label for a link disabled error
  String get linkDisabledError => 'Links are disabled';

  /// The additional info on a link disabled error
  String get linkDisabledDetails => 'Sending links is not allowed in this conversation.';

  /// The label for "add more files"
  String get addMoreFilesLabel => 'Add more';

  /// The message shown for asking photo and video access permission
  String get enablePhotoAndVideoAccessMessage =>
      'Please enable access to your photos and videos so you can share them with friends.';

  /// The message shown for asking photo and video access permission
  String get enableFileAccessMessage => 'Please enable access to files so you can share them with friends.';

  /// The message shown for asking gallery access permission
  String get allowGalleryAccessMessage => 'Allow access to your gallery';

  /// The message shown for asking file access permission
  String get allowFileAccessMessage => 'Allow access to files';

  /// The label for "flag message"
  String get flagMessageLabel => 'Flag Message';

  /// The question asked while showing flag message dialog
  String get flagMessageQuestion =>
      'Do you want to send a copy of this message to a moderator for further investigation?';

  /// The label for "Flag"
  String get flagLabel => 'Flag';

  /// The label for "Cancel"
  String get cancelLabel => 'Cancel';

  /// The label for successful message flag
  String get flagMessageSuccessfulLabel => 'Message flagged';

  /// The text for showing the message if successfully flagged
  String get flagMessageSuccessfulText => 'The message has been reported to a moderator.';

  /// The label for "delete message"
  String get deleteMessageLabel => 'Delete Message';

  /// The question asked while showing delete message dialog
  String get deleteMessageQuestion => 'Are you sure you want to permanently delete this message?';

  /// The label for "Delete"
  String get deleteLabel => 'Delete';

  /// The text for showing the operation could not be completed
  String get operationCouldNotBeCompletedText => "The operation couldn't be completed.";

  /// The label for "Reply"
  String get replyLabel => 'Reply';

  /// The text for showing pin/un-pin functionality in [MessageWidget]
  /// based on [pinned]
  String togglePinUnpinText({required bool pinned}) {
    if (pinned) return 'Unpin from Conversation';
    return 'Pin to Conversation';
  }

  /// The text for marking message as unread functionality in [MessageWidget]
  String get markAsUnreadLabel => 'Mark Unread';

  /// The text for unread count indicator
  String unreadCountIndicatorLabel({required int unreadCount}) {
    return '$unreadCount unread';
  }

  /// The text of an error shown when marking a message as unread fails
  String get markUnreadError =>
      'Error marking message unread. Cannot mark unread messages older than the'
      ' newest 100 channel messages.';

  /// The text for showing delete/retry-delete based on [isDeleteFailed]
  String toggleDeleteRetryDeleteMessageText({required bool isDeleteFailed}) {
    if (isDeleteFailed) return 'Retry Deleting Message';
    return 'Delete Message';
  }

  /// The label for "copy message"
  String get copyMessageLabel => 'Copy Message';

  /// The label for "edit message"
  String get editMessageLabel => 'Edit Message';

  /// The text for showing resend/resend-edited message
  /// based on [isUpdateFailed]
  String toggleResendOrResendEditedMessage({required bool isUpdateFailed}) {
    if (isUpdateFailed) return 'Resend Edited Message';
    return 'Resend';
  }

  /// The label for "Photos"
  String get photosLabel => 'Photos';

  /// The label for "Photos & Videos"
  String get photosAndVideosLabel => 'Photos & Videos';

  /// The text for showing on which [date] and [time] the message was sent
  String sentAtText({required DateTime date, required DateTime time}) {
    final atTime = Jiffy.parseFromDateTime(time.toLocal());
    return 'Sent ${_getDay(date)} at ${atTime.jm}';
  }

  /// The label for "Today"
  String get todayLabel => 'Today';

  /// The label for "Yesterday"
  String get yesterdayLabel => 'Yesterday';

  /// The label for "Just now", shown for timestamps within the last minute.
  String get justNowLabel => 'Just now';

  /// The text for showing the channel is muted
  String get channelIsMutedText => 'Channel is muted';

  /// The text for showing there is no title
  String get noTitleText => 'No title';

  /// The label for "let's start chatting"
  String get letsStartChattingLabel => 'Let’s start chatting!';

  /// The label for sending the first message
  String get sendingFirstMessageLabel => 'How about sending your first message to a friend?';

  /// The label for "start a chat"
  String get startAChatLabel => 'Start a chat';

  /// The error shown when loading channel fails
  String get loadingChannelsError => 'Error loading channels';

  /// The label for "Delete conversation"
  String get deleteConversationLabel => 'Delete Conversation';

  /// The question asked while showing delete conversation dialog
  String get deleteConversationQuestion => 'Are you sure you want to delete this conversation?';

  /// The title of the channel list header, such as "Chats".
  String get streamChatLabel => 'Chats';

  /// The text for showing searching for network
  String get searchingForNetworkText => 'Searching for Network';

  /// The label for "Offline"
  String get offlineLabel => 'Offline...';

  /// The label for "Try again"
  String get tryAgainLabel => 'Try Again';

  /// The text for showing the members count based on [count]
  String membersCountText(int count) {
    return Intl.plural(
      count,
      one: '$count Member',
      other: '$count Members',
      locale: 'en',
    );
  }

  /// The text for showing the watchers count based on [count]
  String watchersCountText(int count) {
    if (count == 1) return '1 Online';
    return '$count Online';
  }

  /// The text for showing the combined members and online-watchers count in
  /// the channel header subtitle of a group channel.
  ///
  /// When [onlineCount] is `0`, the returned string is equivalent to
  /// [membersCountText]. Otherwise, the result bakes in the separator and
  /// word order chosen by the current locale — e.g. `'42 Members, 5 Online'`
  /// in English or `'42人、5人がオンライン'` in Japanese.
  String membersCountWithOnlineText({
    required int memberCount,
    required int onlineCount,
  }) {
    final members = membersCountText(memberCount);
    if (onlineCount <= 0) return members;
    return '$members, ${watchersCountText(onlineCount)}';
  }

  /// The label for "View Info"
  String get viewInfoLabel => 'View Info';

  /// The label for "Leave Group"
  String get leaveGroupLabel => 'Leave Group';

  /// The label for "Leave"
  String get leaveLabel => 'LEAVE';

  /// The label for "Leave conversation"
  String get leaveConversationLabel => 'Leave conversation';

  /// The question asked while showing leave conversation dialog
  String get leaveConversationQuestion => 'Are you sure you want to leave this conversation?';

  /// The label for "Show in chat"
  String get showInChatLabel => 'Show in Chat';

  /// The label for "Save Image"
  String get saveImageLabel => 'Save Image';

  /// The label for "Save Video"
  String get saveVideoLabel => 'Save Video';

  /// The label for "Upload Error"
  String get uploadErrorLabel => 'UPLOAD ERROR';

  /// The label for "Giphy"
  String get giphyLabel => 'Giphy';

  /// The label for "Shuffle"
  String get shuffleLabel => 'Shuffle';

  /// The label for "Send"
  String get sendLabel => 'Send';

  /// The label for "With"
  String get withText => 'with';

  /// The text shown for "In"
  String get inText => 'in';

  /// The text shown for "You"
  String get youText => 'You';

  /// Gallery footer pagination text
  String galleryPaginationText({
    required int currentPage,
    required int totalPages,
  }) => '${currentPage + 1} of $totalPages';

  /// The text shown for "File"
  String get fileText => 'File';

  /// The label for "Reply to message"
  String get replyToMessageLabel => 'Reply to Message';

  /// The label for the composer reply header when quoting another user's
  /// message (e.g. "Reply to Alice").
  String replyToUserLabel(String userName) => 'Reply to $userName';

  /// The label for "View library"
  String get viewLibrary => 'View library';

  /// Label for "Attachment limit exceeded:
  /// it's not possible to add more than $limit attachments"
  String attachmentLimitExceedError(int limit) {
    return Intl.plural(
      limit,
      one: "Attachment limit exceeded: it's not possible to add more than $limit attachment",
      other: "Attachment limit exceeded: it's not possible to add more than $limit attachments",
      locale: 'en',
    );
  }

  /// The label for "Download"
  String get downloadLabel => 'Download';

  /// The text for "Mute Group"/"Unmute Group" based on the value of [isMuted].
  String toggleMuteUnmuteGroupText({required bool isMuted}) {
    if (isMuted) {
      return 'Unmute Group';
    } else {
      return 'Mute Group';
    }
  }

  /// The text for "Mute User"/"Unmute User" based on the value of [isMuted].
  String toggleMuteUnmuteUserText({required bool isMuted}) {
    if (isMuted) {
      return 'Unmute User';
    } else {
      return 'Mute User';
    }
  }

  /// The text for "Block User"/"Unblock User" based on the value of [isBlocked].
  String toggleBlockUnblockUserText({required bool isBlocked}) {
    if (isBlocked) return 'Unblock User';
    return 'Block User';
  }

  /// The text for "Are you sure you want to mute this group?"/"Are you sure you want to unmute this group?"
  /// based on the value of [isMuted].
  String toggleMuteUnmuteGroupQuestion({required bool isMuted}) {
    if (isMuted) {
      return 'Are you sure you want to unmute this group?';
    } else {
      return 'Are you sure you want to mute this group?';
    }
  }

  /// The text for "Are you sure you want to mute this user?"/"Are you sure you want to unmute this user?"
  /// based on the value of [isMuted].
  String toggleMuteUnmuteUserQuestion({required bool isMuted}) {
    if (isMuted) {
      return 'Are you sure you want to unmute this user?';
    } else {
      return 'Are you sure you want to mute this user?';
    }
  }

  /// The text for "MUTE"/"UNMUTE" based on the value of [isMuted].
  String toggleMuteUnmuteAction({required bool isMuted}) {
    if (isMuted) {
      return 'UNMUTE';
    } else {
      return 'MUTE';
    }
  }

  /// The label for "Create poll".
  ///
  /// If [isNew] is true, it returns "Create a new poll".
  String createPollLabel({bool isNew = false}) {
    if (isNew) return 'Create a new poll';
    return 'Create Poll';
  }

  /// The label for "Question".
  ///
  /// If [isPlural] is true, it returns "Questions".
  String questionLabel({bool isPlural = false}) {
    if (isPlural) return 'Questions';
    return 'Question';
  }

  /// The label for "Ask a question".
  String get askAQuestionLabel => 'Ask a question';

  /// The error shown when the poll question [length] is not within the [range].
  ///
  /// Returns 'Question must be a least ${range.min} characters long' if the
  /// question is too short and 'Question must be at most ${range.max}
  /// characters long' if the question is too long.
  String? pollQuestionValidationError(int length, Range<int> range) {
    final (:min, :max) = range;

    // Check if the question is too short.
    if (min != null && length < min) {
      return Intl.plural(
        min,
        one: 'Question must be at least $min character long',
        other: 'Question must be at least $min characters long',
        locale: 'en',
      );
    }

    // Check if the question is too long.
    if (max != null && length > max) {
      return Intl.plural(
        max,
        one: 'Question must be at most $max character long',
        other: 'Question must be at most $max characters long',
        locale: 'en',
      );
    }

    return null;
  }

  /// The label for "Option".
  ///
  /// If [isPlural] is true, it returns "Options".
  String optionLabel({bool isPlural = false}) {
    if (isPlural) return 'Options';
    return 'Option';
  }

  /// The error shown when the poll option text is empty.
  String get pollOptionEmptyError => 'Option cannot be empty';

  /// The error shown when the poll option is a duplicate.
  String get pollOptionDuplicateError => 'This is already an option';

  /// The label for "Add an option".
  String get addAnOptionLabel => 'Add an option';

  /// The label for "Multiple answers".
  String get multipleAnswersLabel => 'Multiple answers';

  /// The description shown under the "Multiple answers" toggle in the poll
  /// creator (e.g. "Select more than one option").
  String get multipleAnswersDescription => 'Select more than one option';

  /// The label for "Maximum votes per person".
  String get maximumVotesPerPersonLabel => 'Maximum votes per person';

  /// The description shown under the "Maximum votes per person" stepper in
  /// the poll creator, describing the allowed vote range (e.g. "Choose
  /// between 2–10 options").
  String maximumVotesPerPersonDescription([Range<int>? range]) {
    final (:min, :max) = range ?? (min: 2, max: 10);
    return 'Choose between $min\u2013$max options';
  }

  /// The error shown when the max [votes] is not within the [range].
  ///
  /// Returns 'Vote count must be at least ${range.min}' if the vote count is
  /// too short and 'Vote count must be at most ${range.max}' if the vote count
  /// is too long.
  String? maxVotesPerPersonValidationError(int votes, Range<int> range) {
    final (:min, :max) = range;

    if (min != null && votes < min) {
      return 'Vote count must be at least $min';
    }

    if (max != null && votes > max) {
      return 'Vote count must be at most $max';
    }

    return null;
  }

  /// The label for "Anonymous poll".
  String get anonymousPollLabel => 'Anonymous poll';

  /// The description shown under the "Anonymous poll" toggle in the poll
  /// creator (e.g. "Hide who voted").
  String get anonymousPollDescription => 'Hide who voted';

  /// The label for "Poll Options".
  String get pollOptionsLabel => 'Poll Options';

  /// The label for "Suggest an option".
  String get suggestAnOptionLabel => 'Suggest an option';

  /// The description shown under the "Suggest an option" toggle in the poll
  /// creator (e.g. "Let others add options").
  String get suggestAnOptionDescription => 'Let others add options';

  /// The label for "Enter a new option".
  String get enterANewOptionLabel => 'Enter a new option';

  /// The label for "Add a comment".
  String get addACommentLabel => 'Add a comment';

  /// The description shown under the "Add a comment" toggle in the poll
  /// creator (e.g. "Allow others to add comments").
  String get addACommentDescription => 'Allow others to add comments';

  /// The label for "Poll comments".
  String get pollCommentsLabel => 'Poll Comments';

  /// The label for "Update your comment".
  String get updateYourCommentLabel => 'Update your comment';

  /// The label for "Enter your comment".
  String get enterYourCommentLabel => 'Enter your comment';

  /// The confirmation title shown when the user tries to end a poll.
  String get endVoteConfirmationTitle => 'End This Poll?';

  /// The confirmation body message shown when the user tries to end a poll.
  String get endVoteConfirmationMessage =>
      'Do you want to end this poll now? Nobody will be able to vote in this poll anymore.';

  /// The label for "delete poll option"
  String get deletePollOptionLabel => 'Delete Option';

  /// The question asked while showing delete poll option dialog
  String get deletePollOptionQuestion => 'Are you sure you want to delete this option?';

  /// The label for "Create".
  String get createLabel => 'Create';

  /// The label for "End".
  String get endLabel => 'End';

  /// The label for Poll voting mode.
  ///
  /// Returns different labels based on the [votingMode].
  ///
  /// eg: 'Vote ended', 'Select one', 'Select up to $count',
  /// 'Select one or more'.
  String pollVotingModeLabel(PollVotingMode votingMode) {
    return votingMode.when(
      disabled: () => 'Vote ended',
      unique: () => 'Select one',
      limited: (count) => 'Select up to $count',
      all: () => 'Select one or more',
    );
  }

  /// The label for "See all options".
  ///
  /// If [totalOptions] is provided, it returns "See all $count options".
  String seeAllOptionsLabel({int? count}) {
    if (count == null) return 'See all options';
    return 'See all $count options';
  }

  /// The label for "View Comments".
  String get viewCommentsLabel => 'View Comments';

  /// The label for "View Results".
  String get viewResultsLabel => 'View Results';

  /// The label for "End Poll".
  String get endVoteLabel => 'End Poll';

  /// The label for "Poll Results".
  String get pollResultsLabel => 'Poll Results';

  /// The label for the poll votes screen app bar title (shown when viewing
  /// all votes for a specific poll option).
  String get pollVotesLabel => 'Votes';

  /// The label for "$count votes".
  String voteCountLabel({int? count}) {
    final votes = count == null || count < 1 ? 0 : count;
    return Intl.plural(
      votes,
      one: '$votes vote',
      other: '$votes votes',
      locale: 'en',
    );
  }

  /// The label for the total vote count footer in the poll results dialog,
  /// e.g. "$count votes total".
  String totalVoteCountLabel({int? count}) {
    final votes = count == null || count < 1 ? 0 : count;
    return Intl.plural(
      votes,
      one: '$votes vote total',
      other: '$votes votes total',
      locale: 'en',
    );
  }

  /// The label for "Show all votes".
  ///
  /// If [count] is provided, it returns "Show all $count votes".
  String showAllVotesLabel({int? count}) {
    if (count == null) return 'Show all votes';
    return 'Show all $count votes';
  }

  /// The label for a generic "View all" call-to-action, e.g. the footer
  /// action of a truncated list.
  String get viewAllLabel => 'View all';

  /// The label for "There are no poll votes currently".
  String get noPollVotesLabel => 'There are no poll votes currently';

  /// The label for "Error loading poll votes".
  String get loadingPollVotesError => 'Error loading poll votes';

  /// The label for "replied to:"
  String get repliedToLabel => 'replied to:';

  /// The label for "$count new threads"
  String newThreadsLabel({required int count}) {
    return Intl.plural(
      count,
      one: '$count new thread',
      other: '$count new threads',
      locale: 'en',
    );
  }

  /// The label for "Loading..."
  String get loadingLabel => 'Loading...';

  /// The label for "Slide to cancel"
  String get slideToCancelLabel => 'Slide to cancel';

  /// The label for "Hold to record"
  String get holdToRecordLabel => 'Hold to record. Release to save.';

  /// The label for "Send Anyway"
  String get sendAnywayLabel => 'Send Anyway';

  /// Text shown when a message was blocked by moderation policies
  String get moderatedMessageBlockedText => 'Message was blocked by moderation policies';

  /// The title of the moderated message warning dialog
  String get moderationReviewModalTitle => 'Are you sure?';

  /// The content text of the moderated message warning dialog
  String get moderationReviewModalDescription =>
      '''Consider how your comment might make others feel and be sure to follow our Community Guidelines.''';

  /// The text for empty message previews
  String get emptyMessagePreviewText => '';

  /// The text for voice recording in channel list preview
  String get voiceRecordingText => 'Voice recording';

  /// The text for audio attachment in channel list preview
  String get audioAttachmentText => 'Audio';

  /// The text for image attachment in channel list preview
  String get imageAttachmentText => 'Image';

  /// The text for video attachment in channel list preview
  String get videoAttachmentText => 'Video';

  /// The text for file attachment in channel list preview
  String get fileAttachmentText => 'File';

  /// The text for link attachment in channel list preview
  String get linkAttachmentText => 'Link';

  /// The text for multiple files attachment in channel list preview
  String filesAttachmentCountText(int count) {
    return Intl.plural(
      count,
      one: 'File',
      other: '$count files',
      locale: 'en',
    );
  }

  /// The text for multiple photos attachment in channel list preview
  String photosAttachmentCountText(int count) {
    return Intl.plural(
      count,
      one: 'Photo',
      other: '$count photos',
      locale: 'en',
    );
  }

  /// The text for multiple videos attachment in channel list preview
  String videosAttachmentCountText(int count) {
    return Intl.plural(
      count,
      one: 'Video',
      other: '$count videos',
      locale: 'en',
    );
  }

  /// The text for poll when current user voted
  String get pollYouVotedText => 'You voted';

  /// The text for poll when someone voted
  String pollSomeoneVotedText(String username) => '$username voted';

  /// The text for poll when current user created
  String get pollYouCreatedText => 'You created';

  /// The text for poll when someone created
  String pollSomeoneCreatedText(String username) => '$username created';

  /// The label for draft message
  String get draftLabel => 'Draft';

  /// The label for location attachment.
  ///
  /// [isLive] indicates if the location is live or not.
  String locationLabel({bool isLive = false}) {
    if (isLive) return 'Live Location';
    return 'Location';
  }

  /// The text shown when there are no conversations yet.
  String get noConversationsYetText => 'No conversations yet';

  /// The text shown when there are no threads yet.
  String get replyToStartThreadText => 'Reply to a message to start a thread';

  /// The text shown to prompt the user to send a message.
  String get sendMessageToStartConversationText => 'Send a message to start the conversation';

  /// The label for the "Saved for later" message annotation.
  String get savedForLaterLabel => 'Saved for later';

  /// The annotation label shown on a message that was replied to a thread,
  /// displayed in channel view (e.g. "Replied to a thread").
  String get repliedToThreadAnnotationLabel => 'Replied to a thread';

  /// The annotation label shown on a message that was also sent in channel,
  /// displayed in thread view (e.g. "Also sent in channel").
  String get alsoSentInChannelAnnotationLabel => 'Also sent in channel';

  /// The "View" link label used in message annotations.
  String get viewLabel => 'View';

  /// The annotation label for a reminder (e.g. "Reminder set").
  String get reminderSetLabel => 'Reminder set';

  /// The text displaying the reminder time (e.g. "Today at 3:00 PM").
  String reminderAtText(String time) => 'Today at $time';

  /// The annotation label shown on a message currently displayed as a
  /// translation (e.g. "Translated").
  String get translatedLabel => 'Translated';

  /// The annotation label shown on a message currently displayed in its
  /// original language, despite a translation being available (e.g.
  /// "Original").
  String get originalLabel => 'Original';

  /// The link label that reverts a translated message to its original text.
  String get showOriginalLabel => 'Show original';

  /// The link label that reveals a translation for a message currently shown
  /// in its original language.
  String get showTranslationLabel => 'Show translation';

  /// The annotation label shown on a message currently displayed as a
  /// translation, when the message's original language is known.
  ///
  /// [languageCode] is the raw source-language code Stream Chat's
  /// translation API reports via `Message.i18n['language']` — an ISO 639-1
  /// code, optionally with a regional suffix (e.g. `es-MX`). Implementations
  /// resolve it to a localized display name, producing something like
  /// "Translated from Spanish".
  String translatedFromLanguageText(String languageCode) => 'Translated from ${_languageName(languageCode)}';

  /// The header above a voice recording's transcript, such as "Transcript".
  String get transcriptLabel => 'Transcript';

  /// The link that transcribes a voice recording, such as "Transcribe".
  String get transcribeLabel => 'Transcribe';

  /// The label while a recording is transcribed, such as "Transcribing…".
  String get transcribingLabel => 'Transcribing…';

  /// The label for a recording without speech, such as "No speech detected".
  String get noSpeechDetectedLabel => 'No speech detected';

  /// The label for a failed transcript, such as "Transcript unavailable".
  String get transcriptUnavailableLabel => 'Transcript unavailable';

  /// The link that opens a long transcript, such as "View full transcript".
  String get viewFullTranscriptLabel => 'View full transcript';

  /// The line listing the languages detected in a transcript.
  ///
  /// [languageCodes] are language codes such as `es` or `yue`, most prominent
  /// first. Implementations show them as localized display names, such as
  /// "Transcribed in English, Spanish".
  String transcribedInLanguagesText(List<String> languageCodes) {
    return 'Transcribed in ${languageCodes.map(_languageName).join(', ')}';
  }

  /// The error shown when asking for a transcript fails.
  String get transcribeVoiceMessageError => "Couldn't transcribe the voice message";

  /// The label for "Create a poll and let everyone vote!"
  String get createPollPromptLabel => 'Create a poll and let everyone vote!';

  /// The label for "Take a photo and share"
  String get takePhotoAndShareLabel => 'Take a photo and share';

  /// The label for "Take a video and share"
  String get takeVideoAndShareLabel => 'Take a video and share';

  /// The label for "Open camera"
  String get openCameraLabel => 'Open camera';

  /// The label for "Select files to share"
  String get selectFilesToShareLabel => 'Select files to share';

  /// The label for "Open files"
  String get openFilesLabel => 'Open files';

  /// The label for unsupported attachment types
  String get unsupportedAttachmentLabel => 'Unsupported Attachment';

  /// The label for "CONFIRM" (e.g. [StreamMessageActionConfirmationModal]).
  String get confirmLabel => 'CONFIRM';

  /// The text shown when there are no reactions on a message.
  String get emptyReactionsText => 'No reactions yet';

  /// The error shown when the reactions list fails to load.
  String get loadingReactionsError => 'Error loading reactions';

  /// The label hint shown next to the viewer's own reaction indicating the
  /// reaction can be tapped to remove it.
  String get tapToRemoveReactionLabel => 'Tap to remove';

  /// The header text for the reaction detail sheet showing the count of
  /// visible reactions (e.g. "1 Reaction" / "5 Reactions").
  String reactionsCountText(int count) {
    return Intl.plural(
      count,
      one: '$count Reaction',
      other: '$count Reactions',
      locale: 'en',
    );
  }

  /// The text shown under the "@channel" entry in the mention autocomplete,
  /// describing that it notifies every channel member.
  String get notifyChannelText => 'Notify everyone in this channel';

  /// The text shown under the "@here" entry in the mention autocomplete,
  /// describing that it notifies every online channel member.
  String get notifyHereText => 'Notify every online member in this channel';

  /// The text shown under a role mention entry in the mention autocomplete,
  /// describing that it notifies every member holding the role named [role].
  String notifyRoleText(String role) => 'Notify all $role members';

  /// The send time of a scheduled message.
  ///
  /// For example, "Send Wed, Oct 21 at 8:00 AM".
  ///
  /// The [scheduledAt] is shown in local time.
  ///
  /// With [use24HourFormat], the time is shown in 24-hour format.
  String scheduledMessageSendAtText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final localScheduledAt = scheduledAt.toLocal();
    final date = DateFormat.MMMEd('en_US').format(localScheduledAt);
    final time = _formatTime(localScheduledAt, use24HourFormat: use24HourFormat);
    return 'Send $date at $time';
  }

  /// The time a message is scheduled for.
  ///
  /// For example, "Scheduled for Fri, Oct 23 at 9:00 AM".
  ///
  /// The [scheduledAt] is shown in local time.
  ///
  /// With [use24HourFormat], the time is shown in 24-hour format.
  String scheduledMessageScheduledForText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final localScheduledAt = scheduledAt.toLocal();
    final date = DateFormat.MMMEd('en_US').format(localScheduledAt);
    final time = _formatTime(localScheduledAt, use24HourFormat: use24HourFormat);
    return 'Scheduled for $date at $time';
  }

  /// The status of a scheduled message while it is being scheduled or sent.
  ///
  /// For example, "Sending…".
  String get scheduledMessageSendingLabel => 'Sending…';

  /// The status of a scheduled message while its attachments upload.
  ///
  /// For example, "Uploading…".
  String get scheduledMessageUploadingLabel => 'Uploading…';

  /// The reason a scheduled message failed when an attachment failed to
  /// upload.
  ///
  /// For example, "Couldn't upload attachment.".
  String get scheduledMessageAttachmentUploadFailedText => "Couldn't upload attachment.";

  /// The prefix of the preview of a scheduled reply in a thread.
  ///
  /// For example, "Thread reply:".
  String get scheduledThreadReplyPrefixText => 'Thread reply:';

  /// The prefix of the preview of a scheduled message quoting another.
  ///
  /// For example, "Reply to Maya:".
  ///
  /// [name] is the quoted message's author, or null when it is not known.
  String scheduledQuoteReplyPrefixText({String? name}) {
    if (name == null) return 'Reply:';
    return 'Reply to $name:';
  }

  /// The reason a scheduled message failed, such as "This channel is frozen".
  ///
  /// A null or unrecognized [failure] gives a generic text. [isQuoteDeleted]
  /// explains a [ScheduledMessageSendingFailureReason.invalidMessage] whose
  /// quoted message was deleted.
  String scheduledMessageFailureText({
    ScheduledMessageFailure? failure,
    bool isQuoteDeleted = false,
  }) {
    return switch (failure) {
      ScheduledMessageUpdatingFailed() => "The edit wasn't saved. The earlier version is still scheduled.",
      ScheduledMessageSchedulingFailed() => "Couldn't schedule.",
      ScheduledMessageSendingFailed(reason: .internalError) => 'Something went wrong. Try again',
      ScheduledMessageSendingFailed(reason: .channelDeleted) => 'This channel was deleted',
      ScheduledMessageSendingFailed(reason: .userDeleted) => 'Your account was deleted',
      ScheduledMessageSendingFailed(reason: .channelFrozen) => 'This channel is frozen',
      ScheduledMessageSendingFailed(reason: .banned) => "You can't send messages in this channel",
      ScheduledMessageSendingFailed(reason: .noPermission) => "You're no longer allowed to post here",
      ScheduledMessageSendingFailed(reason: .moderationBlocked) => 'Blocked by moderation',
      ScheduledMessageSendingFailed(reason: .hookRejected) => 'Rejected by the app',
      ScheduledMessageSendingFailed(reason: .expired) => 'Not sent: the service was delayed',
      ScheduledMessageSendingFailed(reason: .pendingNotSupported) =>
        'This channel now needs approval. Schedule it again.',
      ScheduledMessageSendingFailed(reason: .invalidMessage) when isQuoteDeleted =>
        'The quoted message was deleted. Edit it to remove the quote.',
      ScheduledMessageSendingFailed(reason: .invalidMessage) =>
        "The message no longer meets the app's limits. Edit it.",
      _ => 'Something went wrong. Try again',
    };
  }

  /// The text shown when there are no scheduled messages.
  String get noScheduledMessagesText => 'No scheduled messages';

  /// The error shown when the scheduled messages could not be loaded.
  String get loadingScheduledMessagesError => "Couldn't load scheduled messages";

  /// The label of the action that edits and reschedules a failed message.
  ///
  /// For example, "Edit & Reschedule".
  String get editAndRescheduleLabel => 'Edit & Reschedule';

  /// The label of the action that changes when a scheduled message is sent.
  String get rescheduleLabel => 'Reschedule';

  /// The label of the action that sends a scheduled message right away.
  String get sendNowLabel => 'Send Now';

  /// The title of the sheet of times a message can be scheduled for.
  ///
  /// For example, "Schedule message".
  String get scheduleMessageLabel => 'Schedule message';

  /// The title of the sheet that changes when a scheduled message is sent.
  ///
  /// For example, "Reschedule message".
  String get rescheduleMessageLabel => 'Reschedule message';

  /// The label of the option that opens a sheet to pick a date and time.
  ///
  /// For example, "Custom time".
  String get customTimeLabel => 'Custom time';

  /// A preset time tomorrow, such as "Tomorrow at 9:00 AM".
  ///
  /// The [scheduledAt] is shown in local time.
  ///
  /// With [use24HourFormat], the time is shown in 24-hour format.
  String scheduleTomorrowText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final time = _formatTime(scheduledAt.toLocal(), use24HourFormat: use24HourFormat);
    return 'Tomorrow at $time';
  }

  /// A preset time on a day of the coming week, such as "Monday at 9:00 AM".
  ///
  /// The [scheduledAt] is shown in local time.
  ///
  /// With [use24HourFormat], the time is shown in 24-hour format.
  String scheduleWeekdayText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final local = scheduledAt.toLocal();
    final weekday = DateFormat.EEEE('en_US').format(local);
    final time = _formatTime(local, use24HourFormat: use24HourFormat);
    return '$weekday at $time';
  }

  /// The label above a preview of a message sent to [channelName].
  ///
  /// For example, "Message to Maya".
  String messageToLabel({required String channelName}) => 'Message to $channelName';

  /// The label of the date a message is scheduled for, such as "Date".
  String get dateLabel => 'Date';

  /// The label of the time a message is scheduled for, such as "Time".
  String get timeLabel => 'Time';

  /// The label of the action that schedules a message, such as "Schedule".
  String get scheduleLabel => 'Schedule';

  /// A note that a scheduled message is sent in [timeZone].
  ///
  /// For example, "Sent in your time zone (GMT+2)".
  String sentInYourTimeZoneText({required String timeZone}) => 'Sent in your time zone ($timeZone)';

  /// The error shown when a picked time is too soon for scheduling.
  ///
  /// For example, "Pick a time at least 1 minute from now".
  ///
  /// [minLeadTime] is how far ahead a message must be scheduled.
  String scheduleTooSoonError({required Duration minLeadTime}) {
    final minutes = minLeadTime.inMinutes;
    return Intl.plural(
      minutes,
      one: 'Pick a time at least $minutes minute from now',
      other: 'Pick a time at least $minutes minutes from now',
      locale: 'en',
    );
  }

  /// The error shown when a picked time is too soon for rescheduling.
  ///
  /// For example, "Pick a later time. Editing can't send a message right
  /// away.".
  String get rescheduleTooSoonError => "Pick a later time. Editing can't send a message right away.";

  /// The error shown when a picked time is further ahead than allowed.
  ///
  /// For example, "That's further ahead than your app allows".
  String get scheduleTooFarError => "That's further ahead than your app allows";

  /// The label shown when the [limit] of scheduled messages is reached.
  ///
  /// For example, "Limit reached (10 max)". It titles the schedule sheet when
  /// the channel or the user holds its limit, and is the custom time sheet's
  /// error when the channel does. [StreamChannelPage] and [StreamThreadPage]
  /// also show it when scheduling is refused at the channel's limit.
  String scheduleLimitReachedLabel({required int limit}) => 'Limit reached ($limit max)';

  /// The error shown when the user's [limit] of scheduled messages is reached.
  ///
  /// For example, "You've reached your limit of 100 scheduled messages.".
  String scheduleUserLimitReachedError({required int limit}) {
    return Intl.plural(
      limit,
      one: "You've reached your limit of $limit scheduled message.",
      other: "You've reached your limit of $limit scheduled messages.",
      locale: 'en',
    );
  }

  /// The error shown when a message could not be scheduled.
  ///
  /// For example, "Couldn't schedule message. Try again".
  String get scheduleMessageError => "Couldn't schedule message. Try again";

  /// The error shown when a command can't be scheduled.
  ///
  /// For example, "Commands can't be scheduled. Remove the / command to
  /// continue.".
  String get scheduleCommandRefusedError => "Commands can't be scheduled. Remove the / command to continue.";

  /// The error shown when the message quotes a deleted message.
  ///
  /// For example, "The quoted message was deleted".
  String get scheduleQuotedMessageDeletedError => 'The quoted message was deleted';

  /// The error shown when a message can't be scheduled, even on a retry.
  ///
  /// For example, "This message can't be scheduled".
  String get scheduleMessageRefusedError => "This message can't be scheduled";

  /// The count of scheduled messages in a channel.
  ///
  /// For example, "3 scheduled messages".
  String scheduledMessagesCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count scheduled message',
      other: '$count scheduled messages',
      locale: 'en',
    );
  }

  /// The count of scheduled replies in a thread.
  ///
  /// For example, "2 scheduled replies".
  String scheduledRepliesCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count scheduled reply',
      other: '$count scheduled replies',
      locale: 'en',
    );
  }

  /// The count of scheduled messages that failed to send.
  ///
  /// For example, "2 failed to send".
  String scheduledMessagesFailedCountText({required int count}) => '$count failed to send';

  /// The count of scheduled messages in a channel out of its [limit].
  ///
  /// For example, "10 of 10 scheduled messages".
  String scheduledMessagesLimitText({required int count, required int limit}) {
    return Intl.plural(
      limit,
      one: '$count of $limit scheduled message',
      other: '$count of $limit scheduled messages',
      locale: 'en',
    );
  }
}

/// The US English [Translations].
///
/// Used when no [StreamChatLocalizations] delegate is registered.
class DefaultTranslations extends Translations {
  const DefaultTranslations._();

  /// Singleton instance of [DefaultTranslations]
  static const instance = DefaultTranslations._();
}

// Display name for a language code, such as "Spanish" for `es`. Falls back to
// the uppercased code itself for anything unrecognized.
String _languageName(String code) => _languageNames[code] ?? code.toUpperCase();

const _languageNames = <String, String>{
  'af': 'Afrikaans',
  'sq': 'Albanian',
  'am': 'Amharic',
  'ar': 'Arabic',
  'hy': 'Armenian',
  'as': 'Assamese',
  'az': 'Azerbaijani',
  'ba': 'Bashkir',
  'eu': 'Basque',
  'be': 'Belarusian',
  'bn': 'Bengali',
  'bs': 'Bosnian',
  'br': 'Breton',
  'bg': 'Bulgarian',
  'my': 'Burmese',
  'yue': 'Cantonese',
  'ca': 'Catalan',
  'zh': 'Chinese (Simplified)',
  'zh-TW': 'Chinese (Traditional)',
  'hr': 'Croatian',
  'cs': 'Czech',
  'da': 'Danish',
  'fa-AF': 'Dari',
  'nl': 'Dutch',
  'en': 'English',
  'et': 'Estonian',
  'fo': 'Faroese',
  'fi': 'Finnish',
  'fr': 'French',
  'fr-CA': 'French (Canada)',
  'gl': 'Galician',
  'ka': 'Georgian',
  'de': 'German',
  'el': 'Greek',
  'gu': 'Gujarati',
  'ht': 'Haitian Creole',
  'ha': 'Hausa',
  'haw': 'Hawaiian',
  'he': 'Hebrew',
  'hi': 'Hindi',
  'hu': 'Hungarian',
  'is': 'Icelandic',
  'id': 'Indonesian',
  'it': 'Italian',
  'ja': 'Japanese',
  'jw': 'Javanese',
  'jv': 'Javanese',
  'kn': 'Kannada',
  'kk': 'Kazakh',
  'km': 'Khmer',
  'ko': 'Korean',
  'lo': 'Lao',
  'la': 'Latin',
  'lv': 'Latvian',
  'ln': 'Lingala',
  'lt': 'Lithuanian',
  'lb': 'Luxembourgish',
  'mk': 'Macedonian',
  'mg': 'Malagasy',
  'ms': 'Malay',
  'ml': 'Malayalam',
  'mt': 'Maltese',
  'mi': 'Māori',
  'mr': 'Marathi',
  'mn': 'Mongolian',
  'ne': 'Nepali',
  'no': 'Norwegian',
  'nn': 'Norwegian Nynorsk',
  'oc': 'Occitan',
  'ps': 'Pashto',
  'fa': 'Persian',
  'pl': 'Polish',
  'pt': 'Portuguese',
  'pa': 'Punjabi',
  'ro': 'Romanian',
  'ru': 'Russian',
  'sa': 'Sanskrit',
  'sr': 'Serbian',
  'sn': 'Shona',
  'sd': 'Sindhi',
  'si': 'Sinhala',
  'sk': 'Slovak',
  'sl': 'Slovenian',
  'so': 'Somali',
  'es': 'Spanish',
  'es-MX': 'Spanish (Mexico)',
  'su': 'Sundanese',
  'sw': 'Swahili',
  'sv': 'Swedish',
  'tl': 'Tagalog',
  'tg': 'Tajik',
  'ta': 'Tamil',
  'tt': 'Tatar',
  'te': 'Telugu',
  'th': 'Thai',
  'bo': 'Tibetan',
  'tr': 'Turkish',
  'tk': 'Turkmen',
  'uk': 'Ukrainian',
  'ur': 'Urdu',
  'uz': 'Uzbek',
  'vi': 'Vietnamese',
  'cy': 'Welsh',
  'yi': 'Yiddish',
  'yo': 'Yoruba',
};

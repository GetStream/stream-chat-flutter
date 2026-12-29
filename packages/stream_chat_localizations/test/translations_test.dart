import 'package:clock/clock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:stream_chat_localizations/src/stream_chat_localizations.dart';

void main() {
  setUpAll(initializeDateFormatting);

  for (final language in kStreamChatSupportedLanguages) {
    test('translations exist for $language', () async {
      final locale = Locale(language);
      expect(GlobalStreamChatLocalizations.delegate.isSupported(locale), isTrue);
      final localizations = await GlobalStreamChatLocalizations.delegate.load(locale);
      expect(localizations.launchUrlError, isNotNull);
      expect(localizations.loadingUsersError, isNotNull);
      expect(localizations.noUsersLabel, isNotNull);
      expect(localizations.noPhotoOrVideoLabel, isNotNull);
      expect(localizations.retryLabel, isNotNull);
      expect(localizations.userLastOnlineText, isNotNull);
      expect(localizations.userOnlineText, isNotNull);
      expect(localizations.userOnlineText, isNotNull);
      expect(localizations.draftLabel, isNotNull);
      // no users
      expect(localizations.userTypingText([]), isNotNull);
      // single user
      expect(localizations.userTypingText([User(id: 'test-id')]), isNotNull);
      // multiple users
      expect(
        localizations.userTypingText([
          User(id: 'test-id-1'),
          User(id: 'test-id-2'),
        ]),
        isNotNull,
      );
      expect(localizations.threadReplyLabel, isNotNull);
      expect(localizations.threadLabel, isNotNull);
      expect(localizations.onlyVisibleToYouText, isNotNull);
      expect(localizations.editedMessageLabel, isNotNull);
      expect(localizations.messagePlayedLabel, isNotNull);
      expect(localizations.messagePlayedByLabel(3), isNotNull);
      expect(localizations.messagePlayedByLabel(100), contains('99+'));
      expect(localizations.threadReplyCountText(3), isNotNull);
      expect(
        localizations.attachmentsUploadProgressText(completed: 3, total: 10),
        isNotNull,
      );
      expect(
        localizations.pinnedByUserText(
          pinnedBy: User(id: 'pinned-by-user-id'),
          currentUser: OwnUser(id: 'current-user-id'),
        ),
        isNotNull,
      );
      expect(localizations.emptyMessagesText, isNotNull);
      expect(localizations.genericErrorText, isNotNull);
      expect(localizations.loadingMessagesError, isNotNull);
      expect(localizations.resultCountText(3), isNotNull);
      expect(localizations.messageDeletedText, isNotNull);
      expect(localizations.messageDeletedLabel, isNotNull);
      expect(localizations.systemMessageLabel, isNotNull);
      expect(localizations.messageReactionsLabel, isNotNull);
      expect(localizations.emptyChatMessagesText, isNotNull);
      expect(localizations.threadSeparatorText(3), isNotNull);
      expect(localizations.connectedLabel, isNotNull);
      expect(localizations.disconnectedLabel, isNotNull);
      expect(localizations.reconnectingLabel, isNotNull);
      expect(localizations.alsoSendAsDirectMessageLabel, isNotNull);
      expect(localizations.addACommentOrSendLabel, isNotNull);
      expect(localizations.searchGifLabel, isNotNull);
      expect(localizations.writeAMessageLabel, isNotNull);
      expect(localizations.instantCommandsLabel, isNotNull);
      expect(localizations.commandUnavailableWhileEditingError, isNotNull);
      expect(localizations.commandUnavailableWhileQuotingError, isNotNull);
      expect(localizations.commandUnavailableError, isNotNull);
      expect(localizations.fileTooLargeAfterCompressionError(33), isNotNull);
      expect(localizations.fileTooLargeError(33), isNotNull);
      expect(localizations.fileTypeNotSupportedError('exe'), isNotNull);
      expect(localizations.fileTypeNotSupportedError(null), isNotNull);
      expect(localizations.addAFileLabel, isNotNull);
      expect(localizations.photoFromCameraLabel, isNotNull);
      expect(localizations.uploadAFileLabel, isNotNull);
      expect(localizations.uploadAPhotoLabel, isNotNull);
      expect(localizations.uploadAVideoLabel, isNotNull);
      expect(localizations.videoFromCameraLabel, isNotNull);
      expect(localizations.okLabel, isNotNull);
      expect(localizations.somethingWentWrongError, isNotNull);
      expect(localizations.addMoreFilesLabel, isNotNull);
      expect(localizations.enablePhotoAndVideoAccessMessage, isNotNull);
      expect(localizations.allowGalleryAccessMessage, isNotNull);
      expect(localizations.flagMessageLabel, isNotNull);
      expect(localizations.flagMessageQuestion, isNotNull);
      expect(localizations.flagLabel, isNotNull);
      expect(localizations.cancelLabel, isNotNull);
      expect(localizations.flagMessageSuccessfulLabel, isNotNull);
      expect(localizations.flagMessageSuccessfulText, isNotNull);
      expect(localizations.deleteLabel, isNotNull);
      expect(localizations.deleteMessageLabel, isNotNull);
      expect(localizations.deleteMessageQuestion, isNotNull);
      expect(localizations.editMessageWindowExpiredText, isNotNull);
      expect(localizations.deleteMessageWindowExpiredText, isNotNull);
      expect(localizations.deletePollOptionLabel, isNotNull);
      expect(localizations.deletePollOptionQuestion, isNotNull);
      expect(localizations.operationCouldNotBeCompletedText, isNotNull);
      expect(localizations.replyLabel, isNotNull);
      // pinned
      expect(localizations.togglePinUnpinText(pinned: true), isNotNull);
      // un-pinned
      expect(localizations.togglePinUnpinText(pinned: false), isNotNull);
      // delete-failed
      expect(
        localizations.toggleDeleteRetryDeleteMessageText(isDeleteFailed: true),
        isNotNull,
      );
      // first-delete
      expect(
        localizations.toggleDeleteRetryDeleteMessageText(isDeleteFailed: false),
        isNotNull,
      );
      expect(localizations.copyMessageLabel, isNotNull);
      expect(localizations.editMessageLabel, isNotNull);
      // resend-failed
      expect(
        localizations.toggleResendOrResendEditedMessage(isUpdateFailed: true),
        isNotNull,
      );
      // first resend
      expect(
        localizations.toggleResendOrResendEditedMessage(isUpdateFailed: false),
        isNotNull,
      );
      expect(localizations.photosLabel, isNotNull);
      expect(localizations.photosAndVideosLabel, isNotNull);
      // today
      expect(
        localizations.sentAtText(
          date: DateTime.now(),
          time: DateTime.now(),
        ),
        isNotNull,
      );
      // yesterday
      expect(
        localizations.sentAtText(
          date: DateTime.now().subtract(const Duration(days: 1)),
          time: DateTime.now(),
        ),
        isNotNull,
      );
      // any other day
      expect(
        localizations.sentAtText(
          date: DateTime.now().subtract(const Duration(days: 3)),
          time: DateTime.now(),
        ),
        isNotNull,
      );
      expect(localizations.todayLabel, isNotNull);
      expect(localizations.yesterdayLabel, isNotNull);
      expect(localizations.channelIsMutedText, isNotNull);
      expect(localizations.noTitleText, isNotNull);
      expect(localizations.letsStartChattingLabel, isNotNull);
      expect(localizations.sendingFirstMessageLabel, isNotNull);
      expect(localizations.startAChatLabel, isNotNull);
      expect(localizations.loadingChannelsError, isNotNull);
      expect(localizations.deleteConversationLabel, isNotNull);
      expect(localizations.deleteConversationQuestion, isNotNull);
      expect(localizations.streamChatLabel, isNotNull);
      expect(localizations.searchingForNetworkText, isNotNull);
      expect(localizations.offlineLabel, isNotNull);
      expect(localizations.tryAgainLabel, isNotNull);
      expect(localizations.connectionErrorTitle, isNotNull);
      expect(localizations.connectionErrorDescription, isNotNull);
      expect(localizations.slowConnectionErrorTitle, isNotNull);
      expect(localizations.slowConnectionErrorDescription, isNotNull);
      expect(localizations.genericErrorTitle, isNotNull);
      expect(localizations.genericErrorDescription, isNotNull);
      // 1 member
      expect(localizations.membersCountText(1), isNotNull);
      // 3 members
      expect(localizations.membersCountText(3), isNotNull);
      // 1 member
      expect(localizations.watchersCountText(1), isNotNull);
      // 3 members
      expect(localizations.watchersCountText(3), isNotNull);
      // no online members
      expect(
        localizations.membersCountWithOnlineText(memberCount: 5, onlineCount: 0),
        isNotNull,
      );
      // with online members
      expect(
        localizations.membersCountWithOnlineText(memberCount: 5, onlineCount: 2),
        isNotNull,
      );
      expect(localizations.viewInfoLabel, isNotNull);
      expect(localizations.leaveGroupLabel, isNotNull);
      expect(localizations.leaveLabel, isNotNull);
      expect(localizations.leaveConversationLabel, isNotNull);
      expect(localizations.leaveConversationQuestion, isNotNull);
      expect(localizations.showInChatLabel, isNotNull);
      expect(localizations.saveImageLabel, isNotNull);
      expect(localizations.saveVideoLabel, isNotNull);
      expect(localizations.uploadErrorLabel, isNotNull);
      expect(localizations.giphyLabel, isNotNull);
      expect(localizations.shuffleLabel, isNotNull);
      expect(localizations.sendLabel, isNotNull);
      expect(localizations.withText, isNotNull);
      expect(localizations.inText, isNotNull);
      expect(localizations.youText, isNotNull);
      expect(localizations.galleryPaginationText, isNotNull);
      expect(localizations.fileText, isNotNull);
      expect(localizations.replyToMessageLabel, isNotNull);
      expect(localizations.attachmentLimitExceedError(3), isNotNull);
      expect(
        localizations.galleryPaginationText(currentPage: 1, totalPages: 2),
        isNotNull,
      );
      expect(localizations.slowModeOnLabel(10), isNotNull);
      expect(localizations.linkDisabledDetails, isNotNull);
      expect(localizations.linkDisabledError, isNotNull);
      expect(localizations.sendMessagePermissionError, isNotNull);
      expect(localizations.couldNotReadBytesFromFileError, isNotNull);
      expect(localizations.toggleMuteUnmuteAction(isMuted: false), isNotNull);
      expect(localizations.downloadLabel, isNotNull);
      expect(localizations.commandUsernameLabel, isNotNull);
      expect(localizations.toggleMuteUnmuteGroupQuestion(isMuted: true), isNotNull);
      expect(localizations.toggleMuteUnmuteGroupText(isMuted: true), isNotNull);
      expect(localizations.toggleMuteUnmuteUserQuestion(isMuted: true), isNotNull);
      expect(localizations.toggleMuteUnmuteUserText(isMuted: true), isNotNull);
      expect(localizations.toggleMuteUnmuteUserText(isMuted: false), isNotNull);
      expect(localizations.toggleBlockUnblockUserText(isBlocked: true), isNotNull);
      expect(localizations.toggleBlockUnblockUserText(isBlocked: false), isNotNull);
      expect(localizations.viewLibrary, isNotNull);
      // Still asserted after deprecation: it remains the fallback for
      // translation classes that haven't overridden the count-based label.
      // ignore: deprecated_member_use
      expect(localizations.unreadMessagesSeparatorText(), isNotNull);
      expect(localizations.enableFileAccessMessage, isNotNull);
      expect(localizations.allowFileAccessMessage, isNotNull);
      expect(localizations.unreadCountIndicatorLabel(unreadCount: 2), isNotNull);
      // Deliberately not `isNotNull` — the return type is non-nullable, so
      // that can never fail. Asserting the count is actually rendered is what
      // catches a locale that forgot to override this and silently fell back
      // to the count-less deprecated string.
      expect(localizations.unreadMessagesSeparatorLabel(count: 0), contains('0'));
      expect(localizations.unreadMessagesSeparatorLabel(count: 1), contains('1'));
      expect(localizations.unreadMessagesSeparatorLabel(count: 2), contains('2'));
      expect(
        localizations.unreadMessagesSeparatorLabel(count: 2),
        // ignore: deprecated_member_use
        isNot(localizations.unreadMessagesSeparatorText()),
      );
      expect(localizations.markUnreadError, isNotNull);
      expect(localizations.markAsUnreadLabel, isNotNull);
      // Create poll
      expect(localizations.createPollLabel(), isNotNull);
      // Create a new poll
      expect(localizations.createPollLabel(isNew: true), isNotNull);
      expect(localizations.questionLabel(), isNotNull);
      expect(localizations.questionLabel(isPlural: true), isNotNull);
      expect(localizations.askAQuestionLabel, isNotNull);
      // Question must be at least 5 characters long
      expect(
        localizations.pollQuestionValidationError(3, const (min: 5, max: 10)),
        isNotNull,
      );
      // Question must be at most 10 characters long
      expect(
        localizations.pollQuestionValidationError(11, const (min: 5, max: 10)),
        isNotNull,
      );
      // Option
      expect(localizations.optionLabel(), isNotNull);
      // Options
      expect(localizations.optionLabel(isPlural: true), isNotNull);
      expect(localizations.pollOptionEmptyError, isNotNull);
      expect(localizations.pollOptionDuplicateError, isNotNull);
      expect(localizations.addAnOptionLabel, isNotNull);
      expect(localizations.multipleAnswersLabel, isNotNull);
      expect(localizations.maximumVotesPerPersonLabel, isNotNull);
      // Vote count must be at least 1
      expect(
        localizations.maxVotesPerPersonValidationError(
          0,
          const (min: 1, max: 10),
        ),
        isNotNull,
      );
      // Vote count must be at most 10
      expect(
        localizations.maxVotesPerPersonValidationError(
          11,
          const (min: 1, max: 10),
        ),
        isNotNull,
      );
      expect(localizations.anonymousPollLabel, isNotNull);
      expect(localizations.suggestAnOptionLabel, isNotNull);
      expect(localizations.addACommentLabel, isNotNull);
      expect(localizations.endVoteConfirmationTitle, isNotNull);
      expect(localizations.endVoteConfirmationMessage, isNotNull);
      expect(localizations.createLabel, isNotNull);
      expect(localizations.endLabel, isNotNull);
      expect(localizations.endVoteLabel, isNotNull);
      expect(localizations.enterANewOptionLabel, isNotNull);
      expect(localizations.enterYourCommentLabel, isNotNull);
      expect(localizations.loadingPollVotesError, isNotNull);
      expect(localizations.noPollVotesLabel, isNotNull);
      expect(localizations.pollCommentsLabel, isNotNull);
      expect(localizations.pollOptionsLabel, isNotNull);
      expect(localizations.pollResultsLabel, isNotNull);
      expect(localizations.pollVotesLabel, isNotNull);
      // Voting mode
      expect(
        localizations.pollVotingModeLabel(const PollVotingMode.disabled()),
        isNotNull,
      );
      expect(
        localizations.pollVotingModeLabel(const PollVotingMode.unique()),
        isNotNull,
      );
      expect(
        localizations.pollVotingModeLabel(
          const PollVotingMode.limited(count: 3),
        ),
        isNotNull,
      );
      expect(
        localizations.pollVotingModeLabel(const PollVotingMode.all()),
        isNotNull,
      );
      expect(localizations.seeAllOptionsLabel(), isNotNull);
      expect(localizations.seeAllOptionsLabel(count: 3), isNotNull);
      expect(localizations.showAllVotesLabel(), isNotNull);
      expect(localizations.showAllVotesLabel(count: 3), isNotNull);
      expect(localizations.viewAllLabel, isNotNull);
      expect(localizations.updateYourCommentLabel, isNotNull);
      expect(localizations.viewCommentsLabel, isNotNull);
      expect(localizations.viewResultsLabel, isNotNull);
      // Vote count
      expect(localizations.voteCountLabel(), isNotNull);
      expect(localizations.voteCountLabel(count: 3), isNotNull);
      // Total vote count
      expect(localizations.totalVoteCountLabel(), isNotNull);
      expect(localizations.totalVoteCountLabel(count: 3), isNotNull);
      expect(localizations.repliedToLabel, isNotNull);
      expect(localizations.newThreadsLabel(count: 3), isNotNull);
      expect(localizations.loadingLabel, isNotNull);
      expect(localizations.slideToCancelLabel, isNotNull);
      expect(localizations.holdToRecordLabel, isNotNull);
      expect(localizations.sendAnywayLabel, isNotNull);
      expect(localizations.moderatedMessageBlockedText, isNotNull);
      expect(localizations.moderationReviewModalTitle, isNotNull);
      expect(localizations.moderationReviewModalDescription, isNotNull);
      expect(localizations.emptyMessagePreviewText, isNotNull);
      expect(localizations.voiceRecordingText, isNotNull);
      expect(localizations.audioAttachmentText, isNotNull);
      expect(localizations.imageAttachmentText, isNotNull);
      expect(localizations.videoAttachmentText, isNotNull);
      expect(localizations.fileAttachmentText, isNotNull);
      expect(localizations.linkAttachmentText, isNotNull);
      expect(localizations.filesAttachmentCountText(3), isNotNull);
      expect(localizations.photosAttachmentCountText(3), isNotNull);
      expect(localizations.videosAttachmentCountText(3), isNotNull);
      expect(localizations.pollYouVotedText, isNotNull);
      expect(localizations.pollSomeoneVotedText('TestUser'), isNotNull);
      expect(localizations.pollYouCreatedText, isNotNull);
      expect(localizations.pollSomeoneCreatedText('TestUser'), isNotNull);
      expect(localizations.systemMessageLabel, isNotNull);
      expect(localizations.draftLabel, isNotNull);
      expect(localizations.locationLabel(), isNotNull);
      expect(localizations.noConversationsYetText, isNotNull);
      expect(localizations.replyToStartThreadText, isNotNull);
      expect(localizations.sendMessageToStartConversationText, isNotNull);
      expect(localizations.savedForLaterLabel, isNotNull);
      expect(localizations.repliedToThreadAnnotationLabel, isNotNull);
      expect(localizations.alsoSentInChannelAnnotationLabel, isNotNull);
      expect(localizations.viewLabel, isNotNull);
      expect(localizations.reminderSetLabel, isNotNull);
      expect(localizations.reminderAtText('3:00 PM'), isNotNull);
      expect(localizations.translatedLabel, isNotNull);
      expect(localizations.originalLabel, isNotNull);
      expect(localizations.showOriginalLabel, isNotNull);
      expect(localizations.showTranslationLabel, isNotNull);
      // known language code
      expect(localizations.translatedFromLanguageText('es'), isNotNull);
      // unknown language code, falls back to the uppercased code itself
      expect(localizations.translatedFromLanguageText('xx'), contains('XX'));
      expect(localizations.transcriptLabel, isNotNull);
      expect(localizations.transcribeLabel, isNotNull);
      expect(localizations.transcribingLabel, isNotNull);
      expect(localizations.noSpeechDetectedLabel, isNotNull);
      expect(localizations.transcriptUnavailableLabel, isNotNull);
      expect(localizations.viewFullTranscriptLabel, isNotNull);
      expect(localizations.transcribedInLanguagesText(['es', 'xx']), contains('XX'));
      expect(localizations.transcribeVoiceMessageError, isNotNull);
      // Unified search
      expect(localizations.unifiedSearchPeopleLabel, isNotEmpty);
      expect(localizations.unifiedSearchChannelsLabel, isNotEmpty);
      expect(localizations.unifiedSearchMessagesLabel, isNotEmpty);
      expect(localizations.unifiedSearchSeeAllLabel, isNotEmpty);
      expect(localizations.unifiedSearchEmptyQueryText, isNotEmpty);
      expect(localizations.unifiedSearchNoResultsDescription, isNotEmpty);
      expect(localizations.unifiedSearchFailedTitle, isNotEmpty);
      expect(localizations.unifiedSearchFailedDescription, isNotEmpty);
      expect(localizations.unifiedSearchPeopleFailedTitle, isNotEmpty);
      expect(localizations.unifiedSearchChannelsFailedTitle, isNotEmpty);
      expect(localizations.unifiedSearchMessagesFailedTitle, isNotEmpty);
      expect(localizations.unifiedSearchSectionFailedDescription, isNotEmpty);
      expect(localizations.unifiedSearchNoResultsTitle('mateo'), contains('mateo'));
      expect(localizations.unifiedSearchResultsForText('mateo'), contains('mateo'));
      expect(localizations.unifiedSearchQueryLimitText(80), contains('80'));
      expect(localizations.directMessageLabel, isNotEmpty);
      expect(localizations.createPollPromptLabel, isNotNull);
      expect(localizations.takePhotoAndShareLabel, isNotNull);
      expect(localizations.takeVideoAndShareLabel, isNotNull);
      expect(localizations.openCameraLabel, isNotNull);
      expect(localizations.selectFilesToShareLabel, isNotNull);
      expect(localizations.openFilesLabel, isNotNull);
      expect(localizations.unsupportedAttachmentLabel, isNotNull);
      expect(localizations.confirmLabel, isNotNull);
      expect(localizations.emptyReactionsText, isNotNull);
      expect(localizations.loadingReactionsError, isNotNull);
      expect(localizations.tapToRemoveReactionLabel, isNotNull);
      // singular vs. plural — both branches exercised
      expect(localizations.reactionsCountText(1), isNotNull);
      expect(localizations.reactionsCountText(5), isNotNull);
      expect(localizations.justNowLabel, isNotNull);
      expect(localizations.replyToUserLabel('TestUser'), isNotNull);
      expect(localizations.multipleAnswersDescription, isNotNull);
      // default range
      expect(localizations.maximumVotesPerPersonDescription(), isNotNull);
      // explicit range
      expect(
        localizations.maximumVotesPerPersonDescription(const (min: 1, max: 5)),
        isNotNull,
      );
      expect(localizations.anonymousPollDescription, isNotNull);
      expect(localizations.suggestAnOptionDescription, isNotNull);
      expect(localizations.addACommentDescription, isNotNull);
      expect(localizations.notifyChannelText, isNotNull);
      expect(localizations.notifyHereText, isNotNull);
      expect(localizations.notifyRoleText('admin'), isNotNull);
      // Scheduled messages.
      final scheduledAt = DateTime.utc(2026, 10, 21, 8);
      final localScheduledAt = scheduledAt.toLocal();
      final sendAt = localizations.scheduledMessageSendAtText(scheduledAt: scheduledAt);
      expect(sendAt, contains(DateFormat.MMMEd(language).format(localScheduledAt)));
      expect(sendAt, contains(DateFormat.jm(language).format(localScheduledAt)));
      final scheduledFor = localizations.scheduledMessageScheduledForText(scheduledAt: scheduledAt);
      expect(scheduledFor, contains(DateFormat.MMMEd(language).format(localScheduledAt)));
      expect(scheduledFor, contains(DateFormat.jm(language).format(localScheduledAt)));
      expect(localizations.scheduledMessageSendingLabel, isNotNull);
      expect(localizations.scheduledMessageUploadingLabel, isNotNull);
      expect(localizations.scheduledMessageAttachmentUploadFailedText, isNotNull);
      expect(localizations.scheduledThreadReplyPrefixText, isNotNull);
      // A known and an unknown quoted author.
      expect(localizations.scheduledQuoteReplyPrefixText(name: 'Maya'), contains('Maya'));
      expect(localizations.scheduledQuoteReplyPrefixText(), isNotNull);
      for (final failure in [
        const ScheduledMessageSchedulingFailed(),
        for (final reason in [
          ScheduledMessageSendingFailureReason.internalError,
          ScheduledMessageSendingFailureReason.channelDeleted,
          ScheduledMessageSendingFailureReason.userDeleted,
          ScheduledMessageSendingFailureReason.channelFrozen,
          ScheduledMessageSendingFailureReason.banned,
          ScheduledMessageSendingFailureReason.noPermission,
          ScheduledMessageSendingFailureReason.moderationBlocked,
          ScheduledMessageSendingFailureReason.hookRejected,
          ScheduledMessageSendingFailureReason.expired,
          ScheduledMessageSendingFailureReason.pendingNotSupported,
          ScheduledMessageSendingFailureReason.invalidMessage,
        ])
          ScheduledMessageSendingFailed(reason: reason),
        null,
      ]) {
        expect(localizations.scheduledMessageFailureText(failure: failure), isNotNull);
      }
      expect(
        localizations.scheduledMessageFailureText(
          failure: const ScheduledMessageSendingFailed(reason: ScheduledMessageSendingFailureReason.invalidMessage),
          isQuoteDeleted: true,
        ),
        isNotNull,
      );
      // A failed edit says the earlier version is still scheduled, unlike any
      // other failure.
      final editNotSaved = localizations.scheduledMessageFailureText(
        failure: const ScheduledMessageUpdatingFailed(isRetriable: true),
      );
      expect(
        localizations.scheduledMessageFailureText(
          failure: const ScheduledMessageUpdatingFailed(isRetriable: false),
        ),
        editNotSaved,
      );
      expect(
        editNotSaved,
        isNot(
          localizations.scheduledMessageFailureText(
            failure: const ScheduledMessageSendingFailed(reason: ScheduledMessageSendingFailureReason.internalError),
          ),
        ),
      );
      expect(localizations.noScheduledMessagesText, isNotNull);
      expect(localizations.loadingScheduledMessagesError, isNotNull);
      expect(localizations.editAndRescheduleLabel, isNotNull);
      expect(localizations.rescheduleLabel, isNotNull);
      expect(localizations.sendNowLabel, isNotNull);
      // Scheduling a message.
      final presetTime = DateFormat.jm(language).format(localScheduledAt);
      final weekday = DateFormat.EEEE(language).format(localScheduledAt);
      expect(localizations.scheduleMessageLabel, isNotEmpty);
      expect(localizations.scheduleLimitReachedLabel(limit: 10), contains('10'));
      expect(localizations.customTimeLabel, isNotEmpty);
      expect(localizations.scheduleTomorrowText(scheduledAt: scheduledAt), contains(presetTime));
      final weekdayText = localizations.scheduleWeekdayText(scheduledAt: scheduledAt);
      expect(weekdayText, contains(presetTime));
      expect(weekdayText, contains(toBeginningOfSentenceCase(weekday, language)));
      final time24 = DateFormat.Hm(language).format(localScheduledAt);
      expect(localizations.scheduleTomorrowText(scheduledAt: scheduledAt, use24HourFormat: true), contains(time24));
      expect(localizations.scheduleWeekdayText(scheduledAt: scheduledAt, use24HourFormat: true), contains(time24));
      expect(
        localizations.scheduledMessageSendAtText(scheduledAt: scheduledAt, use24HourFormat: true),
        contains(time24),
      );
      expect(
        localizations.scheduledMessageScheduledForText(scheduledAt: scheduledAt, use24HourFormat: true),
        contains(time24),
      );
      expect(localizations.messageToLabel(channelName: 'Maya'), contains('Maya'));
      expect(localizations.dateLabel, isNotEmpty);
      expect(localizations.timeLabel, isNotEmpty);
      expect(localizations.scheduleLabel, isNotEmpty);
      expect(localizations.sentInYourTimeZoneText(timeZone: 'GMT+2'), contains('GMT+2'));
      expect(localizations.scheduleTooSoonError(minLeadTime: const Duration(minutes: 5)), contains('5'));
      expect(localizations.rescheduleTooSoonError, isNotEmpty);
      expect(localizations.scheduleTooFarError, isNotEmpty);
      expect(localizations.scheduleUserLimitReachedError(limit: 100), contains('100'));
      expect(localizations.scheduleMessageError, isNotEmpty);
      expect(localizations.scheduleCommandRefusedError, isNotEmpty);
      expect(localizations.scheduleQuotedMessageDeletedError, isNotEmpty);
      expect(localizations.scheduleMessageRefusedError, isNotEmpty);
      expect(localizations.rescheduleMessageLabel, isNotEmpty);
      expect(localizations.scheduledMessagesCountText(count: 3), contains('3'));
      expect(localizations.scheduledRepliesCountText(count: 2), contains('2'));
      expect(localizations.scheduledMessagesFailedCountText(count: 2), contains('2'));
      expect(
        localizations.scheduledMessagesLimitText(count: 7, limit: 10),
        allOf(contains('7'), contains('10')),
      );

      // Accessibility translations
      final a11y = localizations.accessibility;
      expect(a11y, isNotNull);
      // Scheduled messages.
      expect(
        a11y.scheduledMessageSendAtLabel(scheduledAt: localScheduledAt),
        contains(a11y.formatDateTime(localScheduledAt)),
      );
      // Composer: send button
      expect(a11y.sendMessageTooltip, isNotNull);
      expect(a11y.saveEditTooltip, isNotNull);
      expect(a11y.sendCommandTooltip, isNotNull);
      // singular vs. plural — both branches exercised
      expect(a11y.slowModeTooltip(seconds: 1), isNotNull);
      expect(a11y.slowModeTooltip(seconds: 30), isNotNull);
      // Composer: voice recorder
      expect(a11y.recordVoiceRecordingLabel, isNotNull);
      expect(a11y.scheduleMessageHint, isNotEmpty);
      expect(a11y.cancelRecordingTooltip, isNotNull);
      expect(a11y.stopRecordingTooltip, isNotNull);
      expect(a11y.pauseRecordingTooltip, isNotEmpty);
      expect(a11y.resumeRecordingTooltip, isNotEmpty);
      expect(a11y.sendRecordingTooltip, isNotNull);
      expect(a11y.recordingDurationLabel(duration: const Duration(seconds: 83)), isNotNull);
      expect(a11y.voiceRecordingPreviewPlayLabel(duration: const Duration(seconds: 83)), isNotNull);
      expect(a11y.voiceRecordingPreviewPauseLabel(duration: const Duration(seconds: 83)), isNotNull);
      // Composer: attachment picker
      expect(a11y.attachmentPickerTooltip, isNotNull);
      expect(a11y.attachmentPickerOpenHint, isNotNull);
      expect(a11y.attachmentPickerCloseHint, isNotNull);
      expect(a11y.attachmentPickerOpenTapHint, isNotNull);
      expect(a11y.attachmentPickerCloseTapHint, isNotNull);
      expect(a11y.attachmentPickerOpenedAnnouncement, isNotNull);
      expect(a11y.attachmentPickerClosedAnnouncement, isNotNull);
      // Attachment display — both null-duration and known-duration branches
      expect(a11y.voiceRecordingAttachmentLabel(), isNotNull);
      expect(a11y.voiceRecordingAttachmentLabel(duration: const Duration(minutes: 2)), isNotNull);
      expect(a11y.videoAttachmentLabel(), isNotNull);
      expect(a11y.videoAttachmentLabel(title: 'trip.mp4'), isNotNull);
      expect(a11y.gifAttachmentLabel, isNotNull);
      expect(a11y.imageAttachmentLabel(), isNotNull);
      expect(a11y.imageAttachmentLabel(title: 'sunset'), isNotNull);
      // Voice message playback
      expect(a11y.voiceRecordingPlayTooltip, isNotNull);
      expect(a11y.voiceRecordingPauseTooltip, isNotNull);
      expect(a11y.voiceRecordingLoadingTooltip, isNotNull);
      // Channel header
      expect(a11y.channelInfoLabel, isNotNull);
      // Message actions
      expect(a11y.messageActionsLabel, isNotNull);
      // Photo gallery tile — both null-date and known-date branches
      expect(a11y.galleryImageLabel(), isNotNull);
      expect(a11y.galleryImageLabel(createdAt: DateTime(2026, 3, 15, 10, 30)), isNotNull);
      expect(a11y.galleryVideoLabel(), isNotNull);
      expect(a11y.galleryVideoLabel(createdAt: DateTime(2026, 3, 15, 10, 30)), isNotNull);
      expect(
        a11y.galleryVideoLabel(
          createdAt: DateTime(2026, 3, 15, 10, 30),
          duration: const Duration(minutes: 1, seconds: 23),
        ),
        isNotNull,
      );
      expect(a11y.selectMediaTapHint, isNotNull);
      expect(a11y.deselectMediaTapHint, isNotNull);
      // Poll creator — both null-option and known-option branches
      expect(a11y.savePollTooltip, isNotNull);
      expect(a11y.removePollOptionTooltip(), isNotNull);
      expect(a11y.removePollOptionTooltip(optionText: 'Apple'), isNotNull);
      // Recording state announcements
      expect(a11y.recordingStartedAnnouncement, isNotNull);
      expect(a11y.recordingLockedAnnouncement, isNotNull);
      expect(a11y.recordingStoppedAnnouncement, isNotNull);
      expect(a11y.recordingPausedAnnouncement, isNotEmpty);
      expect(a11y.recordingResumedAnnouncement, isNotEmpty);
      expect(a11y.recordingCancelledAnnouncement, isNotNull);
      expect(a11y.recordingCompletedAnnouncement, isNotNull);
      // Attachment change announcements
      expect(a11y.imageAttachmentAddedAnnouncement, isNotNull);
      expect(a11y.imageAttachmentRemovedAnnouncement, isNotNull);
      expect(a11y.videoAttachmentAddedAnnouncement, isNotNull);
      expect(a11y.videoAttachmentRemovedAnnouncement, isNotNull);
      expect(a11y.gifAttachmentAddedAnnouncement, isNotNull);
      expect(a11y.gifAttachmentRemovedAnnouncement, isNotNull);
      expect(a11y.fileAttachmentAddedAnnouncement, isNotNull);
      expect(a11y.fileAttachmentRemovedAnnouncement, isNotNull);
      expect(a11y.voiceRecordingAttachmentAddedAnnouncement, isNotNull);
      expect(a11y.voiceRecordingAttachmentRemovedAnnouncement, isNotNull);
      expect(a11y.attachmentAddedAnnouncement, isNotNull);
      expect(a11y.attachmentRemovedAnnouncement, isNotNull);
      // singular vs. plural — both branches exercised
      expect(a11y.attachmentsAddedAnnouncement(count: 1), isNotNull);
      expect(a11y.attachmentsAddedAnnouncement(count: 5), isNotNull);
      expect(a11y.attachmentsRemovedAnnouncement(count: 1), isNotNull);
      expect(a11y.attachmentsRemovedAnnouncement(count: 5), isNotNull);
      // Formatters
      expect(a11y.formatDuration(const Duration(seconds: 45)), isNotNull);
      expect(a11y.formatDuration(const Duration(hours: 1, minutes: 2, seconds: 3)), isNotNull);
      expect(a11y.formatDateTime(DateTime(2026, 3, 15, 10, 30)), isNotNull);
      // formatRecentDateTime — every bucket exercised so each branch is covered.
      // Pin the clock to mid-year so day-arithmetic doesn't leak between year
      // buckets on year-boundary run dates.
      await withClock(Clock.fixed(DateTime(2026, 6, 15, 12)), () async {
        final now = clock.now();
        expect(a11y.formatRecentDateTime(now), isNotNull);
        expect(a11y.formatRecentDateTime(now.subtract(const Duration(hours: 3))), isNotNull);
        expect(a11y.formatRecentDateTime(now.subtract(const Duration(days: 1))), isNotNull);
        expect(a11y.formatRecentDateTime(now.subtract(const Duration(days: 3))), isNotNull);
        expect(a11y.formatRecentDateTime(now.subtract(const Duration(days: 30))), isNotNull);
        expect(a11y.formatRecentDateTime(now.subtract(const Duration(days: 400))), isNotNull);
      });
      // Message preview prefixes
      expect(a11y.outgoingMessagePreviewLabel, isNotNull);
      expect(a11y.incomingMessagePreviewLabel(), isNotNull);
      expect(a11y.incomingMessagePreviewLabel(senderName: 'Alice'), isNotNull);
      expect(a11y.messageFailedStatusLabel, isNotNull);
      expect(a11y.attachmentPositionLabel(index: 2, total: 5), isNotNull);
      expect(a11y.outgoingReplyToOwnMessageLabel, isNotNull);
      expect(a11y.outgoingReplyToMessageLabel(authorName: 'Bob'), isNotNull);
      expect(a11y.incomingReplyToOwnMessageLabel(replierName: 'Alice'), isNotNull);
      expect(
        a11y.incomingReplyToMessageLabel(replierName: 'Alice', authorName: 'Bob'),
        isNotNull,
      );
      expect(a11y.outgoingMessageLabel(body: 'Hello'), isNotNull);
      expect(a11y.incomingMessageLabel(senderName: 'Alice', body: 'Hello'), isNotNull);
      expect(a11y.outgoingDeletedMessageLabel(body: 'Message deleted'), isNotNull);
      expect(
        a11y.incomingDeletedMessageLabel(senderName: 'Alice', body: 'Message deleted'),
        isNotNull,
      );
      expect(a11y.pollPreviewLabel, isNotNull);
      expect(a11y.draftPreviewLabel, isNotNull);
      expect(a11y.systemMessagePreviewLabel, isNotNull);
      // Delivery status
      expect(a11y.messageSendingStatusLabel, isNotNull);
      expect(a11y.messageSentStatusLabel, isNotNull);
      expect(a11y.messageDeliveredStatusLabel, isNotNull);
      expect(a11y.messageReadStatusLabel, isNotNull);
      // Channel list row
      expect(a11y.channelGroupLabel, isNotNull);
      expect(a11y.channelMutedLabel, isNotNull);
      expect(a11y.channelPinnedLabel, isNotNull);
      expect(a11y.channelMarkedUnreadLabel, isNotNull);
      // singular vs. plural — both branches exercised
      expect(a11y.unreadMessagesLabel(count: 1), isNotNull);
      expect(a11y.unreadMessagesLabel(count: 5), isNotNull);
      // Unified search
      expect(a11y.unifiedSearchSeeAllLabel(section: 'People'), contains('People'));
    });
  }

  // Every language Stream's translation API can report as a message's source
  // in `Message.i18n['language']`. Each one needs a display name in every
  // locale, or "Translated from Spanish" degrades to "Translated from ES".
  const translationLanguages = {
    'af', 'sq', 'am', 'ar', 'az', 'bn', 'bs', 'bg', 'zh', 'zh-TW', 'hr', 'cs',
    'da', 'fa-AF', 'nl', 'en', 'et', 'fi', 'fr', 'fr-CA', 'ka', 'de', 'el', 'ha',
    'he', 'hi', 'hu', 'id', 'it', 'ja', 'ko', 'lv', 'ms', 'no', 'fa', 'ps', 'pl',
    'pt', 'ro', 'ru', 'sr', 'sk', 'sl', 'so', 'es', 'es-MX', 'sw', 'sv', 'tl',
    'ta', 'th', 'tr', 'uk', 'ur', 'vi', 'lt', 'ht', //
  };

  // The languages a voice transcript is expected to report in
  // `AttachmentTranscript.languages`, with Javanese as both `jv` and `jw`.
  const transcriptionLanguages = {
    'af', 'am', 'ar', 'as', 'az', 'ba', 'be', 'bg', 'bn', 'bo', 'br', 'bs', 'ca',
    'cs', 'cy', 'da', 'de', 'el', 'en', 'es', 'et', 'eu', 'fa', 'fi', 'fo', 'fr',
    'gl', 'gu', 'ha', 'haw', 'he', 'hi', 'hr', 'ht', 'hu', 'hy', 'id', 'is', 'it',
    'ja', 'jv', 'jw', 'ka', 'kk', 'km', 'kn', 'ko', 'la', 'lb', 'ln', 'lo', 'lt', 'lv',
    'mg', 'mi', 'mk', 'ml', 'mn', 'mr', 'ms', 'mt', 'my', 'ne', 'nl', 'nn', 'no',
    'oc', 'pa', 'pl', 'ps', 'pt', 'ro', 'ru', 'sa', 'sd', 'si', 'sk', 'sl', 'sn',
    'so', 'sq', 'sr', 'su', 'sv', 'sw', 'ta', 'te', 'tg', 'th', 'tk', 'tl', 'tr',
    'tt', 'uk', 'ur', 'uz', 'vi', 'yi', 'yo', 'yue', 'zh', //
  };

  void expectEveryLanguageNamed(
    String Function(String code) translatedFrom, {
    required String locale,
    Set<String> languages = translationLanguages,
  }) {
    for (final code in languages) {
      // An unnamed language falls back to the uppercased code, so that's the
      // tell — see the `'xx'` assertion in the per-locale test above.
      expect(
        translatedFrom(code),
        isNot(contains(code.toUpperCase())),
        reason: '$locale has no display name for "$code"',
      );
    }
  }

  for (final language in kStreamChatSupportedLanguages) {
    test('mute and block toggles return different text for each state in $language', () async {
      final localizations = await GlobalStreamChatLocalizations.delegate.load(Locale(language));

      // Each toggle labels an action that flips state, so its two strings must differ.
      final toggles = {
        'toggleMuteUnmuteAction': (
          localizations.toggleMuteUnmuteAction(isMuted: true),
          localizations.toggleMuteUnmuteAction(isMuted: false),
        ),
        'toggleMuteUnmuteGroupQuestion': (
          localizations.toggleMuteUnmuteGroupQuestion(isMuted: true),
          localizations.toggleMuteUnmuteGroupQuestion(isMuted: false),
        ),
        'toggleMuteUnmuteGroupText': (
          localizations.toggleMuteUnmuteGroupText(isMuted: true),
          localizations.toggleMuteUnmuteGroupText(isMuted: false),
        ),
        'toggleMuteUnmuteUserQuestion': (
          localizations.toggleMuteUnmuteUserQuestion(isMuted: true),
          localizations.toggleMuteUnmuteUserQuestion(isMuted: false),
        ),
        'toggleMuteUnmuteUserText': (
          localizations.toggleMuteUnmuteUserText(isMuted: true),
          localizations.toggleMuteUnmuteUserText(isMuted: false),
        ),
        'toggleBlockUnblockUserText': (
          localizations.toggleBlockUnblockUserText(isBlocked: true),
          localizations.toggleBlockUnblockUserText(isBlocked: false),
        ),
      };

      for (final MapEntry(key: name, value: (on, off)) in toggles.entries) {
        expect(on, isNot(off), reason: '$name should differ between its two states');
      }
    });
  }

  for (final language in kStreamChatSupportedLanguages) {
    test('every translation language has a display name in $language', () async {
      final localizations = await GlobalStreamChatLocalizations.delegate.load(Locale(language));
      expectEveryLanguageNamed(localizations.translatedFromLanguageText, locale: language);
    });
  }

  test('every translation language has a display name in the default translations', () {
    const translations = DefaultTranslations.instance;
    expectEveryLanguageNamed(translations.translatedFromLanguageText, locale: 'default');
  });

  for (final language in kStreamChatSupportedLanguages) {
    test('every transcription language has a display name in $language', () async {
      final localizations = await GlobalStreamChatLocalizations.delegate.load(Locale(language));
      expectEveryLanguageNamed(
        (code) => localizations.transcribedInLanguagesText([code]),
        locale: language,
        languages: transcriptionLanguages,
      );
    });
  }

  test('every transcription language has a display name in the default translations', () {
    const translations = DefaultTranslations.instance;
    expectEveryLanguageNamed(
      (code) => translations.transcribedInLanguagesText([code]),
      locale: 'default',
      languages: transcriptionLanguages,
    );
  });

  test('scheduleTomorrowText uses a 24-hour clock in en when asked to', () async {
    final localizations = await GlobalStreamChatLocalizations.delegate.load(const Locale('en'));
    final scheduledAt = DateTime(2026, 10, 22, 13);

    expect(localizations.scheduleTomorrowText(scheduledAt: scheduledAt, use24HourFormat: true), 'Tomorrow at 13:00');
  });

  test('should throw if try to load locale which is not supported', () {
    const locale = Locale('not-supported-locale');
    expect(
      () => getStreamChatTranslation(locale),
      throwsA(isA<AssertionError>()),
    );
  });

  test('`.toString`', () {
    final supportedLocales = kStreamChatSupportedLanguages.length;
    expect(
      GlobalStreamChatLocalizations.delegate.toString(),
      'GlobalStreamChatLocalizations.delegate($supportedLocales locales)',
    );
  });

  // formatRecentDateTime renders the time via Jiffy's locale-aware `jm`, so the
  // spoken clock follows the locale convention: 24-hour in most of Europe,
  // 12-hour in English and Hindi. The wider suite above never pins the Jiffy
  // locale, so this is the only place the locale-awareness is exercised.
  test('formatRecentDateTime uses a locale-aware clock', () async {
    await withClock(Clock.fixed(DateTime(2026, 6, 15, 20)), () async {
      final recent = DateTime(2026, 6, 15, 15); // today at 15:00 / 3:00 PM

      Future<String> recentIn(String language) async {
        await Jiffy.setLocale(language);
        final a11y = (await GlobalStreamChatLocalizations.delegate.load(Locale(language))).accessibility;
        return a11y.formatRecentDateTime(recent);
      }

      // 24-hour locales keep the wall-clock hour and never emit a meridiem.
      for (final language in ['de', 'fr', 'it']) {
        final formatted = await recentIn(language);
        expect(formatted, contains('15:00'), reason: '$language should use a 24-hour clock');
        expect(formatted.toUpperCase(), isNot(contains('PM')), reason: '$language should omit the meridiem');
      }

      // 12-hour locales fold to 3:00 with a meridiem.
      expect(await recentIn('en'), contains('3:00 PM'));
      expect(await recentIn('hi'), allOf(contains('3:00'), contains('pm')));
    });
  });
}

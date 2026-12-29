// ignore_for_file: lines_longer_than_80_chars

part of 'stream_chat_localizations.dart';

/// The translations for Hindi (`hi`).
class StreamChatLocalizationsHi extends GlobalStreamChatLocalizations {
  /// Create an instance of the translation bundle for Hindi.
  const StreamChatLocalizationsHi({super.localeName = 'hi'});

  @override
  AccessibilityTranslations get accessibility => _AccessibilityTranslationsHi(localeName: localeName);

  @override
  String get launchUrlError => 'यूआरएल लॉन्च नहीं कर सकते';

  @override
  String get loadingUsersError => 'यूजर लोड करने में समस्या';

  @override
  String get noUsersLabel => 'वर्तमान में कोई यूजर नहीं हैं';

  @override
  String get noPhotoOrVideoLabel => 'कोई फोटो या वीडियो नहीं है।';

  @override
  String get retryLabel => 'पुन: प्रयास करे';

  @override
  String get userLastOnlineText => 'अंतिम ऑनलाइन';

  @override
  String get userOnlineText => 'ऑनलाइन';

  @override
  String userTypingText(Iterable<User> users) {
    if (users.isEmpty) return '';
    final first = users.first;
    if (users.length == 1) {
      return '${first.name} टाइप कर रहा है';
    }
    return '${first.name} और ${users.length - 1} और टाइप कर रहे हैं';
  }

  @override
  String get threadReplyLabel => 'थ्रेड जवाब';

  @override
  String get threadLabel => 'थ्रेड';

  @override
  String get onlyVisibleToYouText => 'केवल आपको दिखाई दे रहा है';

  @override
  String threadReplyCountText(int count) => '$count थ्रेड जवाब';

  @override
  String attachmentsUploadProgressText({
    required int completed,
    required int total,
  }) => '$total में से $completed अपलोड किए ...';

  @override
  String pinnedByUserText({
    required User pinnedBy,
    required User currentUser,
  }) {
    final pinnedByCurrentUser = currentUser.id == pinnedBy.id;
    if (pinnedByCurrentUser) return 'आपके द्वारा पिन किया गया';
    return '${pinnedBy.name} द्वारा पिन किया गया';
  }

  @override
  String get sendMessagePermissionError => 'आपको संदेश भेजने की अनुमति नहीं है';

  @override
  String get emptyMessagesText => 'अभी तक कोई संदेश नहीं';

  @override
  String get genericErrorText => 'कुछ समस्या हो गई';

  @override
  String get loadingMessagesError => 'संदेश लोड करने में समस्या';

  @override
  String resultCountText(int count) => '$count परिणाम';

  @override
  String get messageDeletedText => 'यह संदेश हटा दिया गया है।';

  @override
  String get messageDeletedLabel => 'संदेश हटा दिया गया';

  @override
  String get systemMessageLabel => 'सिस्टम संदेश';

  @override
  String get editedMessageLabel => 'संपादित';

  @override
  String get messagePlayedLabel => 'चलाया गया';

  @override
  String messagePlayedByLabel(int count) => '${count > 99 ? '99+' : count} ने चलाया';

  @override
  String get messageReactionsLabel => 'संदेश प्रतिक्रियाएं';

  @override
  String get emptyChatMessagesText => 'यहां अभी तक कोई चैट नहीं...';

  @override
  String threadSeparatorText(int replyCount) {
    if (replyCount == 1) return '1 जवाब';
    return '$replyCount जवाब';
  }

  @override
  String get connectedLabel => 'कनेक्टेड';

  @override
  String get disconnectedLabel => 'डिस्कनेक्टेड';

  @override
  String get reconnectingLabel => 'पुनः कनेक्टिंग...';

  @override
  String get alsoSendAsDirectMessageLabel => 'सीधे संदेश के रूप में भी भेजें';

  @override
  String get addACommentOrSendLabel => 'एक टिप्पणी जोड़ें या भेजें';

  @override
  String get searchGifLabel => 'जीआईएफ खोजें';

  @override
  String get writeAMessageLabel => 'संदेश भेजें';

  @override
  String get instantCommandsLabel => 'तत्काल आदेश';

  @override
  String get commandUnavailableWhileEditingError => 'Not available while editing';

  @override
  String get commandUnavailableWhileQuotingError => 'Not available while replying';

  @override
  String get commandUnavailableError => 'Command not available';

  @override
  String fileTooLargeAfterCompressionError(double limitInMB) =>
      'फ़ाइल अपलोड करने के लिए बहुत बड़ी है। '
      'फ़ाइल आकार सीमा $limitInMB MB है। '
      'हमने इसे कंप्रेस करने की कोशिश की, लेकिन यह काफी नहीं था।';

  @override
  String fileTooLargeError(double limitInMB) =>
      'फ़ाइल अपलोड करने के लिए बहुत बड़ी है। फ़ाइल आकार सीमा $limitInMB MB है।';

  @override
  String fileTypeNotSupportedError(String? extension) {
    if (extension != null) return "'.$extension' फ़ाइलें अपलोड के लिए समर्थित नहीं हैं।";
    return 'यह फ़ाइल प्रकार अपलोड के लिए समर्थित नहीं है।';
  }

  @override
  String get couldNotReadBytesFromFileError => 'फ़ाइल से बाइट नहीं पढ़ सका.';

  @override
  String get addAFileLabel => 'एक फ़ाइल जोड़ें';

  @override
  String get photoFromCameraLabel => 'कैमरे से फोटो';

  @override
  String get uploadAFileLabel => 'एक फाइल अपलोड करें';

  @override
  String get uploadAPhotoLabel => 'एक फोटो अपलोड करो';

  @override
  String get uploadAVideoLabel => 'एक वीडियो अपलोड करें';

  @override
  String get videoFromCameraLabel => 'कैमरे से वीडियो';

  @override
  String get okLabel => 'ठीक';

  @override
  String get somethingWentWrongError => 'लोड करने में समस्या';

  @override
  String get connectionErrorTitle => 'इंटरनेट कनेक्शन नहीं है';

  @override
  String get connectionErrorDescription => 'कृपया अपना इंटरनेट कनेक्शन जांचें';

  @override
  String get slowConnectionErrorTitle => 'धीमा इंटरनेट कनेक्शन';

  @override
  String get slowConnectionErrorDescription => 'ऐसा लगता है कि आपके इंटरनेट कनेक्शन में कोई समस्या है';

  @override
  String get genericErrorTitle => 'त्रुटि';

  @override
  String get genericErrorDescription => 'ओह, कुछ गलत हो गया';

  @override
  String get addMoreFilesLabel => 'और जोड़ें';

  @override
  String get enablePhotoAndVideoAccessMessage =>
      'कृपया अपने फ़ोटो और वीडियो तक पहुंच सक्षम करे ताकि आप उन्हें मित्रों के साथ साझा कर सकें।';

  @override
  String get allowGalleryAccessMessage => 'अपनी गैलरी तक पहुंच की अनुमति दें';

  @override
  String get flagMessageLabel => 'फ्लैग संदेश';

  @override
  String get flagMessageQuestion => 'क्या आप आगे की जांच के लिए इस संदेश की एक प्रति मॉडरेटर को भेजना चाहते हैं?';

  @override
  String get flagLabel => 'फ्लैग';

  @override
  String get cancelLabel => 'रद्द करें';

  @override
  String get flagMessageSuccessfulLabel => 'संदेश फ्लैग हो गया';

  @override
  String get flagMessageSuccessfulText => 'संदेश की रिपोर्ट एक मॉडरेटर को कर दी गई है।';

  @override
  String get deleteLabel => 'हटाएँ';

  @override
  String get deleteMessageLabel => 'संदेश हटाएं';

  @override
  String get deleteMessageQuestion => 'क्या आप वाकई इस संदेश को स्थायी रूप से हटाना चाहते हैं?';

  @override
  String get editMessageWindowExpiredText => 'अब आप इस संदेश को एडिट नहीं कर सकते';

  @override
  String get deleteMessageWindowExpiredText => 'अब आप इस संदेश को हटा नहीं सकते';

  @override
  String get operationCouldNotBeCompletedText => 'कार्रवाई पूरी नहीं की जा सकी.';

  @override
  String get replyLabel => 'जवाब दें';

  @override
  String togglePinUnpinText({required bool pinned}) {
    if (pinned) return 'बातचीत से अनपिन करें';
    return 'बातचीत में पिन करें';
  }

  @override
  String toggleDeleteRetryDeleteMessageText({required bool isDeleteFailed}) {
    if (isDeleteFailed) return 'संदेश हटाने का पुनः प्रयास करें';
    return 'संदेश को हटाएं';
  }

  @override
  String get copyMessageLabel => 'संदेश कॉपी करें';

  @override
  String get editMessageLabel => 'संदेश एडिट करें';

  @override
  String toggleResendOrResendEditedMessage({required bool isUpdateFailed}) {
    if (isUpdateFailed) return 'एडिट संदेश फिर से भेजें';
    return 'पुन: भेजें';
  }

  @override
  String get photosLabel => 'फ़ोटोज';

  @override
  String get photosAndVideosLabel => 'फ़ोटोज़ और वीडियो';

  String _getDay(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);

    final date = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (date == today) {
      return 'आज';
    } else if (date == yesterday) {
      return 'कल';
    } else {
      return '${Jiffy.parseFromDateTime(date).MMMd} को';
    }
  }

  @override
  String sentAtText({required DateTime date, required DateTime time}) {
    final atTime = Jiffy.parseFromDateTime(time.toLocal());
    return '${_getDay(date)} ${atTime.jm} बजे भेजा गया';
  }

  @override
  String get todayLabel => 'आज';

  @override
  String get yesterdayLabel => 'कल';

  @override
  String get channelIsMutedText => 'चैनल म्यूट है';

  @override
  String get noTitleText => 'कोई शीर्षक नहीं';

  @override
  String get letsStartChattingLabel => 'चलो चैट करना शुरू करें!';

  @override
  String get sendingFirstMessageLabel => 'किसी मित्र को अपना पहला संदेश भेजने के बारे में क्या विचार है?';

  @override
  String get startAChatLabel => 'चैट शुरू करें';

  @override
  String get loadingChannelsError => 'चैनल लोड करने में समस्या';

  @override
  String get deleteConversationLabel => 'वार्तालाप हटाए';

  @override
  String get deleteConversationQuestion => 'क्या आप वाकई इस वार्तालाप को हटाना चाहते हैं?';

  @override
  String get streamChatLabel => 'चैट';

  @override
  String get searchingForNetworkText => 'नेटवर्क खोज रहे हैं';

  @override
  String get offlineLabel => 'ऑफलाइन...';

  @override
  String get tryAgainLabel => 'पुनः प्रयास करें';

  @override
  String membersCountText(int count) {
    if (count == 1) return '1 सदस्य';
    return '$count सदस्य';
  }

  @override
  String watchersCountText(int count) {
    if (count == 1) return '1 ऑनलाइन';
    return '$count ऑनलाइन';
  }

  @override
  String membersCountWithOnlineText({
    required int memberCount,
    required int onlineCount,
  }) {
    final members = membersCountText(memberCount);
    if (onlineCount <= 0) return members;
    return '$members, ${watchersCountText(onlineCount)}';
  }

  @override
  String get viewInfoLabel => 'जानकारी देखें';

  @override
  String get leaveGroupLabel => 'समूह छोड़े';

  @override
  String get leaveLabel => 'छोड़े';

  @override
  String get leaveConversationLabel => 'वार्तालाप छोड़े';

  @override
  String get leaveConversationQuestion => 'क्या आप वाकई इस बातचीत को छोड़ना चाहते हैं?';

  @override
  String get showInChatLabel => 'चैट में दिखाएं';

  @override
  String get saveImageLabel => 'चित्र को सेव करें';

  @override
  String get saveVideoLabel => 'वीडियो को सेव करे';

  @override
  String get uploadErrorLabel => 'अपलोड समस्या';

  @override
  String get giphyLabel => 'जिफ़ी';

  @override
  String get shuffleLabel => 'बदलें';

  @override
  String get sendLabel => 'भेजें';

  @override
  String get withText => 'विद';

  @override
  String get inText => 'इन';

  @override
  String get youText => 'आप';

  @override
  String galleryPaginationText({
    required int currentPage,
    required int totalPages,
  }) => '${currentPage + 1} ऑफ़ $totalPages';

  @override
  String get fileText => 'फ़ाइल';

  @override
  String get replyToMessageLabel => 'संदेश का जवाब';

  @override
  String attachmentLimitExceedError(int limit) =>
      '''
अटैचमेंट लिमिट: $limit अटैचमेंट से अधिक जोड़ना संभव नहीं है
  ''';

  @override
  String get viewLibrary => 'पुस्तकालय देखिये';

  @override
  String slowModeOnLabel(int cooldownTimeOut) => 'स्लो मोड, $cooldownTimeOut सेकंड प्रतीक्षा करें\u2026';

  @override
  String get commandUsernameLabel => '@username';

  @override
  String get downloadLabel => 'डाउनलोड';

  @override
  String toggleMuteUnmuteUserText({required bool isMuted}) {
    if (isMuted) {
      return 'उपयोगकर्ता को अनम्यूट करें';
    } else {
      return 'उपयोगकर्ता को म्यूट करें';
    }
  }

  @override
  String toggleBlockUnblockUserText({required bool isBlocked}) {
    if (isBlocked) return 'उपयोगकर्ता को अनब्लॉक करें';
    return 'उपयोगकर्ता को ब्लॉक करें';
  }

  @override
  String toggleMuteUnmuteGroupQuestion({required bool isMuted}) {
    if (isMuted) {
      return 'क्या आप वाकई इस समूह को अनम्यूट करना चाहते हैं?';
    } else {
      return 'क्या आप वाकई इस समूह को म्यूट करना चाहते हैं?';
    }
  }

  @override
  String toggleMuteUnmuteUserQuestion({required bool isMuted}) {
    if (isMuted) {
      return 'क्या आप वाकई इस उपयोगकर्ता को अनम्यूट करना चाहते हैं?';
    } else {
      return 'क्या आप वाकई इस उपयोगकर्ता को म्यूट करना चाहते हैं?';
    }
  }

  @override
  String toggleMuteUnmuteAction({required bool isMuted}) {
    if (isMuted) {
      return 'अनम्यूट';
    } else {
      return 'मूक';
    }
  }

  @override
  String toggleMuteUnmuteGroupText({required bool isMuted}) {
    if (isMuted) {
      return 'समूह अनम्यूट करें';
    } else {
      return 'मूक समूह';
    }
  }

  @override
  String get linkDisabledDetails => 'इस बातचीत में लिंक भेजने की अनुमति नहीं है.';

  @override
  String get linkDisabledError => 'लिंक भेजना प्रतिबंधित';

  @override
  String unreadMessagesSeparatorText() => 'नए संदेश।';

  @override
  String unreadMessagesSeparatorLabel({required int count}) {
    return Intl.plural(
      count,
      one: '$count अपठित संदेश',
      other: '$count अपठित संदेश',
      locale: localeName,
    );
  }

  @override
  String get enableFileAccessMessage => 'कृपया फ़ाइलों तक पहुंच सक्षम करें ताकि आप उन्हें मित्रों के साथ साझा कर सकें।';

  @override
  String get allowFileAccessMessage => 'फाइलों तक पहुंच की अनुमति दें';

  @override
  String get markAsUnreadLabel => 'अपठित चिह्नित करें';

  @override
  String unreadCountIndicatorLabel({required int unreadCount}) {
    return '$unreadCount अपठित';
  }

  @override
  String get markUnreadError =>
      'संदेश को अपठित मार्क करने में त्रुटि। सबसे नए 100 चैनल संदेश से पहले के'
      ' सभी अपठित संदेशों को अपठित मार्क नहीं किया जा सकता है।';

  @override
  String createPollLabel({bool isNew = false}) {
    if (isNew) return 'एक नया पोल बनाएँ';
    return 'पोल बनाएँ';
  }

  @override
  String questionLabel({bool isPlural = false}) => 'प्रश्न';

  @override
  String get askAQuestionLabel => 'प्रश्न पूछें';

  @override
  String? pollQuestionValidationError(int length, Range<int> range) {
    final (:min, :max) = range;

    // Check if the question is too short.
    if (min != null && length < min) {
      return 'प्रश्न कम से कम $min अक्षर का होना चाहिए';
    }

    // Check if the question is too long.
    if (max != null && length > max) {
      return 'प्रश्न अधिकतम $max अक्षर का हो सकता है';
    }

    return null;
  }

  @override
  String optionLabel({bool isPlural = false}) => 'विकल्प';

  @override
  String get pollOptionEmptyError => 'विकल्प खाली नहीं हो सकता';

  @override
  String get pollOptionDuplicateError => 'यह पहले से ही एक विकल्प है';

  @override
  String get addAnOptionLabel => 'विकल्प जोड़ें';

  @override
  String get multipleAnswersLabel => 'एक से अधिक उत्तर';

  @override
  String get maximumVotesPerPersonLabel => 'प्रति व्यक्ति अधिकतम वोट';

  @override
  String? maxVotesPerPersonValidationError(int votes, Range<int> range) {
    final (:min, :max) = range;

    if (min != null && votes < min) {
      return 'वोटों की गिनती कम से कम $min होनी चाहिए';
    }

    if (max != null && votes > max) {
      return 'वोटों की गिनती ज्यादा से ज्यादा $max हो सकती है';
    }

    return null;
  }

  @override
  String get anonymousPollLabel => 'अज्ञात पोल';

  @override
  String get suggestAnOptionLabel => 'विकल्प सुझाएं';

  @override
  String get addACommentLabel => 'कमेंट जोड़ें';

  @override
  String get createLabel => 'क्रिएट करें';

  @override
  String get endVoteLabel => 'वोट समाप्त करें';

  @override
  String get enterANewOptionLabel => 'एक नया विकल्प दर्ज करें';

  @override
  String get enterYourCommentLabel => 'अपनी टिप्पणी दर्ज करें';

  @override
  String get endVoteConfirmationTitle => 'क्या आप वाकई मतदान समाप्त करना चाहते हैं?';

  @override
  String get endVoteConfirmationMessage =>
      'क्या आप अभी इस पोल को समाप्त करना चाहते हैं? इसके बाद कोई भी इस पोल में वोट नहीं कर सकेगा।';

  @override
  String get deletePollOptionLabel => 'विकल्प हटाएं';

  @override
  String get deletePollOptionQuestion => 'क्या आप वाकई इस विकल्प को हटाना चाहते हैं?';

  @override
  String get endLabel => 'समाप्त';

  @override
  String get loadingPollVotesError => 'पोल वोट लोड करने में त्रुटि';

  @override
  String get noPollVotesLabel => 'कोई पोल वोट नहीं';

  @override
  String get pollCommentsLabel => 'पोल टिप्पणियाँ';

  @override
  String get pollOptionsLabel => 'पोल विकल्प';

  @override
  String get pollResultsLabel => 'पोल परिणाम';

  @override
  String get pollVotesLabel => 'वोट';

  @override
  String pollVotingModeLabel(PollVotingMode votingMode) {
    return votingMode.when(
      disabled: () => 'मतदान समाप्त',
      unique: () => 'एक चुनें',
      limited: (count) => '$count तक चुनें',
      all: () => 'एक या अधिक चुनें',
    );
  }

  @override
  String seeAllOptionsLabel({int? count}) {
    if (count != null) {
      return 'सभी $count विकल्प देखें';
    }
    return 'सभी विकल्प देखें';
  }

  @override
  String showAllVotesLabel({int? count}) {
    if (count != null) {
      return 'सभी $count वोट दिखाएं';
    }
    return 'सभी वोट दिखाएं';
  }

  @override
  String get viewAllLabel => 'सभी देखें';

  @override
  String get updateYourCommentLabel => 'अपनी टिप्पणी अपडेट करें';

  @override
  String get viewCommentsLabel => 'टिप्पणियाँ देखें';

  @override
  String get viewResultsLabel => 'परिणाम देखें';

  @override
  String voteCountLabel({int? count}) {
    if (count != null) {
      return '$count वोट';
    }
    return 'वोट';
  }

  @override
  String totalVoteCountLabel({int? count}) {
    if (count != null) {
      return 'कुल $count वोट';
    }
    return 'कुल वोट';
  }

  @override
  String get repliedToLabel => 'जवाब दिया:';

  @override
  String newThreadsLabel({required int count}) {
    if (count == 1) return '1 नया थ्रेड';
    return '$count नए थ्रेड्स';
  }

  @override
  String get loadingLabel => 'लोड हो रहा है...';

  @override
  String get slideToCancelLabel => 'रद्द करने के लिए स्लाइड करें';

  @override
  String get holdToRecordLabel => 'रिकॉर्ड करने के लिए दबाए रखें, भेजने के लिए छोड़ें';

  @override
  String get sendAnywayLabel => 'फिर भी भेजें';

  @override
  String get moderatedMessageBlockedText => 'मॉडरेशन नीतियों द्वारा संदेश अवरुद्ध किया गया';

  @override
  String get moderationReviewModalTitle => 'क्या आप निश्चित हैं?';

  @override
  String get moderationReviewModalDescription =>
      '''इस बात पर विचार करें कि आपकी टिप्पणी से दूसरों को कैसा महसूस हो सकता है और सुनिश्चित करें कि आप हमारे समुदाय दिशानिर्देशों का पालन करें।''';

  @override
  String get emptyMessagePreviewText => '';

  @override
  String get voiceRecordingText => 'ध्वनि रिकॉर्डिंग';

  @override
  String get audioAttachmentText => 'ऑडियो';

  @override
  String get imageAttachmentText => 'फोटो';

  @override
  String get videoAttachmentText => 'वीडियो';

  @override
  String get fileAttachmentText => 'फ़ाइल';

  @override
  String get linkAttachmentText => 'लिंक';

  @override
  String filesAttachmentCountText(int count) => count == 1 ? 'फ़ाइल' : '$count फ़ाइलें';

  @override
  String photosAttachmentCountText(int count) => count == 1 ? 'फ़ोटो' : '$count फ़ोटो';

  @override
  String videosAttachmentCountText(int count) => count == 1 ? 'वीडियो' : '$count वीडियो';

  @override
  String get pollYouVotedText => 'आपने वोट दिया';

  @override
  String pollSomeoneVotedText(String username) => '$username ने वोट दिया';

  @override
  String get pollYouCreatedText => 'आपने बनाया';

  @override
  String pollSomeoneCreatedText(String username) => '$username ने बनाया';

  @override
  String get draftLabel => 'ड्राफ्ट';

  @override
  String locationLabel({bool isLive = false}) {
    if (isLive) return 'लाइव लोकेशन';
    return 'लोकेशन';
  }

  @override
  String get noConversationsYetText => 'अभी तक कोई बातचीत नहीं';

  @override
  String get replyToStartThreadText => 'थ्रेड शुरू करने के लिए किसी संदेश का जवाब दें';

  @override
  String get sendMessageToStartConversationText => 'बातचीत शुरू करने के लिए एक संदेश भेजें';

  @override
  String get savedForLaterLabel => 'बाद के लिए सहेजा गया';

  @override
  String get repliedToThreadAnnotationLabel => 'एक थ्रेड का जवाब दिया';

  @override
  String get alsoSentInChannelAnnotationLabel => 'चैनल में भी भेजा गया';

  @override
  String get viewLabel => 'देखें';

  @override
  String get reminderSetLabel => 'रिमाइंडर सेट';

  @override
  String reminderAtText(String time) => 'आज $time पर';

  @override
  String get translatedLabel => 'अनुवादित';

  @override
  String get originalLabel => 'मूल';

  @override
  String get showOriginalLabel => 'मूल देखें';

  @override
  String get showTranslationLabel => 'अनुवाद देखें';

  @override
  String translatedFromLanguageText(String languageCode) => '${_languageNameHi(languageCode)} से अनुवादित';

  @override
  String get transcriptLabel => 'ट्रांसक्रिप्ट';

  @override
  String get transcribeLabel => 'ट्रांसक्राइब करें';

  @override
  String get transcribingLabel => 'ट्रांसक्राइब हो रहा है…';

  @override
  String get noSpeechDetectedLabel => 'कोई आवाज़ नहीं मिली';

  @override
  String get transcriptUnavailableLabel => 'ट्रांसक्रिप्ट उपलब्ध नहीं है';

  @override
  String get viewFullTranscriptLabel => 'पूरा ट्रांसक्रिप्ट देखें';

  @override
  String transcribedInLanguagesText(List<String> languageCodes) {
    return '${languageCodes.map(_languageNameHi).join(', ')} में ट्रांसक्राइब किया गया';
  }

  @override
  String get transcribeVoiceMessageError => 'वॉइस मैसेज ट्रांसक्राइब नहीं हो सका';

  @override
  String get unifiedSearchPeopleLabel => 'लोग';

  @override
  String get unifiedSearchChannelsLabel => 'चैनल';

  @override
  String get unifiedSearchMessagesLabel => 'संदेश';

  @override
  String get unifiedSearchSeeAllLabel => 'सभी देखें';

  @override
  String get unifiedSearchEmptyQueryText => 'खोजने के लिए टाइप करना शुरू करें';

  @override
  String unifiedSearchNoResultsTitle(String query) => '"$query" के लिए कोई परिणाम नहीं';

  @override
  String get unifiedSearchNoResultsDescription => 'वर्तनी जाँचें या कोई दूसरा नाम आज़माएँ।';

  @override
  String get unifiedSearchFailedTitle => 'परिणाम लोड नहीं हो सके';

  @override
  String get unifiedSearchFailedDescription => 'कुछ गलत हो गया। कृपया फिर से कोशिश करें।';

  @override
  String get unifiedSearchPeopleFailedTitle => 'लोग लोड नहीं हो सके';

  @override
  String get unifiedSearchChannelsFailedTitle => 'चैनल लोड नहीं हो सके';

  @override
  String get unifiedSearchMessagesFailedTitle => 'संदेश लोड नहीं हो सके';

  @override
  String get unifiedSearchSectionFailedDescription => 'आपके अन्य परिणाम अब भी उपलब्ध हैं।';

  @override
  String get directMessageLabel => 'सीधा संदेश';

  @override
  String unifiedSearchQueryLimitText(int maxLength) => 'खोज में अधिकतम $maxLength वर्ण हो सकते हैं';

  @override
  String unifiedSearchResultsForText(String query) => '"$query" के परिणाम';

  @override
  String get createPollPromptLabel => 'पोल बनाएं और सबको वोट करने दें!';

  @override
  String get takePhotoAndShareLabel => 'फ़ोटो लें और साझा करें';

  @override
  String get takeVideoAndShareLabel => 'वीडियो लें और साझा करें';

  @override
  String get openCameraLabel => 'कैमरा खोलें';

  @override
  String get selectFilesToShareLabel => 'साझा करने के लिए फ़ाइलें चुनें';

  @override
  String get openFilesLabel => 'फ़ाइलें खोलें';

  @override
  String get unsupportedAttachmentLabel => 'असमर्थित अटैचमेंट';

  @override
  String get confirmLabel => 'पुष्टि करें';

  @override
  String get emptyReactionsText => 'अभी तक कोई प्रतिक्रिया नहीं';

  @override
  String get loadingReactionsError => 'प्रतिक्रियाएँ लोड करने में त्रुटि';

  @override
  String get tapToRemoveReactionLabel => 'हटाने के लिए टैप करें';

  @override
  String reactionsCountText(int count) => '$count प्रतिक्रियाएँ';

  @override
  String get justNowLabel => 'अभी अभी';

  @override
  String replyToUserLabel(String userName) => '$userName को जवाब दें';

  @override
  String get multipleAnswersDescription => 'एक से अधिक विकल्प चुनें';

  @override
  String maximumVotesPerPersonDescription([Range<int>? range]) {
    final (:min, :max) = range ?? (min: 2, max: 10);
    return '$min\u2013$max विकल्पों में से चुनें';
  }

  @override
  String get anonymousPollDescription => 'छिपाएँ कि किसने वोट दिया';

  @override
  String get suggestAnOptionDescription => 'दूसरों को विकल्प जोड़ने दें';

  @override
  String get addACommentDescription => 'दूसरों को टिप्पणियाँ जोड़ने दें';

  @override
  String get notifyChannelText => 'इस चैनल के सभी सदस्यों को सूचित करें';

  @override
  String get notifyHereText => 'इस चैनल के सभी ऑनलाइन सदस्यों को सूचित करें';

  @override
  String notifyRoleText(String role) => 'सभी $role सदस्यों को सूचित करें';

  @override
  String scheduledMessageSendAtText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final localScheduledAt = scheduledAt.toLocal();
    final date = DateFormat.MMMEd(localeName).format(localScheduledAt);
    final time = _formatTime(localScheduledAt, use24HourFormat: use24HourFormat);
    return '$date को $time पर भेजें';
  }

  @override
  String scheduledMessageScheduledForText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final localScheduledAt = scheduledAt.toLocal();
    final date = DateFormat.MMMEd(localeName).format(localScheduledAt);
    final time = _formatTime(localScheduledAt, use24HourFormat: use24HourFormat);
    return '$date को $time के लिए शेड्यूल किया गया';
  }

  @override
  String get scheduledMessageSendingLabel => 'भेजा जा रहा है…';

  @override
  String get scheduledMessageUploadingLabel => 'अपलोड हो रहा है…';

  @override
  String get scheduledMessageAttachmentUploadFailedText => 'अटैचमेंट अपलोड नहीं हो सका।';

  @override
  String get scheduledThreadReplyPrefixText => 'थ्रेड में जवाब:';

  @override
  String scheduledQuoteReplyPrefixText({String? name}) {
    if (name == null) return 'जवाब:';
    return '$name को जवाब:';
  }

  @override
  String scheduledMessageFailureText({
    ScheduledMessageFailure? failure,
    bool isQuoteDeleted = false,
  }) {
    return switch (failure) {
      ScheduledMessageUpdatingFailed() => 'बदलाव सेव नहीं हुआ। पिछला संस्करण अभी भी शेड्यूल है।',
      ScheduledMessageSchedulingFailed() => 'शेड्यूल नहीं हो सका।',
      ScheduledMessageSendingFailed(reason: .internalError) => 'कुछ गलत हो गया। फिर से कोशिश करें',
      ScheduledMessageSendingFailed(reason: .channelDeleted) => 'यह चैनल हटा दिया गया था',
      ScheduledMessageSendingFailed(reason: .userDeleted) => 'आपका खाता हटा दिया गया',
      ScheduledMessageSendingFailed(reason: .channelFrozen) => 'यह चैनल फ़्रीज़ है',
      ScheduledMessageSendingFailed(reason: .banned) => 'आप इस चैनल में संदेश नहीं भेज सकते',
      ScheduledMessageSendingFailed(reason: .noPermission) => 'अब आपको यहाँ पोस्ट करने की अनुमति नहीं है',
      ScheduledMessageSendingFailed(reason: .moderationBlocked) => 'मॉडरेशन द्वारा ब्लॉक किया गया',
      ScheduledMessageSendingFailed(reason: .hookRejected) => 'ऐप द्वारा अस्वीकार किया गया',
      ScheduledMessageSendingFailed(reason: .expired) => 'नहीं भेजा गया: सेवा में देरी हुई',
      ScheduledMessageSendingFailed(reason: .pendingNotSupported) =>
        'इस चैनल में अब अनुमोदन ज़रूरी है। इसे फिर से शेड्यूल करें।',
      ScheduledMessageSendingFailed(reason: .invalidMessage) when isQuoteDeleted =>
        'उद्धृत संदेश हटा दिया गया था। उद्धरण हटाने के लिए इसे संपादित करें।',
      ScheduledMessageSendingFailed(reason: .invalidMessage) =>
        'संदेश अब ऐप की सीमाओं को पूरा नहीं करता। इसे संपादित करें।',
      _ => 'कुछ गलत हो गया। फिर से कोशिश करें',
    };
  }

  @override
  String get noScheduledMessagesText => 'कोई शेड्यूल किया गया संदेश नहीं';

  @override
  String get loadingScheduledMessagesError => 'शेड्यूल किए गए संदेश लोड नहीं हो सके';

  @override
  String get editAndRescheduleLabel => 'संपादित करें और फिर से शेड्यूल करें';

  @override
  String get rescheduleLabel => 'फिर से शेड्यूल करें';

  @override
  String get sendNowLabel => 'अभी भेजें';

  @override
  String get scheduleMessageLabel => 'संदेश शेड्यूल करें';

  @override
  String get rescheduleMessageLabel => 'संदेश फिर से शेड्यूल करें';

  @override
  String get customTimeLabel => 'कस्टम समय';

  @override
  String scheduleTomorrowText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final time = _formatTime(scheduledAt.toLocal(), use24HourFormat: use24HourFormat);
    return 'कल $time पर';
  }

  @override
  String scheduleWeekdayText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final local = scheduledAt.toLocal();
    final weekday = DateFormat.EEEE(localeName).format(local);
    final time = _formatTime(local, use24HourFormat: use24HourFormat);
    return '$weekday $time पर';
  }

  @override
  String messageToLabel({required String channelName}) => '$channelName को संदेश';

  @override
  String get dateLabel => 'तारीख';

  @override
  String get timeLabel => 'समय';

  @override
  String get scheduleLabel => 'शेड्यूल करें';

  @override
  String sentInYourTimeZoneText({required String timeZone}) => 'आपके समय क्षेत्र में भेजा जाएगा ($timeZone)';

  @override
  String scheduleTooSoonError({required Duration minLeadTime}) {
    final minutes = minLeadTime.inMinutes;
    return Intl.plural(
      minutes,
      one: 'अभी से कम से कम $minutes मिनट बाद का समय चुनें',
      other: 'अभी से कम से कम $minutes मिनट बाद का समय चुनें',
      locale: localeName,
    );
  }

  @override
  String get rescheduleTooSoonError => 'बाद का समय चुनें। संपादन करते समय संदेश तुरंत नहीं भेजा जा सकता।';

  @override
  String get scheduleTooFarError => 'यह ऐप की अनुमति से आगे का समय है';

  @override
  String scheduleLimitReachedLabel({required int limit}) => 'सीमा पूरी हो गई (अधिकतम $limit)';

  @override
  String scheduleUserLimitReachedError({required int limit}) =>
      'आप $limit शेड्यूल किए गए संदेशों की सीमा तक पहुँच गए हैं।';

  @override
  String get scheduleMessageError => 'संदेश शेड्यूल नहीं हो सका। फिर से कोशिश करें';

  @override
  String get scheduleCommandRefusedError => 'कमांड शेड्यूल नहीं किए जा सकते। जारी रखने के लिए / कमांड हटाएं।';

  @override
  String get scheduleQuotedMessageDeletedError => 'उद्धृत संदेश हटा दिया गया था';

  @override
  String get scheduleMessageRefusedError => 'यह संदेश शेड्यूल नहीं किया जा सकता';

  @override
  String scheduledMessagesCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count शेड्यूल किया गया संदेश',
      other: '$count शेड्यूल किए गए संदेश',
      locale: localeName,
    );
  }

  @override
  String scheduledRepliesCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count शेड्यूल किया गया जवाब',
      other: '$count शेड्यूल किए गए जवाब',
      locale: localeName,
    );
  }

  @override
  String scheduledMessagesFailedCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count भेजा नहीं जा सका',
      other: '$count भेजे नहीं जा सके',
      locale: localeName,
    );
  }

  @override
  String scheduledMessagesLimitText({required int count, required int limit}) {
    return '$limit में से $count शेड्यूल किए गए संदेश';
  }
}

class _AccessibilityTranslationsHi extends AccessibilityTranslations {
  const _AccessibilityTranslationsHi({super.localeName = 'hi'});

  @override
  String get sendMessageTooltip => 'संदेश भेजें';

  @override
  String get saveEditTooltip => 'संपादन सहेजें';

  @override
  String get sendCommandTooltip => 'कमांड भेजें';

  @override
  String slowModeTooltip({required int seconds}) {
    return 'स्लो मोड: $seconds सेकंड';
  }

  @override
  String get recordVoiceRecordingLabel => 'वॉइस संदेश रिकॉर्ड करें';

  @override
  String get scheduleMessageHint => 'संदेश शेड्यूल करें';

  @override
  String get cancelRecordingTooltip => 'रिकॉर्डिंग रद्द करें';

  @override
  String get stopRecordingTooltip => 'रिकॉर्डिंग रोकें';

  @override
  String get pauseRecordingTooltip => 'रिकॉर्डिंग पॉज़ करें';

  @override
  String get resumeRecordingTooltip => 'रिकॉर्डिंग फिर से शुरू करें';

  @override
  String get sendRecordingTooltip => 'रिकॉर्डिंग भेजें';

  @override
  String recordingDurationLabel({required Duration duration}) => 'रिकॉर्डिंग अवधि, ${formatDuration(duration)}';

  @override
  String voiceRecordingPreviewPlayLabel({required Duration duration}) =>
      'वॉइस रिकॉर्डिंग चलाएँ, ${formatDuration(duration)}';

  @override
  String voiceRecordingPreviewPauseLabel({required Duration duration}) =>
      'वॉइस रिकॉर्डिंग रोकें, ${formatDuration(duration)}';

  @override
  String get attachmentPickerTooltip => 'अटैचमेंट चयनकर्ता टॉगल करें';

  @override
  String get attachmentPickerOpenHint => 'अटैचमेंट चयनकर्ता खोलने के लिए दो बार टैप करें';

  @override
  String get attachmentPickerCloseHint => 'अटैचमेंट चयनकर्ता बंद करने के लिए दो बार टैप करें';

  @override
  String get attachmentPickerOpenTapHint => 'अटैचमेंट चयनकर्ता खोलें';

  @override
  String get attachmentPickerCloseTapHint => 'अटैचमेंट चयनकर्ता बंद करें';

  @override
  String get attachmentPickerOpenedAnnouncement => 'अटैचमेंट चयनकर्ता खुला';

  @override
  String get attachmentPickerClosedAnnouncement => 'अटैचमेंट चयनकर्ता बंद';

  @override
  String voiceRecordingAttachmentLabel({Duration? duration}) {
    if (duration == null) return 'वॉइस संदेश';
    return 'वॉइस संदेश, ${formatDuration(duration)}';
  }

  @override
  String videoAttachmentLabel({String? title}) {
    if (title == null || title.isEmpty) return 'वीडियो';
    return 'वीडियो, $title';
  }

  @override
  String get gifAttachmentLabel => 'GIF';

  @override
  String imageAttachmentLabel({String? title}) {
    if (title == null || title.isEmpty) return 'फोटो';
    return 'फोटो, $title';
  }

  @override
  String attachmentPositionLabel({required int index, required int total}) => '$total में से $index';

  @override
  String get outgoingReplyToOwnMessageLabel => 'आपने अपने संदेश का उत्तर दिया';

  @override
  String outgoingReplyToMessageLabel({required String authorName}) => 'आपने $authorName के संदेश का उत्तर दिया';

  @override
  String incomingReplyToOwnMessageLabel({required String replierName}) => '$replierName ने आपके संदेश का उत्तर दिया';

  @override
  String incomingReplyToMessageLabel({required String replierName, required String authorName}) =>
      '$replierName ने $authorName के संदेश का उत्तर दिया';

  @override
  String get voiceRecordingPlayTooltip => 'चलाएँ';

  @override
  String get voiceRecordingPauseTooltip => 'रोकें';

  @override
  String get voiceRecordingLoadingTooltip => 'लोड हो रहा है';

  @override
  String get channelInfoLabel => 'चैनल की जानकारी';

  @override
  String get messageActionsLabel => 'संदेश क्रियाएँ';

  @override
  String scheduledMessageSendAtLabel({required DateTime scheduledAt}) {
    final date = formatDateTime(scheduledAt.toLocal());
    return '$date के लिए शेड्यूल किया गया';
  }

  @override
  String galleryImageLabel({DateTime? createdAt}) {
    if (createdAt == null) return 'फोटो';
    return 'फोटो, ${formatDateTime(createdAt)}';
  }

  @override
  String galleryVideoLabel({
    DateTime? createdAt,
    Duration? duration,
  }) {
    final parts = <String>[
      'वीडियो',
      if (duration != null) formatDuration(duration),
      if (createdAt != null) formatDateTime(createdAt),
    ];
    return parts.join(', ');
  }

  @override
  String get selectMediaTapHint => 'चुनें';

  @override
  String get deselectMediaTapHint => 'चयन हटाएँ';

  @override
  String get outgoingMessagePreviewLabel => 'आप';

  @override
  String incomingMessagePreviewLabel({String? senderName}) {
    return senderName ?? 'संदेश';
  }

  @override
  String outgoingMessageLabel({required String body}) => 'आपने कहा, $body';

  @override
  String incomingMessageLabel({required String senderName, required String body}) => '$senderName ने कहा, $body';

  @override
  String outgoingDeletedMessageLabel({required String body}) => 'आप, $body';

  @override
  String incomingDeletedMessageLabel({required String senderName, required String body}) => '$senderName, $body';

  @override
  String get pollPreviewLabel => 'पोल';

  @override
  String get draftPreviewLabel => 'मसौदा';

  @override
  String get messageSendingStatusLabel => 'भेजा जा रहा है';

  @override
  String get messageSentStatusLabel => 'भेजा गया';

  @override
  String get messageDeliveredStatusLabel => 'पहुंचा दिया';

  @override
  String get messageReadStatusLabel => 'पढ़ा गया';

  @override
  String get messageFailedStatusLabel => 'संदेश भेजना विफल रहा';

  @override
  String unreadMessagesLabel({required int count}) {
    return Intl.plural(
      count,
      one: '$count अपठित संदेश',
      other: '$count अपठित संदेश',
      locale: localeName,
    );
  }

  @override
  String get channelGroupLabel => 'ग्रुप';

  @override
  String unifiedSearchSeeAllLabel({required String section}) => 'सभी देखें: $section';

  @override
  String get systemMessagePreviewLabel => 'सिस्टम';

  @override
  String get channelMutedLabel => 'म्यूट';

  @override
  String get channelPinnedLabel => 'पिन किया गया';

  @override
  String get channelMarkedUnreadLabel => 'अपठित के रूप में चिह्नित';

  @override
  String get savePollTooltip => 'पोल सहेजें';

  @override
  String removePollOptionTooltip({String? optionText}) {
    final trimmed = optionText?.trim();
    if (trimmed == null || trimmed.isEmpty) return 'विकल्प हटाएँ';
    return 'विकल्प हटाएँ $trimmed';
  }

  @override
  String get recordingStartedAnnouncement =>
      'रिकॉर्डिंग शुरू हुई। रद्द करने के लिए बाईं ओर स्लाइड करें। लॉक करने के लिए ऊपर स्लाइड करें।';

  @override
  String get recordingLockedAnnouncement => 'रिकॉर्डिंग लॉक हो गई';

  @override
  String get recordingStoppedAnnouncement => 'रिकॉर्डिंग रुक गई';

  @override
  String get recordingPausedAnnouncement => 'रिकॉर्डिंग पॉज़ हो गई';

  @override
  String get recordingResumedAnnouncement => 'रिकॉर्डिंग फिर से शुरू हो गई';

  @override
  String get recordingCancelledAnnouncement => 'रिकॉर्डिंग रद्द हो गई';

  @override
  String get recordingCompletedAnnouncement => 'रिकॉर्डिंग पूर्ण';

  @override
  String get imageAttachmentAddedAnnouncement => 'फोटो जोड़ी गई';

  @override
  String get imageAttachmentRemovedAnnouncement => 'फोटो हटाई गई';

  @override
  String get videoAttachmentAddedAnnouncement => 'वीडियो जोड़ा गया';

  @override
  String get videoAttachmentRemovedAnnouncement => 'वीडियो हटाया गया';

  @override
  String get gifAttachmentAddedAnnouncement => 'GIF जोड़ा गया';

  @override
  String get gifAttachmentRemovedAnnouncement => 'GIF हटाया गया';

  @override
  String get fileAttachmentAddedAnnouncement => 'फ़ाइल जोड़ी गई';

  @override
  String get fileAttachmentRemovedAnnouncement => 'फ़ाइल हटाई गई';

  @override
  String get voiceRecordingAttachmentAddedAnnouncement => 'वॉइस संदेश जोड़ा गया';

  @override
  String get voiceRecordingAttachmentRemovedAnnouncement => 'वॉइस संदेश हटाया गया';

  @override
  String get attachmentAddedAnnouncement => 'अटैचमेंट जोड़ा गया';

  @override
  String get attachmentRemovedAnnouncement => 'अटैचमेंट हटाया गया';

  @override
  String attachmentsAddedAnnouncement({required int count}) {
    return Intl.plural(
      count,
      one: '$count अटैचमेंट जोड़ा गया',
      other: '$count अटैचमेंट जोड़े गए',
      locale: localeName,
    );
  }

  @override
  String attachmentsRemovedAnnouncement({required int count}) {
    return Intl.plural(
      count,
      one: '$count अटैचमेंट हटाया गया',
      other: '$count अटैचमेंट हटाए गए',
      locale: localeName,
    );
  }

  @override
  String formatRecentDateTime(DateTime date) {
    if (date.isWithinLastMinute) return 'अभी';

    final localDate = date.toLocal();
    final jiffyDate = Jiffy.parseFromDateTime(localDate);
    final time = jiffyDate.jm;

    if (localDate.isToday) return 'आज $time पर';
    if (localDate.isYesterday) return 'कल $time पर';
    if (localDate.isWithinLastWeek) return '${jiffyDate.EEEE} $time पर';
    if (localDate.isInSameYear) {
      return '${jiffyDate.format(pattern: 'd MMM')} $time पर';
    }
    return '${jiffyDate.format(pattern: 'd MMM yyyy')} $time पर';
  }

  @override
  String formatDateTime(DateTime dateTime) {
    final jiffy = Jiffy.parseFromDateTime(dateTime);
    return '${jiffy.EEEE}, ${jiffy.yMMMMd}, ${jiffy.jm}';
  }

  @override
  String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    final parts = <String>[
      if (hours > 0) Intl.plural(hours, one: '$hours घंटा', other: '$hours घंटे', locale: localeName),
      if (minutes > 0) '$minutes मिनट',
      if (seconds > 0 || (hours == 0 && minutes == 0)) '$seconds सेकंड',
    ];
    return parts.join(', ');
  }
}

// Display name for a language code, such as `es`. Falls back to the
// uppercased code itself for anything unrecognized.
String _languageNameHi(String code) => _languageNamesHi[code] ?? code.toUpperCase();

const _languageNamesHi = <String, String>{
  'af': 'अफ़्रीकी',
  'sq': 'अल्बानियाई',
  'am': 'अम्हारी',
  'ar': 'अरबी',
  'hy': 'आर्मेनियाई',
  'as': 'असमिया',
  'az': 'अज़रबैजानी',
  'ba': 'बशख़िर',
  'eu': 'बास्क',
  'be': 'बेलारूसी',
  'bn': 'बंगाली',
  'bs': 'बोस्नियाई',
  'br': 'ब्रेटन',
  'bg': 'बुल्गारियाई',
  'my': 'बर्मीज़',
  'yue': 'कैंटोनीज़',
  'ca': 'कातालान',
  'zh': 'चीनी (सरलीकृत)',
  'zh-TW': 'चीनी (पारंपरिक)',
  'hr': 'क्रोएशियाई',
  'cs': 'चेक',
  'da': 'डैनिश',
  'fa-AF': 'दारी',
  'nl': 'डच',
  'en': 'अंग्रेज़ी',
  'et': 'एस्टोनियाई',
  'fo': 'फ़ैरोईस',
  'fi': 'फ़िनिश',
  'fr': 'फ़्रेंच',
  'fr-CA': 'फ़्रेंच (कनाडा)',
  'gl': 'गैलिशियन',
  'ka': 'जॉर्जियाई',
  'de': 'जर्मन',
  'el': 'यूनानी',
  'gu': 'गुजराती',
  'ht': 'हाईटियन क्रियोल',
  'ha': 'हौसा',
  'haw': 'हवाईवी',
  'he': 'हिब्रू',
  'hi': 'हिन्दी',
  'hu': 'हंगेरियाई',
  'is': 'आइसलैंडिक',
  'id': 'इंडोनेशियाई',
  'it': 'इटालियन',
  'ja': 'जापानी',
  'jw': 'जावानीज़',
  'jv': 'जावानीज़',
  'kn': 'कन्नड़',
  'kk': 'क़ाज़ाक़',
  'km': 'खमेर',
  'ko': 'कोरियाई',
  'lo': 'लाओ',
  'la': 'लैटिन',
  'lv': 'लातवियाई',
  'ln': 'लिंगाला',
  'lt': 'लिथुआनियाई',
  'lb': 'लग्ज़मबर्गी',
  'mk': 'मकदूनियाई',
  'mg': 'मालागासी',
  'ms': 'मलय',
  'ml': 'मलयालम',
  'mt': 'माल्टीज़',
  'mi': 'माओरी',
  'mr': 'मराठी',
  'mn': 'मंगोलियाई',
  'ne': 'नेपाली',
  'no': 'नॉर्वेजियन',
  'nn': 'नॉर्वेजियाई नॉयनॉर्स्क',
  'oc': 'ओसीटान',
  'ps': 'पश्तो',
  'fa': 'फ़ारसी',
  'pl': 'पोलिश',
  'pt': 'पॉर्चुगीज़',
  'pa': 'पंजाबी',
  'ro': 'रोमानियाई',
  'ru': 'रूसी',
  'sa': 'संस्कृत',
  'sr': 'सर्बियाई',
  'sn': 'शोणा',
  'sd': 'सिंधी',
  'si': 'सिंहली',
  'sk': 'स्लोवाक',
  'sl': 'स्लोवेनियाई',
  'so': 'सोमाली',
  'es': 'स्पेनिश',
  'es-MX': 'स्पेनिश (मेक्सिको)',
  'su': 'सुंडानी',
  'sw': 'स्वाहिली',
  'sv': 'स्वीडिश',
  'tl': 'तागालोग',
  'tg': 'ताजिक',
  'ta': 'तमिल',
  'tt': 'तातार',
  'te': 'तेलुगू',
  'th': 'थाई',
  'bo': 'तिब्बती',
  'tr': 'तुर्की',
  'tk': 'तुर्कमेन',
  'uk': 'यूक्रेनियाई',
  'ur': 'उर्दू',
  'uz': 'उज़्बेक',
  'vi': 'वियतनामी',
  'cy': 'वेल्श',
  'yi': 'यहूदी',
  'yo': 'योरूबा',
};

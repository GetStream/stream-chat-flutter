part of 'stream_chat_localizations.dart';

/// The translations for Japanese (`ja`).
class StreamChatLocalizationsJa extends GlobalStreamChatLocalizations {
  /// Create an instance of the translation bundle for Japanese.
  const StreamChatLocalizationsJa({super.localeName = 'ja'});

  @override
  AccessibilityTranslations get accessibility => _AccessibilityTranslationsJa(localeName: localeName);

  @override
  String get launchUrlError => 'URLの起動ができません';

  @override
  String get loadingUsersError => 'ユーザーの読み込みができません';

  @override
  String get noUsersLabel => '現在、ユーザーはいません。';

  @override
  String get noPhotoOrVideoLabel => '写真やビデオはありません';

  @override
  String get retryLabel => '再試行';

  @override
  String get userLastOnlineText => '前回のオンライン';

  @override
  String get userOnlineText => 'オンライン';

  @override
  String userTypingText(Iterable<User> users) {
    if (users.isEmpty) return '';
    final first = users.first;
    if (users.length == 1) {
      return '${first.name}が入力しています';
    }
    return '${first.name}と${users.length - 1}人が入力しています';
  }

  @override
  String get threadReplyLabel => 'スレッド返信';

  @override
  String get threadLabel => 'スレッド';

  @override
  String get onlyVisibleToYouText => '自分にのみ見えます';

  @override
  String threadReplyCountText(int count) => '$countつのスレッド返信';

  @override
  String attachmentsUploadProgressText({
    required int completed,
    required int total,
  }) => '$total 件中 $completed 件アップロード済み…';

  @override
  String pinnedByUserText({
    required User pinnedBy,
    required User currentUser,
  }) {
    final pinnedByCurrentUser = currentUser.id == pinnedBy.id;
    if (pinnedByCurrentUser) return 'あなたのピン';
    return '${pinnedBy.name}のピン';
  }

  @override
  String get sendMessagePermissionError => 'メッセージを送信する権限がありません';

  @override
  String get emptyMessagesText => 'メッセージはまだありません';

  @override
  String get genericErrorText => 'エラーが発生しました';

  @override
  String get loadingMessagesError => 'メッセージの読み込みエラー';

  @override
  String resultCountText(int count) => '$count件の結果';

  @override
  String get messageDeletedText => 'このメッセージは削除されました。';

  @override
  String get messageDeletedLabel => 'メッセージ削除';

  @override
  String get systemMessageLabel => 'システムメッセージ';

  @override
  String get editedMessageLabel => '編集済み';

  @override
  String get messagePlayedLabel => '再生済み';

  @override
  String messagePlayedByLabel(int count) => '${count > 99 ? '99+' : count}人が再生';

  @override
  String get messageReactionsLabel => 'メッセージのリアクション';

  @override
  String get emptyChatMessagesText => 'まだメッセージはありません…';

  @override
  String threadSeparatorText(int replyCount) => '$replyCount件の返信';

  @override
  String get connectedLabel => '接続しています';

  @override
  String get disconnectedLabel => '接続切れ';

  @override
  String get reconnectingLabel => '再接続中…';

  @override
  String get alsoSendAsDirectMessageLabel => 'ダイレクトメッセージでも送信';

  @override
  String get addACommentOrSendLabel => 'コメントの追加や送信';

  @override
  String get searchGifLabel => 'GIFの検索';

  @override
  String get writeAMessageLabel => 'メッセージを送る';

  @override
  String get instantCommandsLabel => 'インスタントコマンド';

  @override
  String get commandUnavailableWhileEditingError => 'Not available while editing';

  @override
  String get commandUnavailableWhileQuotingError => 'Not available while replying';

  @override
  String get commandUnavailableError => 'Command not available';

  @override
  String fileTooLargeAfterCompressionError(double limitInMB) =>
      'ファイルのサイズが大きすぎてアップロードできません。'
      'ファイルサイズの制限は${limitInMB}MBです。'
      '圧縮を試しましたがサイズをオーバーしました';

  @override
  String fileTooLargeError(double limitInMB) => 'ファイルが大きすぎてアップロードできません。ファイルサイズの制限は${limitInMB}MBです。';

  @override
  String fileTypeNotSupportedError(String? extension) {
    if (extension != null) return "'.$extension'ファイルはアップロードに対応していません。";
    return 'このファイル形式はアップロードに対応していません。';
  }

  @override
  String get couldNotReadBytesFromFileError => 'ファイルからバイトを読み取れませんでした';

  @override
  String get addAFileLabel => 'ファイルの追加';

  @override
  String get photoFromCameraLabel => 'カメラからの写真';

  @override
  String get uploadAFileLabel => 'ファイルのアップロード';

  @override
  String get uploadAPhotoLabel => '写真のアップロード';

  @override
  String get uploadAVideoLabel => '動画のアップロード';

  @override
  String get videoFromCameraLabel => 'カメラからの動画';

  @override
  String get okLabel => 'OK';

  @override
  String get somethingWentWrongError => 'エラーが発生しました';

  @override
  String get connectionErrorTitle => 'インターネット接続がありません';

  @override
  String get connectionErrorDescription => 'インターネット接続を確認してください';

  @override
  String get slowConnectionErrorTitle => 'インターネット接続が遅いです';

  @override
  String get slowConnectionErrorDescription => 'インターネット接続に問題があるようです';

  @override
  String get genericErrorTitle => 'エラー';

  @override
  String get genericErrorDescription => 'おっと、問題が発生しました';

  @override
  String get addMoreFilesLabel => 'さらに追加';

  @override
  String get enablePhotoAndVideoAccessMessage => 'お友達と共有できるように、写真やビデオへのアクセスを有効にしてください。';
  @override
  String get allowGalleryAccessMessage => 'ギャラリーへのアクセスを許可する';

  @override
  String get flagMessageLabel => 'メッセージをフラグする';

  @override
  String get flagMessageQuestion => 'このメッセージのコピーをモデレーターに送って、さらに調査してもらいますか？';

  @override
  String get flagLabel => 'フラグする';

  @override
  String get cancelLabel => 'キャンセル';

  @override
  String get flagMessageSuccessfulLabel => 'メッセージにフラグが付けられました';

  @override
  String get flagMessageSuccessfulText => 'このメッセージはモデレーターに報告されました。';

  @override
  String get deleteLabel => '削除';

  @override
  String get deleteMessageLabel => 'メッセージを削除する';

  @override
  String get deleteMessageQuestion => 'このメッセージを完全に削除してもよろしいですか？';

  @override
  String get editMessageWindowExpiredText => 'このメッセージはもう編集できません';

  @override
  String get deleteMessageWindowExpiredText => 'このメッセージはもう削除できません';

  @override
  String get operationCouldNotBeCompletedText => '操作を完了できませんでした。';

  @override
  String get replyLabel => '返信';

  @override
  String togglePinUnpinText({required bool pinned}) {
    if (pinned) return '会話のピンを外す';
    return '会話をピンする';
  }

  @override
  String toggleDeleteRetryDeleteMessageText({required bool isDeleteFailed}) {
    if (isDeleteFailed) return 'メッセージの削除を再試行する';
    return 'メッセージを削除する';
  }

  @override
  String get copyMessageLabel => 'メッセージをコピーする';

  @override
  String get editMessageLabel => 'メッセージを編集する';

  @override
  String toggleResendOrResendEditedMessage({required bool isUpdateFailed}) {
    if (isUpdateFailed) return '編集したメッセージを再送する';
    return '再送';
  }

  @override
  String get photosLabel => '写真';

  @override
  String get photosAndVideosLabel => '写真と動画';

  String _getDay(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);

    final date = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (date == today) {
      return '今日';
    } else if (date == yesterday) {
      return '昨日';
    } else {
      return '${Jiffy.parseFromDateTime(date).MMMd}に';
    }
  }

  @override
  String sentAtText({required DateTime date, required DateTime time}) {
    final atTime = Jiffy.parseFromDateTime(time.toLocal());
    return '${_getDay(date)}の${atTime.jm}に送信しました ';
  }

  @override
  String get todayLabel => '今日';

  @override
  String get yesterdayLabel => '昨日';

  @override
  String get channelIsMutedText => 'チャンネルがミュートされています';

  @override
  String get noTitleText => 'タイトル無し';

  @override
  String get letsStartChattingLabel => 'チャットを始めよう！';

  @override
  String get sendingFirstMessageLabel => '最初のメッセージを送ってみましょう';

  @override
  String get startAChatLabel => 'チャットを開始する';

  @override
  String get loadingChannelsError => 'チャネルのロード中にエラーが発生しました';

  @override
  String get deleteConversationLabel => '会話を削除する';

  @override
  String get deleteConversationQuestion => '本当に会話を削除しますか？';

  @override
  String get streamChatLabel => 'チャット';

  @override
  String get searchingForNetworkText => 'ネットワークを検索中';

  @override
  String get offlineLabel => 'オフライン…';

  @override
  String get tryAgainLabel => '再試行する';

  @override
  String membersCountText(int count) => '$count人のメンバー';

  @override
  String watchersCountText(int count) => '$count人がオンライン';

  @override
  String membersCountWithOnlineText({
    required int memberCount,
    required int onlineCount,
  }) {
    final members = membersCountText(memberCount);
    if (onlineCount <= 0) return members;
    return '$members、${watchersCountText(onlineCount)}';
  }

  @override
  String get viewInfoLabel => '情報を見る';

  @override
  String get leaveGroupLabel => 'グループから退出する';

  @override
  String get leaveLabel => '退出する';

  @override
  String get leaveConversationLabel => '会話から退出する';

  @override
  String get leaveConversationQuestion => '本当に会話から退出しますか？';

  @override
  String get showInChatLabel => 'チャットで表示';

  @override
  String get saveImageLabel => '画像を保存';

  @override
  String get saveVideoLabel => 'ビデオを保存';

  @override
  String get uploadErrorLabel => 'アップロードエラー';

  @override
  String get giphyLabel => 'GIPHY';

  @override
  String get shuffleLabel => 'ミックス';

  @override
  String get sendLabel => '送信';

  @override
  String get withText => 'と';

  @override
  String get inText => 'に';

  // This is the word for 'customer' or 'user' because saying 'you' directly
  //is too informal and rude
  @override
  String get youText => 'あなた';

  @override
  String galleryPaginationText({
    required int currentPage,
    required int totalPages,
  }) => '${currentPage + 1} / $totalPages';

  @override
  String get fileText => 'ファイル';

  @override
  String get replyToMessageLabel => 'メッセージに返信';

  @override
  String slowModeOnLabel(int cooldownTimeOut) => 'スローモード、$cooldownTimeOut秒お待ちください\u2026';

  @override
  String get commandUsernameLabel => '@username';

  @override
  String get viewLibrary => 'ライブラリを表示';

  @override
  String attachmentLimitExceedError(int limit) =>
      '''
添付ファイルの制限を超えました：$limit個のファイル以上を添付することはできません
  ''';

  @override
  String get downloadLabel => 'ダウンロード';

  @override
  String toggleMuteUnmuteUserText({required bool isMuted}) {
    if (isMuted) {
      return 'ユーザーのミュートを解除する';
    } else {
      return 'ユーザーをミュート';
    }
  }

  @override
  String toggleBlockUnblockUserText({required bool isBlocked}) {
    if (isBlocked) return 'ユーザーのブロックを解除';
    return 'ユーザーをブロック';
  }

  @override
  String toggleMuteUnmuteGroupQuestion({required bool isMuted}) {
    if (isMuted) {
      return 'このグループのミュートを解除してもよろしいですか？';
    } else {
      return 'このグループをミュートしてもよろしいですか？';
    }
  }

  @override
  String toggleMuteUnmuteUserQuestion({required bool isMuted}) {
    if (isMuted) {
      return 'このユーザーのミュートを解除してもよろしいですか？';
    } else {
      return 'このユーザーをミュートしてもよろしいですか？';
    }
  }

  @override
  String toggleMuteUnmuteAction({required bool isMuted}) {
    if (isMuted) {
      return 'ミュートを解除する';
    } else {
      return 'ミュート';
    }
  }

  @override
  String toggleMuteUnmuteGroupText({required bool isMuted}) {
    if (isMuted) {
      return 'グループのミュートを解除';
    } else {
      return 'ミュートグループ';
    }
  }

  @override
  String get linkDisabledDetails => 'この会話では、リンクの送信は許可されていません。';

  @override
  String get linkDisabledError => 'リンクが無効になっています';

  @override
  String unreadMessagesSeparatorText() => '新しいメッセージ。';

  @override
  String unreadMessagesSeparatorLabel({required int count}) {
    return Intl.plural(
      count,
      one: '$count件の未読メッセージ',
      other: '$count件の未読メッセージ',
      locale: localeName,
    );
  }

  @override
  String get enableFileAccessMessage => '友達と共有できるように、ファイルへのアクセスを有効にしてください。';

  @override
  String get allowFileAccessMessage => 'ファイルへのアクセスを許可する';

  @override
  String get markAsUnreadLabel => '未読としてマーク';

  @override
  String unreadCountIndicatorLabel({required int unreadCount}) {
    return '$unreadCount 未読';
  }

  @override
  String get markUnreadError => 'メッセージを未読にする際にエラーが発生しました。最新の100件のチャンネルメッセージより古い未読メッセージはマークできません。';

  @override
  String createPollLabel({bool isNew = false}) {
    if (isNew) return '新しい投票を作成する';
    return '投票の作成';
  }

  @override
  String questionLabel({bool isPlural = false}) => '問';

  @override
  String get askAQuestionLabel => '質問する';

  @override
  String? pollQuestionValidationError(int length, Range<int> range) {
    final (:min, :max) = range;

    // Check if the question is too short.
    if (min != null && length < min) {
      return '質問は $min 文字以上である必要があります';
    }

    // Check if the question is too long.
    if (max != null && length > max) {
      return '質問の長さは最大$max文字にする必要があります';
    }

    return null;
  }

  @override
  String optionLabel({bool isPlural = false}) {
    if (isPlural) return 'オプション';
    return 'オプション';
  }

  @override
  String get pollOptionEmptyError => 'オプションを空にすることはできません';

  @override
  String get pollOptionDuplicateError => 'これはすでにオプションです';

  @override
  String get addAnOptionLabel => 'オプションを追加する';

  @override
  String get multipleAnswersLabel => '複数の回答';

  @override
  String get maximumVotesPerPersonLabel => '一人当たりの最大投票数';

  @override
  String? maxVotesPerPersonValidationError(int votes, Range<int> range) {
    final (:min, :max) = range;

    if (min != null && votes < min) {
      return '投票数は$min以上である必要があります';
    }

    if (max != null && votes > max) {
      return '投票数は最大$max票でなければなりません';
    }

    return null;
  }

  @override
  String get anonymousPollLabel => '匿名投票';

  @override
  String get pollOptionsLabel => '投票オプション';

  @override
  String get suggestAnOptionLabel => 'オプションを提案';

  @override
  String get enterANewOptionLabel => '新しいオプションを入力';

  @override
  String get addACommentLabel => 'コメントを追加';

  @override
  String get pollCommentsLabel => '投票コメント';

  @override
  String get updateYourCommentLabel => 'コメントを更新';

  @override
  String get enterYourCommentLabel => 'コメントを入力';

  @override
  String get endVoteConfirmationTitle => '投票を終了してもよろしいですか？';

  @override
  String get endVoteConfirmationMessage => 'この投票を今すぐ終了しますか？終了後は誰も投票できなくなります。';

  @override
  String get deletePollOptionLabel => 'オプションを削除する';

  @override
  String get deletePollOptionQuestion => 'このオプションを削除してもよろしいですか？';

  @override
  String get createLabel => '作成';

  @override
  String get endLabel => '終了';

  @override
  String pollVotingModeLabel(PollVotingMode votingMode) {
    return votingMode.when(
      disabled: () => '投票終了',
      unique: () => '1つを選択',
      limited: (count) => '最大 $count 選択',
      all: () => '1つ以上を選択',
    );
  }

  @override
  String seeAllOptionsLabel({int? count}) {
    if (count == null) return 'すべてのオプションを表示';
    return 'すべての $count オプションを表示';
  }

  @override
  String get viewCommentsLabel => 'コメントを表示';

  @override
  String get viewResultsLabel => '結果を表示';

  @override
  String get endVoteLabel => '投票を終了';

  @override
  String get pollResultsLabel => '投票結果';

  @override
  String get pollVotesLabel => '投票';

  @override
  String showAllVotesLabel({int? count}) {
    if (count == null) return 'すべての投票を表示';
    return 'すべての $count 投票を表示';
  }

  @override
  String get viewAllLabel => 'すべて表示';

  @override
  String voteCountLabel({int? count}) => switch (count) {
    null || < 1 => '0 票',
    1 => '1 票',
    _ => '$count 票',
  };

  @override
  String totalVoteCountLabel({int? count}) => switch (count) {
    null || < 1 => '合計 0 票',
    1 => '合計 1 票',
    _ => '合計 $count 票',
  };

  @override
  String get noPollVotesLabel => '現在投票はありません';

  @override
  String get loadingPollVotesError => '投票の読み込みエラー';

  @override
  String get repliedToLabel => '返信先:';

  @override
  String newThreadsLabel({required int count}) {
    return '$count 件の新しいスレッド';
  }

  @override
  String get loadingLabel => '読み込み中...';

  @override
  String get slideToCancelLabel => 'スライドでキャンセル';

  @override
  String get holdToRecordLabel => '長押しで録音、離すと送信';

  @override
  String get sendAnywayLabel => 'それでも送信';

  @override
  String get moderatedMessageBlockedText => 'メッセージはモデレーションポリシーによってブロックされました';

  @override
  String get moderationReviewModalTitle => 'よろしいですか？';

  @override
  String get moderationReviewModalDescription => '''あなたのコメントが他の人にどのような影響を与えるかを考え、コミュニティガイドラインに従ってください。''';

  @override
  String get emptyMessagePreviewText => '';

  @override
  String get voiceRecordingText => '音声録音';

  @override
  String get audioAttachmentText => 'オーディオ';

  @override
  String get imageAttachmentText => '画像';

  @override
  String get videoAttachmentText => '動画';

  @override
  String get fileAttachmentText => 'ファイル';

  @override
  String get linkAttachmentText => 'リンク';

  @override
  String filesAttachmentCountText(int count) => count == 1 ? 'ファイル' : '$count件のファイル';

  @override
  String photosAttachmentCountText(int count) => count == 1 ? '写真' : '$count枚の写真';

  @override
  String videosAttachmentCountText(int count) => count == 1 ? '動画' : '$count本の動画';

  @override
  String get pollYouVotedText => '投票しました';

  @override
  String pollSomeoneVotedText(String username) => '$usernameが投票しました';

  @override
  String get pollYouCreatedText => 'あなたが作成しました';

  @override
  String pollSomeoneCreatedText(String username) => '$usernameが作成しました';

  @override
  String get draftLabel => '下書き';

  @override
  String locationLabel({bool isLive = false}) {
    if (isLive) return 'ライブ位置情報';
    return '位置情報';
  }

  @override
  String get noConversationsYetText => 'まだ会話がありません';

  @override
  String get replyToStartThreadText => 'スレッドを開始するにはメッセージに返信してください';

  @override
  String get sendMessageToStartConversationText => '会話を始めるにはメッセージを送信してください';

  @override
  String get savedForLaterLabel => '後で確認';

  @override
  String get repliedToThreadAnnotationLabel => 'スレッドに返信しました';

  @override
  String get alsoSentInChannelAnnotationLabel => 'チャンネルにも送信されました';

  @override
  String get viewLabel => '表示';

  @override
  String get reminderSetLabel => 'リマインダー設定済み';

  @override
  String reminderAtText(String time) => '今日 $time';

  @override
  String get translatedLabel => '翻訳済み';

  @override
  String get originalLabel => '原文';

  @override
  String get showOriginalLabel => '原文を表示';

  @override
  String get showTranslationLabel => '翻訳を表示';

  @override
  String translatedFromLanguageText(String languageCode) => '${_languageNameJa(languageCode)}から翻訳済み';

  @override
  String get transcriptLabel => '文字起こし';

  @override
  String get transcribeLabel => '文字起こしする';

  @override
  String get transcribingLabel => '文字起こし中…';

  @override
  String get noSpeechDetectedLabel => '音声が検出されませんでした';

  @override
  String get transcriptUnavailableLabel => '文字起こしを利用できません';

  @override
  String get viewFullTranscriptLabel => '文字起こしをすべて表示';

  @override
  String transcribedInLanguagesText(List<String> languageCodes) {
    return '${languageCodes.map(_languageNameJa).join('、')}で文字起こし';
  }

  @override
  String get transcribeVoiceMessageError => 'ボイスメッセージを文字起こしできませんでした';

  @override
  String get unifiedSearchPeopleLabel => 'ユーザー';

  @override
  String get unifiedSearchChannelsLabel => 'チャンネル';

  @override
  String get unifiedSearchMessagesLabel => 'メッセージ';

  @override
  String get unifiedSearchSeeAllLabel => 'すべて表示';

  @override
  String get unifiedSearchEmptyQueryText => '入力して検索';

  @override
  String unifiedSearchNoResultsTitle(String query) => '「$query」の検索結果はありません';

  @override
  String get unifiedSearchNoResultsDescription => 'スペルを確認するか、別の名前でお試しください。';

  @override
  String get unifiedSearchFailedTitle => '結果を読み込めませんでした';

  @override
  String get unifiedSearchFailedDescription => '問題が発生しました。もう一度お試しください。';

  @override
  String get unifiedSearchPeopleFailedTitle => 'ユーザーを読み込めませんでした';

  @override
  String get unifiedSearchChannelsFailedTitle => 'チャンネルを読み込めませんでした';

  @override
  String get unifiedSearchMessagesFailedTitle => 'メッセージを読み込めませんでした';

  @override
  String get unifiedSearchSectionFailedDescription => 'ほかの結果は引き続き表示できます。';

  @override
  String get directMessageLabel => 'ダイレクトメッセージ';

  @override
  String unifiedSearchQueryLimitText(int maxLength) => '検索は$maxLength文字までです';

  @override
  String unifiedSearchResultsForText(String query) => '「$query」の検索結果';

  @override
  String get createPollPromptLabel => '投票を作成してみんなに投票してもらおう！';

  @override
  String get takePhotoAndShareLabel => '写真を撮って共有';

  @override
  String get takeVideoAndShareLabel => '動画を撮って共有';

  @override
  String get openCameraLabel => 'カメラを開く';

  @override
  String get selectFilesToShareLabel => '共有するファイルを選択';

  @override
  String get openFilesLabel => 'ファイルを開く';

  @override
  String get unsupportedAttachmentLabel => 'サポートされていない添付ファイル';

  @override
  String get confirmLabel => '確認';

  @override
  String get emptyReactionsText => 'まだリアクションはありません';

  @override
  String get loadingReactionsError => 'リアクションの読み込み中にエラーが発生しました';

  @override
  String get tapToRemoveReactionLabel => 'タップして削除';

  @override
  String reactionsCountText(int count) => '$count件のリアクション';

  @override
  String get justNowLabel => 'たった今';

  @override
  String replyToUserLabel(String userName) => '$userNameに返信';

  @override
  String get multipleAnswersDescription => '複数の選択肢を選ぶ';

  @override
  String maximumVotesPerPersonDescription([Range<int>? range]) {
    final (:min, :max) = range ?? (min: 2, max: 10);
    return '$min〜$max個の選択肢から選ぶ';
  }

  @override
  String get anonymousPollDescription => '投票者を非表示';

  @override
  String get suggestAnOptionDescription => '他のユーザーに選択肢の追加を許可';

  @override
  String get addACommentDescription => '他のユーザーにコメントの追加を許可';

  @override
  String get notifyChannelText => 'このチャンネルの全員に通知';

  @override
  String get notifyHereText => 'このチャンネルのオンラインメンバー全員に通知';

  @override
  String notifyRoleText(String role) => '$role 全員に通知';

  @override
  String scheduledMessageSendAtText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final localScheduledAt = scheduledAt.toLocal();
    final date = DateFormat.MMMEd(localeName).format(localScheduledAt);
    final time = _formatTime(localScheduledAt, use24HourFormat: use24HourFormat);
    return '$date $time に送信';
  }

  @override
  String scheduledMessageScheduledForText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final localScheduledAt = scheduledAt.toLocal();
    final date = DateFormat.MMMEd(localeName).format(localScheduledAt);
    final time = _formatTime(localScheduledAt, use24HourFormat: use24HourFormat);
    return '$date $time に予約済み';
  }

  @override
  String get scheduledMessageSendingLabel => '送信中…';

  @override
  String get scheduledMessageUploadingLabel => 'アップロード中…';

  @override
  String get scheduledMessageAttachmentUploadFailedText => '添付ファイルをアップロードできませんでした。';

  @override
  String get scheduledThreadReplyPrefixText => 'スレッドへの返信：';

  @override
  String scheduledQuoteReplyPrefixText({String? name}) {
    if (name == null) return '返信：';
    return '$name さんへの返信：';
  }

  @override
  String scheduledMessageFailureText({
    ScheduledMessageFailure? failure,
    bool isQuoteDeleted = false,
  }) {
    return switch (failure) {
      ScheduledMessageUpdatingFailed() => '編集は保存されませんでした。以前のバージョンが引き続き予約されています。',
      ScheduledMessageSchedulingFailed() => '予約できませんでした。',
      ScheduledMessageSendingFailed(reason: .internalError) => '問題が発生しました。もう一度お試しください',
      ScheduledMessageSendingFailed(reason: .channelDeleted) => 'このチャンネルは削除されました',
      ScheduledMessageSendingFailed(reason: .userDeleted) => 'アカウントが削除されました',
      ScheduledMessageSendingFailed(reason: .channelFrozen) => 'このチャンネルは凍結されています',
      ScheduledMessageSendingFailed(reason: .banned) => 'このチャンネルではメッセージを送信できません',
      ScheduledMessageSendingFailed(reason: .noPermission) => 'ここに投稿する権限がなくなりました',
      ScheduledMessageSendingFailed(reason: .moderationBlocked) => 'モデレーションによりブロックされました',
      ScheduledMessageSendingFailed(reason: .hookRejected) => 'アプリにより拒否されました',
      ScheduledMessageSendingFailed(reason: .expired) => '送信されませんでした：サービスが遅延しました',
      ScheduledMessageSendingFailed(reason: .pendingNotSupported) => 'このチャンネルでは承認が必要になりました。もう一度予約してください。',
      ScheduledMessageSendingFailed(reason: .invalidMessage) when isQuoteDeleted =>
        '引用元のメッセージが削除されました。編集して引用を削除してください。',
      ScheduledMessageSendingFailed(reason: .invalidMessage) => 'メッセージがアプリの制限を満たさなくなりました。編集してください。',
      _ => '問題が発生しました。もう一度お試しください',
    };
  }

  @override
  String get noScheduledMessagesText => '予約メッセージはありません';

  @override
  String get loadingScheduledMessagesError => '予約メッセージを読み込めませんでした';

  @override
  String get editAndRescheduleLabel => '編集して再予約';

  @override
  String get rescheduleLabel => '再予約';

  @override
  String get sendNowLabel => '今すぐ送信';

  @override
  String get scheduleMessageLabel => 'メッセージを予約';

  @override
  String get rescheduleMessageLabel => 'メッセージの予約を変更';

  @override
  String get customTimeLabel => '時間を指定';

  @override
  String scheduleTomorrowText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final time = _formatTime(scheduledAt.toLocal(), use24HourFormat: use24HourFormat);
    return '明日 $time';
  }

  @override
  String scheduleWeekdayText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final local = scheduledAt.toLocal();
    final weekday = DateFormat.EEEE(localeName).format(local);
    final time = _formatTime(local, use24HourFormat: use24HourFormat);
    return '$weekday $time';
  }

  @override
  String messageToLabel({required String channelName}) => '$channelNameへのメッセージ';

  @override
  String get dateLabel => '日付';

  @override
  String get timeLabel => '時刻';

  @override
  String get scheduleLabel => '予約';

  @override
  String sentInYourTimeZoneText({required String timeZone}) => 'お使いのタイムゾーンで送信されます（$timeZone）';

  @override
  String scheduleTooSoonError({required Duration minLeadTime}) {
    final minutes = minLeadTime.inMinutes;
    return Intl.plural(
      minutes,
      one: '$minutes分以上先の時刻を選んでください',
      other: '$minutes分以上先の時刻を選んでください',
      locale: localeName,
    );
  }

  @override
  String get rescheduleTooSoonError => 'もっと後の時刻を選んでください。編集中はメッセージをすぐに送信できません。';

  @override
  String get scheduleTooFarError => 'アプリで許可されている期間より先です';

  @override
  String scheduleLimitReachedLabel({required int limit}) => '上限に達しました（最大$limit件）';

  @override
  String scheduleUserLimitReachedError({required int limit}) => '予約メッセージの上限（$limit件）に達しました。';

  @override
  String get scheduleMessageError => 'メッセージを予約できませんでした。もう一度お試しください';

  @override
  String get scheduleCommandRefusedError => 'コマンドは予約できません。続けるには / コマンドを削除してください。';

  @override
  String get scheduleQuotedMessageDeletedError => '引用されたメッセージは削除されました';

  @override
  String get scheduleMessageRefusedError => 'このメッセージは予約できません';

  @override
  String scheduledMessagesCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count件の予約メッセージ',
      other: '$count件の予約メッセージ',
      locale: localeName,
    );
  }

  @override
  String scheduledRepliesCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count件の予約返信',
      other: '$count件の予約返信',
      locale: localeName,
    );
  }

  @override
  String scheduledMessagesFailedCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count件の送信に失敗',
      other: '$count件の送信に失敗',
      locale: localeName,
    );
  }

  @override
  String scheduledMessagesLimitText({required int count, required int limit}) {
    return '$limit件中$count件の予約メッセージ';
  }
}

class _AccessibilityTranslationsJa extends AccessibilityTranslations {
  const _AccessibilityTranslationsJa({super.localeName = 'ja'});

  @override
  String get sendMessageTooltip => 'メッセージを送信';

  @override
  String get saveEditTooltip => '編集を保存';

  @override
  String get sendCommandTooltip => 'コマンドを送信';

  @override
  String slowModeTooltip({required int seconds}) {
    return 'スローモード: $seconds秒';
  }

  @override
  String get recordVoiceRecordingLabel => 'ボイスメッセージを録音';

  @override
  String get scheduleMessageHint => 'メッセージを予約';

  @override
  String get cancelRecordingTooltip => '録音をキャンセル';

  @override
  String get stopRecordingTooltip => '録音を停止';

  @override
  String get pauseRecordingTooltip => '録音を一時停止';

  @override
  String get resumeRecordingTooltip => '録音を再開';

  @override
  String get sendRecordingTooltip => '録音を送信';

  @override
  String recordingDurationLabel({required Duration duration}) => '録音時間、${formatDuration(duration)}';

  @override
  String voiceRecordingPreviewPlayLabel({required Duration duration}) => 'ボイス録音を再生、${formatDuration(duration)}';

  @override
  String voiceRecordingPreviewPauseLabel({required Duration duration}) => 'ボイス録音を一時停止、${formatDuration(duration)}';

  @override
  String get attachmentPickerTooltip => '添付ファイル選択を切り替え';

  @override
  String get attachmentPickerOpenHint => 'ダブルタップして添付ファイル選択を開く';

  @override
  String get attachmentPickerCloseHint => 'ダブルタップして添付ファイル選択を閉じる';

  @override
  String get attachmentPickerOpenTapHint => '添付ファイル選択を開く';

  @override
  String get attachmentPickerCloseTapHint => '添付ファイル選択を閉じる';

  @override
  String get attachmentPickerOpenedAnnouncement => '添付ファイル選択を開きました';

  @override
  String get attachmentPickerClosedAnnouncement => '添付ファイル選択を閉じました';

  @override
  String voiceRecordingAttachmentLabel({Duration? duration}) {
    if (duration == null) return 'ボイスメッセージ';
    return 'ボイスメッセージ、${formatDuration(duration)}';
  }

  @override
  String videoAttachmentLabel({String? title}) {
    if (title == null || title.isEmpty) return '動画';
    return '動画、$title';
  }

  @override
  String get gifAttachmentLabel => 'GIF';

  @override
  String imageAttachmentLabel({String? title}) {
    if (title == null || title.isEmpty) return '写真';
    return '写真、$title';
  }

  @override
  String attachmentPositionLabel({required int index, required int total}) => '$total件中$index件目';

  @override
  String get outgoingReplyToOwnMessageLabel => '自分のメッセージに返信しました';

  @override
  String outgoingReplyToMessageLabel({required String authorName}) => '$authorNameのメッセージに返信しました';

  @override
  String incomingReplyToOwnMessageLabel({required String replierName}) => '$replierNameがあなたのメッセージに返信しました';

  @override
  String incomingReplyToMessageLabel({required String replierName, required String authorName}) =>
      '$replierNameが$authorNameのメッセージに返信しました';

  @override
  String get voiceRecordingPlayTooltip => '再生';

  @override
  String get voiceRecordingPauseTooltip => '一時停止';

  @override
  String get voiceRecordingLoadingTooltip => '読み込み中';

  @override
  String get channelInfoLabel => 'チャンネル情報';

  @override
  String get messageActionsLabel => 'メッセージ操作';

  @override
  String scheduledMessageSendAtLabel({required DateTime scheduledAt}) {
    final date = formatDateTime(scheduledAt.toLocal());
    return '$date に予約済み';
  }

  @override
  String galleryImageLabel({DateTime? createdAt}) {
    if (createdAt == null) return '写真';
    return '写真、${formatDateTime(createdAt)}';
  }

  @override
  String galleryVideoLabel({
    DateTime? createdAt,
    Duration? duration,
  }) {
    final parts = <String>[
      '動画',
      if (duration != null) formatDuration(duration),
      if (createdAt != null) formatDateTime(createdAt),
    ];
    return parts.join('、');
  }

  @override
  String get selectMediaTapHint => '選択';

  @override
  String get deselectMediaTapHint => '選択解除';

  @override
  String get outgoingMessagePreviewLabel => '自分';

  @override
  String incomingMessagePreviewLabel({String? senderName}) {
    return senderName ?? 'メッセージ';
  }

  @override
  String outgoingMessageLabel({required String body}) => '自分のメッセージ、$body';

  @override
  String incomingMessageLabel({required String senderName, required String body}) => '$senderNameさんのメッセージ、$body';

  @override
  String outgoingDeletedMessageLabel({required String body}) => '自分、$body';

  @override
  String incomingDeletedMessageLabel({required String senderName, required String body}) => '$senderNameさん、$body';

  @override
  String get pollPreviewLabel => '投票';

  @override
  String get draftPreviewLabel => '下書き';

  @override
  String get messageSendingStatusLabel => '送信中';

  @override
  String get messageSentStatusLabel => '送信済み';

  @override
  String get messageDeliveredStatusLabel => '配信済み';

  @override
  String get messageReadStatusLabel => '既読';

  @override
  String get messageFailedStatusLabel => 'メッセージを送信できませんでした';

  @override
  String unreadMessagesLabel({required int count}) {
    return Intl.plural(
      count,
      one: '$count件の未読メッセージ',
      other: '$count件の未読メッセージ',
      locale: localeName,
    );
  }

  @override
  String get channelGroupLabel => 'グループ';

  @override
  String unifiedSearchSeeAllLabel({required String section}) => 'すべて表示: $section';

  @override
  String get systemMessagePreviewLabel => 'システム';

  @override
  String get channelMutedLabel => 'ミュート済み';

  @override
  String get channelPinnedLabel => '固定済み';

  @override
  String get channelMarkedUnreadLabel => '未読にマーク済み';

  @override
  String get savePollTooltip => '投票を保存';

  @override
  String removePollOptionTooltip({String? optionText}) {
    final trimmed = optionText?.trim();
    if (trimmed == null || trimmed.isEmpty) return '選択肢を削除';
    return '選択肢 $trimmed を削除';
  }

  @override
  String get recordingStartedAnnouncement => '録音開始。キャンセルするには左にスライド。ロックするには上にスライド。';

  @override
  String get recordingLockedAnnouncement => '録音をロックしました';

  @override
  String get recordingStoppedAnnouncement => '録音を停止しました';

  @override
  String get recordingPausedAnnouncement => '録音を一時停止しました';

  @override
  String get recordingResumedAnnouncement => '録音を再開しました';

  @override
  String get recordingCancelledAnnouncement => '録音をキャンセルしました';

  @override
  String get recordingCompletedAnnouncement => '録音完了';

  @override
  String get imageAttachmentAddedAnnouncement => '写真を追加しました';

  @override
  String get imageAttachmentRemovedAnnouncement => '写真を削除しました';

  @override
  String get videoAttachmentAddedAnnouncement => '動画を追加しました';

  @override
  String get videoAttachmentRemovedAnnouncement => '動画を削除しました';

  @override
  String get gifAttachmentAddedAnnouncement => 'GIFを追加しました';

  @override
  String get gifAttachmentRemovedAnnouncement => 'GIFを削除しました';

  @override
  String get fileAttachmentAddedAnnouncement => 'ファイルを追加しました';

  @override
  String get fileAttachmentRemovedAnnouncement => 'ファイルを削除しました';

  @override
  String get voiceRecordingAttachmentAddedAnnouncement => 'ボイスメッセージを追加しました';

  @override
  String get voiceRecordingAttachmentRemovedAnnouncement => 'ボイスメッセージを削除しました';

  @override
  String get attachmentAddedAnnouncement => '添付ファイルを追加しました';

  @override
  String get attachmentRemovedAnnouncement => '添付ファイルを削除しました';

  @override
  String attachmentsAddedAnnouncement({required int count}) {
    return Intl.plural(
      count,
      one: '$count件の添付ファイルを追加しました',
      other: '$count件の添付ファイルを追加しました',
      locale: localeName,
    );
  }

  @override
  String attachmentsRemovedAnnouncement({required int count}) {
    return Intl.plural(
      count,
      one: '$count件の添付ファイルを削除しました',
      other: '$count件の添付ファイルを削除しました',
      locale: localeName,
    );
  }

  @override
  String formatRecentDateTime(DateTime date) {
    if (date.isWithinLastMinute) return 'たった今';

    final localDate = date.toLocal();
    final jiffyDate = Jiffy.parseFromDateTime(localDate);
    final time = jiffyDate.jm;

    if (localDate.isToday) return '今日 $time';
    if (localDate.isYesterday) return '昨日 $time';
    if (localDate.isWithinLastWeek) return '${jiffyDate.EEEE} $time';
    if (localDate.isInSameYear) {
      return '${jiffyDate.format(pattern: 'M月d日')} $time';
    }
    return '${jiffyDate.format(pattern: 'yyyy年M月d日')} $time';
  }

  @override
  String formatDateTime(DateTime dateTime) {
    final jiffy = Jiffy.parseFromDateTime(dateTime);
    return '${jiffy.EEEE} ${jiffy.yMMMMd} ${jiffy.jm}';
  }

  @override
  String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    // Japanese time-units have no grammatical number; use ideographic comma
    // between parts so screen readers pause between units.
    final parts = <String>[
      if (hours > 0) '$hours時間',
      if (minutes > 0) '$minutes分',
      if (seconds > 0 || (hours == 0 && minutes == 0)) '$seconds秒',
    ];
    return parts.join('、');
  }
}

// Display name for a language code, such as `es`. Falls back to the
// uppercased code itself for anything unrecognized.
String _languageNameJa(String code) => _languageNamesJa[code] ?? code.toUpperCase();

const _languageNamesJa = <String, String>{
  'af': 'アフリカーンス語',
  'sq': 'アルバニア語',
  'am': 'アムハラ語',
  'ar': 'アラビア語',
  'hy': 'アルメニア語',
  'as': 'アッサム語',
  'az': 'アゼルバイジャン語',
  'ba': 'バシキール語',
  'eu': 'バスク語',
  'be': 'ベラルーシ語',
  'bn': 'ベンガル語',
  'bs': 'ボスニア語',
  'br': 'ブルトン語',
  'bg': 'ブルガリア語',
  'my': 'ミャンマー語',
  'yue': '広東語',
  'ca': 'カタロニア語',
  'zh': '中国語(簡体字)',
  'zh-TW': '中国語(繁体字)',
  'hr': 'クロアチア語',
  'cs': 'チェコ語',
  'da': 'デンマーク語',
  'fa-AF': 'ダリー語',
  'nl': 'オランダ語',
  'en': '英語',
  'et': 'エストニア語',
  'fo': 'フェロー語',
  'fi': 'フィンランド語',
  'fr': 'フランス語',
  'fr-CA': 'フランス語(カナダ)',
  'gl': 'ガリシア語',
  'ka': 'ジョージア語',
  'de': 'ドイツ語',
  'el': 'ギリシャ語',
  'gu': 'グジャラート語',
  'ht': 'ハイチクレオール語',
  'ha': 'ハウサ語',
  'haw': 'ハワイ語',
  'he': 'ヘブライ語',
  'hi': 'ヒンディー語',
  'hu': 'ハンガリー語',
  'is': 'アイスランド語',
  'id': 'インドネシア語',
  'it': 'イタリア語',
  'ja': '日本語',
  'jw': 'ジャワ語',
  'jv': 'ジャワ語',
  'kn': 'カンナダ語',
  'kk': 'カザフ語',
  'km': 'クメール語',
  'ko': '韓国語',
  'lo': 'ラオ語',
  'la': 'ラテン語',
  'lv': 'ラトビア語',
  'ln': 'リンガラ語',
  'lt': 'リトアニア語',
  'lb': 'ルクセンブルク語',
  'mk': 'マケドニア語',
  'mg': 'マダガスカル語',
  'ms': 'マレー語',
  'ml': 'マラヤーラム語',
  'mt': 'マルタ語',
  'mi': 'マオリ語',
  'mr': 'マラーティー語',
  'mn': 'モンゴル語',
  'ne': 'ネパール語',
  'no': 'ノルウェー語',
  'nn': 'ノルウェー語（ニーノシュク）',
  'oc': 'オック語',
  'ps': 'パシュト語',
  'fa': 'ペルシャ語',
  'pl': 'ポーランド語',
  'pt': 'ポルトガル語',
  'pa': 'パンジャブ語',
  'ro': 'ルーマニア語',
  'ru': 'ロシア語',
  'sa': 'サンスクリット語',
  'sr': 'セルビア語',
  'sn': 'ショナ語',
  'sd': 'シンド語',
  'si': 'シンハラ語',
  'sk': 'スロバキア語',
  'sl': 'スロベニア語',
  'so': 'ソマリ語',
  'es': 'スペイン語',
  'es-MX': 'スペイン語(メキシコ)',
  'su': 'スンダ語',
  'sw': 'スワヒリ語',
  'sv': 'スウェーデン語',
  'tl': 'タガログ語',
  'tg': 'タジク語',
  'ta': 'タミル語',
  'tt': 'タタール語',
  'te': 'テルグ語',
  'th': 'タイ語',
  'bo': 'チベット語',
  'tr': 'トルコ語',
  'tk': 'トルクメン語',
  'uk': 'ウクライナ語',
  'ur': 'ウルドゥー語',
  'uz': 'ウズベク語',
  'vi': 'ベトナム語',
  'cy': 'ウェールズ語',
  'yi': 'イディッシュ語',
  'yo': 'ヨルバ語',
};

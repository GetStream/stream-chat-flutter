// ignore_for_file: lines_longer_than_80_chars

part of 'stream_chat_localizations.dart';

/// The translations for Italian (`it`).
class StreamChatLocalizationsIt extends GlobalStreamChatLocalizations {
  /// Create an instance of the translation bundle for Italian.
  const StreamChatLocalizationsIt({super.localeName = 'it'});

  @override
  AccessibilityTranslations get accessibility => _AccessibilityTranslationsIt(localeName: localeName);

  @override
  String get launchUrlError => "Impossibile aprire l'url";

  @override
  String get loadingUsersError => 'Errore durante il carimento degli utenti';

  @override
  String get noUsersLabel => "Non c'é nessun utente al momento";

  @override
  String get noPhotoOrVideoLabel => 'Non ci sono foto o video';

  @override
  String get retryLabel => 'Riprova';

  @override
  String get userLastOnlineText => 'Ultimo accesso';

  @override
  String get userOnlineText => 'Online';

  @override
  String userTypingText(Iterable<User> users) {
    if (users.isEmpty) return '';
    final first = users.first;
    if (users.length == 1) {
      return '${first.name} sta scrivendo';
    }
    return '${first.name} e altri ${users.length - 1} stanno scrivendo';
  }

  @override
  String get threadReplyLabel => 'Rispondi nel thread';

  @override
  String get threadLabel => 'Thread';

  @override
  String get onlyVisibleToYouText => 'Visible solo a te';

  @override
  String threadReplyCountText(int count) {
    if (count == 1) {
      return '1 risposta al thread';
    }
    return '$count risposte al thread';
  }

  @override
  String attachmentsUploadProgressText({
    required int completed,
    required int total,
  }) => 'Caricati $completed di $total ...';

  @override
  String pinnedByUserText({
    required User pinnedBy,
    required User currentUser,
  }) {
    final pinnedByCurrentUser = currentUser.id == pinnedBy.id;
    if (pinnedByCurrentUser) return 'Messo in evidenza da te';
    return 'Messo in evidenza da ${pinnedBy.name}';
  }

  @override
  String get sendMessagePermissionError => "Non hai l'autorizzazione per inviare messaggi";

  @override
  String get emptyMessagesText => 'Nessun messaggio ancora';

  @override
  String get genericErrorText => 'Qualcosa è andato storto';

  @override
  String get loadingMessagesError => 'Errore durante il caricamento dei messaggi';

  @override
  String resultCountText(int count) => '$count risultati';

  @override
  String get messageDeletedText => 'Questo messaggio è stato eliminato';

  @override
  String get messageDeletedLabel => 'Messaggio eliminato';

  @override
  String get systemMessageLabel => 'Messaggio di sistema';

  @override
  String get editedMessageLabel => 'Modificato';

  @override
  String get messagePlayedLabel => 'Riprodotto';

  @override
  String messagePlayedByLabel(int count) => 'Riprodotto da ${count > 99 ? '99+' : count}';

  @override
  String get messageReactionsLabel => 'Reazioni al messaggio';

  @override
  String get emptyChatMessagesText => 'Nessuna conversazione al momento...';

  @override
  String threadSeparatorText(int replyCount) {
    if (replyCount == 1) return '1 risposta';
    return '$replyCount risposte';
  }

  @override
  String get connectedLabel => 'Connesso';

  @override
  String get disconnectedLabel => 'Disconnesso';

  @override
  String get reconnectingLabel => 'Riconnessione in corso...';

  @override
  String get alsoSendAsDirectMessageLabel => 'Manda anche come messaggio diretto';

  @override
  String get addACommentOrSendLabel => 'Aggiungi un commento o invia';

  @override
  String get searchGifLabel => 'Cerca una GIF';

  @override
  String get writeAMessageLabel => 'Invia un messaggio';

  @override
  String get instantCommandsLabel => 'Commandi istantanei';

  @override
  String get commandUnavailableWhileEditingError => 'Not available while editing';

  @override
  String get commandUnavailableWhileQuotingError => 'Not available while replying';

  @override
  String get commandUnavailableError => 'Command not available';

  @override
  String fileTooLargeAfterCompressionError(double limitInMB) =>
      'Il file è troppo grande per essere caricato. '
      'Il file eccede il limite di $limitInMB MB. '
      'Abbiamo provato a comprimerlo, ma non è stato abbastanza.';

  @override
  String fileTooLargeError(double limitInMB) => '''
Il file è troppo grande per essere caricato. Il limite è di $limitInMB MB.''';

  @override
  String fileTypeNotSupportedError(String? extension) {
    if (extension != null) return "I file '.$extension' non sono supportati per il caricamento.";
    return 'Questo tipo di file non è supportato per il caricamento.';
  }

  @override
  String get couldNotReadBytesFromFileError => 'Impossibile leggere i byte dal file.';

  @override
  String get addAFileLabel => 'Aggiungi un file';

  @override
  String get photoFromCameraLabel => 'Immagine dalla fotocamera';

  @override
  String get uploadAFileLabel => 'Carica un file';

  @override
  String get uploadAPhotoLabel => 'Carica una foto';

  @override
  String get uploadAVideoLabel => 'Carica un video';

  @override
  String get videoFromCameraLabel => 'Video dalla fotocamera';

  @override
  String get okLabel => 'Ok';

  @override
  String get somethingWentWrongError => 'Qualcosa è andato storto';

  @override
  String get connectionErrorTitle => 'Nessuna connessione a Internet';

  @override
  String get connectionErrorDescription => 'Controlla la tua connessione a Internet';

  @override
  String get slowConnectionErrorTitle => 'Connessione a Internet lenta';

  @override
  String get slowConnectionErrorDescription => 'Sembra esserci un problema con la tua connessione a Internet';

  @override
  String get genericErrorTitle => 'Errore';

  @override
  String get genericErrorDescription => 'Ops, qualcosa è andato storto';

  @override
  String get addMoreFilesLabel => 'Aggiungi altri';

  @override
  String get enablePhotoAndVideoAccessMessage =>
      "Per favore attiva l'accesso alle foto e ai video cosí potrai condividerli con i tuoi amici.";

  @override
  String get allowGalleryAccessMessage => "Permetti l'accesso alla galleria";

  @override
  String get flagMessageLabel => 'Segnala messaggio';

  @override
  String get flagMessageQuestion => 'Vuoi mandare una copia di questo messaggio ad un moderatore?';

  @override
  String get flagLabel => 'Segnala';

  @override
  String get cancelLabel => 'Annulla';

  @override
  String get flagMessageSuccessfulLabel => 'Messaggio segnalato';

  @override
  String get flagMessageSuccessfulText => 'Questo messaggio è stato segnalato ad un moderatore.';

  @override
  String get deleteLabel => 'Cancella';

  @override
  String get deleteMessageLabel => 'Cancella messaggio';

  @override
  String get deleteMessageQuestion => 'Sei sicuro di voler definitivamente cancellare questo messaggio?';

  @override
  String get editMessageWindowExpiredText => 'Non puoi più modificare questo messaggio';

  @override
  String get deleteMessageWindowExpiredText => 'Non puoi più cancellare questo messaggio';

  @override
  String get operationCouldNotBeCompletedText => 'Non è stato possibile completare questa operazione.';

  @override
  String get replyLabel => 'Rispondi';

  @override
  String togglePinUnpinText({required bool pinned}) {
    if (pinned) return 'Rimuovi dagli elementi in evidenza';
    return 'Metti in evidenza';
  }

  @override
  String toggleDeleteRetryDeleteMessageText({required bool isDeleteFailed}) {
    if (isDeleteFailed) return 'Riprova a cancellare il messaggio';
    return 'Cancella il messaggio';
  }

  @override
  String get copyMessageLabel => 'Copia messaggio';

  @override
  String get editMessageLabel => 'Modifica messaggio';

  @override
  String toggleResendOrResendEditedMessage({required bool isUpdateFailed}) {
    if (isUpdateFailed) return 'Riprova modifica messaggio';
    return 'Riprova';
  }

  @override
  String get photosLabel => 'Foto';

  @override
  String get photosAndVideosLabel => 'Foto e video';

  String _getDay(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);

    final date = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (date == today) {
      return 'oggi';
    } else if (date == yesterday) {
      return 'ieri';
    } else {
      return 'il ${Jiffy.parseFromDateTime(date).MMMd}';
    }
  }

  @override
  String sentAtText({required DateTime date, required DateTime time}) {
    final atTime = Jiffy.parseFromDateTime(time.toLocal());
    return 'Inviato ${_getDay(date)} alle ${atTime.jm}';
  }

  @override
  String get todayLabel => 'Oggi';

  @override
  String get yesterdayLabel => 'Ieri';

  @override
  String get channelIsMutedText => 'Il canale è silenziato';

  @override
  String get noTitleText => 'Nessun titolo';

  @override
  String get letsStartChattingLabel => 'Inizia una conversazione!';

  @override
  String get sendingFirstMessageLabel => 'Che ne dici di mandare il tuo primo messaggio ad un amico?';

  @override
  String get startAChatLabel => 'Inizia una conversazione';

  @override
  String get loadingChannelsError => 'Errore durante il caricamento dei canali';

  @override
  String get deleteConversationLabel => 'Elimina conversazione';

  @override
  String get deleteConversationQuestion => 'Sei sicuro di voler eliminare questa conversazione?';

  @override
  String get streamChatLabel => 'Conversazioni';

  @override
  String get searchingForNetworkText => 'Cercando una connessione';

  @override
  String get offlineLabel => 'Offline...';

  @override
  String get tryAgainLabel => 'Riprova';

  @override
  String membersCountText(int count) {
    if (count == 1) return '1 membro';
    return '$count membri';
  }

  @override
  String watchersCountText(int count) {
    if (count == 1) return '1 Online';
    return '$count Online';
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
  String get viewInfoLabel => 'Vedi info';

  @override
  String get leaveGroupLabel => 'Esci dal gruppo';

  @override
  String get leaveLabel => 'ESCI';

  @override
  String get leaveConversationLabel => 'Esci dalla conversazione';

  @override
  String get leaveConversationQuestion => 'Sei sicuro di voler lasciare questa conversazione?';

  @override
  String get showInChatLabel => 'Mostra nella chat';

  @override
  String get saveImageLabel => 'Salva immagine';

  @override
  String get saveVideoLabel => 'Salva video';

  @override
  String get uploadErrorLabel => 'ERRORE DURANTE IL CARICAMENTO';

  @override
  String get giphyLabel => 'Giphy';

  @override
  String get shuffleLabel => 'Shuffle';

  @override
  String get sendLabel => 'Invia';

  @override
  String get withText => 'con';

  @override
  String get inText => 'in';

  @override
  String get youText => 'te';

  @override
  String galleryPaginationText({
    required int currentPage,
    required int totalPages,
  }) => '${currentPage + 1} di $totalPages';

  @override
  String get fileText => 'file';

  @override
  String get replyToMessageLabel => 'Rispondi al messaggio';

  @override
  String attachmentLimitExceedError(int limit) =>
      '''
Attenzione: il limite massimo di $limit file è stato superato.
  ''';

  @override
  String get viewLibrary => 'Vedi la biblioteca';

  @override
  String slowModeOnLabel(int cooldownTimeOut) => 'Modalità lenta, attendi ${cooldownTimeOut}s\u2026';

  @override
  String get commandUsernameLabel => '@username';

  @override
  String get downloadLabel => 'Scaricamento';

  @override
  String toggleMuteUnmuteUserText({required bool isMuted}) {
    if (isMuted) {
      return "Attiva l'audio dell'utente";
    } else {
      return 'Utente muto';
    }
  }

  @override
  String toggleBlockUnblockUserText({required bool isBlocked}) {
    if (isBlocked) return 'Sblocca utente';
    return 'Blocca utente';
  }

  @override
  String toggleMuteUnmuteGroupQuestion({required bool isMuted}) {
    if (isMuted) {
      return 'Sei sicuro di voler riattivare questo gruppo?';
    } else {
      return 'Sei sicuro di voler disattivare questo gruppo?';
    }
  }

  @override
  String toggleMuteUnmuteUserQuestion({required bool isMuted}) {
    if (isMuted) {
      return 'Sei sicuro di voler riattivare questo utente?';
    } else {
      return 'Sei sicuro di voler silenziare questo utente?';
    }
  }

  @override
  String toggleMuteUnmuteAction({required bool isMuted}) {
    if (isMuted) {
      return 'RIATTIVATO';
    } else {
      return 'MUTO';
    }
  }

  @override
  String toggleMuteUnmuteGroupText({required bool isMuted}) {
    if (isMuted) {
      return 'Riattiva gruppo';
    } else {
      return 'Gruppo muto';
    }
  }

  @override
  String get linkDisabledDetails => 'Non è permesso condividere link in questa convesazione.';

  @override
  String get linkDisabledError => 'I links sono disattivati';

  @override
  String unreadMessagesSeparatorText() => 'Nuovi messaggi';

  @override
  String unreadMessagesSeparatorLabel({required int count}) {
    return Intl.plural(
      count,
      one: '$count messaggio non letto',
      other: '$count messaggi non letti',
      locale: localeName,
    );
  }

  @override
  String get enableFileAccessMessage =>
      "Per favore attiva l'accesso ai file cosí potrai condividerli con i tuoi amici.";

  @override
  String get allowFileAccessMessage => "Consenti l'accesso ai file";

  @override
  String get markAsUnreadLabel => 'Contrassegna come non letto';

  @override
  String unreadCountIndicatorLabel({required int unreadCount}) {
    return '$unreadCount non letti';
  }

  @override
  String get markUnreadError =>
      'Errore durante la marcatura del messaggio come non letto. Impossibile'
      ' marcare messaggi non letti più vecchi dei più recenti 100 messaggi'
      ' del canale.';

  @override
  String createPollLabel({bool isNew = false}) {
    if (isNew) return 'Crea un nuovo sondaggio';
    return 'Crea sondaggio';
  }

  @override
  String questionLabel({bool isPlural = false}) {
    if (isPlural) return 'Domande';
    return 'Domanda';
  }

  @override
  String get askAQuestionLabel => 'Fai una domanda';

  @override
  String? pollQuestionValidationError(int length, Range<int> range) {
    final (:min, :max) = range;

    // Check if the question is too short.
    if (min != null && length < min) {
      return 'La domanda deve essere composta da almeno $min caratteri';
    }

    // Check if the question is too long.
    if (max != null && length > max) {
      return 'La domanda deve essere lunga al massimo $max caratteri';
    }

    return null;
  }

  @override
  String optionLabel({bool isPlural = false}) {
    if (isPlural) return 'Opzioni';
    return 'Opzione';
  }

  @override
  String get pollOptionEmptyError => "L'opzione non può essere vuota";

  @override
  String get pollOptionDuplicateError => "Questa è già un'opzione";

  @override
  String get addAnOptionLabel => "Aggiungi un'opzione";

  @override
  String get multipleAnswersLabel => 'Risposte multiple';

  @override
  String get maximumVotesPerPersonLabel => 'Numero massimo di voti per persona';

  @override
  String? maxVotesPerPersonValidationError(int votes, Range<int> range) {
    final (:min, :max) = range;

    if (min != null && votes < min) {
      return 'Il conteggio dei voti deve essere almeno $min';
    }

    if (max != null && votes > max) {
      return 'Il conteggio dei voti deve essere al massimo $max';
    }

    return null;
  }

  @override
  String get anonymousPollLabel => 'Sondaggio anonimo';

  @override
  String get pollOptionsLabel => 'Opzioni del sondaggio';

  @override
  String get suggestAnOptionLabel => "Suggerisci un'opzione";

  @override
  String get enterANewOptionLabel => 'Inserisci una nuova opzione';

  @override
  String get addACommentLabel => 'Aggiungi un commento';

  @override
  String get pollCommentsLabel => 'Commenti del sondaggio';

  @override
  String get updateYourCommentLabel => 'Aggiorna il tuo commento';

  @override
  String get enterYourCommentLabel => 'Inserisci il tuo commento';

  @override
  String get endVoteConfirmationTitle => 'Sei sicuro di voler terminare il voto?';

  @override
  String get endVoteConfirmationMessage =>
      'Vuoi terminare questo sondaggio adesso? Nessuno potrà più votare in questo sondaggio.';

  @override
  String get deletePollOptionLabel => "Elimina l'opzione";

  @override
  String get deletePollOptionQuestion => 'Sei sicuro di voler eliminare questa opzione?';

  @override
  String get createLabel => 'Crea';

  @override
  String get endLabel => 'Fine';

  @override
  String pollVotingModeLabel(PollVotingMode votingMode) {
    return votingMode.when(
      disabled: () => 'Votazione terminata',
      unique: () => 'Seleziona uno',
      limited: (count) => 'Seleziona fino a $count',
      all: () => 'Seleziona uno o più',
    );
  }

  @override
  String seeAllOptionsLabel({int? count}) {
    if (count == null) return 'Vedi tutte le opzioni';
    return 'Vedi tutte le $count opzioni';
  }

  @override
  String get viewCommentsLabel => 'Visualizza commenti';

  @override
  String get viewResultsLabel => 'Visualizza risultati';

  @override
  String get endVoteLabel => 'Termina votazione';

  @override
  String get pollResultsLabel => 'Risultati del sondaggio';

  @override
  String get pollVotesLabel => 'Voti';

  @override
  String showAllVotesLabel({int? count}) {
    if (count == null) return 'Mostra tutti i voti';
    return 'Mostra tutti i $count voti';
  }

  @override
  String get viewAllLabel => 'Vedi tutto';

  @override
  String voteCountLabel({int? count}) => switch (count) {
    null || < 1 => '0 voti',
    1 => '1 voto',
    _ => '$count voti',
  };

  @override
  String totalVoteCountLabel({int? count}) => switch (count) {
    null || < 1 => '0 voti in totale',
    1 => '1 voto in totale',
    _ => '$count voti in totale',
  };

  @override
  String get noPollVotesLabel => 'Attualmente non ci sono voti nel sondaggio';

  @override
  String get loadingPollVotesError => 'Errore durante il caricamento dei voti del sondaggio';

  @override
  String get repliedToLabel => 'risposto a:';

  @override
  String newThreadsLabel({required int count}) {
    if (count == 1) return '1 nuovo thread';
    return '$count nuovi thread';
  }

  @override
  String get loadingLabel => 'Caricamento...';

  @override
  String get slideToCancelLabel => 'Scorri per annullare';

  @override
  String get holdToRecordLabel => 'Tieni premuto per registrare, rilascia per inviare';

  @override
  String get sendAnywayLabel => 'Invia comunque';

  @override
  String get moderatedMessageBlockedText => 'Messaggio bloccato dalle politiche di moderazione';

  @override
  String get moderationReviewModalTitle => 'Sei sicuro?';

  @override
  String get moderationReviewModalDescription =>
      '''Considera come il tuo commento potrebbe far sentire gli altri e assicurati di seguire le nostre Linee guida della community.''';

  @override
  String get emptyMessagePreviewText => '';

  @override
  String get voiceRecordingText => 'Registrazione vocale';

  @override
  String get audioAttachmentText => 'Audio';

  @override
  String get imageAttachmentText => 'Immagine';

  @override
  String get videoAttachmentText => 'Video';

  @override
  String get fileAttachmentText => 'File';

  @override
  String get linkAttachmentText => 'Link';

  @override
  String filesAttachmentCountText(int count) => count == 1 ? 'File' : '$count file';

  @override
  String photosAttachmentCountText(int count) => count == 1 ? 'Foto' : '$count foto';

  @override
  String videosAttachmentCountText(int count) => count == 1 ? 'Video' : '$count video';

  @override
  String get pollYouVotedText => 'Hai votato';

  @override
  String pollSomeoneVotedText(String username) => '$username ha votato';

  @override
  String get pollYouCreatedText => 'Hai creato';

  @override
  String pollSomeoneCreatedText(String username) => '$username ha creato';

  @override
  String get draftLabel => 'Bozza';

  @override
  String locationLabel({bool isLive = false}) {
    if (isLive) return 'Posizione dal vivo';
    return 'Posizione';
  }

  @override
  String get noConversationsYetText => 'Ancora nessuna conversazione';

  @override
  String get replyToStartThreadText => 'Rispondi a un messaggio per avviare un thread';

  @override
  String get sendMessageToStartConversationText => 'Invia un messaggio per iniziare la conversazione';

  @override
  String get savedForLaterLabel => 'Salvato per dopo';

  @override
  String get repliedToThreadAnnotationLabel => 'Ha risposto a un thread';

  @override
  String get alsoSentInChannelAnnotationLabel => 'Inviato anche nel canale';

  @override
  String get viewLabel => 'Visualizza';

  @override
  String get reminderSetLabel => 'Promemoria impostato';

  @override
  String reminderAtText(String time) => 'Oggi alle $time';

  @override
  String get translatedLabel => 'Tradotto';

  @override
  String get originalLabel => 'Originale';

  @override
  String get showOriginalLabel => 'Mostra originale';

  @override
  String get showTranslationLabel => 'Mostra traduzione';

  @override
  String translatedFromLanguageText(String languageCode) => 'Tradotto da ${_languageNameIt(languageCode)}';

  @override
  String get transcriptLabel => 'Trascrizione';

  @override
  String get transcribeLabel => 'Trascrivi';

  @override
  String get transcribingLabel => 'Trascrizione in corso…';

  @override
  String get noSpeechDetectedLabel => 'Nessun parlato rilevato';

  @override
  String get transcriptUnavailableLabel => 'Trascrizione non disponibile';

  @override
  String get viewFullTranscriptLabel => 'Visualizza la trascrizione completa';

  @override
  String transcribedInLanguagesText(List<String> languageCodes) {
    return 'Trascritto in ${languageCodes.map(_languageNameIt).join(', ')}';
  }

  @override
  String get transcribeVoiceMessageError => 'Impossibile trascrivere il messaggio vocale';

  @override
  String get unifiedSearchPeopleLabel => 'Persone';

  @override
  String get unifiedSearchChannelsLabel => 'Canali';

  @override
  String get unifiedSearchMessagesLabel => 'Messaggi';

  @override
  String get unifiedSearchSeeAllLabel => 'Vedi tutto';

  @override
  String get unifiedSearchEmptyQueryText => 'Inizia a digitare per cercare';

  @override
  String unifiedSearchNoResultsTitle(String query) => 'Nessun risultato per "$query"';

  @override
  String get unifiedSearchNoResultsDescription => "Controlla l'ortografia o prova un altro nome.";

  @override
  String get unifiedSearchFailedTitle => 'Impossibile caricare i risultati';

  @override
  String get unifiedSearchFailedDescription => 'Qualcosa è andato storto. Riprova.';

  @override
  String get unifiedSearchPeopleFailedTitle => 'Impossibile caricare le persone';

  @override
  String get unifiedSearchChannelsFailedTitle => 'Impossibile caricare i canali';

  @override
  String get unifiedSearchMessagesFailedTitle => 'Impossibile caricare i messaggi';

  @override
  String get unifiedSearchSectionFailedDescription => 'Gli altri risultati sono ancora disponibili.';

  @override
  String get directMessageLabel => 'Messaggio diretto';

  @override
  String unifiedSearchQueryLimitText(int maxLength) => 'Le ricerche possono contenere fino a $maxLength caratteri';

  @override
  String unifiedSearchResultsForText(String query) => 'Risultati per "$query"';

  @override
  String get createPollPromptLabel => 'Crea un sondaggio e fai votare tutti!';

  @override
  String get takePhotoAndShareLabel => 'Scatta una foto e condividi';

  @override
  String get takeVideoAndShareLabel => 'Registra un video e condividi';

  @override
  String get openCameraLabel => 'Apri fotocamera';

  @override
  String get selectFilesToShareLabel => 'Seleziona i file da condividere';

  @override
  String get openFilesLabel => 'Apri file';

  @override
  String get unsupportedAttachmentLabel => 'Allegato non supportato';

  @override
  String get confirmLabel => 'CONFERMA';

  @override
  String get emptyReactionsText => 'Ancora nessuna reazione';

  @override
  String get loadingReactionsError => 'Errore durante il caricamento delle reazioni';

  @override
  String get tapToRemoveReactionLabel => 'Tocca per rimuovere';

  @override
  String reactionsCountText(int count) {
    if (count == 1) {
      return '1 Reazione';
    }
    return '$count Reazioni';
  }

  @override
  String get justNowLabel => 'Proprio ora';

  @override
  String replyToUserLabel(String userName) => 'Rispondi a $userName';

  @override
  String get multipleAnswersDescription => "Seleziona più di un'opzione";

  @override
  String maximumVotesPerPersonDescription([Range<int>? range]) {
    final (:min, :max) = range ?? (min: 2, max: 10);
    return 'Scegli tra $min\u2013$max opzioni';
  }

  @override
  String get anonymousPollDescription => 'Nascondi chi ha votato';

  @override
  String get suggestAnOptionDescription => 'Permetti agli altri di aggiungere opzioni';

  @override
  String get addACommentDescription => 'Permetti agli altri di aggiungere commenti';

  @override
  String get notifyChannelText => 'Notifica tutti in questo canale';

  @override
  String get notifyHereText => 'Notifica tutti i membri online in questo canale';

  @override
  String notifyRoleText(String role) => 'Notifica tutti i membri $role';

  @override
  String scheduledMessageSendAtText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final localScheduledAt = scheduledAt.toLocal();
    final date = DateFormat.MMMEd(localeName).format(localScheduledAt);
    final time = _formatTime(localScheduledAt, use24HourFormat: use24HourFormat);
    return 'Invio il $date alle $time';
  }

  @override
  String scheduledMessageScheduledForText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final localScheduledAt = scheduledAt.toLocal();
    final date = DateFormat.MMMEd(localeName).format(localScheduledAt);
    final time = _formatTime(localScheduledAt, use24HourFormat: use24HourFormat);
    return 'Programmato per il $date alle $time';
  }

  @override
  String get scheduledMessageSendingLabel => 'Invio in corso…';

  @override
  String get scheduledMessageUploadingLabel => 'Caricamento…';

  @override
  String get scheduledMessageAttachmentUploadFailedText => "Impossibile caricare l'allegato.";

  @override
  String get scheduledThreadReplyPrefixText => 'Risposta nel thread:';

  @override
  String scheduledQuoteReplyPrefixText({String? name}) {
    if (name == null) return 'Risposta:';
    return 'Risposta a $name:';
  }

  @override
  String scheduledMessageFailureText({
    ScheduledMessageFailure? failure,
    bool isQuoteDeleted = false,
  }) {
    return switch (failure) {
      ScheduledMessageUpdatingFailed() =>
        'La modifica non è stata salvata. La versione precedente è ancora programmata.',
      ScheduledMessageSchedulingFailed() => 'Impossibile programmare.',
      ScheduledMessageSendingFailed(reason: .internalError) => 'Si è verificato un errore. Riprova',
      ScheduledMessageSendingFailed(reason: .channelDeleted) => 'Questo canale è stato eliminato',
      ScheduledMessageSendingFailed(reason: .userDeleted) => 'Il tuo account è stato eliminato',
      ScheduledMessageSendingFailed(reason: .channelFrozen) => 'Questo canale è congelato',
      ScheduledMessageSendingFailed(reason: .banned) => 'Non puoi inviare messaggi in questo canale',
      ScheduledMessageSendingFailed(reason: .noPermission) => 'Non sei più autorizzato a pubblicare qui',
      ScheduledMessageSendingFailed(reason: .moderationBlocked) => 'Bloccato dalla moderazione',
      ScheduledMessageSendingFailed(reason: .hookRejected) => "Rifiutato dall'app",
      ScheduledMessageSendingFailed(reason: .expired) => 'Non inviato: il servizio ha subito un ritardo',
      ScheduledMessageSendingFailed(reason: .pendingNotSupported) =>
        'Questo canale ora richiede approvazione. Programmalo di nuovo.',
      ScheduledMessageSendingFailed(reason: .invalidMessage) when isQuoteDeleted =>
        'Il messaggio citato è stato eliminato. Modificalo per rimuovere la citazione.',
      ScheduledMessageSendingFailed(reason: .invalidMessage) =>
        "Il messaggio non rispetta più i limiti dell'app. Modificalo.",
      _ => 'Si è verificato un errore. Riprova',
    };
  }

  @override
  String get noScheduledMessagesText => 'Nessun messaggio programmato';

  @override
  String get loadingScheduledMessagesError => 'Impossibile caricare i messaggi programmati';

  @override
  String get editAndRescheduleLabel => 'Modifica e riprogramma';

  @override
  String get rescheduleLabel => 'Riprogramma';

  @override
  String get sendNowLabel => 'Invia ora';

  @override
  String get scheduleMessageLabel => 'Programma messaggio';

  @override
  String get rescheduleMessageLabel => 'Riprogramma messaggio';

  @override
  String get customTimeLabel => 'Orario personalizzato';

  @override
  String scheduleTomorrowText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final time = _formatTime(scheduledAt.toLocal(), use24HourFormat: use24HourFormat);
    return 'Domani alle $time';
  }

  @override
  String scheduleWeekdayText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final local = scheduledAt.toLocal();
    final weekday = toBeginningOfSentenceCase(DateFormat.EEEE(localeName).format(local), localeName);
    final time = _formatTime(local, use24HourFormat: use24HourFormat);
    return '$weekday alle $time';
  }

  @override
  String messageToLabel({required String channelName}) => 'Messaggio a $channelName';

  @override
  String get dateLabel => 'Data';

  @override
  String get timeLabel => 'Ora';

  @override
  String get scheduleLabel => 'Programma';

  @override
  String sentInYourTimeZoneText({required String timeZone}) => 'Inviato nel tuo fuso orario ($timeZone)';

  @override
  String scheduleTooSoonError({required Duration minLeadTime}) {
    final minutes = minLeadTime.inMinutes;
    return Intl.plural(
      minutes,
      one: 'Scegli un orario tra almeno $minutes minuto',
      other: 'Scegli un orario tra almeno $minutes minuti',
      locale: localeName,
    );
  }

  @override
  String get rescheduleTooSoonError =>
      'Scegli un orario successivo. Durante la modifica non è possibile inviare subito un messaggio.';

  @override
  String get scheduleTooFarError => "È più avanti di quanto consenta l'app";

  @override
  String scheduleLimitReachedLabel({required int limit}) => 'Limite raggiunto (max $limit)';

  @override
  String scheduleUserLimitReachedError({required int limit}) =>
      'Hai raggiunto il limite di $limit messaggi programmati.';

  @override
  String get scheduleMessageError => 'Impossibile programmare il messaggio. Riprova';

  @override
  String get scheduleCommandRefusedError =>
      'I comandi non possono essere programmati. Rimuovi il comando / per continuare.';

  @override
  String get scheduleQuotedMessageDeletedError => 'Il messaggio citato è stato eliminato';

  @override
  String get scheduleMessageRefusedError => 'Questo messaggio non può essere programmato';

  @override
  String scheduledMessagesCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count messaggio programmato',
      other: '$count messaggi programmati',
      locale: localeName,
    );
  }

  @override
  String scheduledRepliesCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count risposta programmata',
      other: '$count risposte programmate',
      locale: localeName,
    );
  }

  @override
  String scheduledMessagesFailedCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count non inviato',
      other: '$count non inviati',
      locale: localeName,
    );
  }

  @override
  String scheduledMessagesLimitText({required int count, required int limit}) {
    return '$count di $limit messaggi programmati';
  }
}

class _AccessibilityTranslationsIt extends AccessibilityTranslations {
  const _AccessibilityTranslationsIt({super.localeName = 'it'});

  @override
  String get sendMessageTooltip => 'Invia messaggio';

  @override
  String get saveEditTooltip => 'Salva modifica';

  @override
  String get sendCommandTooltip => 'Invia comando';

  @override
  String slowModeTooltip({required int seconds}) {
    if (seconds == 1) return 'Modalità lenta: 1 secondo';
    return 'Modalità lenta: $seconds secondi';
  }

  @override
  String get recordVoiceRecordingLabel => 'Registra messaggio vocale';

  @override
  String get scheduleMessageHint => 'Programma messaggio';

  @override
  String get cancelRecordingTooltip => 'Annulla registrazione';

  @override
  String get stopRecordingTooltip => 'Ferma registrazione';

  @override
  String get pauseRecordingTooltip => 'Metti in pausa registrazione';

  @override
  String get resumeRecordingTooltip => 'Riprendi registrazione';

  @override
  String get sendRecordingTooltip => 'Invia registrazione';

  @override
  String recordingDurationLabel({required Duration duration}) => 'Durata registrazione, ${formatDuration(duration)}';

  @override
  String voiceRecordingPreviewPlayLabel({required Duration duration}) =>
      'Riproduci registrazione vocale, ${formatDuration(duration)}';

  @override
  String voiceRecordingPreviewPauseLabel({required Duration duration}) =>
      'Metti in pausa registrazione vocale, ${formatDuration(duration)}';

  @override
  String get attachmentPickerTooltip => 'Attiva/disattiva selettore allegati';

  @override
  String get attachmentPickerOpenHint => 'tocca due volte per aprire il selettore allegati';

  @override
  String get attachmentPickerCloseHint => 'tocca due volte per chiudere il selettore allegati';

  @override
  String get attachmentPickerOpenTapHint => 'apri selettore allegati';

  @override
  String get attachmentPickerCloseTapHint => 'chiudi selettore allegati';

  @override
  String get attachmentPickerOpenedAnnouncement => 'Selettore allegati aperto';

  @override
  String get attachmentPickerClosedAnnouncement => 'Selettore allegati chiuso';

  @override
  String voiceRecordingAttachmentLabel({Duration? duration}) {
    if (duration == null) return 'Messaggio vocale';
    return 'Messaggio vocale, ${formatDuration(duration)}';
  }

  @override
  String videoAttachmentLabel({String? title}) {
    if (title == null || title.isEmpty) return 'Video';
    return 'Video, $title';
  }

  @override
  String get gifAttachmentLabel => 'GIF';

  @override
  String imageAttachmentLabel({String? title}) {
    if (title == null || title.isEmpty) return 'Foto';
    return 'Foto, $title';
  }

  @override
  String attachmentPositionLabel({required int index, required int total}) => '$index di $total';

  @override
  String get outgoingReplyToOwnMessageLabel => 'Hai risposto al tuo stesso messaggio';

  @override
  String outgoingReplyToMessageLabel({required String authorName}) => 'Hai risposto al messaggio di $authorName';

  @override
  String incomingReplyToOwnMessageLabel({required String replierName}) => '$replierName ha risposto al tuo messaggio';

  @override
  String incomingReplyToMessageLabel({required String replierName, required String authorName}) =>
      '$replierName ha risposto al messaggio di $authorName';

  @override
  String get voiceRecordingPlayTooltip => 'Riproduci';

  @override
  String get voiceRecordingPauseTooltip => 'Pausa';

  @override
  String get voiceRecordingLoadingTooltip => 'Caricamento';

  @override
  String get channelInfoLabel => 'Informazioni sul canale';

  @override
  String get messageActionsLabel => 'Azioni del messaggio';

  @override
  String scheduledMessageSendAtLabel({required DateTime scheduledAt}) {
    final date = formatDateTime(scheduledAt.toLocal());
    return 'Programmato per il $date';
  }

  @override
  String galleryImageLabel({DateTime? createdAt}) {
    if (createdAt == null) return 'Foto';
    return 'Foto, ${formatDateTime(createdAt)}';
  }

  @override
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

  @override
  String get selectMediaTapHint => 'seleziona';

  @override
  String get deselectMediaTapHint => 'deseleziona';

  @override
  String get outgoingMessagePreviewLabel => 'Tu';

  @override
  String incomingMessagePreviewLabel({String? senderName}) {
    return senderName ?? 'Messaggio';
  }

  @override
  String outgoingMessageLabel({required String body}) => 'Hai detto, $body';

  @override
  String incomingMessageLabel({required String senderName, required String body}) => '$senderName ha detto, $body';

  @override
  String outgoingDeletedMessageLabel({required String body}) => 'Tu, $body';

  @override
  String incomingDeletedMessageLabel({required String senderName, required String body}) => '$senderName, $body';

  @override
  String get pollPreviewLabel => 'Sondaggio';

  @override
  String get draftPreviewLabel => 'Bozza';

  @override
  String get messageSendingStatusLabel => 'In invio';

  @override
  String get messageSentStatusLabel => 'Inviato';

  @override
  String get messageDeliveredStatusLabel => 'Consegnato';

  @override
  String get messageReadStatusLabel => 'Letto';

  @override
  String get messageFailedStatusLabel => 'Invio del messaggio non riuscito';

  @override
  String unreadMessagesLabel({required int count}) {
    return Intl.plural(
      count,
      one: '$count messaggio non letto',
      other: '$count messaggi non letti',
      locale: localeName,
    );
  }

  @override
  String get channelGroupLabel => 'Gruppo';

  @override
  String unifiedSearchSeeAllLabel({required String section}) => 'Vedi tutto: $section';

  @override
  String get systemMessagePreviewLabel => 'Sistema';

  @override
  String get channelMutedLabel => 'silenziato';

  @override
  String get channelPinnedLabel => 'fissato';

  @override
  String get channelMarkedUnreadLabel => 'segnato come non letto';

  @override
  String get savePollTooltip => 'Salva sondaggio';

  @override
  String removePollOptionTooltip({String? optionText}) {
    final trimmed = optionText?.trim();
    if (trimmed == null || trimmed.isEmpty) return 'Rimuovi opzione';
    return 'Rimuovi opzione $trimmed';
  }

  @override
  String get recordingStartedAnnouncement =>
      "Registrazione iniziata. Scorri a sinistra per annullare. Scorri verso l'alto per bloccare.";

  @override
  String get recordingLockedAnnouncement => 'Registrazione bloccata';

  @override
  String get recordingStoppedAnnouncement => 'Registrazione fermata';

  @override
  String get recordingPausedAnnouncement => 'Registrazione in pausa';

  @override
  String get recordingResumedAnnouncement => 'Registrazione ripresa';

  @override
  String get recordingCancelledAnnouncement => 'Registrazione annullata';

  @override
  String get recordingCompletedAnnouncement => 'Registrazione completata';

  @override
  String get imageAttachmentAddedAnnouncement => 'Foto aggiunta';

  @override
  String get imageAttachmentRemovedAnnouncement => 'Foto rimossa';

  @override
  String get videoAttachmentAddedAnnouncement => 'Video aggiunto';

  @override
  String get videoAttachmentRemovedAnnouncement => 'Video rimosso';

  @override
  String get gifAttachmentAddedAnnouncement => 'GIF aggiunta';

  @override
  String get gifAttachmentRemovedAnnouncement => 'GIF rimossa';

  @override
  String get fileAttachmentAddedAnnouncement => 'File aggiunto';

  @override
  String get fileAttachmentRemovedAnnouncement => 'File rimosso';

  @override
  String get voiceRecordingAttachmentAddedAnnouncement => 'Messaggio vocale aggiunto';

  @override
  String get voiceRecordingAttachmentRemovedAnnouncement => 'Messaggio vocale rimosso';

  @override
  String get attachmentAddedAnnouncement => 'Allegato aggiunto';

  @override
  String get attachmentRemovedAnnouncement => 'Allegato rimosso';

  @override
  String attachmentsAddedAnnouncement({required int count}) {
    return Intl.plural(
      count,
      one: '$count allegato aggiunto',
      other: '$count allegati aggiunti',
      locale: localeName,
    );
  }

  @override
  String attachmentsRemovedAnnouncement({required int count}) {
    return Intl.plural(
      count,
      one: '$count allegato rimosso',
      other: '$count allegati rimossi',
      locale: localeName,
    );
  }

  @override
  String formatRecentDateTime(DateTime date) {
    if (date.isWithinLastMinute) return 'Proprio ora';

    final localDate = date.toLocal();
    final jiffyDate = Jiffy.parseFromDateTime(localDate);
    final time = jiffyDate.jm;

    if (localDate.isToday) return 'Oggi alle $time';
    if (localDate.isYesterday) return 'Ieri alle $time';
    if (localDate.isWithinLastWeek) return '${jiffyDate.EEEE} alle $time';
    if (localDate.isInSameYear) {
      return '${jiffyDate.format(pattern: 'd MMM')} alle $time';
    }
    return '${jiffyDate.format(pattern: 'd MMM yyyy')} alle $time';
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
      if (hours > 0) Intl.plural(hours, one: '$hours ora', other: '$hours ore', locale: localeName),
      if (minutes > 0) Intl.plural(minutes, one: '$minutes minuto', other: '$minutes minuti', locale: localeName),
      if (seconds > 0 || (hours == 0 && minutes == 0))
        Intl.plural(seconds, one: '$seconds secondo', other: '$seconds secondi', locale: localeName),
    ];
    return parts.join(', ');
  }
}

// Display name for a language code, such as `es`. Falls back to the
// uppercased code itself for anything unrecognized.
String _languageNameIt(String code) => _languageNamesIt[code] ?? code.toUpperCase();

const _languageNamesIt = <String, String>{
  'af': 'Afrikaans',
  'sq': 'Albanese',
  'am': 'Amarico',
  'ar': 'Arabo',
  'hy': 'Armeno',
  'as': 'Assamese',
  'az': 'Azero',
  'ba': 'Baschiro',
  'eu': 'Basco',
  'be': 'Bielorusso',
  'bn': 'Bengalese',
  'bs': 'Bosniaco',
  'br': 'Bretone',
  'bg': 'Bulgaro',
  'my': 'Birmano',
  'yue': 'Cantonese',
  'ca': 'Catalano',
  'zh': 'Cinese (semplificato)',
  'zh-TW': 'Cinese (tradizionale)',
  'hr': 'Croato',
  'cs': 'Ceco',
  'da': 'Danese',
  'fa-AF': 'Dari',
  'nl': 'Olandese',
  'en': 'Inglese',
  'et': 'Estone',
  'fo': 'Faroese',
  'fi': 'Finlandese',
  'fr': 'Francese',
  'fr-CA': 'Francese (Canada)',
  'gl': 'Galiziano',
  'ka': 'Georgiano',
  'de': 'Tedesco',
  'el': 'Greco',
  'gu': 'Gujarati',
  'ht': 'Creolo haitiano',
  'ha': 'Hausa',
  'haw': 'Hawaiano',
  'he': 'Ebraico',
  'hi': 'Hindi',
  'hu': 'Ungherese',
  'is': 'Islandese',
  'id': 'Indonesiano',
  'it': 'Italiano',
  'ja': 'Giapponese',
  'jw': 'Giavanese',
  'jv': 'Giavanese',
  'kn': 'Kannada',
  'kk': 'Kazako',
  'km': 'Khmer',
  'ko': 'Coreano',
  'lo': 'Lao',
  'la': 'Latino',
  'lv': 'Lettone',
  'ln': 'Lingala',
  'lt': 'Lituano',
  'lb': 'Lussemburghese',
  'mk': 'Macedone',
  'mg': 'Malgascio',
  'ms': 'Malese',
  'ml': 'Malayalam',
  'mt': 'Maltese',
  'mi': 'Maori',
  'mr': 'Marathi',
  'mn': 'Mongolo',
  'ne': 'Nepalese',
  'no': 'Norvegese',
  'nn': 'Norvegese nynorsk',
  'oc': 'Occitano',
  'ps': 'Pashto',
  'fa': 'Persiano',
  'pl': 'Polacco',
  'pt': 'Portoghese',
  'pa': 'Punjabi',
  'ro': 'Romeno',
  'ru': 'Russo',
  'sa': 'Sanscrito',
  'sr': 'Serbo',
  'sn': 'Shona',
  'sd': 'Sindhi',
  'si': 'Singalese',
  'sk': 'Slovacco',
  'sl': 'Sloveno',
  'so': 'Somalo',
  'es': 'Spagnolo',
  'es-MX': 'Spagnolo (Messico)',
  'su': 'Sundanese',
  'sw': 'Swahili',
  'sv': 'Svedese',
  'tl': 'Tagalog',
  'tg': 'Tagico',
  'ta': 'Tamil',
  'tt': 'Tataro',
  'te': 'Telugu',
  'th': 'Tailandese',
  'bo': 'Tibetano',
  'tr': 'Turco',
  'tk': 'Turcomanno',
  'uk': 'Ucraino',
  'ur': 'Urdu',
  'uz': 'Uzbeco',
  'vi': 'Vietnamita',
  'cy': 'Gallese',
  'yi': 'Yiddish',
  'yo': 'Yoruba',
};

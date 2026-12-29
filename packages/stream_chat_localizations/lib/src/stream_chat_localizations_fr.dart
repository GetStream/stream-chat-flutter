// ignore_for_file: lines_longer_than_80_chars

part of 'stream_chat_localizations.dart';

/// The translations for French (`fr`).
class StreamChatLocalizationsFr extends GlobalStreamChatLocalizations {
  /// Create an instance of the translation bundle for French.
  const StreamChatLocalizationsFr({super.localeName = 'fr'});

  @override
  AccessibilityTranslations get accessibility => _AccessibilityTranslationsFr(localeName: localeName);

  @override
  String get launchUrlError => "Impossible de lancer l'url";

  @override
  String get loadingUsersError => 'Erreur de chargement des utilisateurs';

  @override
  String get noUsersLabel => "Il n'y a pas d'utilisateurs actuellement";

  @override
  String get noPhotoOrVideoLabel => "Il n'y a ni photo ni vidéo";

  @override
  String get retryLabel => 'Réessayer';

  @override
  String get userLastOnlineText => 'Dernière fois en ligne';

  @override
  String get userOnlineText => 'En ligne';

  @override
  String userTypingText(Iterable<User> users) {
    if (users.isEmpty) return '';
    final first = users.first;
    if (users.length == 1) {
      return "${first.name} est en train d'écrire";
    }
    return "${first.name} et ${users.length - 1} sont entrain d'écrire";
  }

  @override
  String get threadReplyLabel => 'Réponse au fil de discussion';

  @override
  String get threadLabel => 'Fil de discussion';

  @override
  String get onlyVisibleToYouText => 'Seulement visible par vous';

  @override
  String threadReplyCountText(int count) => '$count Réponses au fil de discussion';

  @override
  String attachmentsUploadProgressText({
    required int completed,
    required int total,
  }) => 'Téléversés $completed sur $total ...';

  @override
  String pinnedByUserText({
    required User pinnedBy,
    required User currentUser,
  }) {
    final pinnedByCurrentUser = currentUser.id == pinnedBy.id;
    if (pinnedByCurrentUser) return 'Épinglé par vous';
    return 'Épinglé par ${pinnedBy.name}';
  }

  @override
  String get sendMessagePermissionError => "Vous n'êtes pas autorisé à envoyer des messages";

  @override
  String get emptyMessagesText => 'Aucun message pour le moment';

  @override
  String get genericErrorText => 'Il y a eu un problème';

  @override
  String get loadingMessagesError => 'Erreur de chargement des messages';

  @override
  String resultCountText(int count) => '$count résultats';

  @override
  String get messageDeletedText => 'Ce message a été supprimé.';

  @override
  String get messageDeletedLabel => 'Message supprimé';

  @override
  String get systemMessageLabel => 'Message système';

  @override
  String get editedMessageLabel => 'Modifié';

  @override
  String get messagePlayedLabel => 'Écouté';

  @override
  String messagePlayedByLabel(int count) => 'Écouté par ${count > 99 ? '99+' : count}';

  @override
  String get messageReactionsLabel => 'Réactions aux messages';

  @override
  String get emptyChatMessagesText => 'Pas encore de chats ici...';

  @override
  String threadSeparatorText(int replyCount) {
    if (replyCount == 1) return '1 Réponse';
    return '$replyCount Replies';
  }

  @override
  String get connectedLabel => 'Connecté';

  @override
  String get disconnectedLabel => 'Déconnecté';

  @override
  String get reconnectingLabel => 'Reconnexion...';

  @override
  String get alsoSendAsDirectMessageLabel => 'Envoyer aussi comme message direct';

  @override
  String get addACommentOrSendLabel => 'Ajouter un commentaire ou envoyer';

  @override
  String get searchGifLabel => 'Recherche de GIFs';

  @override
  String get writeAMessageLabel => 'Envoyer un message';

  @override
  String get instantCommandsLabel => 'Commandes instantanées';

  @override
  String get commandUnavailableWhileEditingError => 'Not available while editing';

  @override
  String get commandUnavailableWhileQuotingError => 'Not available while replying';

  @override
  String get commandUnavailableError => 'Command not available';

  @override
  String fileTooLargeAfterCompressionError(double limitInMB) =>
      'Le fichier est trop volumineux pour être téléchargé. '
      'La taille maximale des fichiers est de $limitInMB Mo. '
      "Nous avons essayé de le compresser, mais ce n'était pas suffisant.";

  @override
  String fileTooLargeError(double limitInMB) =>
      'Le fichier est trop volumineux pour être téléchargé. '
      'La taille limite du fichier est de $limitInMB Mo.';

  @override
  String fileTypeNotSupportedError(String? extension) {
    if (extension != null) return "Les fichiers '.$extension' ne sont pas pris en charge pour le téléchargement.";
    return "Ce type de fichier n'est pas pris en charge pour le téléchargement.";
  }

  @override
  String get couldNotReadBytesFromFileError => 'Impossible de lire les octets du fichier.';

  @override
  String get addAFileLabel => 'Ajouter un fichier';

  @override
  String get photoFromCameraLabel => "Photo de l'appareil photo";

  @override
  String get uploadAFileLabel => 'Transférer un fichier';

  @override
  String get uploadAPhotoLabel => 'Transférer une photo';

  @override
  String get uploadAVideoLabel => 'Transférer une vidéo';

  @override
  String get videoFromCameraLabel => 'Vidéo depuis la camera';

  @override
  String get okLabel => 'OK';

  @override
  String get somethingWentWrongError => 'Quelque chose a mal tourné';

  @override
  String get connectionErrorTitle => 'Pas de connexion Internet';

  @override
  String get connectionErrorDescription => 'Veuillez vérifier votre connexion Internet';

  @override
  String get slowConnectionErrorTitle => 'Connexion Internet lente';

  @override
  String get slowConnectionErrorDescription => 'Il semble y avoir un problème avec votre connexion Internet';

  @override
  String get genericErrorTitle => 'Erreur';

  @override
  String get genericErrorDescription => 'Oups, quelque chose a mal tourné';

  @override
  String get addMoreFilesLabel => 'Ajouter plus';

  @override
  String get enablePhotoAndVideoAccessMessage =>
      "Veuillez autoriser l'accès à vos photos et vidéos afin de pouvoir les partager avec vos amis.";

  @override
  String get allowGalleryAccessMessage => "Autoriser l'accès à votre galerie";

  @override
  String get flagMessageLabel => 'Signaler un message';

  @override
  String get flagMessageQuestion =>
      'Voulez-vous envoyer une copie de ce message à un modérateur pour une enquête plus approfondie ?';

  @override
  String get flagLabel => 'Signaler';

  @override
  String get cancelLabel => 'Annuler';

  @override
  String get flagMessageSuccessfulLabel => 'Message signalé';

  @override
  String get flagMessageSuccessfulText => 'Ce message a été signalé à un modérateur.';

  @override
  String get deleteLabel => 'Supprimer';

  @override
  String get deleteMessageLabel => 'Supprimer le message';

  @override
  String get deleteMessageQuestion => 'Êtes-vous sûr de vouloir supprimer définitivement ce message ?';

  @override
  String get editMessageWindowExpiredText => 'Vous ne pouvez plus modifier ce message';

  @override
  String get deleteMessageWindowExpiredText => 'Vous ne pouvez plus supprimer ce message';

  @override
  String get operationCouldNotBeCompletedText => "L'opération n'a pas pu être terminée.";

  @override
  String get replyLabel => 'Répondre';

  @override
  String togglePinUnpinText({required bool pinned}) {
    if (pinned) return 'Décrocher de la conversation';
    return 'Épingler à la conversation';
  }

  @override
  String toggleDeleteRetryDeleteMessageText({required bool isDeleteFailed}) {
    if (isDeleteFailed) return 'Retenter de supprimer le message';
    return 'Supprimer le message';
  }

  @override
  String get copyMessageLabel => 'Copier le message';

  @override
  String get editMessageLabel => 'Modifier le message';

  @override
  String toggleResendOrResendEditedMessage({required bool isUpdateFailed}) {
    if (isUpdateFailed) return 'Renvoyer le message modifié';
    return 'Renvoyer';
  }

  @override
  String get photosLabel => 'Photos';

  @override
  String get photosAndVideosLabel => 'Photos et vidéos';

  String _getDay(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);

    final date = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (date == today) {
      return "aujourd'hui";
    } else if (date == yesterday) {
      return 'hier';
    } else {
      return 'le ${Jiffy.parseFromDateTime(date).MMMd}';
    }
  }

  @override
  String sentAtText({required DateTime date, required DateTime time}) {
    final atTime = Jiffy.parseFromDateTime(time.toLocal());
    return 'Envoyé ${_getDay(date)} à ${atTime.jm}';
  }

  @override
  String get todayLabel => "Aujourd'hui";

  @override
  String get yesterdayLabel => 'Hier';

  @override
  String get channelIsMutedText => 'Le canal est coupé';

  @override
  String get noTitleText => 'Aucun titre';

  @override
  String get letsStartChattingLabel => 'Commençons à discuter !';

  @override
  String get sendingFirstMessageLabel => "Que diriez-vous d'envoyer votre premier message à un ami ?";

  @override
  String get startAChatLabel => 'Commencer une discussion';

  @override
  String get loadingChannelsError => 'Erreur lors du chargement des canaux';

  @override
  String get deleteConversationLabel => 'Supprimer la conversation';

  @override
  String get deleteConversationQuestion => 'Vous êtes sûr de vouloir supprimer cette conversation ?';

  @override
  String get streamChatLabel => 'Conversations';

  @override
  String get searchingForNetworkText => 'Recherche de réseau';

  @override
  String get offlineLabel => 'Hors ligne...';

  @override
  String get tryAgainLabel => 'Essayer à nouveau';

  @override
  String membersCountText(int count) {
    if (count == 1) return '1 Membre';
    return '$count Membres';
  }

  @override
  String watchersCountText(int count) {
    if (count == 1) return '1 En ligne';
    return '$count En ligne';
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
  String get viewInfoLabel => 'Voir les informations';

  @override
  String get leaveGroupLabel => 'Quitter le Groupe';

  @override
  String get leaveLabel => 'QUITTER';

  @override
  String get leaveConversationLabel => 'Quitter la conversation';

  @override
  String get leaveConversationQuestion => 'Etes-vous sûr de vouloir quitter cette conversation ?';

  @override
  String get showInChatLabel => 'Montrer dans la Discussion';

  @override
  String get saveImageLabel => "Sauvegarder l'image";

  @override
  String get saveVideoLabel => 'Sauvegarder la vidéo';

  @override
  String get uploadErrorLabel => 'ERREUR DE TRANSFERT';

  @override
  String get giphyLabel => 'Giphy';

  @override
  String get shuffleLabel => 'Mélanger';

  @override
  String get sendLabel => 'Envoyer';

  @override
  String get withText => 'avec';

  @override
  String get inText => 'dans';

  @override
  String get youText => 'Vous';

  @override
  String galleryPaginationText({
    required int currentPage,
    required int totalPages,
  }) => '${currentPage + 1} de $totalPages';

  @override
  String get fileText => 'Fichier';

  @override
  String get replyToMessageLabel => 'Répondre au Message';

  @override
  String attachmentLimitExceedError(int limit) =>
      '''
Limite de pièces jointes dépassée : il n'est pas possible d'ajouter plus de $limit pièces jointes
  ''';

  @override
  String get viewLibrary => 'Voir la bibliothèque';

  @override
  String slowModeOnLabel(int cooldownTimeOut) => 'Mode lent, attendez ${cooldownTimeOut}s\u2026';

  @override
  String get commandUsernameLabel => '@username';

  @override
  String get downloadLabel => 'Télécharger';

  @override
  String toggleMuteUnmuteUserText({required bool isMuted}) {
    if (isMuted) {
      return "Réactiver l'utilisateur";
    } else {
      return 'Utilisateur muet';
    }
  }

  @override
  String toggleBlockUnblockUserText({required bool isBlocked}) {
    if (isBlocked) return "Débloquer l'utilisateur";
    return "Bloquer l'utilisateur";
  }

  @override
  String toggleMuteUnmuteGroupQuestion({required bool isMuted}) {
    if (isMuted) {
      return 'Voulez-vous vraiment réactiver le son de ce groupe ?';
    } else {
      return '¿Estás seguro de que quieres silenciar a este grupo?';
    }
  }

  @override
  String toggleMuteUnmuteUserQuestion({required bool isMuted}) {
    if (isMuted) {
      return 'Voulez-vous vraiment réactiver le son de cet utilisateur ?';
    } else {
      return 'Voulez-vous vraiment désactiver cet utilisateur ?';
    }
  }

  @override
  String toggleMuteUnmuteAction({required bool isMuted}) {
    if (isMuted) {
      return 'RÉACTIVER LE MUET';
    } else {
      return 'MUET';
    }
  }

  @override
  String toggleMuteUnmuteGroupText({required bool isMuted}) {
    if (isMuted) {
      return 'Activer le groupe';
    } else {
      return 'Groupe muet';
    }
  }

  @override
  String get linkDisabledDetails => "L'envoi de liens n'est pas autorisé dans cette conversation.";

  @override
  String get linkDisabledError => 'Les liens sont désactivés';

  @override
  String unreadMessagesSeparatorText() => 'Nouveaux messages';

  @override
  String unreadMessagesSeparatorLabel({required int count}) {
    return Intl.plural(
      count,
      one: '$count message non lu',
      other: '$count messages non lus',
      locale: localeName,
    );
  }

  @override
  String get enableFileAccessMessage =>
      "Veuillez autoriser l'accès aux fichiers afin de pouvoir les partager avec des amis.";

  @override
  String get allowFileAccessMessage => "Autoriser l'accès aux fichiers";

  @override
  String get markAsUnreadLabel => 'Marquer comme non lu';

  @override
  String unreadCountIndicatorLabel({required int unreadCount}) {
    return '$unreadCount non lus';
  }

  @override
  String get markUnreadError =>
      'Erreur lors de la marque du message comme non lu. Impossible de marquer'
      ' des messages non lus plus anciens que les 100 derniers messages'
      ' du canal.';

  @override
  String createPollLabel({bool isNew = false}) {
    if (isNew) return 'Créer un sondage';
    return 'Créer sondage';
  }

  @override
  String questionLabel({bool isPlural = false}) {
    if (isPlural) return 'Questions';
    return 'Question';
  }

  @override
  String get askAQuestionLabel => 'Poser une question';

  @override
  String? pollQuestionValidationError(int length, Range<int> range) {
    final (:min, :max) = range;

    // Check if the question is too short.
    if (min != null && length < min) {
      return 'La question doit comporter au moins $min caractères';
    }

    // Check if the question is too long.
    if (max != null && length > max) {
      return 'La question doit comporter au plus $max caractères';
    }

    return null;
  }

  @override
  String optionLabel({bool isPlural = false}) {
    if (isPlural) return 'Options';
    return 'Option';
  }

  @override
  String get pollOptionEmptyError => 'L’option ne peut pas être vide';

  @override
  String get pollOptionDuplicateError => 'C’est déjà une option';

  @override
  String get addAnOptionLabel => 'Ajouter une option';

  @override
  String get multipleAnswersLabel => 'Réponses multiples';

  @override
  String get maximumVotesPerPersonLabel => 'Nombre maximum de votes par personne';

  @override
  String? maxVotesPerPersonValidationError(int votes, Range<int> range) {
    final (:min, :max) = range;

    if (min != null && votes < min) {
      return 'Le décompte des votes doit être d’au moins $min';
    }

    if (max != null && votes > max) {
      return 'Le décompte des votes doit être d’au plus $max';
    }

    return null;
  }

  @override
  String get anonymousPollLabel => 'Sondage anonyme';

  @override
  String get pollOptionsLabel => 'Options du sondage';

  @override
  String get suggestAnOptionLabel => 'Suggérer une option';

  @override
  String get enterANewOptionLabel => 'Saisir une nouvelle option';

  @override
  String get addACommentLabel => 'Ajouter un commentaire';

  @override
  String get pollCommentsLabel => 'Commentaires du sondage';

  @override
  String get updateYourCommentLabel => 'Mettre à jour votre commentaire';

  @override
  String get enterYourCommentLabel => 'Entrez votre commentaire';

  @override
  String get endVoteConfirmationTitle => 'Êtes-vous sûr de vouloir terminer le vote?';

  @override
  String get endVoteConfirmationMessage =>
      'Voulez-vous terminer ce sondage maintenant ? Plus personne ne pourra voter dans ce sondage.';

  @override
  String get deletePollOptionLabel => "Supprimer l'option";

  @override
  String get deletePollOptionQuestion => 'Êtes-vous sûr de vouloir supprimer cette option ?';

  @override
  String get createLabel => 'Créer';

  @override
  String get endLabel => 'Terminer';

  @override
  String pollVotingModeLabel(PollVotingMode votingMode) {
    return votingMode.when(
      disabled: () => 'Vote terminé',
      unique: () => 'Sélectionner un',
      limited: (count) => "Sélectionner jusqu'à $count",
      all: () => 'Sélectionner un ou plusieurs',
    );
  }

  @override
  String seeAllOptionsLabel({int? count}) {
    if (count == null) return 'Voir toutes les options';
    return 'Voir toutes les $count options';
  }

  @override
  String get viewCommentsLabel => 'Voir les commentaires';

  @override
  String get viewResultsLabel => 'Voir les résultats';

  @override
  String get endVoteLabel => 'Terminer le vote';

  @override
  String get pollResultsLabel => 'Résultats du sondage';

  @override
  String get pollVotesLabel => 'Votes';

  @override
  String showAllVotesLabel({int? count}) {
    if (count == null) return 'Afficher tous les votes';
    return 'Afficher tous les $count votes';
  }

  @override
  String get viewAllLabel => 'Voir tout';

  @override
  String voteCountLabel({int? count}) => switch (count) {
    null || < 1 => '0 vote',
    1 => '1 vote',
    _ => '$count votes',
  };

  @override
  String totalVoteCountLabel({int? count}) => switch (count) {
    null || < 1 => '0 vote au total',
    1 => '1 vote au total',
    _ => '$count votes au total',
  };

  @override
  String get noPollVotesLabel => "Il n'y a pas de votes de sondage actuellement";

  @override
  String get loadingPollVotesError => 'Erreur de chargement des votes du sondage';

  @override
  String get repliedToLabel => 'répondu à:';

  @override
  String newThreadsLabel({required int count}) {
    if (count == 1) return '1 Nouveau fil';
    return '$count Nouveaux fils';
  }

  @override
  String get loadingLabel => 'Chargement...';

  @override
  String get slideToCancelLabel => 'Glissez pour annuler';

  @override
  String get holdToRecordLabel => 'Maintenez pour enregistrer, relâchez pour envoyer';

  @override
  String get sendAnywayLabel => 'Envoyer quand même';

  @override
  String get moderatedMessageBlockedText => 'Message bloqué par les politiques de modération';

  @override
  String get moderationReviewModalTitle => 'Êtes-vous sûr ?';

  @override
  String get moderationReviewModalDescription =>
      '''Réfléchissez à la façon dont votre commentaire pourrait affecter les autres et assurez-vous de respecter nos directives communautaires.''';

  @override
  String get emptyMessagePreviewText => '';

  @override
  String get voiceRecordingText => 'Enregistrement vocal';

  @override
  String get audioAttachmentText => 'Audio';

  @override
  String get imageAttachmentText => 'Image';

  @override
  String get videoAttachmentText => 'Vidéo';

  @override
  String get fileAttachmentText => 'Fichier';

  @override
  String get linkAttachmentText => 'Lien';

  @override
  String filesAttachmentCountText(int count) => count == 1 ? 'Fichier' : '$count fichiers';

  @override
  String photosAttachmentCountText(int count) => count == 1 ? 'Photo' : '$count photos';

  @override
  String videosAttachmentCountText(int count) => count == 1 ? 'Vidéo' : '$count vidéos';

  @override
  String get pollYouVotedText => 'Vous avez voté';

  @override
  String pollSomeoneVotedText(String username) => '$username a voté';

  @override
  String get pollYouCreatedText => 'Vous avez créé';

  @override
  String pollSomeoneCreatedText(String username) => '$username a créé';

  @override
  String get draftLabel => 'Brouillon';

  @override
  String locationLabel({bool isLive = false}) {
    if (isLive) return 'Position en direct';
    return 'Position';
  }

  @override
  String get noConversationsYetText => 'Pas encore de conversations';

  @override
  String get replyToStartThreadText => 'Répondez à un message pour démarrer un fil';

  @override
  String get sendMessageToStartConversationText => 'Envoyez un message pour démarrer la conversation';

  @override
  String get savedForLaterLabel => 'Enregistré pour plus tard';

  @override
  String get repliedToThreadAnnotationLabel => 'A répondu à un fil';

  @override
  String get alsoSentInChannelAnnotationLabel => 'Également envoyé dans le canal';

  @override
  String get viewLabel => 'Voir';

  @override
  String get reminderSetLabel => 'Rappel défini';

  @override
  String reminderAtText(String time) => "Aujourd'hui à $time";

  @override
  String get translatedLabel => 'Traduit';

  @override
  String get originalLabel => 'Original';

  @override
  String get showOriginalLabel => "Afficher l'original";

  @override
  String get showTranslationLabel => 'Afficher la traduction';

  @override
  String translatedFromLanguageText(String languageCode) => 'Traduit de ${_languageNameFr(languageCode)}';

  @override
  String get transcriptLabel => 'Transcription';

  @override
  String get transcribeLabel => 'Transcrire';

  @override
  String get transcribingLabel => 'Transcription en cours…';

  @override
  String get noSpeechDetectedLabel => 'Aucune parole détectée';

  @override
  String get transcriptUnavailableLabel => 'Transcription indisponible';

  @override
  String get viewFullTranscriptLabel => 'Voir la transcription complète';

  @override
  String transcribedInLanguagesText(List<String> languageCodes) {
    return 'Transcrit en ${languageCodes.map(_languageNameFr).join(', ')}';
  }

  @override
  String get transcribeVoiceMessageError => 'Impossible de transcrire le message vocal';

  @override
  String get unifiedSearchPeopleLabel => 'Personnes';

  @override
  String get unifiedSearchChannelsLabel => 'Canaux';

  @override
  String get unifiedSearchMessagesLabel => 'Messages';

  @override
  String get unifiedSearchSeeAllLabel => 'Voir tout';

  @override
  String get unifiedSearchEmptyQueryText => 'Commencez à taper pour rechercher';

  @override
  String unifiedSearchNoResultsTitle(String query) => 'Aucun résultat pour «\u00A0$query\u00A0»';

  @override
  String get unifiedSearchNoResultsDescription => "Vérifiez l'orthographe ou essayez un autre nom.";

  @override
  String get unifiedSearchFailedTitle => 'Impossible de charger les résultats';

  @override
  String get unifiedSearchFailedDescription => 'Une erreur est survenue. Veuillez réessayer.';

  @override
  String get unifiedSearchPeopleFailedTitle => 'Impossible de charger les personnes';

  @override
  String get unifiedSearchChannelsFailedTitle => 'Impossible de charger les canaux';

  @override
  String get unifiedSearchMessagesFailedTitle => 'Impossible de charger les messages';

  @override
  String get unifiedSearchSectionFailedDescription => 'Vos autres résultats sont toujours disponibles.';

  @override
  String get directMessageLabel => 'Message direct';

  @override
  String unifiedSearchQueryLimitText(int maxLength) => "Les recherches peuvent contenir jusqu'à $maxLength caractères";

  @override
  String unifiedSearchResultsForText(String query) => 'Résultats pour «\u00A0$query\u00A0»';

  @override
  String get createPollPromptLabel => 'Créez un sondage et laissez tout le monde voter !';

  @override
  String get takePhotoAndShareLabel => 'Prendre une photo et partager';

  @override
  String get takeVideoAndShareLabel => 'Prendre une vidéo et partager';

  @override
  String get openCameraLabel => 'Ouvrir la caméra';

  @override
  String get selectFilesToShareLabel => 'Sélectionnez des fichiers à partager';

  @override
  String get openFilesLabel => 'Ouvrir des fichiers';

  @override
  String get unsupportedAttachmentLabel => 'Pièce jointe non prise en charge';

  @override
  String get confirmLabel => 'CONFIRMER';

  @override
  String get emptyReactionsText => 'Pas encore de réactions';

  @override
  String get loadingReactionsError => 'Erreur lors du chargement des réactions';

  @override
  String get tapToRemoveReactionLabel => 'Appuyer pour supprimer';

  @override
  String reactionsCountText(int count) => '$count Réactions';

  @override
  String get justNowLabel => "À l'instant";

  @override
  String replyToUserLabel(String userName) => 'Répondre à $userName';

  @override
  String get multipleAnswersDescription => "Sélectionner plus d'une option";

  @override
  String maximumVotesPerPersonDescription([Range<int>? range]) {
    final (:min, :max) = range ?? (min: 2, max: 10);
    return 'Choisir entre $min et $max options';
  }

  @override
  String get anonymousPollDescription => 'Masquer qui a voté';

  @override
  String get suggestAnOptionDescription => 'Laisser les autres ajouter des options';

  @override
  String get addACommentDescription => "Permettre aux autres d'ajouter des commentaires";

  @override
  String get notifyChannelText => 'Notifier tout le monde dans ce canal';

  @override
  String get notifyHereText => 'Notifier tous les membres en ligne de ce canal';

  @override
  String notifyRoleText(String role) => 'Notifier tous les membres $role';

  @override
  String scheduledMessageSendAtText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final localScheduledAt = scheduledAt.toLocal();
    final date = DateFormat.MMMEd(localeName).format(localScheduledAt);
    final time = _formatTime(localScheduledAt, use24HourFormat: use24HourFormat);
    return 'Envoi le $date à $time';
  }

  @override
  String scheduledMessageScheduledForText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final localScheduledAt = scheduledAt.toLocal();
    final date = DateFormat.MMMEd(localeName).format(localScheduledAt);
    final time = _formatTime(localScheduledAt, use24HourFormat: use24HourFormat);
    return 'Programmé pour le $date à $time';
  }

  @override
  String get scheduledMessageSendingLabel => 'Envoi en cours…';

  @override
  String get scheduledMessageUploadingLabel => 'Téléversement en cours…';

  @override
  String get scheduledMessageAttachmentUploadFailedText => "Impossible d'envoyer la pièce jointe.";

  @override
  String get scheduledThreadReplyPrefixText => 'Réponse dans le fil :';

  @override
  String scheduledQuoteReplyPrefixText({String? name}) {
    if (name == null) return 'Réponse :';
    return 'Réponse à $name :';
  }

  @override
  String scheduledMessageFailureText({
    ScheduledMessageFailure? failure,
    bool isQuoteDeleted = false,
  }) {
    return switch (failure) {
      ScheduledMessageUpdatingFailed() =>
        "La modification n'a pas été enregistrée. La version précédente reste programmée.",
      ScheduledMessageSchedulingFailed() => 'Impossible de programmer.',
      ScheduledMessageSendingFailed(reason: .internalError) => 'Une erreur est survenue. Réessayez',
      ScheduledMessageSendingFailed(reason: .channelDeleted) => 'Ce canal a été supprimé',
      ScheduledMessageSendingFailed(reason: .userDeleted) => 'Votre compte a été supprimé',
      ScheduledMessageSendingFailed(reason: .channelFrozen) => 'Ce canal est gelé',
      ScheduledMessageSendingFailed(reason: .banned) => 'Vous ne pouvez pas envoyer de messages dans ce canal',
      ScheduledMessageSendingFailed(reason: .noPermission) => "Vous n'êtes plus autorisé à publier ici",
      ScheduledMessageSendingFailed(reason: .moderationBlocked) => 'Bloqué par la modération',
      ScheduledMessageSendingFailed(reason: .hookRejected) => "Refusé par l'application",
      ScheduledMessageSendingFailed(reason: .expired) => 'Non envoyé : le service a été retardé',
      ScheduledMessageSendingFailed(reason: .pendingNotSupported) =>
        'Ce canal nécessite désormais une approbation. Programmez-le à nouveau.',
      ScheduledMessageSendingFailed(reason: .invalidMessage) when isQuoteDeleted =>
        'Le message cité a été supprimé. Modifiez-le pour retirer la citation.',
      ScheduledMessageSendingFailed(reason: .invalidMessage) =>
        "Le message ne respecte plus les limites de l'application. Modifiez-le.",
      _ => 'Une erreur est survenue. Réessayez',
    };
  }

  @override
  String get noScheduledMessagesText => 'Aucun message programmé';

  @override
  String get loadingScheduledMessagesError => 'Impossible de charger les messages programmés';

  @override
  String get editAndRescheduleLabel => 'Modifier et reprogrammer';

  @override
  String get rescheduleLabel => 'Reprogrammer';

  @override
  String get sendNowLabel => 'Envoyer maintenant';

  @override
  String get scheduleMessageLabel => 'Programmer le message';

  @override
  String get rescheduleMessageLabel => 'Reprogrammer le message';

  @override
  String get customTimeLabel => 'Heure personnalisée';

  @override
  String scheduleTomorrowText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final time = _formatTime(scheduledAt.toLocal(), use24HourFormat: use24HourFormat);
    return 'Demain à $time';
  }

  @override
  String scheduleWeekdayText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final local = scheduledAt.toLocal();
    final weekday = toBeginningOfSentenceCase(DateFormat.EEEE(localeName).format(local), localeName);
    final time = _formatTime(local, use24HourFormat: use24HourFormat);
    return '$weekday à $time';
  }

  @override
  String messageToLabel({required String channelName}) => 'Message à $channelName';

  @override
  String get dateLabel => 'Date';

  @override
  String get timeLabel => 'Heure';

  @override
  String get scheduleLabel => 'Programmer';

  @override
  String sentInYourTimeZoneText({required String timeZone}) => 'Envoyé dans votre fuseau horaire ($timeZone)';

  @override
  String scheduleTooSoonError({required Duration minLeadTime}) {
    final minutes = minLeadTime.inMinutes;
    return Intl.plural(
      minutes,
      one: 'Choisissez une heure dans au moins $minutes minute',
      other: 'Choisissez une heure dans au moins $minutes minutes',
      locale: localeName,
    );
  }

  @override
  String get rescheduleTooSoonError =>
      'Choisissez une heure plus tardive. Une modification ne peut pas envoyer un message immédiatement.';

  @override
  String get scheduleTooFarError => "C'est plus loin que ce que l'application permet";

  @override
  String scheduleLimitReachedLabel({required int limit}) => 'Limite atteinte ($limit max.)';

  @override
  String scheduleUserLimitReachedError({required int limit}) =>
      'Vous avez atteint votre limite de $limit messages programmés.';

  @override
  String get scheduleMessageError => 'Impossible de programmer le message. Réessayez';

  @override
  String get scheduleCommandRefusedError =>
      'Les commandes ne peuvent pas être programmées. Supprimez la commande / pour continuer.';

  @override
  String get scheduleQuotedMessageDeletedError => 'Le message cité a été supprimé';

  @override
  String get scheduleMessageRefusedError => 'Ce message ne peut pas être programmé';

  @override
  String scheduledMessagesCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count message programmé',
      other: '$count messages programmés',
      locale: localeName,
    );
  }

  @override
  String scheduledRepliesCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count réponse programmée',
      other: '$count réponses programmées',
      locale: localeName,
    );
  }

  @override
  String scheduledMessagesFailedCountText({required int count}) {
    return Intl.plural(
      count,
      one: "$count échec d'envoi",
      other: "$count échecs d'envoi",
      locale: localeName,
    );
  }

  @override
  String scheduledMessagesLimitText({required int count, required int limit}) {
    return '$count sur $limit messages programmés';
  }
}

class _AccessibilityTranslationsFr extends AccessibilityTranslations {
  const _AccessibilityTranslationsFr({super.localeName = 'fr'});

  @override
  String get sendMessageTooltip => 'Envoyer le message';

  @override
  String get saveEditTooltip => 'Enregistrer la modification';

  @override
  String get sendCommandTooltip => 'Envoyer la commande';

  @override
  String slowModeTooltip({required int seconds}) {
    if (seconds == 1) return 'Mode lent : 1 seconde';
    return 'Mode lent : $seconds secondes';
  }

  @override
  String get recordVoiceRecordingLabel => 'Enregistrer un message vocal';

  @override
  String get scheduleMessageHint => 'Programmer le message';

  @override
  String get cancelRecordingTooltip => "Annuler l'enregistrement";

  @override
  String get stopRecordingTooltip => "Arrêter l'enregistrement";

  @override
  String get pauseRecordingTooltip => "Mettre en pause l'enregistrement";

  @override
  String get resumeRecordingTooltip => "Reprendre l'enregistrement";

  @override
  String get sendRecordingTooltip => "Envoyer l'enregistrement";

  @override
  String recordingDurationLabel({required Duration duration}) => "Durée d'enregistrement, ${formatDuration(duration)}";

  @override
  String voiceRecordingPreviewPlayLabel({required Duration duration}) =>
      "Lire l'enregistrement vocal, ${formatDuration(duration)}";

  @override
  String voiceRecordingPreviewPauseLabel({required Duration duration}) =>
      "Mettre en pause l'enregistrement vocal, ${formatDuration(duration)}";

  @override
  String get attachmentPickerTooltip => 'Basculer le sélecteur de pièces jointes';

  @override
  String get attachmentPickerOpenHint => 'toucher deux fois pour ouvrir le sélecteur de pièces jointes';

  @override
  String get attachmentPickerCloseHint => 'toucher deux fois pour fermer le sélecteur de pièces jointes';

  @override
  String get attachmentPickerOpenTapHint => 'ouvrir le sélecteur de pièces jointes';

  @override
  String get attachmentPickerCloseTapHint => 'fermer le sélecteur de pièces jointes';

  @override
  String get attachmentPickerOpenedAnnouncement => 'Sélecteur de pièces jointes ouvert';

  @override
  String get attachmentPickerClosedAnnouncement => 'Sélecteur de pièces jointes fermé';

  @override
  String voiceRecordingAttachmentLabel({Duration? duration}) {
    if (duration == null) return 'Message vocal';
    return 'Message vocal, ${formatDuration(duration)}';
  }

  @override
  String videoAttachmentLabel({String? title}) {
    if (title == null || title.isEmpty) return 'Vidéo';
    return 'Vidéo, $title';
  }

  @override
  String get gifAttachmentLabel => 'GIF';

  @override
  String imageAttachmentLabel({String? title}) {
    if (title == null || title.isEmpty) return 'Photo';
    return 'Photo, $title';
  }

  @override
  String attachmentPositionLabel({required int index, required int total}) => '$index sur $total';

  @override
  String get outgoingReplyToOwnMessageLabel => 'Vous avez répondu à votre propre message';

  @override
  String outgoingReplyToMessageLabel({required String authorName}) => 'Vous avez répondu au message de $authorName';

  @override
  String incomingReplyToOwnMessageLabel({required String replierName}) => '$replierName a répondu à votre message';

  @override
  String incomingReplyToMessageLabel({required String replierName, required String authorName}) =>
      '$replierName a répondu au message de $authorName';

  @override
  String get voiceRecordingPlayTooltip => 'Lire';

  @override
  String get voiceRecordingPauseTooltip => 'Pause';

  @override
  String get voiceRecordingLoadingTooltip => 'Chargement';

  @override
  String get channelInfoLabel => 'Informations sur le canal';

  @override
  String get messageActionsLabel => 'Actions du message';

  @override
  String scheduledMessageSendAtLabel({required DateTime scheduledAt}) {
    final date = formatDateTime(scheduledAt.toLocal());
    return 'Programmé pour le $date';
  }

  @override
  String galleryImageLabel({DateTime? createdAt}) {
    if (createdAt == null) return 'Photo';
    return 'Photo, ${formatDateTime(createdAt)}';
  }

  @override
  String galleryVideoLabel({
    DateTime? createdAt,
    Duration? duration,
  }) {
    final parts = <String>[
      'Vidéo',
      if (duration != null) formatDuration(duration),
      if (createdAt != null) formatDateTime(createdAt),
    ];
    return parts.join(', ');
  }

  @override
  String get selectMediaTapHint => 'sélectionner';

  @override
  String get deselectMediaTapHint => 'désélectionner';

  @override
  String get outgoingMessagePreviewLabel => 'Vous';

  @override
  String incomingMessagePreviewLabel({String? senderName}) {
    return senderName ?? 'Message';
  }

  @override
  String outgoingMessageLabel({required String body}) => 'Vous avez dit, $body';

  @override
  String incomingMessageLabel({required String senderName, required String body}) => '$senderName a dit, $body';

  @override
  String outgoingDeletedMessageLabel({required String body}) => 'Vous, $body';

  @override
  String incomingDeletedMessageLabel({required String senderName, required String body}) => '$senderName, $body';

  @override
  String get pollPreviewLabel => 'Sondage';

  @override
  String get draftPreviewLabel => 'Brouillon';

  @override
  String get messageSendingStatusLabel => "En cours d'envoi";

  @override
  String get messageSentStatusLabel => 'Envoyé';

  @override
  String get messageDeliveredStatusLabel => 'Distribué';

  @override
  String get messageReadStatusLabel => 'Lu';

  @override
  String get messageFailedStatusLabel => "Échec de l'envoi du message";

  @override
  String unreadMessagesLabel({required int count}) {
    return Intl.plural(
      count,
      one: '$count message non lu',
      other: '$count messages non lus',
      locale: localeName,
    );
  }

  @override
  String get channelGroupLabel => 'Groupe';

  @override
  String unifiedSearchSeeAllLabel({required String section}) => 'Voir tout : $section';

  @override
  String get systemMessagePreviewLabel => 'Système';

  @override
  String get channelMutedLabel => 'en sourdine';

  @override
  String get channelPinnedLabel => 'épinglé';

  @override
  String get channelMarkedUnreadLabel => 'marqué comme non lu';

  @override
  String get savePollTooltip => 'Enregistrer le sondage';

  @override
  String removePollOptionTooltip({String? optionText}) {
    final trimmed = optionText?.trim();
    if (trimmed == null || trimmed.isEmpty) return "Supprimer l'option";
    return "Supprimer l'option $trimmed";
  }

  @override
  String get recordingStartedAnnouncement =>
      'Enregistrement commencé. Glissez vers la gauche pour annuler. Glissez vers le haut pour verrouiller.';

  @override
  String get recordingLockedAnnouncement => 'Enregistrement verrouillé';

  @override
  String get recordingStoppedAnnouncement => 'Enregistrement arrêté';

  @override
  String get recordingPausedAnnouncement => 'Enregistrement en pause';

  @override
  String get recordingResumedAnnouncement => 'Enregistrement repris';

  @override
  String get recordingCancelledAnnouncement => 'Enregistrement annulé';

  @override
  String get recordingCompletedAnnouncement => 'Enregistrement terminé';

  @override
  String get imageAttachmentAddedAnnouncement => 'Photo ajoutée';

  @override
  String get imageAttachmentRemovedAnnouncement => 'Photo supprimée';

  @override
  String get videoAttachmentAddedAnnouncement => 'Vidéo ajoutée';

  @override
  String get videoAttachmentRemovedAnnouncement => 'Vidéo supprimée';

  @override
  String get gifAttachmentAddedAnnouncement => 'GIF ajouté';

  @override
  String get gifAttachmentRemovedAnnouncement => 'GIF supprimé';

  @override
  String get fileAttachmentAddedAnnouncement => 'Fichier ajouté';

  @override
  String get fileAttachmentRemovedAnnouncement => 'Fichier supprimé';

  @override
  String get voiceRecordingAttachmentAddedAnnouncement => 'Message vocal ajouté';

  @override
  String get voiceRecordingAttachmentRemovedAnnouncement => 'Message vocal supprimé';

  @override
  String get attachmentAddedAnnouncement => 'Pièce jointe ajoutée';

  @override
  String get attachmentRemovedAnnouncement => 'Pièce jointe supprimée';

  @override
  String attachmentsAddedAnnouncement({required int count}) {
    return Intl.plural(
      count,
      one: '$count pièce jointe ajoutée',
      other: '$count pièces jointes ajoutées',
      locale: localeName,
    );
  }

  @override
  String attachmentsRemovedAnnouncement({required int count}) {
    return Intl.plural(
      count,
      one: '$count pièce jointe supprimée',
      other: '$count pièces jointes supprimées',
      locale: localeName,
    );
  }

  @override
  String formatRecentDateTime(DateTime date) {
    if (date.isWithinLastMinute) return "À l'instant";

    final localDate = date.toLocal();
    final jiffyDate = Jiffy.parseFromDateTime(localDate);
    final time = jiffyDate.jm;

    if (localDate.isToday) return "Aujourd'hui à $time";
    if (localDate.isYesterday) return 'Hier à $time';
    if (localDate.isWithinLastWeek) return '${jiffyDate.EEEE} à $time';
    if (localDate.isInSameYear) {
      return '${jiffyDate.format(pattern: 'd MMM')} à $time';
    }
    return '${jiffyDate.format(pattern: 'd MMM yyyy')} à $time';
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
      if (hours > 0) Intl.plural(hours, one: '$hours heure', other: '$hours heures', locale: localeName),
      if (minutes > 0) Intl.plural(minutes, one: '$minutes minute', other: '$minutes minutes', locale: localeName),
      if (seconds > 0 || (hours == 0 && minutes == 0))
        Intl.plural(seconds, one: '$seconds seconde', other: '$seconds secondes', locale: localeName),
    ];
    return parts.join(', ');
  }
}

// Display name for a language code, such as `es`. Falls back to the
// uppercased code itself for anything unrecognized.
String _languageNameFr(String code) => _languageNamesFr[code] ?? code.toUpperCase();

const _languageNamesFr = <String, String>{
  'af': 'Afrikaans',
  'sq': 'Albanais',
  'am': 'Amharique',
  'ar': 'Arabe',
  'hy': 'Arménien',
  'as': 'Assamais',
  'az': 'Azerbaïdjanais',
  'ba': 'Bachkir',
  'eu': 'Basque',
  'be': 'Biélorusse',
  'bn': 'Bengali',
  'bs': 'Bosnien',
  'br': 'Breton',
  'bg': 'Bulgare',
  'my': 'Birman',
  'yue': 'Cantonais',
  'ca': 'Catalan',
  'zh': 'Chinois (simplifié)',
  'zh-TW': 'Chinois (traditionnel)',
  'hr': 'Croate',
  'cs': 'Tchèque',
  'da': 'Danois',
  'fa-AF': 'Dari',
  'nl': 'Néerlandais',
  'en': 'Anglais',
  'et': 'Estonien',
  'fo': 'Féroïen',
  'fi': 'Finnois',
  'fr': 'Français',
  'fr-CA': 'Français (Canada)',
  'gl': 'Galicien',
  'ka': 'Géorgien',
  'de': 'Allemand',
  'el': 'Grec',
  'gu': 'Goudjarati',
  'ht': 'Créole haïtien',
  'ha': 'Haoussa',
  'haw': 'Hawaïen',
  'he': 'Hébreu',
  'hi': 'Hindi',
  'hu': 'Hongrois',
  'is': 'Islandais',
  'id': 'Indonésien',
  'it': 'Italien',
  'ja': 'Japonais',
  'jw': 'Javanais',
  'jv': 'Javanais',
  'kn': 'Kannada',
  'kk': 'Kazakh',
  'km': 'Khmer',
  'ko': 'Coréen',
  'lo': 'Lao',
  'la': 'Latin',
  'lv': 'Letton',
  'ln': 'Lingala',
  'lt': 'Lituanien',
  'lb': 'Luxembourgeois',
  'mk': 'Macédonien',
  'mg': 'Malgache',
  'ms': 'Malais',
  'ml': 'Malayalam',
  'mt': 'Maltais',
  'mi': 'Maori',
  'mr': 'Marathi',
  'mn': 'Mongol',
  'ne': 'Népalais',
  'no': 'Norvégien',
  'nn': 'Norvégien nynorsk',
  'oc': 'Occitan',
  'ps': 'Pachto',
  'fa': 'Persan',
  'pl': 'Polonais',
  'pt': 'Portugais',
  'pa': 'Pendjabi',
  'ro': 'Roumain',
  'ru': 'Russe',
  'sa': 'Sanskrit',
  'sr': 'Serbe',
  'sn': 'Shona',
  'sd': 'Sindhi',
  'si': 'Cingalais',
  'sk': 'Slovaque',
  'sl': 'Slovène',
  'so': 'Somali',
  'es': 'Espagnol',
  'es-MX': 'Espagnol (Mexique)',
  'su': 'Soundanais',
  'sw': 'Swahili',
  'sv': 'Suédois',
  'tl': 'Tagalog',
  'tg': 'Tadjik',
  'ta': 'Tamoul',
  'tt': 'Tatar',
  'te': 'Télougou',
  'th': 'Thaï',
  'bo': 'Tibétain',
  'tr': 'Turc',
  'tk': 'Turkmène',
  'uk': 'Ukrainien',
  'ur': 'Ourdou',
  'uz': 'Ouzbek',
  'vi': 'Vietnamien',
  'cy': 'Gallois',
  'yi': 'Yiddish',
  'yo': 'Yoruba',
};

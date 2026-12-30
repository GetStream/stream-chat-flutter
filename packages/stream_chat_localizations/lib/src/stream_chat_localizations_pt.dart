// ignore_for_file: lines_longer_than_80_chars

part of 'stream_chat_localizations.dart';

/// The translations for Portuguese (`pt`).
class StreamChatLocalizationsPt extends GlobalStreamChatLocalizations {
  /// Create an instance of the translation bundle for Portuguese.
  const StreamChatLocalizationsPt({super.localeName = 'pt'});

  @override
  AccessibilityTranslations get accessibility => _AccessibilityTranslationsPt(localeName: localeName);

  @override
  String get launchUrlError => 'O URL não pôde ser aberto';

  @override
  String get loadingUsersError => 'Erro de carregamento do usuário';

  @override
  String get noUsersLabel => 'Nenhum usuário atualmente';

  @override
  String get noPhotoOrVideoLabel => 'Não há fotos ou vídeos';

  @override
  String get retryLabel => 'Tente novamente';

  @override
  String get userLastOnlineText => 'Última vez on-line';

  @override
  String get userOnlineText => 'Online';

  @override
  String userTypingText(Iterable<User> users) {
    if (users.isEmpty) return '';
    final first = users.first;
    if (users.length == 1) {
      return '${first.nameOrId} está digitando';
    }
    return '${first.nameOrId} e ${users.length - 1} estão digitando';
  }

  @override
  String get threadReplyLabel => 'Responder na conversa';

  @override
  String get threadLabel => 'Conversa';

  @override
  String get onlyVisibleToYouText => 'Visível apenas para você';

  @override
  String threadReplyCountText(int count) {
    return Intl.plural(
      count,
      zero: '$count respostas na conversa',
      one: '$count resposta na conversa',
      other: '$count respostas na conversa',
      locale: localeName,
    );
  }

  @override
  String attachmentsUploadProgressText({
    required int completed,
    required int total,
  }) => 'Enviados $completed de $total ...';

  @override
  String pinnedByUserText({
    required User pinnedBy,
    required User currentUser,
  }) {
    final pinnedByCurrentUser = currentUser.id == pinnedBy.id;
    if (pinnedByCurrentUser) return 'Definido por você';
    return 'Definido por ${pinnedBy.nameOrId}';
  }

  @override
  String get emptyMessagesText => 'Ainda não há mensagens';

  @override
  String get genericErrorText => 'Ocorreu um problema';

  @override
  String get loadingMessagesError => 'Ocorreu um problema ao carregar a mensagem';

  @override
  String resultCountText(int count) {
    return Intl.plural(
      count,
      zero: '$count resultados',
      one: '$count resultado',
      other: '$count resultados',
      locale: localeName,
    );
  }

  @override
  String get messageDeletedText => 'Esta mensagem foi excluída.';

  @override
  String get messageDeletedLabel => 'Mensagem excluída';

  @override
  String get systemMessageLabel => 'Mensagem do sistema';

  @override
  String get editedMessageLabel => 'Editada';

  @override
  String get messagePlayedLabel => 'Reproduzido';

  @override
  String messagePlayedByLabel(int count) => 'Reproduzido por ${count > 99 ? '99+' : count}';

  @override
  String get messageReactionsLabel => 'Reações às mensagens';

  @override
  String get emptyChatMessagesText => 'Ainda não há mensagens aqui...';

  @override
  String threadSeparatorText(int replyCount) {
    return Intl.plural(
      replyCount,
      zero: '$replyCount respostas',
      one: '$replyCount resposta',
      other: '$replyCount respostas',
      locale: localeName,
    );
  }

  @override
  String get connectedLabel => 'Conectado';

  @override
  String get disconnectedLabel => 'Desconectado';

  @override
  String get reconnectingLabel => 'Reconectando...';

  @override
  String get alsoSendAsDirectMessageLabel => 'Enviar também como mensagem direta';

  @override
  String get addACommentOrSendLabel => 'Adicionar um comnetário ou enviar';

  @override
  String get searchGifLabel => 'Pesquisar GIFs';

  @override
  String get writeAMessageLabel => 'Enviar uma mensagem';

  @override
  String get instantCommandsLabel => 'Comandos instantâneos';

  @override
  String get commandUnavailableWhileEditingError => 'Not available while editing';

  @override
  String get commandUnavailableWhileQuotingError => 'Not available while replying';

  @override
  String get commandUnavailableError => 'Command not available';

  @override
  String fileTooLargeAfterCompressionError(double limitInMB) =>
      'O arquivo é muito grande para carregamento. '
      'O tamanho máximo do arquivo é de $limitInMB MB. '
      'Tentamos comprimi-lo, mas não foi suficiente.';

  @override
  String fileTooLargeError(double limitInMB) =>
      'O arquivo é muito grande para carregamento. '
      'O tamanho máximo dos arquivos é de $limitInMB MB.';

  @override
  String fileTypeNotSupportedError(String? extension) {
    if (extension != null) return "Os arquivos '.$extension' não são suportados para upload.";
    return 'Este tipo de arquivo não é suportado para upload.';
  }

  @override
  String get couldNotReadBytesFromFileError => 'Não foi possível ler os bytes do arquivo.';

  @override
  String get addAFileLabel => 'Adicionar um arquivo';

  @override
  String get photoFromCameraLabel => 'Foto da câmera';

  @override
  String get uploadAFileLabel => 'Transferir um arquivo';

  @override
  String get uploadAPhotoLabel => 'Carregar uma foto';

  @override
  String get uploadAVideoLabel => 'Carregar um vídeo';

  @override
  String get videoFromCameraLabel => 'Vídeo da câmera';

  @override
  String get okLabel => 'OK';

  @override
  String get somethingWentWrongError => 'Algo deu errado';

  @override
  String get connectionErrorTitle => 'Sem conexão com a Internet';

  @override
  String get connectionErrorDescription => 'Verifique sua conexão com a Internet';

  @override
  String get slowConnectionErrorTitle => 'Conexão com a Internet lenta';

  @override
  String get slowConnectionErrorDescription => 'Parece haver um problema com sua conexão com a Internet';

  @override
  String get genericErrorTitle => 'Erro';

  @override
  String get genericErrorDescription => 'Ops, algo deu errado';

  @override
  String get addMoreFilesLabel => 'Adicionar mais';

  @override
  String get enablePhotoAndVideoAccessMessage =>
      'Por favor, permita o acesso às suas fotos e vídeos para que possa compartilhar com sua rede.';

  @override
  String get allowGalleryAccessMessage => 'Permitir acesso à sua galeria';

  @override
  String get flagMessageLabel => 'Denunciar mensagem';

  @override
  String get flagMessageQuestion => 'Gostaria de enviar esta mensagem ao moderador para maior investigação?';

  @override
  String get flagLabel => 'Denunciar';

  @override
  String get cancelLabel => 'Cancelar';

  @override
  String get flagMessageSuccessfulLabel => 'Mensagem denunciada';

  @override
  String get flagMessageSuccessfulText => 'Esta mensagem foi enviada a um moderador.';

  @override
  String get deleteLabel => 'Apagar';

  @override
  String get deleteMessageLabel => 'Apagar mensagem';

  @override
  String get deleteMessageQuestion => 'Você tem certeza que deseja apagar essa mensagem permanentemente?';

  @override
  String get operationCouldNotBeCompletedText => 'A operação não pode ser completada.';

  @override
  String get replyLabel => 'Resposta';

  @override
  String togglePinUnpinText({required bool pinned}) {
    if (pinned) return 'Desafixar na conversa';
    return 'Fixar na conversa';
  }

  @override
  String toggleDeleteRetryDeleteMessageText({required bool isDeleteFailed}) {
    if (isDeleteFailed) return 'Repetir apagar mensagem';
    return 'Apagar mensagem';
  }

  @override
  String get copyMessageLabel => 'Copiar mensagem';

  @override
  String get editMessageLabel => 'Editar mensagem';

  @override
  String toggleResendOrResendEditedMessage({required bool isUpdateFailed}) {
    if (isUpdateFailed) return 'Reenviar mensagem alterada';
    return 'Reenviar';
  }

  @override
  String get photosLabel => 'Fotos';

  @override
  String get photosAndVideosLabel => 'Fotos e vídeos';

  String _getDay(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);

    final date = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (date == today) {
      return 'Hoje';
    } else if (date == yesterday) {
      return 'Ontem';
    } else {
      return 'o ${Jiffy.parseFromDateTime(date).MMMd}';
    }
  }

  @override
  String sentAtText({required DateTime date, required DateTime time}) {
    final atTime = Jiffy.parseFromDateTime(time.toLocal());
    return 'Enviado ${_getDay(date)} às ${atTime.jm}';
  }

  @override
  String get todayLabel => 'Hoje';

  @override
  String get yesterdayLabel => 'Ontem';

  @override
  String get channelIsMutedText => 'O canal está silenciado';

  @override
  String get noTitleText => 'Sem título';

  @override
  String get letsStartChattingLabel => 'Vamos começar a conversar!';

  @override
  String get sendingFirstMessageLabel => 'Que tal enviar sua primeira mensagem a um amigo?';

  @override
  String get startAChatLabel => 'Iniciar uma conversa';

  @override
  String get loadingChannelsError => 'Erro ao carregar os canais';

  @override
  String get deleteConversationLabel => 'Apagar a conversa';

  @override
  String get deleteConversationQuestion => 'Tem certeza que deseja apagar essa conversa?';

  @override
  String get streamChatLabel => 'Conversas';

  @override
  String get searchingForNetworkText => 'Pesquisando rede';

  @override
  String get offlineLabel => 'Sem conexão...';

  @override
  String get tryAgainLabel => 'Tente novamente';

  @override
  String membersCountText(int count) {
    return Intl.plural(
      count,
      zero: '$count membros',
      one: '$count membro',
      other: '$count membros',
      locale: localeName,
    );
  }

  @override
  String watchersCountText(int count) {
    if (count == 1) return '1 online';
    return '$count online';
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
  String get viewInfoLabel => 'Ver informação';

  @override
  String get leaveGroupLabel => 'Sair do grupo';

  @override
  String get leaveLabel => 'SAIR';

  @override
  String get leaveConversationLabel => 'Sair da conversa';

  @override
  String get leaveConversationQuestion => 'Tem certeza que deseja sair dessa conversa?';

  @override
  String get showInChatLabel => 'Mostrar no chat';

  @override
  String get saveImageLabel => 'Salvar imagem';

  @override
  String get saveVideoLabel => 'Salvar vídeo';

  @override
  String get uploadErrorLabel => 'ERRO DE TRANSFERÊNCIA';

  @override
  String get giphyLabel => 'Giphy';

  @override
  String get shuffleLabel => 'Misturar';

  @override
  String get sendLabel => 'Enviar';

  @override
  String get withText => 'com';

  @override
  String get inText => 'em';

  @override
  String get youText => 'Você';

  @override
  String galleryPaginationText({
    required int currentPage,
    required int totalPages,
  }) => '${currentPage + 1} de $totalPages';

  @override
  String get fileText => 'Arquivo';

  @override
  String get replyToMessageLabel => 'Responder à mensagem';

  @override
  String attachmentLimitExceedError(int limit) {
    return Intl.plural(
      limit,
      zero: 'Não é possível adicionar mais de $limit arquivos de uma vez',
      one: 'Não é possível adicionar mais de $limit arquivo de uma vez',
      other: 'Não é possível adicionar mais de $limit arquivos de uma vez',
      locale: localeName,
    );
  }

  @override
  String slowModeOnLabel(int cooldownTimeOut) => 'Modo lento, aguarde ${cooldownTimeOut}s\u2026';

  @override
  String get commandUsernameLabel => '@username';

  @override
  String get downloadLabel => 'Download';

  @override
  String toggleMuteUnmuteUserText({required bool isMuted}) {
    if (isMuted) {
      return 'Ativar o som do usuário';
    } else {
      return 'Silenciar usuário';
    }
  }

  @override
  String toggleBlockUnblockUserText({required bool isBlocked}) {
    if (isBlocked) return 'Desbloquear usuário';
    return 'Bloquear usuário';
  }

  @override
  String toggleMuteUnmuteGroupQuestion({required bool isMuted}) {
    if (isMuted) {
      return 'Tem certeza de que deseja ativar o som deste grupo?';
    } else {
      return 'Tem certeza de que deseja silenciar este grupo?';
    }
  }

  @override
  String toggleMuteUnmuteUserQuestion({required bool isMuted}) {
    if (isMuted) {
      return 'Tem certeza de que deseja ativar o som deste usuário?';
    } else {
      return 'Tem certeza de que deseja silenciar este usuário?';
    }
  }

  @override
  String toggleMuteUnmuteAction({required bool isMuted}) {
    if (isMuted) {
      return 'ATIVAR MUDO';
    } else {
      return 'MUDO';
    }
  }

  @override
  String toggleMuteUnmuteGroupText({required bool isMuted}) {
    if (isMuted) {
      return 'Reativar o som do grupo';
    } else {
      return 'Silenciar Grupo';
    }
  }

  @override
  String get linkDisabledDetails => 'O envio de links não é permitido nesta conversa.';

  @override
  String get linkDisabledError => 'Os links estão desativados';

  @override
  String get sendMessagePermissionError => 'Você não tem permissão para enviar mensagens';

  @override
  String get viewLibrary => 'Ver biblioteca';

  @override
  String unreadMessagesSeparatorLabel({required int count}) {
    return Intl.plural(
      count,
      one: '$count mensagem não lida',
      other: '$count mensagens não lidas',
      locale: localeName,
    );
  }

  @override
  String get enableFileAccessMessage => 'Ative o acesso aos arquivos para poder compartilhá-los com amigos.';

  @override
  String get allowFileAccessMessage => 'Permitir acesso aos arquivos';

  @override
  String get markAsUnreadLabel => 'Marcar como não lida';

  @override
  String unreadCountIndicatorLabel({required int unreadCount}) {
    return '$unreadCount não lidas';
  }

  @override
  String get markUnreadError =>
      'Erro ao marcar a mensagem como não lida. Não é possível marcar mensagens'
      ' não lidas mais antigas do que as 100 mensagens mais recentes do canal.';

  @override
  String createPollLabel({bool isNew = false}) {
    if (isNew) return 'Criar uma nova sondagem';
    return 'Criar sondagem';
  }

  @override
  String questionLabel({bool isPlural = false}) {
    if (isPlural) return 'Perguntas';
    return 'Pergunta';
  }

  @override
  String get askAQuestionLabel => 'Fazer uma pergunta';

  @override
  String? pollQuestionValidationError(int length, Range<int> range) {
    final (:min, :max) = range;

    // Check if the question is too short.
    if (min != null && length < min) {
      return Intl.plural(
        min,
        zero: 'A pergunta deve ter pelo menos $min caracteres',
        one: 'A pergunta deve ter pelo menos $min caractere',
        other: 'A pergunta deve ter pelo menos $min caracteres',
        locale: localeName,
      );
    }

    // Check if the question is too long.
    if (max != null && length > max) {
      return Intl.plural(
        max,
        zero: 'A pergunta deve ter, no máximo, $max caracteres',
        one: 'A pergunta deve ter, no máximo, $max caractere',
        other: 'A pergunta deve ter, no máximo, $max caracteres',
        locale: localeName,
      );
    }

    return null;
  }

  @override
  String optionLabel({bool isPlural = false}) {
    if (isPlural) return 'Opções';
    return 'Opção';
  }

  @override
  String get pollOptionEmptyError => 'A opção não pode estar vazia';

  @override
  String get pollOptionDuplicateError => 'Esta já é uma opção';

  @override
  String get addAnOptionLabel => 'Adicionar uma opção';

  @override
  String get multipleAnswersLabel => 'Respostas múltiplas';

  @override
  String get maximumVotesPerPersonLabel => 'Máximo de votos por pessoa';

  @override
  String? maxVotesPerPersonValidationError(int votes, Range<int> range) {
    final (:min, :max) = range;

    if (min != null && votes < min) {
      return 'A contagem dos votos deve ser de, pelo menos, $min';
    }

    if (max != null && votes > max) {
      return 'A contagem dos votos deve ser, no máximo, $max';
    }

    return null;
  }

  @override
  String get anonymousPollLabel => 'Votação anônima';

  @override
  String get pollOptionsLabel => 'Opções de votação';

  @override
  String get suggestAnOptionLabel => 'Sugerir uma opção';

  @override
  String get enterANewOptionLabel => 'Inserir uma nova opção';

  @override
  String get addACommentLabel => 'Adicionar um comentário';

  @override
  String get pollCommentsLabel => 'Comentários da votação';

  @override
  String get updateYourCommentLabel => 'Atualizar seu comentário';

  @override
  String get enterYourCommentLabel => 'Inserir seu comentário';

  @override
  String get endVoteConfirmationTitle => 'Tem certeza de que deseja encerrar a votação?';

  @override
  String get endVoteConfirmationMessage =>
      'Deseja encerrar esta enquete agora? Ninguém mais poderá votar nesta enquete.';

  @override
  String get deletePollOptionLabel => 'Excluir opção';

  @override
  String get deletePollOptionQuestion => 'Tem certeza de que deseja excluir esta opção?';

  @override
  String get createLabel => 'Criar';

  @override
  String get endLabel => 'Encerrar';

  @override
  String pollVotingModeLabel(PollVotingMode votingMode) {
    return votingMode.when(
      disabled: () => 'Votação encerrada',
      unique: () => 'Selecionar um',
      limited: (count) => 'Selecionar até $count',
      all: () => 'Selecionar um ou mais',
    );
  }

  @override
  String seeAllOptionsLabel({int? count}) {
    if (count == null) return 'Ver todas as opções';
    return 'Ver todas as $count opções';
  }

  @override
  String get viewCommentsLabel => 'Ver comentários';

  @override
  String get viewResultsLabel => 'Ver resultados';

  @override
  String get endVoteLabel => 'Encerrar votação';

  @override
  String get pollResultsLabel => 'Resultados da votação';

  @override
  String get pollVotesLabel => 'Votos';

  @override
  String showAllVotesLabel({int? count}) {
    if (count == null) return 'Mostrar todos os votos';
    return 'Mostrar todos os $count votos';
  }

  @override
  String get viewAllLabel => 'Ver tudo';

  @override
  String voteCountLabel({int? count}) {
    final votes = count == null || count < 1 ? 0 : count;
    return Intl.plural(
      votes,
      zero: '$votes votos',
      one: '$votes voto',
      other: '$votes votos',
      locale: localeName,
    );
  }

  @override
  String totalVoteCountLabel({int? count}) {
    final votes = count == null || count < 1 ? 0 : count;
    return Intl.plural(
      votes,
      zero: '$votes votos no total',
      one: '$votes voto no total',
      other: '$votes votos no total',
      locale: localeName,
    );
  }

  @override
  String get noPollVotesLabel => 'Não há votos no momento';

  @override
  String get loadingPollVotesError => 'Erro ao carregar os votos';

  @override
  String get repliedToLabel => 'respondeu a:';

  @override
  String newThreadsLabel({required int count}) {
    return Intl.plural(
      count,
      zero: '$count novos tópicos',
      one: '$count novo tópico',
      other: '$count novos tópicos',
      locale: localeName,
    );
  }

  @override
  String get loadingLabel => 'Carregando...';

  @override
  String get slideToCancelLabel => 'Deslize para cancelar';

  @override
  String get holdToRecordLabel => 'Mantenha pressionado para gravar, solte para enviar';

  @override
  String get sendAnywayLabel => 'Enviar mesmo assim';

  @override
  String get moderatedMessageBlockedText => 'Mensagem bloqueada pelas políticas de moderação';

  @override
  String get moderationReviewModalTitle => 'Tem certeza?';

  @override
  String get moderationReviewModalDescription =>
      '''Considere como seu comentário pode fazer os outros se sentirem e certifique-se de seguir nossas Diretrizes da Comunidade.''';

  @override
  String get emptyMessagePreviewText => '';

  @override
  String get voiceRecordingText => 'Gravação de voz';

  @override
  String get audioAttachmentText => 'Áudio';

  @override
  String get imageAttachmentText => 'Imagem';

  @override
  String get videoAttachmentText => 'Vídeo';

  @override
  String get fileAttachmentText => 'Arquivo';

  @override
  String get linkAttachmentText => 'Link';

  @override
  String filesAttachmentCountText(int count) {
    return Intl.plural(
      count,
      zero: '$count arquivos',
      one: 'Arquivo',
      other: '$count arquivos',
      locale: localeName,
    );
  }

  @override
  String photosAttachmentCountText(int count) {
    return Intl.plural(
      count,
      zero: '$count fotos',
      one: 'Foto',
      other: '$count fotos',
      locale: localeName,
    );
  }

  @override
  String videosAttachmentCountText(int count) {
    return Intl.plural(
      count,
      zero: '$count vídeos',
      one: 'Vídeo',
      other: '$count vídeos',
      locale: localeName,
    );
  }

  @override
  String get pollYouVotedText => 'Você votou';

  @override
  String pollSomeoneVotedText(String username) => '$username votou';

  @override
  String get pollYouCreatedText => 'Você criou';

  @override
  String pollSomeoneCreatedText(String username) => '$username criou';

  @override
  String get draftLabel => 'Rascunho';

  @override
  String locationLabel({bool isLive = false}) {
    if (isLive) return 'Localização ao Vivo';
    return 'Localização';
  }

  @override
  String get noConversationsYetText => 'Ainda não há conversas';

  @override
  String get replyToStartThreadText => 'Responda a uma mensagem para iniciar uma thread';

  @override
  String get sendMessageToStartConversationText => 'Envie uma mensagem para iniciar a conversa';

  @override
  String get savedForLaterLabel => 'Guardado para depois';

  @override
  String get repliedToThreadAnnotationLabel => 'Respondeu a uma thread';

  @override
  String get alsoSentInChannelAnnotationLabel => 'Também enviado no canal';

  @override
  String get viewLabel => 'Ver';

  @override
  String get reminderSetLabel => 'Lembrete definido';

  @override
  String reminderAtText(String time) => 'Hoje às $time';

  @override
  String get translatedLabel => 'Traduzido';

  @override
  String get originalLabel => 'Original';

  @override
  String get showOriginalLabel => 'Ver original';

  @override
  String get showTranslationLabel => 'Ver tradução';

  @override
  String translatedFromLanguageText(String languageCode) => 'Traduzido de ${_languageNamePt(languageCode)}';

  @override
  String get transcriptLabel => 'Transcrição';

  @override
  String get transcribeLabel => 'Transcrever';

  @override
  String get transcribingLabel => 'Transcrevendo…';

  @override
  String get noSpeechDetectedLabel => 'Nenhuma fala detectada';

  @override
  String get transcriptUnavailableLabel => 'Transcrição indisponível';

  @override
  String get viewFullTranscriptLabel => 'Ver transcrição completa';

  @override
  String transcribedInLanguagesText(List<String> languageCodes) {
    return 'Transcrito em ${languageCodes.map(_languageNamePt).join(', ')}';
  }

  @override
  String get transcribeVoiceMessageError => 'Não foi possível transcrever a mensagem de voz';

  @override
  String get createPollPromptLabel => 'Crie uma enquete e deixe todos votarem!';

  @override
  String get takePhotoAndShareLabel => 'Tire uma foto e compartilhe';

  @override
  String get takeVideoAndShareLabel => 'Grave um vídeo e compartilhe';

  @override
  String get openCameraLabel => 'Abrir câmera';

  @override
  String get selectFilesToShareLabel => 'Selecione arquivos para compartilhar';

  @override
  String get openFilesLabel => 'Abrir arquivos';

  @override
  String get unsupportedAttachmentLabel => 'Anexo não suportado';

  @override
  String get confirmLabel => 'CONFIRMAR';

  @override
  String get emptyReactionsText => 'Ainda não há reações';

  @override
  String get loadingReactionsError => 'Erro ao carregar as reações';

  @override
  String get tapToRemoveReactionLabel => 'Toque para remover';

  @override
  String reactionsCountText(int count) {
    return Intl.plural(
      count,
      zero: '$count reações',
      one: '$count reação',
      other: '$count reações',
      locale: localeName,
    );
  }

  @override
  String get justNowLabel => 'Agora mesmo';

  @override
  String replyToUserLabel(String userName) => 'Responder a $userName';

  @override
  String get multipleAnswersDescription => 'Selecionar mais de uma opção';

  @override
  String maximumVotesPerPersonDescription([Range<int>? range]) {
    final (:min, :max) = range ?? (min: 2, max: 10);
    return 'Escolha entre $min\u2013$max opções';
  }

  @override
  String get anonymousPollDescription => 'Ocultar quem votou';

  @override
  String get suggestAnOptionDescription => 'Permitir que outros adicionem opções';

  @override
  String get addACommentDescription => 'Permitir que outros adicionem comentários';

  @override
  String get notifyChannelText => 'Notificar todos neste canal';

  @override
  String get notifyHereText => 'Notificar todos os membros online neste canal';

  @override
  String notifyRoleText(String role) => 'Notificar todos os membros $role';

  @override
  String scheduledMessageSendAtText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final localScheduledAt = scheduledAt.toLocal();
    final date = DateFormat.MMMEd(localeName).format(localScheduledAt);
    final time = _formatTime(localScheduledAt, use24HourFormat: use24HourFormat);
    return 'Enviar em $date às $time';
  }

  @override
  String scheduledMessageScheduledForText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final localScheduledAt = scheduledAt.toLocal();
    final date = DateFormat.MMMEd(localeName).format(localScheduledAt);
    final time = _formatTime(localScheduledAt, use24HourFormat: use24HourFormat);
    return 'Agendado para $date às $time';
  }

  @override
  String get scheduledMessageSendingLabel => 'Enviando…';

  @override
  String get scheduledMessageUploadingLabel => 'Enviando arquivos…';

  @override
  String get scheduledMessageAttachmentUploadFailedText => 'Não foi possível enviar o anexo.';

  @override
  String get scheduledThreadReplyPrefixText => 'Resposta na conversa:';

  @override
  String scheduledQuoteReplyPrefixText({String? name}) {
    if (name == null) return 'Resposta:';
    return 'Resposta a $name:';
  }

  @override
  String scheduledMessageFailureText({
    ScheduledMessageFailure? failure,
    bool isQuoteDeleted = false,
  }) {
    return switch (failure) {
      ScheduledMessageUpdatingFailed() => 'A edição não foi salva. A versão anterior continua agendada.',
      ScheduledMessageSchedulingFailed() => 'Não foi possível agendar.',
      ScheduledMessageSendingFailed(reason: .internalError) => 'Algo deu errado. Tente novamente',
      ScheduledMessageSendingFailed(reason: .channelDeleted) => 'Este canal foi excluído',
      ScheduledMessageSendingFailed(reason: .userDeleted) => 'Sua conta foi excluída',
      ScheduledMessageSendingFailed(reason: .channelFrozen) => 'Este canal está congelado',
      ScheduledMessageSendingFailed(reason: .banned) => 'Você não pode enviar mensagens neste canal',
      ScheduledMessageSendingFailed(reason: .noPermission) => 'Você não tem mais permissão para publicar aqui',
      ScheduledMessageSendingFailed(reason: .moderationBlocked) => 'Bloqueada pela moderação',
      ScheduledMessageSendingFailed(reason: .hookRejected) => 'Rejeitada pelo aplicativo',
      ScheduledMessageSendingFailed(reason: .expired) => 'Não enviada: o serviço atrasou',
      ScheduledMessageSendingFailed(reason: .pendingNotSupported) =>
        'Este canal agora exige aprovação. Agende novamente.',
      ScheduledMessageSendingFailed(reason: .invalidMessage) when isQuoteDeleted =>
        'A mensagem citada foi excluída. Edite para remover a citação.',
      ScheduledMessageSendingFailed(reason: .invalidMessage) =>
        'A mensagem não atende mais aos limites do aplicativo. Edite-a.',
      _ => 'Algo deu errado. Tente novamente',
    };
  }

  @override
  String get noScheduledMessagesText => 'Nenhuma mensagem agendada';

  @override
  String get loadingScheduledMessagesError => 'Não foi possível carregar as mensagens agendadas';

  @override
  String get editAndRescheduleLabel => 'Editar e reagendar';

  @override
  String get rescheduleLabel => 'Reagendar';

  @override
  String get sendNowLabel => 'Enviar agora';

  @override
  String get scheduleMessageLabel => 'Agendar mensagem';

  @override
  String get rescheduleMessageLabel => 'Reagendar mensagem';

  @override
  String get customTimeLabel => 'Horário personalizado';

  @override
  String scheduleTomorrowText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final time = _formatTime(scheduledAt.toLocal(), use24HourFormat: use24HourFormat);
    return 'Amanhã às $time';
  }

  @override
  String scheduleWeekdayText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final local = scheduledAt.toLocal();
    final weekday = toBeginningOfSentenceCase(DateFormat.EEEE(localeName).format(local), localeName);
    final time = _formatTime(local, use24HourFormat: use24HourFormat);
    return '$weekday às $time';
  }

  @override
  String messageToLabel({required String channelName}) => 'Mensagem para $channelName';

  @override
  String get dateLabel => 'Data';

  @override
  String get timeLabel => 'Hora';

  @override
  String get scheduleLabel => 'Agendar';

  @override
  String sentInYourTimeZoneText({required String timeZone}) => 'Enviada no seu fuso horário ($timeZone)';

  @override
  String scheduleTooSoonError({required Duration minLeadTime}) {
    final minutes = minLeadTime.inMinutes;
    return Intl.plural(
      minutes,
      one: 'Escolha um horário daqui a pelo menos $minutes minuto',
      other: 'Escolha um horário daqui a pelo menos $minutes minutos',
      locale: localeName,
    );
  }

  @override
  String get rescheduleTooSoonError =>
      'Escolha um horário mais tarde. Ao editar, não é possível enviar uma mensagem imediatamente.';

  @override
  String get scheduleTooFarError => 'Esse horário está além do que o aplicativo permite';

  @override
  String scheduleLimitReachedLabel({required int limit}) => 'Limite atingido (máx. $limit)';

  @override
  String scheduleUserLimitReachedError({required int limit}) {
    return Intl.plural(
      limit,
      zero: 'Você atingiu o limite de $limit mensagens agendadas.',
      one: 'Você atingiu o limite de $limit mensagem agendada.',
      other: 'Você atingiu o limite de $limit mensagens agendadas.',
      locale: localeName,
    );
  }

  @override
  String get scheduleMessageError => 'Não foi possível agendar a mensagem. Tente novamente';

  @override
  String get scheduleCommandRefusedError => 'Comandos não podem ser agendados. Remova o comando / para continuar.';

  @override
  String get scheduleQuotedMessageDeletedError => 'A mensagem citada foi excluída';

  @override
  String get scheduleMessageRefusedError => 'Esta mensagem não pode ser agendada';

  @override
  String scheduledMessagesCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count mensagem agendada',
      other: '$count mensagens agendadas',
      locale: localeName,
    );
  }

  @override
  String scheduledRepliesCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count resposta agendada',
      other: '$count respostas agendadas',
      locale: localeName,
    );
  }

  @override
  String scheduledMessagesFailedCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count falhou ao enviar',
      other: '$count falharam ao enviar',
      locale: localeName,
    );
  }

  @override
  String scheduledMessagesLimitText({required int count, required int limit}) {
    return Intl.plural(
      limit,
      zero: '$count de $limit mensagens agendadas',
      one: '$count de $limit mensagem agendada',
      other: '$count de $limit mensagens agendadas',
      locale: localeName,
    );
  }
}

class _AccessibilityTranslationsPt extends AccessibilityTranslations {
  const _AccessibilityTranslationsPt({super.localeName = 'pt'});

  @override
  String get sendMessageTooltip => 'Enviar mensagem';

  @override
  String get saveEditTooltip => 'Salvar edição';

  @override
  String get sendCommandTooltip => 'Enviar comando';

  @override
  String slowModeTooltip({required int seconds}) {
    return Intl.plural(
      seconds,
      zero: 'Modo lento: $seconds segundos',
      one: 'Modo lento: $seconds segundo',
      other: 'Modo lento: $seconds segundos',
      locale: localeName,
    );
  }

  @override
  String get recordVoiceRecordingLabel => 'Gravar mensagem de voz';

  @override
  String get scheduleMessageHint => 'Agendar mensagem';

  @override
  String get cancelRecordingTooltip => 'Cancelar gravação';

  @override
  String get stopRecordingTooltip => 'Parar gravação';

  @override
  String get pauseRecordingTooltip => 'Pausar gravação';

  @override
  String get resumeRecordingTooltip => 'Retomar gravação';

  @override
  String get sendRecordingTooltip => 'Enviar gravação';

  @override
  String recordingDurationLabel({required Duration duration}) => 'Duração da gravação, ${formatDuration(duration)}';

  @override
  String voiceRecordingPreviewPlayLabel({required Duration duration}) =>
      'Reproduzir gravação de voz, ${formatDuration(duration)}';

  @override
  String voiceRecordingPreviewPauseLabel({required Duration duration}) =>
      'Pausar gravação de voz, ${formatDuration(duration)}';

  @override
  String get attachmentPickerTooltip => 'Alternar seletor de anexos';

  @override
  String get attachmentPickerOpenHint => 'toque duas vezes para abrir o seletor de anexos';

  @override
  String get attachmentPickerCloseHint => 'toque duas vezes para fechar o seletor de anexos';

  @override
  String get attachmentPickerOpenTapHint => 'abrir seletor de anexos';

  @override
  String get attachmentPickerCloseTapHint => 'fechar seletor de anexos';

  @override
  String get attachmentPickerOpenedAnnouncement => 'Seletor de anexos aberto';

  @override
  String get attachmentPickerClosedAnnouncement => 'Seletor de anexos fechado';

  @override
  String voiceRecordingAttachmentLabel({Duration? duration}) {
    if (duration == null) return 'Mensagem de voz';
    return 'Mensagem de voz, ${formatDuration(duration)}';
  }

  @override
  String videoAttachmentLabel({String? title}) {
    if (title == null || title.isEmpty) return 'Vídeo';
    return 'Vídeo, $title';
  }

  @override
  String get gifAttachmentLabel => 'GIF';

  @override
  String imageAttachmentLabel({String? title}) {
    if (title == null || title.isEmpty) return 'Foto';
    return 'Foto, $title';
  }

  @override
  String attachmentPositionLabel({required int index, required int total}) => '$index de $total';

  @override
  String get outgoingReplyToOwnMessageLabel => 'Você respondeu à sua própria mensagem';

  @override
  String outgoingReplyToMessageLabel({required String authorName}) => 'Você respondeu à mensagem de $authorName';

  @override
  String incomingReplyToOwnMessageLabel({required String replierName}) => '$replierName respondeu à sua mensagem';

  @override
  String incomingReplyToMessageLabel({required String replierName, required String authorName}) =>
      '$replierName respondeu à mensagem de $authorName';

  @override
  String get voiceRecordingPlayTooltip => 'Reproduzir';

  @override
  String get voiceRecordingPauseTooltip => 'Pausar';

  @override
  String get voiceRecordingLoadingTooltip => 'Carregando';

  @override
  String get channelInfoLabel => 'Informações do canal';

  @override
  String get messageActionsLabel => 'Ações da mensagem';

  @override
  String scheduledMessageSendAtLabel({required DateTime scheduledAt}) {
    final date = formatDateTime(scheduledAt.toLocal());
    return 'Agendada para $date';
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
      'Vídeo',
      if (duration != null) formatDuration(duration),
      if (createdAt != null) formatDateTime(createdAt),
    ];
    return parts.join(', ');
  }

  @override
  String get selectMediaTapHint => 'selecionar';

  @override
  String get deselectMediaTapHint => 'desmarcar';

  @override
  String get outgoingMessagePreviewLabel => 'Você';

  @override
  String incomingMessagePreviewLabel({String? senderName}) {
    return senderName ?? 'Mensagem';
  }

  @override
  String outgoingMessageLabel({required String body}) => 'Você disse, $body';

  @override
  String incomingMessageLabel({required String senderName, required String body}) => '$senderName disse, $body';

  @override
  String outgoingDeletedMessageLabel({required String body}) => 'Você, $body';

  @override
  String incomingDeletedMessageLabel({required String senderName, required String body}) => '$senderName, $body';

  @override
  String get pollPreviewLabel => 'Enquete';

  @override
  String get draftPreviewLabel => 'Rascunho';

  @override
  String get messageSendingStatusLabel => 'Enviando';

  @override
  String get messageSentStatusLabel => 'Enviado';

  @override
  String get messageDeliveredStatusLabel => 'Entregue';

  @override
  String get messageReadStatusLabel => 'Lido';

  @override
  String get messageFailedStatusLabel => 'Falha ao enviar a mensagem';

  @override
  String unreadMessagesLabel({required int count}) {
    return Intl.plural(
      count,
      one: '$count mensagem não lida',
      other: '$count mensagens não lidas',
      locale: localeName,
    );
  }

  @override
  String get channelGroupLabel => 'Grupo';

  @override
  String get systemMessagePreviewLabel => 'Sistema';

  @override
  String get channelMutedLabel => 'silenciado';

  @override
  String get channelPinnedLabel => 'fixado';

  @override
  String get savePollTooltip => 'Salvar enquete';

  @override
  String removePollOptionTooltip({String? optionText}) {
    final trimmed = optionText?.trim();
    if (trimmed == null || trimmed.isEmpty) return 'Remover opção';
    return 'Remover opção $trimmed';
  }

  @override
  String get recordingStartedAnnouncement =>
      'Gravação iniciada. Deslize para a esquerda para cancelar. Deslize para cima para bloquear.';

  @override
  String get recordingLockedAnnouncement => 'Gravação bloqueada';

  @override
  String get recordingStoppedAnnouncement => 'Gravação parada';

  @override
  String get recordingPausedAnnouncement => 'Gravação pausada';

  @override
  String get recordingResumedAnnouncement => 'Gravação retomada';

  @override
  String get recordingCancelledAnnouncement => 'Gravação cancelada';

  @override
  String get recordingCompletedAnnouncement => 'Gravação concluída';

  @override
  String get imageAttachmentAddedAnnouncement => 'Foto adicionada';

  @override
  String get imageAttachmentRemovedAnnouncement => 'Foto removida';

  @override
  String get videoAttachmentAddedAnnouncement => 'Vídeo adicionado';

  @override
  String get videoAttachmentRemovedAnnouncement => 'Vídeo removido';

  @override
  String get gifAttachmentAddedAnnouncement => 'GIF adicionado';

  @override
  String get gifAttachmentRemovedAnnouncement => 'GIF removido';

  @override
  String get fileAttachmentAddedAnnouncement => 'Arquivo adicionado';

  @override
  String get fileAttachmentRemovedAnnouncement => 'Arquivo removido';

  @override
  String get voiceRecordingAttachmentAddedAnnouncement => 'Mensagem de voz adicionada';

  @override
  String get voiceRecordingAttachmentRemovedAnnouncement => 'Mensagem de voz removida';

  @override
  String get attachmentAddedAnnouncement => 'Anexo adicionado';

  @override
  String get attachmentRemovedAnnouncement => 'Anexo removido';

  @override
  String attachmentsAddedAnnouncement({required int count}) {
    return Intl.plural(
      count,
      one: '$count anexo adicionado',
      other: '$count anexos adicionados',
      locale: localeName,
    );
  }

  @override
  String attachmentsRemovedAnnouncement({required int count}) {
    return Intl.plural(
      count,
      one: '$count anexo removido',
      other: '$count anexos removidos',
      locale: localeName,
    );
  }

  @override
  String formatRecentDateTime(DateTime date) {
    if (date.isWithinLastMinute) return 'Agora mesmo';

    final localDate = date.toLocal();
    final jiffyDate = Jiffy.parseFromDateTime(localDate);
    final time = jiffyDate.jm;

    if (localDate.isToday) return 'Hoje às $time';
    if (localDate.isYesterday) return 'Ontem às $time';
    if (localDate.isWithinLastWeek) return '${jiffyDate.EEEE} às $time';
    if (localDate.isInSameYear) {
      return '${jiffyDate.format(pattern: 'd MMM')} às $time';
    }
    return '${jiffyDate.format(pattern: 'd MMM yyyy')} às $time';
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
      if (hours > 0) Intl.plural(hours, one: '$hours hora', other: '$hours horas', locale: localeName),
      if (minutes > 0) Intl.plural(minutes, one: '$minutes minuto', other: '$minutes minutos', locale: localeName),
      if (seconds > 0 || (hours == 0 && minutes == 0))
        Intl.plural(seconds, one: '$seconds segundo', other: '$seconds segundos', locale: localeName),
    ];
    return parts.join(', ');
  }
}

// Display name for a language code, such as `es`. Falls back to the
// uppercased code itself for anything unrecognized.
String _languageNamePt(String code) => _languageNamesPt[code] ?? code.toUpperCase();

const _languageNamesPt = <String, String>{
  'af': 'Africâner',
  'sq': 'Albanês',
  'am': 'Amárico',
  'ar': 'Árabe',
  'hy': 'Armênio',
  'as': 'Assamês',
  'az': 'Azerbaijano',
  'ba': 'Bashkir',
  'eu': 'Basco',
  'be': 'Bielorrusso',
  'bn': 'Bengali',
  'bs': 'Bósnio',
  'br': 'Bretão',
  'bg': 'Búlgaro',
  'my': 'Birmanês',
  'yue': 'Cantonês',
  'ca': 'Catalão',
  'zh': 'Chinês (simplificado)',
  'zh-TW': 'Chinês (tradicional)',
  'hr': 'Croata',
  'cs': 'Tcheco',
  'da': 'Dinamarquês',
  'fa-AF': 'Dari',
  'nl': 'Holandês',
  'en': 'Inglês',
  'et': 'Estoniano',
  'fo': 'Feroês',
  'fi': 'Finlandês',
  'fr': 'Francês',
  'fr-CA': 'Francês (Canadá)',
  'gl': 'Galego',
  'ka': 'Georgiano',
  'de': 'Alemão',
  'el': 'Grego',
  'gu': 'Guzerate',
  'ht': 'Crioulo haitiano',
  'ha': 'Hauçá',
  'haw': 'Havaiano',
  'he': 'Hebraico',
  'hi': 'Hindi',
  'hu': 'Húngaro',
  'is': 'Islandês',
  'id': 'Indonésio',
  'it': 'Italiano',
  'ja': 'Japonês',
  'jw': 'Javanês',
  'jv': 'Javanês',
  'kn': 'Canarim',
  'kk': 'Cazaque',
  'km': 'Khmer',
  'ko': 'Coreano',
  'lo': 'Laosiano',
  'la': 'Latim',
  'lv': 'Letão',
  'ln': 'Lingala',
  'lt': 'Lituano',
  'lb': 'Luxemburguês',
  'mk': 'Macedônio',
  'mg': 'Malgaxe',
  'ms': 'Malaio',
  'ml': 'Malaiala',
  'mt': 'Maltês',
  'mi': 'Maori',
  'mr': 'Marati',
  'mn': 'Mongol',
  'ne': 'Nepalês',
  'no': 'Norueguês',
  'nn': 'Nynorsk norueguês',
  'oc': 'Occitânico',
  'ps': 'Pachto',
  'fa': 'Persa',
  'pl': 'Polonês',
  'pt': 'Português',
  'pa': 'Panjabi',
  'ro': 'Romeno',
  'ru': 'Russo',
  'sa': 'Sânscrito',
  'sr': 'Sérvio',
  'sn': 'Xona',
  'sd': 'Sindi',
  'si': 'Cingalês',
  'sk': 'Eslovaco',
  'sl': 'Esloveno',
  'so': 'Somali',
  'es': 'Espanhol',
  'es-MX': 'Espanhol (México)',
  'su': 'Sundanês',
  'sw': 'Swahili',
  'sv': 'Sueco',
  'tl': 'Tagalo',
  'tg': 'Tadjique',
  'ta': 'Tâmil',
  'tt': 'Tártaro',
  'te': 'Télugo',
  'th': 'Tailandês',
  'bo': 'Tibetano',
  'tr': 'Turco',
  'tk': 'Turcomeno',
  'uk': 'Ucraniano',
  'ur': 'Urdu',
  'uz': 'Uzbeque',
  'vi': 'Vietnamita',
  'cy': 'Galês',
  'yi': 'Iídiche',
  'yo': 'Iorubá',
};

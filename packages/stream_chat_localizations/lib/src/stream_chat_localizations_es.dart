// ignore_for_file: lines_longer_than_80_chars

part of 'stream_chat_localizations.dart';

/// The translations for Spanish (`es`).
class StreamChatLocalizationsEs extends GlobalStreamChatLocalizations {
  /// Create an instance of the translation bundle for Spanish.
  const StreamChatLocalizationsEs({super.localeName = 'es'});

  @override
  AccessibilityTranslations get accessibility => _AccessibilityTranslationsEs(localeName: localeName);

  @override
  String get launchUrlError => 'No se pudo abrir la url';

  @override
  String get loadingUsersError => 'Error de carga del usuario';

  @override
  String get noUsersLabel => 'No hay usuarios actualmente';

  @override
  String get noPhotoOrVideoLabel => 'No hay fotos ni vídeos';

  @override
  String get retryLabel => 'Inténtelo de nuevo';

  @override
  String get userLastOnlineText => 'Última vez en línea';

  @override
  String get userOnlineText => 'En línea';

  @override
  String userTypingText(Iterable<User> users) {
    if (users.isEmpty) return '';
    final first = users.first;
    if (users.length == 1) {
      return '${first.name} está escribiendo';
    }
    return '${first.name} y ${users.length - 1} están escribiendo';
  }

  @override
  String get threadReplyLabel => 'Responder al hilo de discusión';

  @override
  String get threadLabel => 'Hilo';

  @override
  String get onlyVisibleToYouText => 'Sólo visible para usted';

  @override
  String threadReplyCountText(int count) => '$count respuestas al hilo de discusión';

  @override
  String attachmentsUploadProgressText({
    required int completed,
    required int total,
  }) => 'Subidos $completed de $total ...';

  @override
  String pinnedByUserText({
    required User pinnedBy,
    required User currentUser,
  }) {
    final pinnedByCurrentUser = currentUser.id == pinnedBy.id;
    if (pinnedByCurrentUser) return 'Fijado por ti';
    return 'Fijado por ${pinnedBy.name}';
  }

  @override
  String get sendMessagePermissionError => 'No tienes permiso para enviar mensajes';

  @override
  String get emptyMessagesText => 'Aún no hay mensajes';

  @override
  String get genericErrorText => 'Hubo un problema';

  @override
  String get loadingMessagesError => 'Hubo un error mientras se cargaba el mensaje';

  @override
  String resultCountText(int count) => '$count resultados';

  @override
  String get messageDeletedText => 'Este mensaje ha sido borrado.';

  @override
  String get messageDeletedLabel => 'Mensaje eliminado';

  @override
  String get systemMessageLabel => 'Mensaje del sistema';

  @override
  String get editedMessageLabel => 'Editado';

  @override
  String get messagePlayedLabel => 'Reproducido';

  @override
  String messagePlayedByLabel(int count) => 'Reproducido por ${count > 99 ? '99+' : count}';

  @override
  String get messageReactionsLabel => 'Reacciones de los mensajes';

  @override
  String get emptyChatMessagesText => 'Todavía no hay charlas aquí...';

  @override
  String threadSeparatorText(int replyCount) {
    if (replyCount == 1) return '1 respuesta';
    return '$replyCount respuestas';
  }

  @override
  String get connectedLabel => 'Conectado';

  @override
  String get disconnectedLabel => 'Desconectado';

  @override
  String get reconnectingLabel => 'Reconectando...';

  @override
  String get alsoSendAsDirectMessageLabel => 'Enviar también como mensaje directo';

  @override
  String get addACommentOrSendLabel => 'Añadir un comentario o enviar';

  @override
  String get searchGifLabel => 'Búsqueda de GIFs';

  @override
  String get writeAMessageLabel => 'Enviar un mensaje';

  @override
  String get instantCommandsLabel => 'Comandos instantáneos';

  @override
  String get commandUnavailableWhileEditingError => 'Not available while editing';

  @override
  String get commandUnavailableWhileQuotingError => 'Not available while replying';

  @override
  String get commandUnavailableError => 'Command not available';

  @override
  String fileTooLargeAfterCompressionError(double limitInMB) =>
      'El archivo es demasiado grande para descargarlo. '
      'El tamaño máximo del archivo es de $limitInMB MB. '
      'Intentamos comprimirlo, pero no fue suficiente.';

  @override
  String fileTooLargeError(double limitInMB) =>
      'El archivo es demasiado grande para descargarlo. '
      'El límite de tamaño de los archivos es de $limitInMB MB.';

  @override
  String fileTypeNotSupportedError(String? extension) {
    if (extension != null) return "Los archivos '.$extension' no son compatibles para subir.";
    return 'Este tipo de archivo no es compatible para subir.';
  }

  @override
  String get couldNotReadBytesFromFileError => 'No se pudieron leer los bytes del archivo.';

  @override
  String get addAFileLabel => 'Añadir un archivo';

  @override
  String get photoFromCameraLabel => 'Foto de la cámara';

  @override
  String get uploadAFileLabel => 'Transferir un archivo';

  @override
  String get uploadAPhotoLabel => 'Subir una foto';

  @override
  String get uploadAVideoLabel => 'Subir una vídeo';

  @override
  String get videoFromCameraLabel => 'Vídeo de la cámara';

  @override
  String get okLabel => 'Vale';

  @override
  String get somethingWentWrongError => 'Algo ha salido mal';

  @override
  String get connectionErrorTitle => 'Sin conexión a Internet';

  @override
  String get connectionErrorDescription => 'Comprueba tu conexión a Internet';

  @override
  String get slowConnectionErrorTitle => 'Conexión a Internet lenta';

  @override
  String get slowConnectionErrorDescription => 'Parece que hay un problema con tu conexión a Internet';

  @override
  String get genericErrorTitle => 'Error';

  @override
  String get genericErrorDescription => 'Vaya, algo ha salido mal';

  @override
  String get addMoreFilesLabel => 'Añadir más';

  @override
  String get enablePhotoAndVideoAccessMessage =>
      'Por favor, permita el acceso a sus fotos y vídeos para que pueda compartirlos con sus amigos.';

  @override
  String get allowGalleryAccessMessage => 'Permitir el acceso a su galería';

  @override
  String get flagMessageLabel => 'Reportar un mensaje';

  @override
  String get flagMessageQuestion =>
      '¿Quiere enviar una copia de este mensaje a un moderador para una mayor investigación?';

  @override
  String get flagLabel => 'Reportar';

  @override
  String get cancelLabel => 'Cancelar';

  @override
  String get flagMessageSuccessfulLabel => 'Mensaje reportado';

  @override
  String get flagMessageSuccessfulText => 'Este mensaje ha sido reportado a un moderador.';

  @override
  String get deleteLabel => 'Borrar';

  @override
  String get deleteMessageLabel => 'Borrar el mensaje';

  @override
  String get deleteMessageQuestion => '¿Estás seguro de que quieres borrar este mensaje de forma permanente?';

  @override
  String get editMessageWindowExpiredText => 'Ya no puedes editar este mensaje';

  @override
  String get deleteMessageWindowExpiredText => 'Ya no puedes borrar este mensaje';

  @override
  String get operationCouldNotBeCompletedText => 'La operación no pudo completarse.';

  @override
  String get replyLabel => 'Responder';

  @override
  String togglePinUnpinText({required bool pinned}) {
    if (pinned) return 'Desfijar de la conversación';
    return 'Fijar a la conversación';
  }

  @override
  String toggleDeleteRetryDeleteMessageText({required bool isDeleteFailed}) {
    if (isDeleteFailed) return 'Reintentar borrar el mensaje';
    return 'Borrar el mensaje';
  }

  @override
  String get copyMessageLabel => 'Copiar el mensaje';

  @override
  String get editMessageLabel => 'Editar el mensaje';

  @override
  String toggleResendOrResendEditedMessage({required bool isUpdateFailed}) {
    if (isUpdateFailed) return 'Reenviar el mensaje modificado';
    return 'Reenviar';
  }

  @override
  String get photosLabel => 'Fotos';

  @override
  String get photosAndVideosLabel => 'Fotos y vídeos';

  String _getDay(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);

    final date = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (date == today) {
      return 'hoy';
    } else if (date == yesterday) {
      return 'ayer';
    } else {
      return 'el ${Jiffy.parseFromDateTime(date).MMMd}';
    }
  }

  @override
  String sentAtText({required DateTime date, required DateTime time}) {
    final atTime = Jiffy.parseFromDateTime(time.toLocal());
    return 'Enviado el ${_getDay(date)} a las ${atTime.jm}';
  }

  @override
  String get todayLabel => 'Hoy';

  @override
  String get yesterdayLabel => 'Ayer';

  @override
  String get channelIsMutedText => 'El canal está silenciado';

  @override
  String get noTitleText => 'Sin título';

  @override
  String get letsStartChattingLabel => '¡Empecemos a charlar!';

  @override
  String get sendingFirstMessageLabel => '¿Qué le parece enviar su primer mensaje a un amigo?';

  @override
  String get startAChatLabel => 'Iniciar una conversación';

  @override
  String get loadingChannelsError => 'Error al cargar los canales';

  @override
  String get deleteConversationLabel => 'Borrar la conversación';

  @override
  String get deleteConversationQuestion => '¿Estás seguro de que quieres borrar esta conversación?';

  @override
  String get streamChatLabel => 'Conversaciones';

  @override
  String get searchingForNetworkText => 'Buscando red';

  @override
  String get offlineLabel => 'Sin conexión...';

  @override
  String get tryAgainLabel => 'Inténtelo de nuevo';

  @override
  String membersCountText(int count) {
    if (count == 1) return '1 miembro';
    return '$count miembros';
  }

  @override
  String watchersCountText(int count) {
    if (count == 1) return '1 En línea';
    return '$count En línea';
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
  String get viewInfoLabel => 'Ver información';

  @override
  String get leaveGroupLabel => 'Salir del Grupo';

  @override
  String get leaveLabel => 'SALIR';

  @override
  String get leaveConversationLabel => 'Salir de la conversación';

  @override
  String get leaveConversationQuestion => '¿Estás seguro de que quiere salir de esta conversación?';

  @override
  String get showInChatLabel => 'Mostrar en el chat';

  @override
  String get saveImageLabel => 'Guardar la imagen';

  @override
  String get saveVideoLabel => 'Guardar el vídeo';

  @override
  String get uploadErrorLabel => 'ERROR DE TRANSFERENCIA';

  @override
  String get giphyLabel => 'Giphy';

  @override
  String get shuffleLabel => 'Mezclar';

  @override
  String get sendLabel => 'Enviar';

  @override
  String get withText => 'con';

  @override
  String get inText => 'en';

  @override
  String get youText => 'Usted';

  @override
  String galleryPaginationText({
    required int currentPage,
    required int totalPages,
  }) => '${currentPage + 1} de $totalPages';

  @override
  String get fileText => 'Archivo';

  @override
  String get replyToMessageLabel => 'Responder al Mensaje';

  @override
  String attachmentLimitExceedError(int limit) =>
      '''
No es posible añadir más de $limit archivos adjuntos
  ''';

  @override
  String get viewLibrary => 'Ver Librería';

  @override
  String slowModeOnLabel(int cooldownTimeOut) => 'Modo lento, espera ${cooldownTimeOut}s\u2026';

  @override
  String get commandUsernameLabel => '@username';

  @override
  String get downloadLabel => 'Descargar';

  @override
  String toggleMuteUnmuteUserText({required bool isMuted}) {
    if (isMuted) {
      return 'No silenciar usuario';
    } else {
      return 'Silenciar usuario';
    }
  }

  @override
  String toggleBlockUnblockUserText({required bool isBlocked}) {
    if (isBlocked) return 'Desbloquear usuario';
    return 'Bloquear usuario';
  }

  @override
  String toggleMuteUnmuteGroupQuestion({required bool isMuted}) {
    if (isMuted) {
      return '¿Estás seguro de que quieres activar el sonido de este grupo?';
    } else {
      return '¿Estás seguro de que quieres silenciar a este grupo?';
    }
  }

  @override
  String toggleMuteUnmuteUserQuestion({required bool isMuted}) {
    if (isMuted) {
      return '¿Estás seguro de que quieres activar el sonido de este usuario?';
    } else {
      return '¿Estás seguro de que quieres silenciar a este usuario?';
    }
  }

  @override
  String toggleMuteUnmuteAction({required bool isMuted}) {
    if (isMuted) {
      return 'DESACTIVAR';
    } else {
      return 'SILENCIO';
    }
  }

  @override
  String toggleMuteUnmuteGroupText({required bool isMuted}) {
    if (isMuted) {
      return 'Activar grupo';
    } else {
      return 'Silenciar grupo';
    }
  }

  @override
  String get linkDisabledDetails => 'No se permite enviar enlaces en esta conversación.';

  @override
  String get linkDisabledError => 'Los enlaces están deshabilitados';

  @override
  String unreadMessagesSeparatorText() => 'Nuevos mensajes';

  @override
  String unreadMessagesSeparatorLabel({required int count}) {
    return Intl.plural(
      count,
      one: '$count mensaje sin leer',
      other: '$count mensajes sin leer',
      locale: localeName,
    );
  }

  @override
  String get enableFileAccessMessage => 'Habilite el acceso a los archivos para poder compartirlos con amigos.';

  @override
  String get allowFileAccessMessage => 'Permitir el acceso a los archivos';

  @override
  String get markAsUnreadLabel => 'Marcar como no leído';

  @override
  String unreadCountIndicatorLabel({required int unreadCount}) {
    return '$unreadCount no leídos';
  }

  @override
  String get markUnreadError =>
      'Error al marcar el mensaje como no leído. No se pueden marcar mensajes'
      ' no leídos más antiguos que los últimos 100 mensajes del canal.';

  @override
  String createPollLabel({bool isNew = false}) {
    if (isNew) return 'Crear un nuevo sondeo';
    return 'Crear sondeo';
  }

  @override
  String questionLabel({bool isPlural = false}) {
    if (isPlural) return 'Preguntas';
    return 'Pregunta';
  }

  @override
  String get askAQuestionLabel => 'Hacer una pregunta';

  @override
  String? pollQuestionValidationError(int length, Range<int> range) {
    final (:min, :max) = range;

    // Check if the question is too short.
    if (min != null && length < min) {
      return 'La pregunta debe tener al menos $min caracteres';
    }

    // Check if the question is too long.
    if (max != null && length > max) {
      return 'La pregunta no puede tener más de $max caracteres';
    }

    return null;
  }

  @override
  String optionLabel({bool isPlural = false}) {
    if (isPlural) return 'Opciones';
    return 'Opción';
  }

  @override
  String get pollOptionEmptyError => 'Esta opción no puede estar vacía';

  @override
  String get pollOptionDuplicateError => 'Las opciones no pueden ser iguales';

  @override
  String get addAnOptionLabel => 'Añadir una opción';

  @override
  String get multipleAnswersLabel => 'Respuestas múltiples';

  @override
  String get maximumVotesPerPersonLabel => 'Máximo de votos por persona';

  @override
  String? maxVotesPerPersonValidationError(int votes, Range<int> range) {
    final (:min, :max) = range;

    if (min != null && votes < min) {
      return 'El recuento de votos debe ser al menos $min';
    }

    if (max != null && votes > max) {
      return 'El recuento de votos no puede ser superior a $max';
    }

    return null;
  }

  @override
  String get anonymousPollLabel => 'Encuesta anónima';

  @override
  String get pollOptionsLabel => 'Opciones de la encuesta';

  @override
  String get suggestAnOptionLabel => 'Sugerir una opción';

  @override
  String get enterANewOptionLabel => 'Ingresar una nueva opción';

  @override
  String get addACommentLabel => 'Agregar un comentario';

  @override
  String get pollCommentsLabel => 'Comentarios de la encuesta';

  @override
  String get updateYourCommentLabel => 'Actualizar tu comentario';

  @override
  String get enterYourCommentLabel => 'Ingresa tu comentario';

  @override
  String get endVoteConfirmationTitle => '¿Estás seguro de que quieres finalizar la votación?';

  @override
  String get endVoteConfirmationMessage =>
      '¿Quieres finalizar esta encuesta ahora? Nadie podrá votar en esta encuesta.';

  @override
  String get deletePollOptionLabel => 'Eliminar opción';

  @override
  String get deletePollOptionQuestion => '¿Estás seguro de que quieres eliminar esta opción?';

  @override
  String get createLabel => 'Crear';

  @override
  String get endLabel => 'Finalizar';

  @override
  String pollVotingModeLabel(PollVotingMode votingMode) {
    return votingMode.when(
      disabled: () => 'Votación finalizada',
      unique: () => 'Seleccionar uno',
      limited: (count) => 'Seleccionar hasta $count',
      all: () => 'Seleccionar uno o más',
    );
  }

  @override
  String seeAllOptionsLabel({int? count}) {
    if (count == null) return 'Ver todas las opciones';
    return 'Ver todas las $count opciones';
  }

  @override
  String get viewCommentsLabel => 'Ver comentarios';

  @override
  String get viewResultsLabel => 'Ver resultados';

  @override
  String get endVoteLabel => 'Finalizar votación';

  @override
  String get pollResultsLabel => 'Resultados de la encuesta';

  @override
  String get pollVotesLabel => 'Votos';

  @override
  String showAllVotesLabel({int? count}) {
    if (count == null) return 'Mostrar todos los votos';
    return 'Mostrar todos los $count votos';
  }

  @override
  String get viewAllLabel => 'Ver todo';

  @override
  String voteCountLabel({int? count}) => switch (count) {
    null || < 1 => '0 votos',
    1 => '1 voto',
    _ => '$count votos',
  };

  @override
  String totalVoteCountLabel({int? count}) => switch (count) {
    null || < 1 => '0 votos en total',
    1 => '1 voto en total',
    _ => '$count votos en total',
  };

  @override
  String get noPollVotesLabel => 'No hay votos en la encuesta actualmente';

  @override
  String get loadingPollVotesError => 'Error al cargar los votos de la encuesta';

  @override
  String get repliedToLabel => 'respondido a:';

  @override
  String newThreadsLabel({required int count}) {
    if (count == 1) return '1 nuevo hilo';
    return '$count nuevos hilos';
  }

  @override
  String get loadingLabel => 'Cargando...';

  @override
  String get slideToCancelLabel => 'Desliza para cancelar';

  @override
  String get holdToRecordLabel => 'Mantén pulsado para grabar, suelta para enviar';

  @override
  String get sendAnywayLabel => 'Enviar de todos modos';

  @override
  String get moderatedMessageBlockedText => 'Mensaje bloqueado por políticas de moderación';

  @override
  String get moderationReviewModalTitle => '¿Estás seguro?';

  @override
  String get moderationReviewModalDescription =>
      '''Considera cómo tu comentario podría hacer sentir a los demás y asegúrate de seguir nuestras Directrices de la Comunidad.''';

  @override
  String get emptyMessagePreviewText => '';

  @override
  String get voiceRecordingText => 'Grabación de voz';

  @override
  String get audioAttachmentText => 'Audio';

  @override
  String get imageAttachmentText => 'Imagen';

  @override
  String get videoAttachmentText => 'Video';

  @override
  String get fileAttachmentText => 'Archivo';

  @override
  String get linkAttachmentText => 'Enlace';

  @override
  String filesAttachmentCountText(int count) => count == 1 ? 'Archivo' : '$count archivos';

  @override
  String photosAttachmentCountText(int count) => count == 1 ? 'Foto' : '$count fotos';

  @override
  String videosAttachmentCountText(int count) => count == 1 ? 'Vídeo' : '$count vídeos';

  @override
  String get pollYouVotedText => 'Has votado';

  @override
  String pollSomeoneVotedText(String username) => '$username ha votado';

  @override
  String get pollYouCreatedText => 'Has creado';

  @override
  String pollSomeoneCreatedText(String username) => '$username ha creado';

  @override
  String get draftLabel => 'Borrador';

  @override
  String locationLabel({bool isLive = false}) {
    if (isLive) return 'Ubicación en vivo';
    return 'Ubicación';
  }

  @override
  String get noConversationsYetText => 'Aún no hay conversaciones';

  @override
  String get replyToStartThreadText => 'Responde a un mensaje para iniciar un hilo';

  @override
  String get sendMessageToStartConversationText => 'Envía un mensaje para iniciar la conversación';

  @override
  String get savedForLaterLabel => 'Guardado para después';

  @override
  String get repliedToThreadAnnotationLabel => 'Respondió a un hilo';

  @override
  String get alsoSentInChannelAnnotationLabel => 'También enviado en el canal';

  @override
  String get viewLabel => 'Ver';

  @override
  String get reminderSetLabel => 'Recordatorio establecido';

  @override
  String reminderAtText(String time) => 'Hoy a las $time';

  @override
  String get translatedLabel => 'Traducido';

  @override
  String get originalLabel => 'Original';

  @override
  String get showOriginalLabel => 'Ver original';

  @override
  String get showTranslationLabel => 'Ver traducción';

  @override
  String translatedFromLanguageText(String languageCode) => 'Traducido del ${_languageNameEs(languageCode)}';

  @override
  String get transcriptLabel => 'Transcripción';

  @override
  String get transcribeLabel => 'Transcribir';

  @override
  String get transcribingLabel => 'Transcribiendo…';

  @override
  String get noSpeechDetectedLabel => 'No se detectó voz';

  @override
  String get transcriptUnavailableLabel => 'Transcripción no disponible';

  @override
  String get viewFullTranscriptLabel => 'Ver transcripción completa';

  @override
  String transcribedInLanguagesText(List<String> languageCodes) {
    return 'Transcrito en ${languageCodes.map(_languageNameEs).join(', ')}';
  }

  @override
  String get transcribeVoiceMessageError => 'No se pudo transcribir el mensaje de voz';

  @override
  String get unifiedSearchPeopleLabel => 'Personas';

  @override
  String get unifiedSearchChannelsLabel => 'Canales';

  @override
  String get unifiedSearchMessagesLabel => 'Mensajes';

  @override
  String get unifiedSearchSeeAllLabel => 'Ver todo';

  @override
  String get unifiedSearchEmptyQueryText => 'Empieza a escribir para buscar';

  @override
  String unifiedSearchNoResultsTitle(String query) => 'No hay resultados para "$query"';

  @override
  String get unifiedSearchNoResultsDescription => 'Revisa la ortografía o prueba con otro nombre.';

  @override
  String get unifiedSearchFailedTitle => 'No se pudieron cargar los resultados';

  @override
  String get unifiedSearchFailedDescription => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get unifiedSearchPeopleFailedTitle => 'No se pudieron cargar las personas';

  @override
  String get unifiedSearchChannelsFailedTitle => 'No se pudieron cargar los canales';

  @override
  String get unifiedSearchMessagesFailedTitle => 'No se pudieron cargar los mensajes';

  @override
  String get unifiedSearchSectionFailedDescription => 'El resto de resultados sigue disponible.';

  @override
  String get directMessageLabel => 'Mensaje directo';

  @override
  String unifiedSearchQueryLimitText(int maxLength) => 'Las búsquedas pueden tener hasta $maxLength caracteres';

  @override
  String unifiedSearchResultsForText(String query) => 'Resultados para "$query"';

  @override
  String get createPollPromptLabel => '¡Crea una encuesta y deja que todos voten!';

  @override
  String get takePhotoAndShareLabel => 'Toma una foto y comparte';

  @override
  String get takeVideoAndShareLabel => 'Graba un video y comparte';

  @override
  String get openCameraLabel => 'Abrir cámara';

  @override
  String get selectFilesToShareLabel => 'Selecciona archivos para compartir';

  @override
  String get openFilesLabel => 'Abrir archivos';

  @override
  String get unsupportedAttachmentLabel => 'Archivo adjunto no compatible';

  @override
  String get confirmLabel => 'CONFIRMAR';

  @override
  String get emptyReactionsText => 'Aún no hay reacciones';

  @override
  String get loadingReactionsError => 'Error al cargar las reacciones';

  @override
  String get tapToRemoveReactionLabel => 'Toca para eliminar';

  @override
  String reactionsCountText(int count) => '$count reacciones';

  @override
  String get justNowLabel => 'Ahora mismo';

  @override
  String replyToUserLabel(String userName) => 'Responder a $userName';

  @override
  String get multipleAnswersDescription => 'Seleccionar más de una opción';

  @override
  String maximumVotesPerPersonDescription([Range<int>? range]) {
    final (:min, :max) = range ?? (min: 2, max: 10);
    return 'Elige entre $min\u2013$max opciones';
  }

  @override
  String get anonymousPollDescription => 'Ocultar quién votó';

  @override
  String get suggestAnOptionDescription => 'Permitir que otros añadan opciones';

  @override
  String get addACommentDescription => 'Permitir que otros añadan comentarios';

  @override
  String get notifyChannelText => 'Notificar a todos en este canal';

  @override
  String get notifyHereText => 'Notificar a todos los miembros en línea de este canal';

  @override
  String notifyRoleText(String role) => 'Notificar a todos los miembros $role';

  @override
  String scheduledMessageSendAtText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final localScheduledAt = scheduledAt.toLocal();
    final date = DateFormat.MMMEd(localeName).format(localScheduledAt);
    final time = _formatTime(localScheduledAt, use24HourFormat: use24HourFormat);
    return 'Enviar el $date a las $time';
  }

  @override
  String scheduledMessageScheduledForText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final localScheduledAt = scheduledAt.toLocal();
    final date = DateFormat.MMMEd(localeName).format(localScheduledAt);
    final time = _formatTime(localScheduledAt, use24HourFormat: use24HourFormat);
    return 'Programado para el $date a las $time';
  }

  @override
  String get scheduledMessageSendingLabel => 'Enviando…';

  @override
  String get scheduledMessageUploadingLabel => 'Subiendo…';

  @override
  String get scheduledMessageAttachmentUploadFailedText => 'No se pudo subir el archivo adjunto.';

  @override
  String get scheduledThreadReplyPrefixText => 'Respuesta en hilo:';

  @override
  String scheduledQuoteReplyPrefixText({String? name}) {
    if (name == null) return 'Respuesta:';
    return 'Respuesta a $name:';
  }

  @override
  String scheduledMessageFailureText({
    ScheduledMessageFailure? failure,
    bool isQuoteDeleted = false,
  }) {
    return switch (failure) {
      ScheduledMessageUpdatingFailed() => 'La edición no se guardó. La versión anterior sigue programada.',
      ScheduledMessageSchedulingFailed() => 'No se pudo programar.',
      ScheduledMessageSendingFailed(reason: .internalError) => 'Algo salió mal. Inténtalo de nuevo',
      ScheduledMessageSendingFailed(reason: .channelDeleted) => 'Este canal fue eliminado',
      ScheduledMessageSendingFailed(reason: .userDeleted) => 'Tu cuenta fue eliminada',
      ScheduledMessageSendingFailed(reason: .channelFrozen) => 'Este canal está congelado',
      ScheduledMessageSendingFailed(reason: .banned) => 'No puedes enviar mensajes en este canal',
      ScheduledMessageSendingFailed(reason: .noPermission) => 'Ya no tienes permiso para publicar aquí',
      ScheduledMessageSendingFailed(reason: .moderationBlocked) => 'Bloqueado por moderación',
      ScheduledMessageSendingFailed(reason: .hookRejected) => 'Rechazado por la aplicación',
      ScheduledMessageSendingFailed(reason: .expired) => 'No enviado: el servicio se retrasó',
      ScheduledMessageSendingFailed(reason: .pendingNotSupported) =>
        'Este canal ahora requiere aprobación. Prográmalo de nuevo.',
      ScheduledMessageSendingFailed(reason: .invalidMessage) when isQuoteDeleted =>
        'El mensaje citado fue eliminado. Edítalo para quitar la cita.',
      ScheduledMessageSendingFailed(reason: .invalidMessage) =>
        'El mensaje ya no cumple los límites de la aplicación. Edítalo.',
      _ => 'Algo salió mal. Inténtalo de nuevo',
    };
  }

  @override
  String get noScheduledMessagesText => 'No hay mensajes programados';

  @override
  String get loadingScheduledMessagesError => 'No se pudieron cargar los mensajes programados';

  @override
  String get editAndRescheduleLabel => 'Editar y reprogramar';

  @override
  String get rescheduleLabel => 'Reprogramar';

  @override
  String get sendNowLabel => 'Enviar ahora';

  @override
  String get scheduleMessageLabel => 'Programar mensaje';

  @override
  String get rescheduleMessageLabel => 'Reprogramar mensaje';

  @override
  String get customTimeLabel => 'Hora personalizada';

  @override
  String scheduleTomorrowText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final time = _formatTime(scheduledAt.toLocal(), use24HourFormat: use24HourFormat);
    return 'Mañana a las $time';
  }

  @override
  String scheduleWeekdayText({required DateTime scheduledAt, bool use24HourFormat = false}) {
    final local = scheduledAt.toLocal();
    final weekday = toBeginningOfSentenceCase(DateFormat.EEEE(localeName).format(local), localeName);
    final time = _formatTime(local, use24HourFormat: use24HourFormat);
    return '$weekday a las $time';
  }

  @override
  String messageToLabel({required String channelName}) => 'Mensaje para $channelName';

  @override
  String get dateLabel => 'Fecha';

  @override
  String get timeLabel => 'Hora';

  @override
  String get scheduleLabel => 'Programar';

  @override
  String sentInYourTimeZoneText({required String timeZone}) => 'Se envía en tu zona horaria ($timeZone)';

  @override
  String scheduleTooSoonError({required Duration minLeadTime}) {
    final minutes = minLeadTime.inMinutes;
    return Intl.plural(
      minutes,
      one: 'Elige una hora dentro de al menos $minutes minuto',
      other: 'Elige una hora dentro de al menos $minutes minutos',
      locale: localeName,
    );
  }

  @override
  String get rescheduleTooSoonError =>
      'Elige una hora posterior. Al editar no se puede enviar un mensaje de inmediato.';

  @override
  String get scheduleTooFarError => 'Está más adelante de lo que permite la aplicación';

  @override
  String scheduleLimitReachedLabel({required int limit}) => 'Límite alcanzado (máx. $limit)';

  @override
  String scheduleUserLimitReachedError({required int limit}) =>
      'Has alcanzado tu límite de $limit mensajes programados.';

  @override
  String get scheduleMessageError => 'No se pudo programar el mensaje. Inténtalo de nuevo';

  @override
  String get scheduleCommandRefusedError => 'Los comandos no se pueden programar. Quita el comando / para continuar.';

  @override
  String get scheduleQuotedMessageDeletedError => 'El mensaje citado se eliminó';

  @override
  String get scheduleMessageRefusedError => 'Este mensaje no se puede programar';

  @override
  String scheduledMessagesCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count mensaje programado',
      other: '$count mensajes programados',
      locale: localeName,
    );
  }

  @override
  String scheduledRepliesCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count respuesta programada',
      other: '$count respuestas programadas',
      locale: localeName,
    );
  }

  @override
  String scheduledMessagesFailedCountText({required int count}) {
    return Intl.plural(
      count,
      one: '$count no se pudo enviar',
      other: '$count no se pudieron enviar',
      locale: localeName,
    );
  }

  @override
  String scheduledMessagesLimitText({required int count, required int limit}) {
    return '$count de $limit mensajes programados';
  }
}

class _AccessibilityTranslationsEs extends AccessibilityTranslations {
  const _AccessibilityTranslationsEs({super.localeName = 'es'});

  @override
  String get sendMessageTooltip => 'Enviar mensaje';

  @override
  String get saveEditTooltip => 'Guardar edición';

  @override
  String get sendCommandTooltip => 'Enviar comando';

  @override
  String slowModeTooltip({required int seconds}) {
    if (seconds == 1) return 'Modo lento: 1 segundo';
    return 'Modo lento: $seconds segundos';
  }

  @override
  String get recordVoiceRecordingLabel => 'Grabar mensaje de voz';

  @override
  String get scheduleMessageHint => 'Programar mensaje';

  @override
  String get cancelRecordingTooltip => 'Cancelar grabación';

  @override
  String get stopRecordingTooltip => 'Detener grabación';

  @override
  String get pauseRecordingTooltip => 'Pausar grabación';

  @override
  String get resumeRecordingTooltip => 'Reanudar grabación';

  @override
  String get sendRecordingTooltip => 'Enviar grabación';

  @override
  String recordingDurationLabel({required Duration duration}) => 'Duración de grabación, ${formatDuration(duration)}';

  @override
  String voiceRecordingPreviewPlayLabel({required Duration duration}) =>
      'Reproducir grabación de voz, ${formatDuration(duration)}';

  @override
  String voiceRecordingPreviewPauseLabel({required Duration duration}) =>
      'Pausar grabación de voz, ${formatDuration(duration)}';

  @override
  String get attachmentPickerTooltip => 'Alternar selector de archivos adjuntos';

  @override
  String get attachmentPickerOpenHint => 'toca dos veces para abrir el selector de archivos adjuntos';

  @override
  String get attachmentPickerCloseHint => 'toca dos veces para cerrar el selector de archivos adjuntos';

  @override
  String get attachmentPickerOpenTapHint => 'abrir selector de archivos adjuntos';

  @override
  String get attachmentPickerCloseTapHint => 'cerrar selector de archivos adjuntos';

  @override
  String get attachmentPickerOpenedAnnouncement => 'Selector de archivos adjuntos abierto';

  @override
  String get attachmentPickerClosedAnnouncement => 'Selector de archivos adjuntos cerrado';

  @override
  String voiceRecordingAttachmentLabel({Duration? duration}) {
    if (duration == null) return 'Mensaje de voz';
    return 'Mensaje de voz, ${formatDuration(duration)}';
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
  String get outgoingReplyToOwnMessageLabel => 'Respondiste a tu propio mensaje';

  @override
  String outgoingReplyToMessageLabel({required String authorName}) => 'Respondiste al mensaje de $authorName';

  @override
  String incomingReplyToOwnMessageLabel({required String replierName}) => '$replierName respondió a tu mensaje';

  @override
  String incomingReplyToMessageLabel({required String replierName, required String authorName}) =>
      '$replierName respondió al mensaje de $authorName';

  @override
  String get voiceRecordingPlayTooltip => 'Reproducir';

  @override
  String get voiceRecordingPauseTooltip => 'Pausa';

  @override
  String get voiceRecordingLoadingTooltip => 'Cargando';

  @override
  String get channelInfoLabel => 'Información del canal';

  @override
  String get messageActionsLabel => 'Acciones del mensaje';

  @override
  String scheduledMessageSendAtLabel({required DateTime scheduledAt}) {
    final date = formatDateTime(scheduledAt.toLocal());
    return 'Programado para el $date';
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
  String get selectMediaTapHint => 'seleccionar';

  @override
  String get deselectMediaTapHint => 'deseleccionar';

  @override
  String get outgoingMessagePreviewLabel => 'Tú';

  @override
  String incomingMessagePreviewLabel({String? senderName}) {
    return senderName ?? 'Mensaje';
  }

  @override
  String outgoingMessageLabel({required String body}) => 'Dijiste, $body';

  @override
  String incomingMessageLabel({required String senderName, required String body}) => '$senderName dijo, $body';

  @override
  String outgoingDeletedMessageLabel({required String body}) => 'Tú, $body';

  @override
  String incomingDeletedMessageLabel({required String senderName, required String body}) => '$senderName, $body';

  @override
  String get pollPreviewLabel => 'Encuesta';

  @override
  String get draftPreviewLabel => 'Borrador';

  @override
  String get messageSendingStatusLabel => 'Enviando';

  @override
  String get messageSentStatusLabel => 'Enviado';

  @override
  String get messageDeliveredStatusLabel => 'Entregado';

  @override
  String get messageReadStatusLabel => 'Leído';

  @override
  String get messageFailedStatusLabel => 'No se pudo enviar el mensaje';

  @override
  String unreadMessagesLabel({required int count}) {
    return Intl.plural(
      count,
      one: '$count mensaje sin leer',
      other: '$count mensajes sin leer',
      locale: localeName,
    );
  }

  @override
  String get channelGroupLabel => 'Grupo';

  @override
  String unifiedSearchSeeAllLabel({required String section}) => 'Ver todo: $section';

  @override
  String get systemMessagePreviewLabel => 'Sistema';

  @override
  String get channelMutedLabel => 'silenciado';

  @override
  String get channelPinnedLabel => 'fijado';

  @override
  String get channelMarkedUnreadLabel => 'marcado como no leído';

  @override
  String get savePollTooltip => 'Guardar encuesta';

  @override
  String removePollOptionTooltip({String? optionText}) {
    final trimmed = optionText?.trim();
    if (trimmed == null || trimmed.isEmpty) return 'Eliminar opción';
    return 'Eliminar opción $trimmed';
  }

  @override
  String get recordingStartedAnnouncement =>
      'Grabación iniciada. Desliza a la izquierda para cancelar. Desliza hacia arriba para bloquear.';

  @override
  String get recordingLockedAnnouncement => 'Grabación bloqueada';

  @override
  String get recordingStoppedAnnouncement => 'Grabación detenida';

  @override
  String get recordingPausedAnnouncement => 'Grabación en pausa';

  @override
  String get recordingResumedAnnouncement => 'Grabación reanudada';

  @override
  String get recordingCancelledAnnouncement => 'Grabación cancelada';

  @override
  String get recordingCompletedAnnouncement => 'Grabación completada';

  @override
  String get imageAttachmentAddedAnnouncement => 'Foto añadida';

  @override
  String get imageAttachmentRemovedAnnouncement => 'Foto eliminada';

  @override
  String get videoAttachmentAddedAnnouncement => 'Vídeo añadido';

  @override
  String get videoAttachmentRemovedAnnouncement => 'Vídeo eliminado';

  @override
  String get gifAttachmentAddedAnnouncement => 'GIF añadido';

  @override
  String get gifAttachmentRemovedAnnouncement => 'GIF eliminado';

  @override
  String get fileAttachmentAddedAnnouncement => 'Archivo añadido';

  @override
  String get fileAttachmentRemovedAnnouncement => 'Archivo eliminado';

  @override
  String get voiceRecordingAttachmentAddedAnnouncement => 'Mensaje de voz añadido';

  @override
  String get voiceRecordingAttachmentRemovedAnnouncement => 'Mensaje de voz eliminado';

  @override
  String get attachmentAddedAnnouncement => 'Archivo adjunto añadido';

  @override
  String get attachmentRemovedAnnouncement => 'Archivo adjunto eliminado';

  @override
  String attachmentsAddedAnnouncement({required int count}) {
    return Intl.plural(
      count,
      one: '$count archivo adjunto añadido',
      other: '$count archivos adjuntos añadidos',
      locale: localeName,
    );
  }

  @override
  String attachmentsRemovedAnnouncement({required int count}) {
    return Intl.plural(
      count,
      one: '$count archivo adjunto eliminado',
      other: '$count archivos adjuntos eliminados',
      locale: localeName,
    );
  }

  @override
  String formatRecentDateTime(DateTime date) {
    if (date.isWithinLastMinute) return 'Ahora mismo';

    final localDate = date.toLocal();
    final jiffyDate = Jiffy.parseFromDateTime(localDate);
    final time = jiffyDate.jm;

    if (localDate.isToday) return 'Hoy a las $time';
    if (localDate.isYesterday) return 'Ayer a las $time';
    if (localDate.isWithinLastWeek) return '${jiffyDate.EEEE} a las $time';
    if (localDate.isInSameYear) {
      return '${jiffyDate.format(pattern: 'd MMM')} a las $time';
    }
    return '${jiffyDate.format(pattern: 'd MMM yyyy')} a las $time';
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
String _languageNameEs(String code) => _languageNamesEs[code] ?? code.toUpperCase();

const _languageNamesEs = <String, String>{
  'af': 'Afrikáans',
  'sq': 'Albanés',
  'am': 'Amárico',
  'ar': 'Árabe',
  'hy': 'Armenio',
  'as': 'Asamés',
  'az': 'Azerbaiyano',
  'ba': 'Baskir',
  'eu': 'Euskera',
  'be': 'Bielorruso',
  'bn': 'Bengalí',
  'bs': 'Bosnio',
  'br': 'Bretón',
  'bg': 'Búlgaro',
  'my': 'Birmano',
  'yue': 'Cantonés',
  'ca': 'Catalán',
  'zh': 'Chino (simplificado)',
  'zh-TW': 'Chino (tradicional)',
  'hr': 'Croata',
  'cs': 'Checo',
  'da': 'Danés',
  'fa-AF': 'Dari',
  'nl': 'Neerlandés',
  'en': 'Inglés',
  'et': 'Estonio',
  'fo': 'Feroés',
  'fi': 'Finlandés',
  'fr': 'Francés',
  'fr-CA': 'Francés (Canadá)',
  'gl': 'Gallego',
  'ka': 'Georgiano',
  'de': 'Alemán',
  'el': 'Griego',
  'gu': 'Guyaratí',
  'ht': 'Criollo haitiano',
  'ha': 'Hausa',
  'haw': 'Hawaiano',
  'he': 'Hebreo',
  'hi': 'Hindi',
  'hu': 'Húngaro',
  'is': 'Islandés',
  'id': 'Indonesio',
  'it': 'Italiano',
  'ja': 'Japonés',
  'jw': 'Javanés',
  'jv': 'Javanés',
  'kn': 'Canarés',
  'kk': 'Kazajo',
  'km': 'Jemer',
  'ko': 'Coreano',
  'lo': 'Lao',
  'la': 'Latín',
  'lv': 'Letón',
  'ln': 'Lingala',
  'lt': 'Lituano',
  'lb': 'Luxemburgués',
  'mk': 'Macedonio',
  'mg': 'Malgache',
  'ms': 'Malayo',
  'ml': 'Malayálam',
  'mt': 'Maltés',
  'mi': 'Maorí',
  'mr': 'Maratí',
  'mn': 'Mongol',
  'ne': 'Nepalí',
  'no': 'Noruego',
  'nn': 'Noruego nynorsk',
  'oc': 'Occitano',
  'ps': 'Pastún',
  'fa': 'Persa',
  'pl': 'Polaco',
  'pt': 'Portugués',
  'pa': 'Panyabí',
  'ro': 'Rumano',
  'ru': 'Ruso',
  'sa': 'Sánscrito',
  'sr': 'Serbio',
  'sn': 'Shona',
  'sd': 'Sindi',
  'si': 'Cingalés',
  'sk': 'Eslovaco',
  'sl': 'Esloveno',
  'so': 'Somalí',
  'es': 'Español',
  'es-MX': 'Español (México)',
  'su': 'Sundanés',
  'sw': 'Swahili',
  'sv': 'Sueco',
  'tl': 'Tagalo',
  'tg': 'Tayiko',
  'ta': 'Tamil',
  'tt': 'Tártaro',
  'te': 'Telugu',
  'th': 'Tailandés',
  'bo': 'Tibetano',
  'tr': 'Turco',
  'tk': 'Turcomano',
  'uk': 'Ucraniano',
  'ur': 'Urdu',
  'uz': 'Uzbeko',
  'vi': 'Vietnamita',
  'cy': 'Galés',
  'yi': 'Yidis',
  'yo': 'Yoruba',
};

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get welcomeBack => '¡Bienvenido de nuevo!';

  @override
  String get loginToContinue => 'Inicia sesión para continuar tu viaje.';

  @override
  String get emailLabel => 'Correo electrónico';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get loginButton => 'INICIAR SESIÓN';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get dontHaveAccount => '¿No tienes una cuenta?';

  @override
  String get signUp => 'Regístrate';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get continueWith => 'O CONTINUAR CON';

  @override
  String get selectLanguageLevel => 'Selecciona tu nivel de idioma';

  @override
  String get freeUserLevelLock =>
      'Los usuarios gratuitos están limitados al nivel principiante. ¡Actualiza a Premium para una mayor dificultad!';

  @override
  String get freeUserLanguageLimit =>
      'Los usuarios gratuitos están limitados a un idioma. ¡Actualiza a Premium para idiomas ilimitados!';

  @override
  String get upgradeToPremium => 'Actualizar a Premium';

  @override
  String get cancel => 'Cancelar';

  @override
  String get upgrade => 'Actualizar';

  @override
  String get resumeLessons => 'Reanudar lecciones';

  @override
  String get resumeLessonsSubtitle =>
      'Continúa justo donde lo dejaste en tus lecciones en solitario.';

  @override
  String get deactivateTopic => 'Desactivar tema';

  @override
  String get deactivateTopicSubtitle =>
      'Pausa tu progreso y elimina esto de tus estudios activos.';

  @override
  String get areYouSure => '¿Estás seguro?';

  @override
  String removeTopicConfirm(String topic) {
    return 'Esto eliminará \'$topic\' de tu lista de estudios activos. Puedes reactivarlo en cualquier momento.';
  }

  @override
  String get deactivate => 'Desactivar';

  @override
  String topicDeactivated(String topic) {
    return '$topic desactivado';
  }

  @override
  String get maybeLater => 'Tal vez más tarde';

  @override
  String get startLearning => 'Empezar a aprender';

  @override
  String get chooseExperience =>
      'Elige la experiencia de aprendizaje que mejor se adapte a tus objetivos.';

  @override
  String get soloJourney => 'Viaje en solitario';

  @override
  String get soloJourneySubtitle =>
      'Domina los conceptos básicos a tu propio ritmo.';

  @override
  String get groupChallenge => 'Desafío grupal';

  @override
  String get groupChallengeSubtitle =>
      'Colabora y compite con otros estudiantes.';

  @override
  String addedToGroupStudy(String topic) {
    return '¡$topic añadido al estudio grupal!';
  }

  @override
  String get fullImmersion => 'Inmersión total';

  @override
  String get fullImmersionSubtitle =>
      'La forma más efectiva. Incluye solitario + grupal.';

  @override
  String get notNow => 'Ahora no';

  @override
  String get recommended => 'Recomendado';

  @override
  String get missedTopics => 'Temas omitidos';

  @override
  String get missedMessages => 'Mensajes perdidos';

  @override
  String get newTopic => 'Añadir tema';

  @override
  String get alreadyStudying => 'Ya estás estudiando';

  @override
  String get howToProceed => '¿Cómo te gustaría proceder?';

  @override
  String get shoppingGroceriesTitle => 'Compras y comestibles';

  @override
  String get shoppingGroceriesSubtitle =>
      'Preguntar por precios, artículos comunes.';

  @override
  String get restaurantDiningTitle => 'Restaurante y cena';

  @override
  String get restaurantDiningSubtitle =>
      'Pedir comida, hablar con el personal.';

  @override
  String get drivingTrafficTitle => 'Conducción y tráfico';

  @override
  String get drivingTrafficSubtitle =>
      'Conducir un vehículo respetando las señales de tráfico.';

  @override
  String get atAirportTitle => 'En el aeropuerto';

  @override
  String get atAirportSubtitle => 'Facturación, embarque, aduana.';

  @override
  String get weddingsEventsTitle => 'Bodas y eventos';

  @override
  String get weddingsEventsSubtitle => 'Asistir a bodas, fiestas y eventos.';

  @override
  String get meetingNewPeopleTitle => 'Conocer gente nueva';

  @override
  String get meetingNewPeopleSubtitle =>
      'Presentaciones, saludos, charla trivial.';

  @override
  String get bankingFinanceTitle => 'Banca y finanzas';

  @override
  String get bankingFinanceSubtitle =>
      'Mercado monetario, cheques, crédito y débito';

  @override
  String get insuranceServicesTitle => 'Seguros y servicios';

  @override
  String get insuranceServicesSubtitle => 'Pólizas de seguro y primas';

  @override
  String get healthFitnessTitle => 'Salud y fitness';

  @override
  String get healthFitnessSubtitle => 'Citas médicas, rutinas de ejercicio';

  @override
  String get emergencyServicesTitle => 'Servicios de emergencia';

  @override
  String get emergencyServicesSubtitle => 'Ambulancia, bomberos, policía';

  @override
  String get familyFriendsTitle => 'Familia y Amigos';

  @override
  String get familyFriendsSubtitle => 'Describe a tus seres queridos';

  @override
  String get foodDiningTitle => 'Comida y Restaurantes';

  @override
  String get foodDiningSubtitle => 'Pide tu comida favorita';

  @override
  String get greetingsMannersTitle => 'Saludos y Modales';

  @override
  String get greetingsMannersSubtitle => 'Aprende a saludar';

  @override
  String get schoolEducationTitle => 'Escuela y Educación';

  @override
  String get schoolEducationSubtitle => 'Educación, ir a la escuela y aprender';

  @override
  String get travelDirectionsTitle => 'Viajes y Direcciones';

  @override
  String get travelDirectionsSubtitle => 'Pide indicaciones';

  @override
  String get noLearningTopics => 'No hay temas de aprendizaje disponibles.';

  @override
  String get premium => 'PREMIUM';

  @override
  String get welcomeBackGreeting => 'Bienvenido de nuevo,';

  @override
  String get upgradeNow => 'Actualizar ahora';

  @override
  String get freeUserTopicLimit =>
      'Los usuarios gratuitos solo pueden usar temas predeterminados. ¡Actualízate para crear tus propios temas de aprendizaje personalizados y desbloquear todo el potencial de LinguaLeap!';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get userNotFound => 'Perfil de usuario no encontrado.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage% hacia el siguiente nivel';
  }

  @override
  String get strength => 'Fortaleza';

  @override
  String get learning => 'Aprendizaje';

  @override
  String get noLanguagesSelected => 'No hay idiomas seleccionados';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get signingOut => 'Cerrando sesión...';

  @override
  String get bio => 'Biografía';

  @override
  String get bioPlaceholder => 'Cuéntale a la comunidad sobre ti...';

  @override
  String get editBio => 'Editar biografía';

  @override
  String get saveBio => 'Guardar biografía';

  @override
  String get bioLimitError =>
      'La sección Acerca de no puede exceder los 150 caracteres';

  @override
  String get bioUpdateSuccess => 'Biografía actualizada con éxito';

  @override
  String get profilePictureUpdateSuccess => '¡Foto de perfil actualizada!';

  @override
  String profilePictureUpdateError(String error) {
    return 'Error al actualizar la imagen: $error';
  }

  @override
  String get location => 'Ubicación';

  @override
  String get noLocationSet => 'No se ha establecido ninguna ubicación';

  @override
  String get locationMatchmakingPrompt =>
      'Establece tu ubicación para aparecer en el emparejamiento';

  @override
  String locationUpdateSuccess(String country) {
    return 'Ubicación actualizada a $country';
  }

  @override
  String get locationGpsError =>
      'No se pudo determinar la ubicación. Por favor, comprueba los ajustes de tu GPS.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get themeMode => 'Modo de tema';

  @override
  String get lightTheme => 'Tema claro';

  @override
  String get darkTheme => 'Tema oscuro';

  @override
  String get languageLevel => 'Nivel de idioma';

  @override
  String get notSet => 'No establecido';

  @override
  String get editLearningLanguages => 'Editar idiomas de aprendizaje';

  @override
  String get noLanguagesSelectedYet => 'Aún no se han seleccionado idiomas.';

  @override
  String get dailyReminders => 'Recordatorios de aprendizaje diarios';

  @override
  String get dailyRemindersSubtitle =>
      'Recibe frases de práctica diaria para tus temas';

  @override
  String get dailyRemindersEnabled => 'Recordatorios diarios activados';

  @override
  String get dailyRemindersDisabled => 'Recordatorios diarios desactivados';

  @override
  String get locationDiscoverability => 'Descubribilidad de ubicación';

  @override
  String get locationDiscoverabilitySubtitle =>
      'Permite que otros vean tu ubicación en Match Web';

  @override
  String get locationDiscoverabilityEnabled =>
      'Descubribilidad de ubicación activada';

  @override
  String get locationDiscoverabilityDisabled =>
      'Descubribilidad de ubicación desactivada';

  @override
  String get deactivateAccount => 'Desactivar cuenta';

  @override
  String get deactivateAccountConfirm =>
      '¿Estás seguro? Esta acción es permanente y no podrás volver a entrar en tu cuenta.';

  @override
  String get deactivatingAccount => 'Desactivando cuenta...';

  @override
  String deactivateAccountError(String error) {
    return 'Error al desactivar: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'Los niveles superiores están bloqueados. ¡Actualiza a Premium para cambiar tu dificultad!';

  @override
  String languageLevelUpdated(String strength) {
    return 'Nivel de idioma actualizado a $strength';
  }

  @override
  String get myGroups => 'Mis grupos';

  @override
  String get joinGroup => 'Unirse a un grupo';

  @override
  String get join => 'Unirse';

  @override
  String get enterGroupCode => 'Introducir código de grupo';

  @override
  String get joinGroupSuccess => '¡Se ha unido al grupo con éxito!';

  @override
  String get noGroupsJoined =>
      'Aún no estás en ningún grupo.\n¡Crea uno para empezar!';

  @override
  String get newGroup => 'NUEVO GRUPO';

  @override
  String pendingInvitations(int count) {
    return 'Invitaciones pendientes ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'Idioma: $language';
  }

  @override
  String get decline => 'Rechazar';

  @override
  String get accept => 'Aceptar';

  @override
  String get joinedGroupSuccess => '¡Se ha unido al grupo con éxito!';

  @override
  String inviteToGroup(String groupName) {
    return 'Invitar a $groupName';
  }

  @override
  String get searchByPlaceholder => 'Buscar por nombre o correo...';

  @override
  String get typeToFindUsers => 'Escribe para buscar usuarios';

  @override
  String get noUsersMatched => 'No hay usuarios que coincidan con tu búsqueda';

  @override
  String get invite => 'Invitar';

  @override
  String invitationSent(String displayName) {
    return '¡Invitación enviada a $displayName!';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'Miembros de $groupName';
  }

  @override
  String get creator => 'Creador';

  @override
  String get member => 'Miembro';

  @override
  String get removeMember => '¿Eliminar miembro?';

  @override
  String removeMemberConfirm(String displayName) {
    return '¿Estás seguro de que quieres eliminar a $displayName de este grupo?';
  }

  @override
  String get remove => 'Eliminar';

  @override
  String memberRemoved(String displayName) {
    return '$displayName eliminado.';
  }

  @override
  String get leaveGroup => '¿Salir del grupo?';

  @override
  String leaveGroupConfirm(String groupName) {
    return '¿Estás seguro de que quieres salir de \"$groupName\"?';
  }

  @override
  String get leave => 'Salir';

  @override
  String get leftGroupSuccess => 'Has salido del grupo.';

  @override
  String get deleteGroup => '¿Eliminar grupo?';

  @override
  String deleteGroupConfirm(String groupName) {
    return '¿Estás seguro de que quieres eliminar permanentemente \"$groupName\"? Esta acción no se puede deshacer.';
  }

  @override
  String get delete => 'Eliminar';

  @override
  String get deleteGroupSuccess => 'Grupo eliminado con éxito.';

  @override
  String groupCodeLabel(String code) {
    return 'Código: $code';
  }

  @override
  String get codeCopied => '¡Código copiado al portapapeles!';

  @override
  String get manageMembers => 'Gestionar miembros';

  @override
  String get deleteGroupMenu => 'Eliminar grupo';

  @override
  String get leaveGroupMenu => 'Salir del grupo';

  @override
  String memberCount(int count, int max) {
    return '$count/$max miembros';
  }

  @override
  String get freeUserGroupLimit =>
      'Los usuarios gratuitos solo pueden crear un grupo. ¡Actualízate para crear grupos ilimitados!';

  @override
  String get createGroup => 'Crear un nuevo grupo';

  @override
  String get groupNamePlaceholder => 'Nombre del grupo, ej. Spanish Group';

  @override
  String get selectLanguagePlaceholder => 'Seleccionar un idioma';

  @override
  String get groupCreateSuccess => '¡Grupo creado con éxito!';

  @override
  String get pleaseSelectLanguage => 'Por favor, selecciona un idioma.';

  @override
  String get groupNameSuffixError =>
      'El nombre debe terminar en \' Group\' (ej. \'Spanish Group\').';

  @override
  String get languageMismatchError =>
      'El nombre no coincide con un idioma compatible';

  @override
  String get groupNamePrefixError =>
      'El nombre debe empezar por un idioma compatible (ej. \'French Group\').';

  @override
  String get groupMottoLabel => 'Lema del grupo';

  @override
  String get groupMottoPlaceholder => 'ej. Aprender español es divertido';

  @override
  String get groupMottoLimitError =>
      'El lema no puede exceder los 25 caracteres';

  @override
  String get joinLinguaLeap => 'Únete a LinguaLeap';

  @override
  String get joinSubtitle => 'Crea una cuenta para comenzar tu viaje.';

  @override
  String get fullNamePlaceholder => 'Nombre completo / Usuario';

  @override
  String get usernameRequired => 'El nombre de usuario es obligatorio';

  @override
  String get usernameTaken => 'El nombre de usuario ya está en uso';

  @override
  String get emailRequired => 'El correo electrónico es obligatorio';

  @override
  String get invalidEmail => 'Dirección de correo electrónico no válida';

  @override
  String get emailExists => 'El correo electrónico ya existe';

  @override
  String get passwordRequired => 'La contraseña es obligatoria';

  @override
  String get passwordMinLength =>
      'La contraseña debe tener al menos 6 caracteres';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden';

  @override
  String get registrationSuccessMessage =>
      '¡Felicidades! Te has registrado con éxito.\nHaz clic en Aceptar para continuar';

  @override
  String get createAccountButton => 'CREAR CUENTA';

  @override
  String get joinWith => 'Unirse con:';

  @override
  String get alreadyHaveAccount => '¿Ya tienes una cuenta? ';

  @override
  String get logIn => 'Iniciar sesión';

  @override
  String get errorTitle => 'Error';

  @override
  String get messageTitle => 'Mensaje';

  @override
  String get opponentDeclined =>
      'El oponente rechazó el emparejamiento. Inténtalo de nuevo más tarde.';

  @override
  String get globalMatchInvite => '¡Invitación a partida global!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '¡$inviterName te desafió a una partida de $language nivel $strength en \"$topic\"!';
  }

  @override
  String get acceptChallenge => 'Aceptar desafío';

  @override
  String get globalMatchAwaiting => 'Emparejamiento global en espera';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'Juega con alguien de tu nivel en $language.';
  }

  @override
  String get voiceGameReady => '¡Juego de voz listo!';

  @override
  String get voiceGameReadySubtitle =>
      'Los miembros de tu grupo han comenzado una partida. ¡Únete ahora para ganar puntos!';

  @override
  String get joinMatch => 'Unirse a la partida';

  @override
  String get friendlyMatchAwaiting => 'Partida amistosa en espera';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'Gana +10 puntos por cada frase correcta.';

  @override
  String get startingGame => 'Iniciando juego...';

  @override
  String get startGameDialogDescription =>
      'Selecciona un tema, una lección y elige con quién quieres jugar de tu grupo.';

  @override
  String get topicLabel => 'Tema';

  @override
  String get lessonLabel => 'Lección';

  @override
  String get selectDifficulty => 'Seleccionar dificultad';

  @override
  String get selectFriendlyPlayers => 'Seleccionar jugadores amistosos (2-5)';

  @override
  String get liveInChat => 'En vivo en el chat';

  @override
  String get away => 'Ausente';

  @override
  String get findMatch => 'BUSCAR PARTIDA';

  @override
  String get friendly => 'AMISTOSA';

  @override
  String get errorSelectTopicStrength =>
      'Por favor, selecciona un tema y una dificultad.';

  @override
  String get errorSelectTopicLessonStrength =>
      'Por favor, selecciona un tema, una lección y una dificultad.';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'Selecciona al menos 2 jugadores para empezar.';

  @override
  String get voiceGameRulesTitle => 'Reglas del juego de voz';

  @override
  String get voiceGameRulesDescription =>
      'Consulta las reglas del juego y los detalles de puntuación a continuación.';

  @override
  String get gotIt => '¡Entendido!';

  @override
  String get findMatchRuleTitle => 'Buscar partida';

  @override
  String get findMatchRuleDescription =>
      'Desafía a oponentes aleatorios a nivel mundial que estén en tu mismo nivel y estudiando el mismo tema.';

  @override
  String get friendlyRuleTitle => 'Amistosa';

  @override
  String get friendlyRuleDescription =>
      'Juega directamente con miembros seleccionados de tu grupo actual. Mínimo - 2 y Máximo - 5';

  @override
  String get scoringRuleTitle => 'Puntuación';

  @override
  String get scoringRuleDescription =>
      'Gana +10 puntos por cada coincidencia fonética correcta o traducción precisa validada por IA.';

  @override
  String get turnsRuleTitle => 'Turnos';

  @override
  String get turnsRuleDescription =>
      'Los jugadores se turnan para hablar. Captura tu voz con el micrófono para la validación en tiempo real.';

  @override
  String get prerequisiteRuleTitle => 'Prerrequisito';

  @override
  String get prerequisiteRuleDescription =>
      'Recomendamos completar las lecciones del \"Canal de aprendizaje\" de un tema antes de jugar para asegurar el vocabulario necesario.';

  @override
  String get difficultyRuleTitle => 'Dificultad';

  @override
  String get difficultyRuleDescription =>
      'Las preguntas del juego se ajustan automáticamente según tu nivel de fortaleza de idioma (Principiante, Intermedio o Pro).';

  @override
  String get fairplayRuleTitle => 'Juego limpio';

  @override
  String get fairplayRuleDescription =>
      'Para que el juego sea divertido y efectivo, evita usar herramientas de traducción externas o diccionarios durante la partida.';

  @override
  String get cancellationRuleTitle => 'Cancelación';

  @override
  String get cancellationRuleDescription =>
      'Puedes rechazar o cancelar invitaciones de partida en cualquier momento. Cancelar una sesión activa termina el juego para todos los jugadores.';

  @override
  String get chatTitle => 'Chat';

  @override
  String get liveNow => 'En vivo ahora:';

  @override
  String get severalTyping => 'Varias personas están escribiendo...';

  @override
  String oneTyping(String name) {
    return '$name está escribiendo...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 y $name2 están escribiendo...';
  }

  @override
  String get typeMessagePlaceholder => 'Escribe un mensaje...';

  @override
  String replyingTo(String name) {
    return 'Respondiendo a $name';
  }

  @override
  String get translationInstruction =>
      'toca el chat una vez para ver la traducción. \ndoble toque para cerrar la traducción';

  @override
  String get editMessageTitle => 'Editar mensaje';

  @override
  String get editMessagePlaceholder => 'Edita tu mensaje...';

  @override
  String get save => 'Guardar';

  @override
  String get cannotSave => 'No se puede guardar';

  @override
  String get messageEmptyError => 'El mensaje no puede estar vacío.';

  @override
  String get speak => 'Hablar';

  @override
  String get reply => 'Responder';

  @override
  String get edit => 'Editar';

  @override
  String get copy => 'Copiar';

  @override
  String get translating => 'Traduciendo...';

  @override
  String get unknownUser => 'Usuario desconocido';

  @override
  String get originalSender => 'Remitente original';

  @override
  String get checking => 'comprobando...';

  @override
  String get edited => '(editado)';

  @override
  String get gameCancelled => 'Juego cancelado. Volviendo al chat...';

  @override
  String get initializingContent => 'Iniciando el contenido del juego...';

  @override
  String get yourTurn => '¡Tu turno!';

  @override
  String waitingForPlayer(int index) {
    return 'Esperando al jugador $index...';
  }

  @override
  String translateToLanguage(String language) {
    return 'Traducir al $language:';
  }

  @override
  String get listening => 'Escuchando...';

  @override
  String get analyzing => 'Analizando...';

  @override
  String get correct => '¡CORRECTO!';

  @override
  String get incorrect => 'INCORRECTO';

  @override
  String get pointsAdded => '+10 puntos';

  @override
  String get congratulations => '¡FELICIDADES!';

  @override
  String get gameOver => 'FIN DEL JUEGO';

  @override
  String get itsADraw => '¡ES UN EMPATE!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '¡$winnerNames GANA!';
  }

  @override
  String get player => 'Jugador';

  @override
  String get backToChat => 'VOLVER AL CHAT';

  @override
  String get playAgain => 'JUGAR DE NUEVO';

  @override
  String get microphonePermission => 'Permiso de micrófono';

  @override
  String get micPermissionDetailed =>
      'Se requiere permiso de micrófono para jugar el juego de voz. Por favor, actívalo en los ajustes de tu dispositivo.';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get micPermissionRequired =>
      'Se requiere permiso de micrófono para jugar al juego de voz.';

  @override
  String get speechNotEnabled =>
      'La voz no está activada o ya se está escuchando.';

  @override
  String get micAlreadyActive => 'El micrófono ya está activo.';

  @override
  String get speechInitFailed =>
      'La inicialización del reconocimiento de voz falló o no fue permitida.';

  @override
  String get gameSessionEnded => 'Sesión de juego finalizada';

  @override
  String get gameSessionEndedDescription =>
      'Esta sesión de juego ha sido cancelada o cerrada por un jugador.';

  @override
  String get findNewMatch => 'Buscar nueva partida';

  @override
  String get endGame => '¿Finalizar juego?';

  @override
  String get endGameConfirm =>
      '¿Estás seguro de que quieres cancelar este juego activo?';

  @override
  String get keepPlaying => 'Seguir jugando';

  @override
  String get cancelGame => 'Cancelar juego';

  @override
  String playerLeftGame(String name) {
    return '$name ha salido del juego.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'Pregunta $count de 10';
  }

  @override
  String get globalMatchmakingTitle => 'Emparejamiento global';

  @override
  String get opponentFound => '¡Oponente encontrado!';

  @override
  String get challengeReceived => '¡Desafío recibido!';

  @override
  String get waitingForResponse => 'Esperando respuesta...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'Esperando a que $name acepte...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name te está esperando...';
  }

  @override
  String get you => 'Tú';

  @override
  String get opponent => 'Oponente';

  @override
  String lookingForPartners(String strength, String language) {
    return 'Buscando compañeros $strength\nen $language...';
  }

  @override
  String get indexRequiredError =>
      'Índice requerido. Consulta la consola para ver el enlace.';

  @override
  String get connectionIssueRetrying => 'Problema de conexión. Reintentando...';

  @override
  String invitationSentTo(String name) {
    return '¡Invitación enviada a $name!';
  }

  @override
  String get failedToSendInvitation => 'Error al enviar la invitación.';

  @override
  String get matchAccepted => '¡PARTIDA ACEPTADA!';

  @override
  String get preparingGame => 'Preparando el juego...';

  @override
  String get tapProfileToInvite => 'Toca un perfil en la red para invitarlo.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'Tema: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => '¿Olvidaste tu contraseña?';

  @override
  String get forgotPasswordDescription =>
      '¡No te preocupes! Introduce tu correo electrónico a continuación para recibir un enlace de restablecimiento de contraseña.';

  @override
  String get sendResetLink => 'ENVIAR ENLACE DE RESTABLECIMIENTO';

  @override
  String get backToLogin => '‹ Volver al inicio de sesión';

  @override
  String get userProfileTitle => 'Perfil de usuario';

  @override
  String get about => 'Acerca de';

  @override
  String get noBioYet => 'Este usuario aún no ha escrito una biografía.';

  @override
  String get loading => 'Cargando...';

  @override
  String get dismiss => 'Descartar';

  @override
  String get selectLanguageForContent =>
      'Selecciona un idioma para la generación de contenido.';

  @override
  String get setLanguageLevelPrompt =>
      'Por favor, establece primero tu nivel de idioma desde tu perfil.';

  @override
  String get generatingQuestions => 'Generando nuevas preguntas...';

  @override
  String get noQuestionsYet => 'Aún no hay preguntas';

  @override
  String get noQuestionsFoundDescription =>
      'No pudimos encontrar ninguna pregunta para tu nivel actual. ¡Haz clic a continuación para generar contenido fresco!';

  @override
  String get generateContent => 'GENERAR CONTENIDO';

  @override
  String questionProgress(int index, int total) {
    return 'PREGUNTA $index DE $total';
  }

  @override
  String get continueLabel => 'CONTINUAR';

  @override
  String get checkAnswer => 'COMPROBAR RESPUESTA';

  @override
  String get gotItLabel => 'ENTENDIDO';

  @override
  String correctAnswerLabel(String answer) {
    return 'Respuesta correcta: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'Guardamos tu progreso para $lesson. ¿Te gustaría continuar o empezar de nuevo?';
  }

  @override
  String get continueQuiz => 'CONTINUAR CUESTIONARIO';

  @override
  String get startOver => 'EMPEZAR DE NUEVO';

  @override
  String get levelUpSuccess => '¡Acabas de subir de nivel tus habilidades!';

  @override
  String get accuracy => 'PRECISIÓN';

  @override
  String get points => 'PUNTOS';

  @override
  String get onboardingTitle1 => 'Aprende a tu manera';

  @override
  String get onboardingDesc1 =>
      'Domina nuevos idiomas con cuestionarios individuales interactivos y planes de lecciones personalizados.';

  @override
  String get onboardingTitle2 => 'Aprender juntos';

  @override
  String get onboardingDesc2 =>
      'Crea o únete a grupos de idiomas para practicar con amigos y aprender unos de otros en tiempo real.';

  @override
  String get onboardingTitle3 => 'Juega y progresa';

  @override
  String get onboardingDesc3 =>
      '¡Desafía a tus amigos en juegos de voz con IA y mira cómo crece tu dominio del idioma!';

  @override
  String get skip => 'SALTAR';

  @override
  String get done => 'LISTO';

  @override
  String get next => 'SIGUIENTE';

  @override
  String get home => 'Inicio';

  @override
  String get groups => 'Grupos';

  @override
  String get profile => 'Perfil';

  @override
  String get createNewTopic => 'Crear nuevo tema';

  @override
  String get topicNameLabel => 'Nombre del tema';

  @override
  String get learningGoalLabel => 'Objetivo de aprendizaje';

  @override
  String get learningGoalHint => 'ej. Dominar la charla de café';

  @override
  String get customLearning => 'Aprendizaje personalizado';

  @override
  String get customLearningSubtitle =>
      'Ingresa un tema que quieras dominar o selecciona una de nuestras sugerencias verificadas a continuación.';

  @override
  String get topicNameHint => 'ej. Charla de café de negocios';

  @override
  String get exploreSuggestions => 'EXPLORAR SUGERENCIAS';

  @override
  String get searchTopics => 'Buscar temas...';

  @override
  String get createTopicButton => 'CREAR TEMA';

  @override
  String get pleaseEnterTopicName => 'Por favor, ingresa un nombre de tema.';

  @override
  String get pleaseEnterLearningGoal => 'Please enter a learning goal.';

  @override
  String get learningGoalTooLong =>
      'Learning goal must not exceed 50 characters.';

  @override
  String topicCreatedSuccess(String topic) {
    return '¡Tema \'$topic\' creado con éxito!';
  }

  @override
  String get failedToCreateTopic => 'Error al crear el tema.';

  @override
  String topicSelected(String topic) {
    return '¡\'$topic\' seleccionado!';
  }

  @override
  String alreadyStudyingTopic(String topic) {
    return 'Ya estás estudiando \'$topic\'. ¿Cómo te gustaría proceder?';
  }

  @override
  String get notifications => 'Notificaciones';

  @override
  String get markAllAsRead => 'Marcar todo como leído';

  @override
  String get noNotificationsYet => 'Aún no hay notificaciones';

  @override
  String get noMissedTopics => 'No hay temas omitidos';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get newMessage => 'Nuevo mensaje';

  @override
  String get groupInvitation => 'Invitación de grupo';

  @override
  String get gameChallenge => 'Desafío de juego';

  @override
  String get dailyPractice => 'Práctica diaria';

  @override
  String get systemAlert => 'Alerta del sistema';

  @override
  String get dailyLife => 'Vida diaria';

  @override
  String get travel => 'Viajes';

  @override
  String get social => 'Social';

  @override
  String get finance => 'Finanzas';

  @override
  String get health => 'Salud';

  @override
  String get noTopicsFound => 'No se encontraron temas aún';

  @override
  String couldNotSaveMessage(String error) {
    return 'No se pudo guardar el mensaje: $error';
  }

  @override
  String get copiedToClipboard => '¡Copiado al portapapeles!';

  @override
  String get goPremium => 'Hacerse Premium';

  @override
  String get billingUnavailable =>
      'Los servicios de facturación no están disponibles actualmente. Asegúrate de haber agregado tus claves API de RevenueCat en purchase_service.dart.';

  @override
  String get purchaseStatus => 'Estado de la compra';

  @override
  String get purchaseSuccessful => '¡Compra exitosa!';

  @override
  String get selectLanguages => 'Seleccionar idiomas';

  @override
  String get languagesUpdated => '¡Idiomas actualizados con éxito!';

  @override
  String languageAdded(String language) {
    return '\'$language\' añadido';
  }

  @override
  String languageRemoved(String language) {
    return '\'$language\' eliminado';
  }

  @override
  String get errorLoadingGameState => 'Error al cargar el estado del juego.';

  @override
  String get proceedToTopic => 'Ir al tema';

  @override
  String get noLessonsAvailable =>
      'Aún no hay lecciones disponibles para este tema. Haz clic en el botón de actualización superior para generar contenido.';

  @override
  String get proceedToQuiz => 'ir al cuestionario';

  @override
  String get proceedToClass => 'ir a clase';

  @override
  String get lessonClassTitle => 'Clase de aprendizaje';

  @override
  String get studyMode => 'Modo Estudio';

  @override
  String get practiceMode => 'Modo Práctica';

  @override
  String get tapToListen => 'Toca para escuchar';

  @override
  String get showTranslation => 'Mostrar traducción';

  @override
  String get hideTranslation => 'Ocultar traducción';

  @override
  String get nextPhrase => 'Siguiente frase';

  @override
  String get previousPhrase => 'Frase anterior';

  @override
  String get completeClass => 'Completar clase';

  @override
  String get classCompleted => '¡Clase completada!';

  @override
  String get classCompletedDesc =>
      'Has dominado las frases clave de esta lección. ¿Listo para el cuestionario?';

  @override
  String get feedbackLegendary => '¡Legendario! 🏆';

  @override
  String get feedbackSpotOn => '¡En el clavo! 🎯';

  @override
  String get feedbackBrilliant => '¡Brillante! ✨';

  @override
  String get feedbackPerfect => '¡Perfecto! ⭐';

  @override
  String get feedbackKeepItUp => '¡Sigue así! 💪';

  @override
  String get feedbackNotQuite => 'No del todo... 😕';

  @override
  String get feedbackOops => '¡Uy! 🛑';

  @override
  String get feedbackAlmostThere => '¡Casi lo tienes! 🤏';

  @override
  String get feedbackKeepGoing => '¡Sigue adelante! 🔄';

  @override
  String get feedbackToughOne => '¡Esa fue difícil! 🧠';

  @override
  String get feedbackExcellent => '¡Excelente! ⭐';

  @override
  String get feedbackGreatJob => '¡Buen trabajo! 👍';

  @override
  String get feedbackKeepPracticing => '¡Sigue practicando! 📚';

  @override
  String get feedbackNiceEffort => '¡Buen esfuerzo! 🌈';

  @override
  String get knownLanguageWarningTitle => 'Advertencia de idioma';

  @override
  String get knownLanguageWarningDescription =>
      'El idioma seleccionado es su idioma conocido. ¿Desea continuar y generar contenido de todos modos?';

  @override
  String get knownLanguageWarningEditDescription =>
      'El idioma seleccionado es su idioma conocido. ¿Desea continuar y agregarlo de todos modos?';

  @override
  String get proceed => 'Continuar';

  @override
  String get noLearningLanguageTitle => 'Se requiere idioma de aprendizaje';

  @override
  String get noLearningLanguageMessage =>
      'Debes seleccionar al menos un idioma de aprendizaje para continuar. Ve a los ajustes para elegir tus idiomas.';

  @override
  String get goToSettings => 'Ir a Ajustes';

  @override
  String get reviewPronunciation => 'Review Pronunciation';

  @override
  String get turnTimedOut => 'Turn timed out!';

  @override
  String get freeUserJoinLimit =>
      'Free users can only join one group. Upgrade for unlimited access!';

  @override
  String get freeUserAcceptLimit =>
      'Free users can only join one group. Upgrade to accept more invites!';

  @override
  String get invitedUserGroupLimit =>
      'This user is already in a group and cannot be invited (Free Tier limit).';

  @override
  String get retryInitialization => 'RETRY INITIALIZATION';

  @override
  String get waitingForHost => 'Waiting for host to start...';

  @override
  String get holdToStartTurn => 'Hold the mic to start your turn!';

  @override
  String waitingForDuration(String duration) {
    return 'You\'ve been waiting for $duration';
  }

  @override
  String keptOpponentWaiting(String duration) {
    return 'You\'ve kept your opponent waiting for $duration';
  }

  @override
  String get opponentTranslating => 'Your opponent is translating...';
}

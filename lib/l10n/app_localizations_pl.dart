// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get welcomeBack => 'Witaj ponownie!';

  @override
  String get loginToContinue => 'Zaloguj się, aby kontynuować swoją podróż.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Hasło';

  @override
  String get loginButton => 'ZALOGUJ SIĘ';

  @override
  String get forgotPassword => 'Zapomniałeś hasła?';

  @override
  String get dontHaveAccount => 'Nie masz konta?';

  @override
  String get signUp => 'Zarejestruj się';

  @override
  String get selectLanguage => 'Wybierz język';

  @override
  String get continueWith => 'LUB KONTYNUUJ PRZEZ';

  @override
  String get selectLanguageLevel => 'Wybierz swój poziom językowy';

  @override
  String get freeUserLevelLock =>
      'Darmowi użytkownicy są ograniczeni do poziomu początkującego. Przejdź na Premium, aby odblokować wyższe poziomy trudności!';

  @override
  String get freeUserLanguageLimit =>
      'Free users are limited to one language. Upgrade to Premium for unlimited languages!';

  @override
  String get upgradeToPremium => 'Przejdź na Premium';

  @override
  String get cancel => 'Anuluj';

  @override
  String get upgrade => 'Ulepsz';

  @override
  String get resumeLessons => 'Wznów lekcje';

  @override
  String get resumeLessonsSubtitle =>
      'Kontynuuj dokładnie tam, gdzie skończyłeś w lekcjach solo.';

  @override
  String get deactivateTopic => 'Dezaktywuj temat';

  @override
  String get deactivateTopicSubtitle =>
      'Wstrzymaj postępy i usuń ten temat z aktywnych nauk.';

  @override
  String get areYouSure => 'Czy jesteś pewien?';

  @override
  String removeTopicConfirm(String topic) {
    return 'To usunie \'$topic\' z Twojej listy aktywnej nauki. Możesz go aktywować ponownie w dowolnym momencie.';
  }

  @override
  String get deactivate => 'Dezaktywuj';

  @override
  String topicDeactivated(String topic) {
    return '$topic dezaktywowany';
  }

  @override
  String get maybeLater => 'Może później';

  @override
  String get startLearning => 'Rozpocznij naukę';

  @override
  String get chooseExperience =>
      'Wybierz sposób nauki, który najlepiej pasuje do Twoich celów.';

  @override
  String get soloJourney => 'Podróż solo';

  @override
  String get soloJourneySubtitle => 'Opanuj podstawy we własnym tempie.';

  @override
  String get groupChallenge => 'Wyzwanie grupowe';

  @override
  String get groupChallengeSubtitle =>
      'Współpracuj i rywalizuj z innymi uczniami.';

  @override
  String addedToGroupStudy(String topic) {
    return '$topic dodany do nauki grupowej!';
  }

  @override
  String get fullImmersion => 'Pełne zanurzenie';

  @override
  String get fullImmersionSubtitle =>
      'Najskuteczniejszy sposób. Zawiera naukę solo i grupową.';

  @override
  String get notNow => 'Nie teraz';

  @override
  String get recommended => 'Polecane';

  @override
  String get missedTopics => 'Przegapione tematy';

  @override
  String get missedMessages => 'Przegapione wiadomości';

  @override
  String get newTopic => 'NOWY TEMAT';

  @override
  String get alreadyStudying => 'You are already studying';

  @override
  String get howToProceed => 'How would you like to proceed?';

  @override
  String get shoppingGroceriesTitle => 'Shopping & Groceries';

  @override
  String get shoppingGroceriesSubtitle => 'Asking for prices, common items.';

  @override
  String get restaurantDiningTitle => 'Restaurant & Dining';

  @override
  String get restaurantDiningSubtitle => 'Ordering food, talking to staff.';

  @override
  String get drivingTrafficTitle => 'Driving & Traffic';

  @override
  String get drivingTrafficSubtitle =>
      'Driving vehicle while obeying traffic signs.';

  @override
  String get atAirportTitle => 'At the Airport';

  @override
  String get atAirportSubtitle => 'Checking in, boarding, customs.';

  @override
  String get weddingsEventsTitle => 'Weddings & Events';

  @override
  String get weddingsEventsSubtitle =>
      'Attending weddings, parties and events.';

  @override
  String get meetingNewPeopleTitle => 'Meeting New People';

  @override
  String get meetingNewPeopleSubtitle =>
      'Introductions, greetings, small talk.';

  @override
  String get bankingFinanceTitle => 'Banking & Finance';

  @override
  String get bankingFinanceSubtitle => 'Money market, checking, credit & debit';

  @override
  String get insuranceServicesTitle => 'Insurance & Services';

  @override
  String get insuranceServicesSubtitle => 'Insurance policies and premiums';

  @override
  String get healthFitnessTitle => 'Health & Fitness';

  @override
  String get healthFitnessSubtitle => 'Medical appointments, exercise routines';

  @override
  String get emergencyServicesTitle => 'Emergency Services';

  @override
  String get emergencyServicesSubtitle => 'Ambulance, fire, police';

  @override
  String get familyFriendsTitle => 'Family & Friends';

  @override
  String get familyFriendsSubtitle => 'Describe your loved ones';

  @override
  String get foodDiningTitle => 'Food & Dining';

  @override
  String get foodDiningSubtitle => 'Order your favorite meal';

  @override
  String get greetingsMannersTitle => 'Greetings & Manners';

  @override
  String get greetingsMannersSubtitle => 'Learn how to say hello';

  @override
  String get schoolEducationTitle => 'School & Education';

  @override
  String get schoolEducationSubtitle => 'Education, going to school & learning';

  @override
  String get travelDirectionsTitle => 'Travel & Directions';

  @override
  String get travelDirectionsSubtitle => 'Ask for directions';

  @override
  String get noLearningTopics => 'Brak dostępnych tematów nauki.';

  @override
  String get premium => 'PREMIUM';

  @override
  String get welcomeBackGreeting => 'Witaj ponownie,';

  @override
  String get upgradeNow => 'Ulepsz teraz';

  @override
  String get freeUserTopicLimit =>
      'Darmowi użytkownicy mogą korzystać tylko z domyślnych tematów. Ulepsz konto, aby tworzyć własne, niestandardowe tematy nauki!';

  @override
  String get profileTitle => 'Profil';

  @override
  String get userNotFound => 'Nie znaleziono profilu użytkownika.';

  @override
  String progressTowardsNextLevel(int percentage) {
    return '$percentage% do następnego poziomu';
  }

  @override
  String get strength => 'Siła';

  @override
  String get learning => 'Nauka';

  @override
  String get noLanguagesSelected => 'Nie wybrano żadnego języka';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get signingOut => 'Wylogowywanie...';

  @override
  String get bio => 'Bio';

  @override
  String get bioPlaceholder => 'Powiedz społeczności coś o sobie...';

  @override
  String get editBio => 'Edytuj bio';

  @override
  String get saveBio => 'Zapisz bio';

  @override
  String get bioLimitError =>
      'Sekcja \'O mnie\' nie może przekraczać 150 znaków';

  @override
  String get bioUpdateSuccess => 'Bio pomyślnie zaktualizowane';

  @override
  String get profilePictureUpdateSuccess => 'Zdjęcie profilowe zaktualizowane!';

  @override
  String profilePictureUpdateError(String error) {
    return 'Nie udało się zaktualizować zdjęcia: $error';
  }

  @override
  String get location => 'Lokalizacja';

  @override
  String get noLocationSet => 'Nie ustawiono lokalizacji';

  @override
  String get locationMatchmakingPrompt =>
      'Ustaw swoją lokalizację, aby pojawiać się w dopasowaniach';

  @override
  String locationUpdateSuccess(String country) {
    return 'Lokalizacja zaktualizowana na $country';
  }

  @override
  String get locationGpsError =>
      'Nie udało się określić lokalizacji. Sprawdź ustawienia GPS.';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get themeMode => 'Tryb motywu';

  @override
  String get lightTheme => 'Jasny motyw';

  @override
  String get darkTheme => 'Ciemny motyw';

  @override
  String get languageLevel => 'Poziom językowy';

  @override
  String get notSet => 'Nie ustawiono';

  @override
  String get editLearningLanguages => 'Edytuj nauczane języki';

  @override
  String get noLanguagesSelectedYet => 'Nie wybrano jeszcze żadnych języków.';

  @override
  String get dailyReminders => 'Codzienne przypomnienia o nauce';

  @override
  String get dailyRemindersSubtitle =>
      'Otrzymuj codzienne zdania do ćwiczeń dla swoich tematów';

  @override
  String get dailyRemindersEnabled => 'Codzienne przypomnienia włączone';

  @override
  String get dailyRemindersDisabled => 'Codzienne przypomnienia wyłączone';

  @override
  String get locationDiscoverability => 'Widoczność lokalizacji';

  @override
  String get locationDiscoverabilitySubtitle =>
      'Pozwól innym widzieć swoją lokalizację w Match Web';

  @override
  String get locationDiscoverabilityEnabled =>
      'Widoczność lokalizacji włączona';

  @override
  String get locationDiscoverabilityDisabled =>
      'Widoczność lokalizacji wyłączona';

  @override
  String get deactivateAccount => 'Dezaktywuj konto';

  @override
  String get deactivateAccountConfirm =>
      'Czy jesteś pewien? Ta akcja jest trwała i nie będziesz mógł ponownie zalogować się na swoje konto.';

  @override
  String get deactivatingAccount => 'Dezaktywacja konta...';

  @override
  String deactivateAccountError(String error) {
    return 'Dezaktywacja nie powiodła się: $error';
  }

  @override
  String get levelLockedUpgradePrompt =>
      'Wyższe poziomy są zablokowane. Przejdź na Premium, aby zmienić trudność!';

  @override
  String languageLevelUpdated(String strength) {
    return 'Poziom językowy zaktualizowany na $strength';
  }

  @override
  String get myGroups => 'Moje grupy';

  @override
  String get joinGroup => 'Dołącz do grupy';

  @override
  String get join => 'Dołącz';

  @override
  String get enterGroupCode => 'Wprowadź kod grupy';

  @override
  String get joinGroupSuccess => 'Pomyślnie dołączono do grupy!';

  @override
  String get noGroupsJoined =>
      'Nie należysz jeszcze do żadnej grupy.\nStwórz jedną, aby zacząć!';

  @override
  String get newGroup => 'NOWA GRUPA';

  @override
  String pendingInvitations(int count) {
    return 'Oczekujące zaproszenia ($count)';
  }

  @override
  String languageLabelWithParam(String language) {
    return 'Język: $language';
  }

  @override
  String get decline => 'Odrzuć';

  @override
  String get accept => 'Akceptuj';

  @override
  String get joinedGroupSuccess => 'Pomyślnie dołączono do grupy!';

  @override
  String inviteToGroup(String groupName) {
    return 'Zaproś do $groupName';
  }

  @override
  String get searchByPlaceholder => 'Szukaj według nazwy lub adresu e-mail...';

  @override
  String get typeToFindUsers => 'Wpisz, aby znaleźć użytkowników';

  @override
  String get noUsersMatched => 'Brak użytkowników pasujących do wyszukiwania';

  @override
  String get invite => 'Zaproś';

  @override
  String invitationSent(String displayName) {
    return 'Zaproszenie wysłane do $displayName!';
  }

  @override
  String membersOfGroup(String groupName) {
    return 'Członkowie $groupName';
  }

  @override
  String get creator => 'Twórca';

  @override
  String get member => 'Członek';

  @override
  String get removeMember => 'Usunąć członka?';

  @override
  String removeMemberConfirm(String displayName) {
    return 'Czy na pewno chcesz usunąć $displayName z tej grupy?';
  }

  @override
  String get remove => 'Usuń';

  @override
  String memberRemoved(String displayName) {
    return 'Usunięto $displayName.';
  }

  @override
  String get leaveGroup => 'Opuścić grupę?';

  @override
  String leaveGroupConfirm(String groupName) {
    return 'Czy na pewno chcesz opuścić grupę \"$groupName\"?';
  }

  @override
  String get leave => 'Opuść';

  @override
  String get leftGroupSuccess => 'Opuściłeś grupę.';

  @override
  String get deleteGroup => 'Usunąć grupę?';

  @override
  String deleteGroupConfirm(String groupName) {
    return 'Czy na pewno chcesz trwale usunąć grupę \"$groupName\"? Tej akcji nie można cofnąć.';
  }

  @override
  String get delete => 'Usuń';

  @override
  String get deleteGroupSuccess => 'Grupa pomyślnie usunięta.';

  @override
  String groupCodeLabel(String code) {
    return 'Kod: $code';
  }

  @override
  String get codeCopied => 'Kod skopiowany do schowka!';

  @override
  String get manageMembers => 'Zarządzaj członkami';

  @override
  String get deleteGroupMenu => 'Usuń grupę';

  @override
  String get leaveGroupMenu => 'Opuść grupę';

  @override
  String memberCount(int count, int max) {
    return '$count/$max członków';
  }

  @override
  String get freeUserGroupLimit =>
      'Darmowi użytkownicy mogą stworzyć tylko jedną grupę. Ulepsz konto, aby tworzyć nieograniczoną liczbę grup!';

  @override
  String get createGroup => 'Stwórz nową grupę';

  @override
  String get groupNamePlaceholder => 'Nazwa grupy np. Grupa hiszpańska';

  @override
  String get selectLanguagePlaceholder => 'Wybierz język';

  @override
  String get groupCreateSuccess => 'Grupa stworzona pomyślnie!';

  @override
  String get pleaseSelectLanguage => 'Wybierz język.';

  @override
  String get groupNameSuffixError =>
      'Nazwa musi kończyć się na \' Group\' (np. \'Spanish Group\').';

  @override
  String get languageMismatchError =>
      'Nazwa nie pasuje do obsługiwanego języka';

  @override
  String get groupNamePrefixError =>
      'Nazwa musi zaczynać się od obsługiwanego języka (np. \'French Group\').';

  @override
  String get groupMottoLabel => 'Group Motto';

  @override
  String get groupMottoPlaceholder => 'e.g. Learning Spanish is fun';

  @override
  String get groupMottoLimitError => 'Motto cannot exceed 25 characters';

  @override
  String get joinLinguaLeap => 'Dołącz do LinguaLeap';

  @override
  String get joinSubtitle => 'Stwórz konto, aby rozpocząć swoją podróż.';

  @override
  String get fullNamePlaceholder => 'Imię i nazwisko / Nazwa użytkownika';

  @override
  String get usernameRequired => 'Nazwa użytkownika jest wymagana';

  @override
  String get usernameTaken => 'Nazwa użytkownika jest już zajęta';

  @override
  String get emailRequired => 'Email jest wymagany';

  @override
  String get invalidEmail => 'Nieprawidłowy adres email';

  @override
  String get emailExists => 'Email już istnieje';

  @override
  String get passwordRequired => 'Hasło jest wymagane';

  @override
  String get passwordMinLength => 'Hasło musi mieć co najmniej 6 znaków';

  @override
  String get passwordsDoNotMatch => 'Hasła nie są identyczne';

  @override
  String get registrationSuccessMessage =>
      'Gratulacje! Zostałeś pomyślnie zarejestrowany.\nKliknij Ok, aby kontynuować';

  @override
  String get createAccountButton => 'STWÓRZ KONTO';

  @override
  String get joinWith => 'Dołącz przez:';

  @override
  String get alreadyHaveAccount => 'Masz już konto? ';

  @override
  String get logIn => 'Zaloguj się';

  @override
  String get errorTitle => 'Błąd';

  @override
  String get messageTitle => 'Wiadomość';

  @override
  String get opponentDeclined =>
      'Przeciwnik odrzucił zaproszenie do meczu. Spróbuj ponownie później.';

  @override
  String get globalMatchInvite => 'Zaproszenie do meczu globalnego!';

  @override
  String globalMatchChallengeDetails(
    String inviterName,
    String strength,
    String topic,
    String language,
  ) {
    return '$inviterName rzucił Ci wyzwanie na mecz $strength w języku $language o temacie \"$topic\"!';
  }

  @override
  String get acceptChallenge => 'Zaakceptuj wyzwanie';

  @override
  String get globalMatchAwaiting => 'Mecz globalny oczekuje';

  @override
  String globalMatchAwaitingSubtitle(String language) {
    return 'Graj z kimś na Twoim poziomie w języku $language.';
  }

  @override
  String get voiceGameReady => 'Gra głosowa gotowa!';

  @override
  String get voiceGameReadySubtitle =>
      'Członkowie Twojej grupy rozpoczęli mecz. Dołącz teraz, aby zdobywać punkty!';

  @override
  String get joinMatch => 'Dołącz do meczu';

  @override
  String get friendlyMatchAwaiting => 'Mecz towarzyski oczekuje';

  @override
  String get friendlyMatchAwaitingSubtitle =>
      'Zdobywaj +10 punktów za każdą poprawną frazę.';

  @override
  String get startingGame => 'Uruchamianie gry...';

  @override
  String get startGameDialogDescription =>
      'Wybierz temat, lekcję i osoby z grupy, z którymi chcesz zagrać.';

  @override
  String get topicLabel => 'Temat';

  @override
  String get lessonLabel => 'Lekcja';

  @override
  String get selectDifficulty => 'Wybierz trudność';

  @override
  String get selectFriendlyPlayers => 'Wybierz graczy (2-5)';

  @override
  String get liveInChat => 'Dostępny na czacie';

  @override
  String get away => 'Niedostępny';

  @override
  String get findMatch => 'ZNAJDŹ MECZ';

  @override
  String get friendly => 'TOWARZYSKI';

  @override
  String get errorSelectTopicStrength => 'Wybierz temat i siłę.';

  @override
  String get errorSelectTopicLessonStrength => 'Wybierz temat, lekcję i siłę.';

  @override
  String get errorSelectAtLeastTwoPlayers =>
      'Wybierz co najmniej 2 graczy, aby zacząć.';

  @override
  String get voiceGameRulesTitle => 'Zasady gry głosowej';

  @override
  String get voiceGameRulesDescription =>
      'Zapoznaj się z zasadami gry i punktacją poniżej.';

  @override
  String get gotIt => 'Rozumiem!';

  @override
  String get findMatchRuleTitle => 'Znajdź mecz';

  @override
  String get findMatchRuleDescription =>
      'Rzuć wyzwanie losowym przeciwnikom z całego świata, którzy są na Twoim poziomie i uczą się tego samego tematu.';

  @override
  String get friendlyRuleTitle => 'Towarzyski';

  @override
  String get friendlyRuleDescription =>
      'Graj bezpośrednio z wybranymi członkami swojej grupy.';

  @override
  String get scoringRuleTitle => 'Punktacja';

  @override
  String get scoringRuleDescription =>
      'Zdobywaj +10 punktów za każde poprawne dopasowanie fonetyczne lub dokładne tłumaczenie zatwierdzone przez AI.';

  @override
  String get turnsRuleTitle => 'Tury';

  @override
  String get turnsRuleDescription =>
      'Gracze mówią na zmianę. Rejestruj głos za pomocą mikrofonu do walidacji w czasie rzeczywistym.';

  @override
  String get prerequisiteRuleTitle => 'Wymagania';

  @override
  String get prerequisiteRuleDescription =>
      'Zalecamy ukończenie lekcji z \"Learning Track\" dla danego tematu przed grą.';

  @override
  String get difficultyRuleTitle => 'Trudność';

  @override
  String get difficultyRuleDescription =>
      'Zadania w grze są automatycznie dobierane na podstawie Twojego poziomu językowego (Początkujący, Średniozaawansowany lub Pro).';

  @override
  String get fairplayRuleTitle => 'Fair Play';

  @override
  String get fairplayRuleDescription =>
      'Aby gra była przyjemna i skuteczna, unikaj korzystania z zewnętrznych narzędzi tłumaczeniowych lub słowników podczas gry.';

  @override
  String get cancellationRuleTitle => 'Anulowanie';

  @override
  String get cancellationRuleDescription =>
      'Możesz odrzucić lub anulować zaproszenie do meczu w dowolnym momencie. Anulowanie aktywnej sesji kończy grę dla wszystkich.';

  @override
  String get chatTitle => 'Czat';

  @override
  String get liveNow => 'Teraz na żywo:';

  @override
  String get severalTyping => 'Kilka osób pisze...';

  @override
  String oneTyping(String name) {
    return '$name pisze...';
  }

  @override
  String twoTyping(String name1, String name2) {
    return '$name1 i $name2 piszą...';
  }

  @override
  String get typeMessagePlaceholder => 'Wpisz wiadomość...';

  @override
  String replyingTo(String name) {
    return 'Odpowiadanie $name';
  }

  @override
  String get translationInstruction =>
      'dotknij wiadomości raz, aby zobaczyć tłumaczenie. \ndotknij dwa razy, aby zamknąć tłumaczenie';

  @override
  String get editMessageTitle => 'Edytuj wiadomość';

  @override
  String get editMessagePlaceholder => 'Edytuj swoją wiadomość...';

  @override
  String get save => 'Zapisz';

  @override
  String get cannotSave => 'Nie można zapisać';

  @override
  String get messageEmptyError => 'Wiadomość nie może być pusta.';

  @override
  String get speak => 'Mów';

  @override
  String get reply => 'Odpowiedz';

  @override
  String get edit => 'Edytuj';

  @override
  String get copy => 'Kopiuj';

  @override
  String get translating => 'Tłumaczenie...';

  @override
  String get unknownUser => 'Nieznany użytkownik';

  @override
  String get originalSender => 'Pierwotny nadawca';

  @override
  String get checking => 'sprawdzanie...';

  @override
  String get edited => '(edytowano)';

  @override
  String get gameCancelled => 'Gra anulowana. Powrót do czatu...';

  @override
  String get initializingContent => 'Inicjalizacja zawartości gry...';

  @override
  String get yourTurn => 'Twoja kolej!';

  @override
  String waitingForPlayer(int index) {
    return 'Oczekiwanie na gracza $index...';
  }

  @override
  String translateToLanguage(String language) {
    return 'Przetłumacz na $language:';
  }

  @override
  String get listening => 'Słuchanie...';

  @override
  String get analyzing => 'Analizowanie...';

  @override
  String get correct => 'POPRAWNIE!';

  @override
  String get incorrect => 'NIEPOPRAWNIE';

  @override
  String get pointsAdded => '+10 punktów';

  @override
  String get congratulations => 'GRATULACJE!';

  @override
  String get gameOver => 'KONIEC GRY';

  @override
  String get itsADraw => 'REMIS!';

  @override
  String winnerAnnounce(String winnerNames) {
    return '$winnerNames WYGRYWA!';
  }

  @override
  String get player => 'Gracz';

  @override
  String get backToChat => 'POWRÓT DO CZATU';

  @override
  String get playAgain => 'ZAGRAJ PONOWNIE';

  @override
  String get microphonePermission => 'Dostęp do mikrofonu';

  @override
  String get micPermissionDetailed =>
      'Dostęp do mikrofonu jest wymagany do gry głosowej. Włącz go w ustawieniach urządzenia.';

  @override
  String get openSettings => 'Otwórz ustawienia';

  @override
  String get micPermissionRequired =>
      'Dostęp do mikrofonu jest wymagany do gry głosowej.';

  @override
  String get speechNotEnabled =>
      'Mowa nie jest włączona lub już trwa słuchanie.';

  @override
  String get micAlreadyActive => 'Mikrofon jest już aktywny.';

  @override
  String get speechInitFailed =>
      'Inicjalizacja rozpoznawania mowy nie powiodła się lub nie została dozwolona.';

  @override
  String get gameSessionEnded => 'Sesja gry zakończona';

  @override
  String get gameSessionEndedDescription =>
      'Ta sesja gry została anulowana lub zamknięta przez gracza.';

  @override
  String get findNewMatch => 'Znajdź nowy mecz';

  @override
  String get endGame => 'Zakończyć grę?';

  @override
  String get endGameConfirm => 'Czy na pewno chcesz anulować tę aktywną grę?';

  @override
  String get keepPlaying => 'Graj dalej';

  @override
  String get cancelGame => 'Anuluj grę';

  @override
  String playerLeftGame(String name) {
    return '$name opuścił grę.';
  }

  @override
  String questionCountIndicator(int count) {
    return 'Pytanie $count z 10';
  }

  @override
  String get globalMatchmakingTitle => 'Matchmaking globalny';

  @override
  String get opponentFound => 'Znaleziono przeciwnika!';

  @override
  String get challengeReceived => 'Otrzymano wyzwanie!';

  @override
  String get waitingForResponse => 'Oczekiwanie na odpowiedź...';

  @override
  String waitingForOpponentToAccept(String name) {
    return 'Oczekiwanie na akceptację przez $name...';
  }

  @override
  String opponentWaitingForYou(String name) {
    return '$name czeka na Ciebie...';
  }

  @override
  String get you => 'Ty';

  @override
  String get opponent => 'Przeciwnik';

  @override
  String lookingForPartners(String strength, String language) {
    return 'Szukanie partnerów $strength\nw języku $language...';
  }

  @override
  String get indexRequiredError =>
      'Indeks wymagany. Sprawdź konsolę, aby uzyskać link.';

  @override
  String get connectionIssueRetrying => 'Problem z połączeniem. Ponawianie...';

  @override
  String invitationSentTo(String name) {
    return 'Zaproszenie wysłane do $name!';
  }

  @override
  String get failedToSendInvitation => 'Nie udało się wysłać zaproszenia.';

  @override
  String get matchAccepted => 'MECZ ZAAKCEPTOWANY!';

  @override
  String get preparingGame => 'Przygotowywanie gry...';

  @override
  String get tapProfileToInvite => 'Dotknij profilu w sieci, aby go zaprosić.';

  @override
  String matchmakingTopicFooter(String topic, String strength) {
    return 'Temat: $topic • $strength';
  }

  @override
  String get forgotPasswordTitle => 'Zapomniałeś hasła?';

  @override
  String get forgotPasswordDescription =>
      'Nie martw się! Wpisz swój email poniżej, aby otrzymać link do resetowania hasła.';

  @override
  String get sendResetLink => 'WYŚLIJ LINK DO RESETOWANIA';

  @override
  String get backToLogin => '‹ Powrót do logowania';

  @override
  String get userProfileTitle => 'Profil użytkownika';

  @override
  String get about => 'O mnie';

  @override
  String get noBioYet => 'Ten użytkownik nie napisał jeszcze bio.';

  @override
  String get loading => 'Ładowanie...';

  @override
  String get dismiss => 'Odrzuć';

  @override
  String get selectLanguageForContent => 'Wybierz język do generowania treści.';

  @override
  String get setLanguageLevelPrompt =>
      'Najpierw ustaw swój poziom językowy w profilu.';

  @override
  String get generatingQuestions => 'Generowanie nowych pytań...';

  @override
  String get noQuestionsYet => 'Brak pytań';

  @override
  String get noQuestionsFoundDescription =>
      'Nie znaleźliśmy pytań dla Twojego obecnego poziomu. Kliknij poniżej, aby wygenerować nową treść!';

  @override
  String get generateContent => 'GENERUJ TREŚĆ';

  @override
  String questionProgress(int index, int total) {
    return 'PYTANIE $index Z $total';
  }

  @override
  String get continueLabel => 'KONTYNUUJ';

  @override
  String get checkAnswer => 'SPRAWDŹ ODPOWIEDŹ';

  @override
  String get gotItLabel => 'ROZUMIEM';

  @override
  String correctAnswerLabel(String answer) {
    return 'Poprawna odpowiedź: $answer';
  }

  @override
  String resumeQuizDescription(String lesson) {
    return 'Zapisaliśmy Twój postęp w $lesson. Czy chcesz kontynuować, czy zacząć od nowa?';
  }

  @override
  String get continueQuiz => 'KONTYNUUJ QUIZ';

  @override
  String get startOver => 'ZACZNIJ OD NOWA';

  @override
  String get levelUpSuccess => 'Właśnie podniosłeś swoje umiejętności!';

  @override
  String get accuracy => 'DOKŁADNOŚĆ';

  @override
  String get points => 'PUNKTY';

  @override
  String get onboardingTitle1 => 'Ucz się po swojemu';

  @override
  String get onboardingDesc1 =>
      'Opanuj nowe języki dzięki interaktywnym quizom solo i spersonalizowanym planom lekcji.';

  @override
  String get onboardingTitle2 => 'Uczcie się razem';

  @override
  String get onboardingDesc2 =>
      'Twórz grupy językowe lub dołączaj do nich, aby ćwiczyć z przyjaciółmi i uczyć się od siebie nawzajem w czasie rzeczywistym.';

  @override
  String get onboardingTitle3 => 'Graj i rób postępy';

  @override
  String get onboardingDesc3 =>
      'Rzuć wyzwanie znajomym w grach głosowych wspieranych przez AI i obserwuj, jak rośnie Twoja biegłość językowa!';

  @override
  String get skip => 'POMIŃ';

  @override
  String get done => 'GOTOWE';

  @override
  String get next => 'DALEJ';

  @override
  String get home => 'Główna';

  @override
  String get groups => 'Grupy';

  @override
  String get profile => 'Profil';

  @override
  String get createNewTopic => 'Utwórz nowy temat';

  @override
  String get topicNameLabel => 'Topic Name';

  @override
  String get learningGoalLabel => 'Learning Goal';

  @override
  String get learningGoalHint => 'e.g. Master office small talk';

  @override
  String get customLearning => 'Iindywidualne nauczanie';

  @override
  String get customLearningSubtitle =>
      'Wpisz temat, który chcesz opanować, lub wybierz jedną z naszych zweryfikowanych sugestii poniżej.';

  @override
  String get topicNameHint => 'np. Biznesowe rozmowy przy kawie';

  @override
  String get exploreSuggestions => 'ODKRYWAJ SUGESTIE';

  @override
  String get searchTopics => 'Szukaj tematów...';

  @override
  String get createTopicButton => 'UTWÓRZ TEMAT';

  @override
  String get pleaseEnterTopicName => 'Wpisz nazwę tematu.';

  @override
  String get pleaseEnterLearningGoal => 'Please enter a learning goal.';

  @override
  String get learningGoalTooLong =>
      'Learning goal must not exceed 50 characters.';

  @override
  String topicCreatedSuccess(String topic) {
    return 'Temat \'$topic\' został utworzony!';
  }

  @override
  String get failedToCreateTopic => 'Nie udało się utworzyć tematu.';

  @override
  String topicSelected(String topic) {
    return 'Temat \'$topic\' został wybrany!';
  }

  @override
  String alreadyStudyingTopic(String topic) {
    return 'Już uczysz się tematu \'$topic\'. Jak chcesz kontynuować?';
  }

  @override
  String get notifications => 'Powiadomienia';

  @override
  String get markAllAsRead => 'Oznacz wszystkie jako przeczytane';

  @override
  String get noNotificationsYet => 'Brak powiadomień';

  @override
  String get noMissedTopics => 'Brak przegapionych tematów';

  @override
  String get today => 'Dzisiaj';

  @override
  String get yesterday => 'Wczoraj';

  @override
  String get newMessage => 'Nowa wiadomość';

  @override
  String get groupInvitation => 'Zaproszenie do grupy';

  @override
  String get gameChallenge => 'Wyzwanie w grze';

  @override
  String get dailyPractice => 'Codzienna praktyka';

  @override
  String get systemAlert => 'Alert systemowy';

  @override
  String get dailyLife => 'Życie codzienne';

  @override
  String get travel => 'Podróże';

  @override
  String get social => 'Społeczność';

  @override
  String get finance => 'Finanse';

  @override
  String get health => 'Zdrowie';

  @override
  String get noTopicsFound => 'Nie znaleziono jeszcze tematów';

  @override
  String couldNotSaveMessage(String error) {
    return 'Nie udało się zapisać wiadomości: $error';
  }

  @override
  String get copiedToClipboard => 'Skopiowano do schowka!';

  @override
  String get goPremium => 'Przejdź na Premium';

  @override
  String get billingUnavailable =>
      'Usługi płatnicze są obecnie niedostępne. Upewnij się, że dodałeś klucze RevenueCat API w purchase_service.dart.';

  @override
  String get purchaseStatus => 'Status zakupu';

  @override
  String get purchaseSuccessful => 'Zakup zakończony pomyślnie!';

  @override
  String get selectLanguages => 'Wybierz języki';

  @override
  String get languagesUpdated => 'Languages updated successfully!';

  @override
  String languageAdded(String language) {
    return '\'$language\' added';
  }

  @override
  String languageRemoved(String language) {
    return '\'$language\' removed';
  }

  @override
  String get errorLoadingGameState => 'Błąd podczas ładowania stanu gry.';

  @override
  String get proceedToTopic => 'Proceed To Topic';

  @override
  String get noLessonsAvailable =>
      'No lessons available for this topic yet. Click the above refresh button to generate content.';

  @override
  String get proceedToQuiz => 'proceed to quiz';

  @override
  String get proceedToClass => 'proceed to class';

  @override
  String get lessonClassTitle => 'Learning Class';

  @override
  String get studyMode => 'Study Mode';

  @override
  String get practiceMode => 'Practice Mode';

  @override
  String get tapToListen => 'Tap to listen';

  @override
  String get showTranslation => 'Show Translation';

  @override
  String get hideTranslation => 'Hide Translation';

  @override
  String get nextPhrase => 'Next Phrase';

  @override
  String get previousPhrase => 'Previous Phrase';

  @override
  String get completeClass => 'Complete Class';

  @override
  String get classCompleted => 'Class Completed!';

  @override
  String get classCompletedDesc =>
      'You\'ve mastered the key phrases for this lesson. Ready for the quiz?';

  @override
  String get feedbackLegendary => 'Legendary! 🏆';

  @override
  String get feedbackSpotOn => 'Spot on! 🎯';

  @override
  String get feedbackBrilliant => 'Brilliant! ✨';

  @override
  String get feedbackPerfect => 'Perfect! ⭐';

  @override
  String get feedbackKeepItUp => 'Keep it up! 💪';

  @override
  String get feedbackNotQuite => 'Not quite... 😕';

  @override
  String get feedbackOops => 'Oops! 🛑';

  @override
  String get feedbackAlmostThere => 'Almost there! 🤏';

  @override
  String get feedbackKeepGoing => 'Keep going! 🔄';

  @override
  String get feedbackToughOne => 'Tough one! 🧠';

  @override
  String get feedbackExcellent => 'Excellent! ⭐';

  @override
  String get feedbackGreatJob => 'Great Job! 👍';

  @override
  String get feedbackKeepPracticing => 'Keep Practicing! 📚';

  @override
  String get feedbackNiceEffort => 'Nice Effort! 🌈';

  @override
  String get knownLanguageWarningTitle => 'Language Warning';

  @override
  String get knownLanguageWarningDescription =>
      'The selected language is your known language. Do you want to proceed and still generate content?';

  @override
  String get knownLanguageWarningEditDescription =>
      'The selected language is your known language. Do you want to proceed and still add it?';

  @override
  String get proceed => 'Proceed';

  @override
  String get noLearningLanguageTitle => 'Learning Language Required';

  @override
  String get noLearningLanguageMessage =>
      'You must select at least one learning language to proceed. Please go to settings to choose your languages.';

  @override
  String get goToSettings => 'Go to Settings';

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

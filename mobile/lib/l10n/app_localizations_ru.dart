// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get language => 'Язык';

  @override
  String get retry => 'Повторить';

  @override
  String get done => 'Готово';

  @override
  String get errorCantReachServer =>
      'Не удаётся подключиться к серверу. Проверьте интернет и попробуйте снова.';

  @override
  String get errorSomethingWrong => 'Что-то пошло не так. Попробуйте ещё раз.';

  @override
  String get couldntOpenLink => 'Не удалось открыть эту ссылку.';

  @override
  String get aboutTooltip => 'О нас, контакты и частые вопросы';

  @override
  String get searchHint => 'Поиск по названию или адресу';

  @override
  String get clearSearch => 'Очистить поиск';

  @override
  String couldntLoadRestaurants(String error) {
    return 'Не удалось загрузить рестораны.\n$error';
  }

  @override
  String couldntLoadMoreRestaurants(String error) {
    return 'Не удалось загрузить ещё рестораны.\n$error';
  }

  @override
  String get noRestaurantsYet => 'Ресторанов пока нет.';

  @override
  String noRestaurantsMatch(String search) {
    return 'По запросу «$search» ресторанов не найдено.';
  }

  @override
  String discountWithCode(int percent) {
    return 'Скидка $percent% по коду брони';
  }

  @override
  String get openInGoogleMaps => 'Открыть в Google Картах';

  @override
  String get reserve => 'Забронировать';

  @override
  String get restaurantFallbackTitle => 'Ресторан';

  @override
  String get restaurantNoLongerAvailable => 'Этот ресторан больше недоступен.';

  @override
  String get reserveTable => 'Забронировать столик';

  @override
  String reserveSheetFreeWithDiscount(int percent) {
    return 'Бесплатно. Покажите код в заведении, чтобы получить скидку $percent% на счёт.';
  }

  @override
  String get reserveSheetFree =>
      'Бесплатно. Покажите код в заведении по приходе.';

  @override
  String get phoneNumber => 'Номер телефона';

  @override
  String minutesShort(int count) {
    return '$count мин';
  }

  @override
  String get invalidPhone =>
      'Введите корректный номер телефона, например +994 50 123 45 67.';

  @override
  String get yourReservation => 'Ваша бронь';

  @override
  String get yourCode => 'Ваш код';

  @override
  String activeReservationSubtitle(String code, String countdown) {
    return 'Код $code · осталось $countdown';
  }

  @override
  String get copyCode => 'Скопировать код';

  @override
  String get codeCopied => 'Код скопирован';

  @override
  String get reservationExpired => 'Срок брони истёк';

  @override
  String get reservationEnded => 'Эта бронь больше не активна';

  @override
  String validFor(String countdown) {
    return 'Осталось: $countdown';
  }

  @override
  String tableHeldUntil(String time, int minutes) {
    return 'Столик удерживается до $time ($minutes мин)';
  }

  @override
  String showCodeWithDiscount(int percent) {
    return 'Покажите этот код в заведении по приходе и получите скидку $percent% на счёт.';
  }

  @override
  String get showCode => 'Покажите этот код в заведении по приходе.';

  @override
  String get cancelReservationTitle => 'Отменить бронь?';

  @override
  String get cancelReservationBody =>
      'Код перестанет действовать, а столик освободится. Потом можно будет сделать новую бронь.';

  @override
  String get keepIt => 'Оставить';

  @override
  String get cancelReservation => 'Отменить бронь';

  @override
  String get reservationCancelled => 'Бронь отменена';

  @override
  String get reservationNotFound => 'Мы не нашли эту бронь.';

  @override
  String get sectionRestaurant => 'Ресторан';

  @override
  String get restaurantNameLabel => 'Название ресторана *';

  @override
  String get addressLabel => 'Адрес';

  @override
  String get restaurantPhoneLabel => 'Телефон ресторана';

  @override
  String get descriptionLabel => 'Описание';

  @override
  String get yourNameLabel => 'Ваше имя *';

  @override
  String get yourPhoneLabel => 'Ваш телефон';

  @override
  String get fieldRequired => 'Это поле обязательно';

  @override
  String tooLong(int max) {
    return 'Слишком длинно (максимум $max символов)';
  }

  @override
  String get invalidEmail => 'Введите корректный e-mail';

  @override
  String get aboutUs => 'О нас';

  @override
  String get contactUs => 'Связаться с нами';

  @override
  String get faqTitle => 'Частые вопросы';

  @override
  String get moreAboutUsSoon => 'Скоро здесь будет больше информации о нас.';

  @override
  String get followUs => 'Мы в соцсетях';

  @override
  String get noContactDetails => 'Контактов пока нет.';

  @override
  String get noQuestionsYet => 'Вопросов пока нет.';

  @override
  String get contactPhone => 'Телефон';

  @override
  String get contactEmail => 'E-mail';

  @override
  String get contactOther => 'Контакт';

  @override
  String get socialWebsite => 'Сайт';

  @override
  String get socialOther => 'Ссылка';

  @override
  String get accountTooltip => 'Аккаунт владельца или официанта';

  @override
  String get welcomeTitle => 'Добро пожаловать в HARA';

  @override
  String get welcomeSubtitle =>
      'Выберите, как вы хотите пользоваться приложением.';

  @override
  String get customerSectionTitle => 'Клиент';

  @override
  String get customerSectionText =>
      'Найдите место, забронируйте столик и получите скидку. Аккаунт не нужен.';

  @override
  String get continueAsCustomer => 'Продолжить как клиент';

  @override
  String get ownerSectionTitle => 'Владелец ресторана или официант';

  @override
  String get ownerSectionText =>
      'Подтверждайте коды клиентов и следите за своим рестораном.';

  @override
  String get signIn => 'Войти';

  @override
  String get registerAsOwner => 'Регистрация владельца ресторана';

  @override
  String get registerAsStaff => 'Регистрация официанта';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get passwordLabel => 'Пароль';

  @override
  String get confirmPasswordLabel => 'Повторите пароль';

  @override
  String get showPassword => 'Показать пароль';

  @override
  String get hidePassword => 'Скрыть пароль';

  @override
  String get wrongCredentials => 'Неверный e-mail или пароль.';

  @override
  String get noAccountYet => 'Нет аккаунта?';

  @override
  String get registerOwnerTitle => 'Регистрация ресторана';

  @override
  String get registerOwnerIntro =>
      'Создайте аккаунт и расскажите о своём ресторане. Мы проверяем каждую регистрацию, прежде чем ресторан появится в HARA.';

  @override
  String get sectionAccount => 'Ваш аккаунт';

  @override
  String get createAccount => 'Создать аккаунт';

  @override
  String get passwordRules => 'Не менее 8 символов, с буквой и цифрой.';

  @override
  String get passwordsDontMatch => 'Пароли не совпадают.';

  @override
  String get emailTaken => 'Этот e-mail уже зарегистрирован.';

  @override
  String get tooManyAttempts => 'Слишком много попыток. Попробуйте позже.';

  @override
  String get registerStaffTitle => 'Регистрация официанта';

  @override
  String get registerStaffIntro =>
      'Выберите ресторан, в котором вы работаете. Его владелец должен подтвердить вас, прежде чем вы сможете подтверждать коды.';

  @override
  String get yourRestaurantSection => 'Ваш ресторан';

  @override
  String get selectRestaurantRequired => 'Сначала выберите ресторан.';

  @override
  String get venueTitle => 'Ваш ресторан';

  @override
  String get pendingOwnerTitle => 'Ожидает подтверждения';

  @override
  String get pendingOwnerText =>
      'Мы проверяем вашу регистрацию. Как только её подтвердят, вы сможете подтверждать коды клиентов.';

  @override
  String get pendingStaffText =>
      'Владелец ресторана должен вас подтвердить. Попросите его открыть приложение и принять вашу заявку.';

  @override
  String get rejectedTitle => 'Не подтверждено';

  @override
  String get rejectedText => 'Вашу заявку не подтвердили.';

  @override
  String rejectedReason(String note) {
    return 'Причина: $note';
  }

  @override
  String get noVenueText => 'Этот аккаунт не привязан к ресторану.';

  @override
  String get checkAgain => 'Проверить снова';

  @override
  String get signOut => 'Выйти';

  @override
  String get browseAsCustomer => 'Смотреть рестораны';

  @override
  String get tabConfirmCode => 'Подтвердить код';

  @override
  String get tabReservations => 'Брони';

  @override
  String get tabStats => 'Статистика';

  @override
  String get tabTeam => 'Команда';

  @override
  String get tabRestaurant => 'Ресторан';

  @override
  String get codeInputLabel => 'Код клиента';

  @override
  String get checkCode => 'Проверить код';

  @override
  String get codeNotFoundHere => 'Такой код в вашем ресторане не найден.';

  @override
  String giveDiscount(int percent) {
    return 'Сделайте скидку $percent% на счёт.';
  }

  @override
  String get noDiscountHere => 'В этом ресторане нет скидки.';

  @override
  String customerPhoneLine(String phone) {
    return 'Телефон клиента: $phone';
  }

  @override
  String validUntilLine(String time) {
    return 'Действует до $time';
  }

  @override
  String get confirmCode => 'Подтвердить код';

  @override
  String get confirmCodeTitle => 'Подтвердить этот код?';

  @override
  String get confirmCodeBody =>
      'Клиент пришёл и получает скидку. Подтверждённый код нельзя использовать повторно.';

  @override
  String get codeConfirmed => 'Код подтверждён';

  @override
  String get codeConfirmedDetail => 'Примените скидку к счёту клиента.';

  @override
  String get reservationStatusActive => 'Действует';

  @override
  String get reservationStatusRedeemed => 'Уже использован';

  @override
  String get reservationStatusCancelled => 'Отменён клиентом';

  @override
  String get reservationStatusExpired => 'Срок истёк';

  @override
  String get filterActive => 'Активные';

  @override
  String get filterUsed => 'Использованные';

  @override
  String get filterAll => 'Все';

  @override
  String get noReservationsHere => 'Здесь нет броней.';

  @override
  String get waitingForYou => 'Ждут вашего подтверждения';

  @override
  String get teamMembers => 'Команда';

  @override
  String get roleOwner => 'Владелец';

  @override
  String get roleStaff => 'Официант';

  @override
  String get approve => 'Подтвердить';

  @override
  String get decline => 'Отклонить';

  @override
  String get removeStaff => 'Удалить';

  @override
  String removeStaffTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get removeStaffBody => 'Он больше не сможет войти в аккаунт.';

  @override
  String get declinedLabel => 'Отклонено';

  @override
  String get noStaffYet =>
      'Официантов пока нет. Они могут зарегистрироваться в приложении и выбрать ваш ресторан.';

  @override
  String get cancel => 'Отмена';

  @override
  String discountLine(int percent) {
    return 'Скидка: $percent%';
  }

  @override
  String get changeRequestsTitle => 'Ваши заявки на изменения';

  @override
  String get requestAChange => 'Заявка на изменение';

  @override
  String get noChangeRequests => 'Заявок пока нет.';

  @override
  String get changeRequestPending => 'Ждёт проверки';

  @override
  String get changeRequestApproved => 'Подтверждено';

  @override
  String get changeRequestRejected => 'Отклонено';

  @override
  String adminReply(String note) {
    return 'Ответ: $note';
  }

  @override
  String get changeRequestIntro =>
      'Вы не можете менять ресторан напрямую. Заполните только то, что хотите изменить; HARA проверит заявку и применит её.';

  @override
  String get nameLabel => 'Название';

  @override
  String get discountLabel => 'Скидка (%)';

  @override
  String get descriptionAzLabel => 'Описание (азербайджанский)';

  @override
  String get descriptionRuLabel => 'Описание (русский)';

  @override
  String get descriptionEnLabel => 'Описание (английский)';

  @override
  String get noteForHara => 'Сообщение для HARA (необязательно)';

  @override
  String currentValue(String value) {
    return 'Сейчас: $value';
  }

  @override
  String get sendRequest => 'Отправить заявку';

  @override
  String get requestSent => 'Заявка отправлена. HARA её проверит.';

  @override
  String get askForOneChange => 'Заполните хотя бы одно поле.';

  @override
  String get discountRange => 'Введите число от 0 до 100.';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get accountMenu => 'Меню аккаунта';

  @override
  String get deleteAccount => 'Удалить мой аккаунт';

  @override
  String get deleteAccountTitle => 'Удалить аккаунт?';

  @override
  String get deleteAccountBody =>
      'Ваши имя, e-mail и номер телефона будут удалены, а доступ закрыт. Если вы владелец ресторана, ресторан останется в HARA. Это нельзя отменить.';

  @override
  String get deleteAccountPasswordHint => 'Для подтверждения введите пароль.';

  @override
  String get deleteAccountConfirm => 'Удалить аккаунт';

  @override
  String get wrongPassword => 'Неверный пароль.';

  @override
  String get tooManyWrongPasswords =>
      'Слишком много неверных попыток. Попробуйте позже.';

  @override
  String get accountDeleted => 'Ваш аккаунт удалён.';

  @override
  String requestNotice(String duration) {
    return 'Сначала ресторан подтверждает вашу заявку. После этого мы удерживаем столик $duration.';
  }

  @override
  String get waitingTitle => 'Ждём ответ ресторана';

  @override
  String waitingText(String restaurant, int minutes) {
    return 'Мы отправили заявку в «$restaurant». Как только ресторан подтвердит её, здесь появится ваш код и начнутся $minutes минут.';
  }

  @override
  String waitingCountdown(String countdown) {
    return 'У ресторана есть $countdown, чтобы ответить';
  }

  @override
  String get cancelRequest => 'Отменить заявку';

  @override
  String get cancelRequestTitle => 'Отменить заявку?';

  @override
  String get cancelRequestBody =>
      'Ресторан её больше не увидит, а вы сможете отправить новую.';

  @override
  String get requestCancelled => 'Заявка отменена';

  @override
  String get confirmedByRestaurant => 'Ресторан подтвердил ваш столик';

  @override
  String get declinedTitle => 'Ресторан отклонил вашу заявку';

  @override
  String get declinedText =>
      'Вы можете выбрать другой ресторан или попробовать позже.';

  @override
  String get unansweredTitle => 'Ресторан не ответил';

  @override
  String get unansweredText =>
      'Ресторан не ответил вовремя. Вы можете отправить новую заявку.';

  @override
  String bannerWaiting(String countdown) {
    return 'Ждём ответ ресторана · $countdown';
  }

  @override
  String bannerDeclined(String restaurant) {
    return '$restaurant: заявка отклонена';
  }

  @override
  String bannerUnanswered(String restaurant) {
    return '$restaurant не ответил';
  }

  @override
  String get closeNotice => 'Закрыть';

  @override
  String get tabRequests => 'Заявки';

  @override
  String get reservationStatusPending => 'Ждёт вашего ответа';

  @override
  String get reservationStatusDeclined => 'Отклонена';

  @override
  String get reservationStatusUnanswered => 'Без ответа';

  @override
  String get noRequestsWaiting => 'Нет ожидающих заявок.';

  @override
  String get acceptRequest => 'Принять';

  @override
  String sentAt(String time) {
    return 'Отправлена: $time';
  }

  @override
  String answerWithin(String countdown) {
    return 'На ответ осталось: $countdown';
  }

  @override
  String requestAccepted(int minutes) {
    return 'Принято. У клиента пошли $minutes минут.';
  }

  @override
  String get requestDeclinedDone => 'Отклонено.';

  @override
  String get statsToday => 'Сегодня';

  @override
  String get statsThisMonth => 'В этом месяце';

  @override
  String get statsThisYear => 'В этом году';

  @override
  String get statsAccepted => 'Принято';

  @override
  String get statsCame => 'Пришли';

  @override
  String get statsMyToday => 'Кодов, подтверждённых вами сегодня';

  @override
  String get statsHint =>
      'Принято: запросы, на которые ресторан ответил «да». Пришли: клиенты, чей код подтвердили в ресторане.';

  @override
  String availOpenUntil(String time) {
    return 'Открыто до $time';
  }

  @override
  String availClosingSoon(String time) {
    return 'Закрывается в $time, запросы больше не принимает';
  }

  @override
  String get availClosed => 'Закрыто';

  @override
  String availClosedOpensToday(String time) {
    return 'Закрыто, откроется сегодня в $time';
  }

  @override
  String availClosedOpensTomorrow(String time) {
    return 'Закрыто, откроется завтра в $time';
  }

  @override
  String availClosedOpensOn(String day, String time) {
    return 'Закрыто, откроется $day в $time';
  }

  @override
  String weekdayName(String day) {
    String _temp0 = intl.Intl.selectLogic(
      day,
      {
        '0': 'Воскресенье',
        '1': 'Понедельник',
        '2': 'Вторник',
        '3': 'Среда',
        '4': 'Четверг',
        '5': 'Пятница',
        '6': 'Суббота',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String weekdayOn(String day) {
    String _temp0 = intl.Intl.selectLogic(
      day,
      {
        '0': 'в воскресенье',
        '1': 'в понедельник',
        '2': 'во вторник',
        '3': 'в среду',
        '4': 'в четверг',
        '5': 'в пятницу',
        '6': 'в субботу',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get openingHoursTitle => 'Часы работы';

  @override
  String get hoursClosedDay => 'Закрыто';

  @override
  String get hoursAllDay => 'Круглосуточно';

  @override
  String get hoursNotSet =>
      'Часы работы не заданы: ресторан считается всегда открытым.';

  @override
  String get editOpeningHours => 'Изменить часы работы';

  @override
  String get hoursOpenSwitch => 'Открыто';

  @override
  String get hoursOpens => 'Открывается';

  @override
  String get hoursCloses => 'Закрывается';

  @override
  String get hoursLastRequest => 'Прекращать приём запросов до закрытия';

  @override
  String hoursLeadMinutes(int minutes) {
    return 'за $minutes мин до закрытия';
  }

  @override
  String get hoursLeadAtClose => 'до самого закрытия';

  @override
  String get hoursSameEveryDay => 'Одинаково каждый день';

  @override
  String get hoursRemove => 'Удалить часы (всегда открыто)';

  @override
  String get hoursSave => 'Сохранить';

  @override
  String get hoursSaved => 'Часы работы сохранены.';

  @override
  String get hoursHint =>
      'Время азербайджанское. Если закрываетесь после полуночи (с 18:00 до 02:00), просто укажите более позднее время закрытия. Одинаковое время открытия и закрытия означает круглосуточно.';

  @override
  String get forgotPasswordLink => 'Забыли пароль?';

  @override
  String get resetTitle => 'Восстановление пароля';

  @override
  String get resetIntro =>
      'Для владельцев ресторанов и официантов. Введите email, с которым вы регистрировались. HARA свяжется с вами, чтобы убедиться, что это вы, после чего здесь можно будет выбрать новый пароль.';

  @override
  String get resetSend => 'Отправить запрос';

  @override
  String get resetWaitingTitle => 'Ожидаем ответ HARA';

  @override
  String resetWaitingBody(String email) {
    return 'Запрос для $email отправлен. HARA свяжется с вами, чтобы подтвердить, что это вы. Можно выйти с этого экрана: когда запрос одобрят, при возвращении приложение сразу попросит новый пароль.';
  }

  @override
  String get resetCheckNow => 'Проверить сейчас';

  @override
  String get resetCancel => 'Отменить запрос';

  @override
  String get resetApprovedTitle => 'Выберите новый пароль';

  @override
  String get resetApprovedBody =>
      'HARA подтвердила, что это вы. Выберите новый пароль; это доступно в течение одного часа.';

  @override
  String get resetNewPasswordLabel => 'Новый пароль';

  @override
  String get resetSave => 'Сохранить новый пароль';

  @override
  String get resetDone => 'Пароль изменён. Войдите с новым паролем.';

  @override
  String get resetRejected =>
      'HARA не одобрила этот запрос. Если это действительно вы, свяжитесь с HARA и попросите снова.';

  @override
  String get resetAskAgain => 'Попросить снова';

  @override
  String get resetNoLongerValid =>
      'Запрос больше недействителен. Отправьте новый.';

  @override
  String get filterOpenNow => 'Открыто сейчас';

  @override
  String get filterNearest => 'Ближайшие';

  @override
  String get filterFavorites => 'Избранное';

  @override
  String cuisineName(String code) {
    String _temp0 = intl.Intl.selectLogic(
      code,
      {
        'azerbaijani': 'Азербайджанская',
        'kebab': 'Кебаб и гриль',
        'european': 'Европейская',
        'italian': 'Итальянская',
        'turkish': 'Турецкая',
        'georgian': 'Грузинская',
        'asian': 'Азиатская',
        'seafood': 'Морепродукты',
        'fastfood': 'Фастфуд',
        'pizza': 'Пицца',
        'cafe': 'Кафе',
        'dessert': 'Десерты',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String distanceKm(String km) {
    return '$km км';
  }

  @override
  String distanceMeters(String meters) {
    return '$meters м';
  }

  @override
  String get locationExplainTitle => 'Найдите рестораны рядом';

  @override
  String get locationExplainBody =>
      'HARA может сортировать рестораны по близости. Для этого используется ваше примерное местоположение, только для сортировки. HARA его не сохраняет. Можно отказаться и всё равно видеть все рестораны.';

  @override
  String get locationAllow => 'Разрешить';

  @override
  String get locationNotNow => 'Не сейчас';

  @override
  String get locationDeniedForever =>
      'Доступ к местоположению для HARA отключён. Включите его в настройках телефона, чтобы сортировать по расстоянию.';

  @override
  String get locationOpenSettings => 'Настройки';

  @override
  String get locationServiceOff =>
      'Геолокация на телефоне выключена. Включите её, чтобы сортировать по расстоянию.';

  @override
  String get locationUnavailable =>
      'Не удалось определить местоположение. Попробуйте ещё раз.';

  @override
  String get noFavoritesYet =>
      'Пока нет избранного. Нажмите на сердечко у ресторана, чтобы сохранить его здесь.';

  @override
  String get noRestaurantsFilters => 'Нет ресторанов по этим фильтрам.';

  @override
  String get clearFilters => 'Сбросить фильтры';

  @override
  String get addFavorite => 'Добавить в избранное';

  @override
  String get removeFavorite => 'Убрать из избранного';

  @override
  String get termsOfUse => 'Условия использования';

  @override
  String get venueAgreementTitle => 'Соглашение с рестораном';

  @override
  String get acceptTermsLabel =>
      'Я принимаю условия использования и политику конфиденциальности';

  @override
  String get acceptAgreementLabel => 'Я принимаю соглашение с рестораном';

  @override
  String get mustAccept => 'Отметьте галочку, чтобы продолжить.';

  @override
  String get termsGateTitle => 'Примите условия';

  @override
  String get termsGateBody =>
      'Эти тексты новые или изменились. Чтобы продолжить пользоваться HARA для вашего ресторана, прочитайте и примите их.';

  @override
  String get termsAcceptButton => 'Принять и продолжить';

  @override
  String get appearanceTitle => 'Оформление';

  @override
  String get themeSystem => 'Как на телефоне';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get emailConfirmTitle => 'Подтвердите email';

  @override
  String emailConfirmBody(String email) {
    return 'Мы отправили шестизначный код на $email. Введите его здесь, чтобы завершить регистрацию.';
  }

  @override
  String get emailCodeLabel => 'Код из письма';

  @override
  String get emailConfirmButton => 'Подтвердить';

  @override
  String get emailResend => 'Отправить код ещё раз';

  @override
  String emailResendIn(int seconds) {
    return 'Отправить ещё раз через $seconds с';
  }

  @override
  String get emailResent => 'Новый код отправлен.';

  @override
  String get emailChangeAddress => 'Неверный адрес? Начать заново';

  @override
  String get emailConfirmed => 'Email подтверждён.';

  @override
  String get emailWillBeConfirmed =>
      'Мы отправим на этот адрес код для подтверждения.';

  @override
  String get emailCodeWrong => 'Неверный код.';

  @override
  String get emailCodeExpired => 'Срок действия кода истёк. Запросите новый.';

  @override
  String get emailCodeTooManyTries =>
      'Слишком много неверных попыток. Запросите новый код.';

  @override
  String get emailCodeWait =>
      'Подождите немного, прежде чем запрашивать новый код.';

  @override
  String get emailCodeTooManyAsks =>
      'Слишком много запросов кода. Попробуйте позже.';

  @override
  String get emailCodeSixDigits => 'Код состоит из шести цифр.';

  @override
  String get emailCouldNotSend =>
      'Не удалось отправить письмо с подтверждением. Проверьте адрес и попробуйте снова.';

  @override
  String rateTitle(String restaurant) {
    return 'Как вам $restaurant?';
  }

  @override
  String get rateSubtitle =>
      'Нажмите на звёзды, чтобы оценить. Это можно сделать один раз.';

  @override
  String get rateThanks => 'Спасибо за оценку!';

  @override
  String starsLabel(int count) {
    return 'Звёзд: $count';
  }

  @override
  String ratingShort(String average, int count) {
    return '★ $average ($count)';
  }

  @override
  String get redeemedTitle => 'Код подтверждён';

  @override
  String get redeemedText =>
      'Ресторан подтвердил ваш код. Приятного аппетита! Оценить ресторан можно из списка.';

  @override
  String get getDiscount => 'Получить скидку';

  @override
  String get discountCodeTitle => 'Ваш код скидки';

  @override
  String get discountUsedTitle => 'Скидка подтверждена';

  @override
  String get discountUsedText =>
      'Ресторан подтвердил ваш код. Приятного аппетита!';

  @override
  String get discountExpiredTitle => 'Срок действия кода истёк';

  @override
  String get discountExpiredText =>
      'Код действовал 6 часов. Новый можно получить завтра.';

  @override
  String get discountDayNote => 'Один код на ресторан в день.';

  @override
  String get navDiscover => 'Обзор';

  @override
  String get navFavorites => 'Избранное';

  @override
  String get navMore => 'Ещё';

  @override
  String get discountsSection => 'Скидки';

  @override
  String get sectionAddress => 'Адрес';

  @override
  String get sectionContact => 'Контакты';

  @override
  String get sectionAbout => 'О заведении';

  @override
  String discountOffer(int percent) {
    return 'Скидка $percent% на счёт';
  }

  @override
  String get navMap => 'Карта';

  @override
  String get featuredSection => 'Выбор недели';

  @override
  String get featuredBadge => 'Выбор недели';

  @override
  String get adLabel => 'Реклама';

  @override
  String get areaSection => 'Район';

  @override
  String areaName(String code) {
    String _temp0 = intl.Intl.selectLogic(
      code,
      {
        'binagadi': 'Бинагади',
        'narimanov': 'Наримановский',
        'nasimi': 'Насими',
        'nizami': 'Низами',
        'pirallahi': 'Пираллахи',
        'garadagh': 'Гарадаг',
        'sabunchu': 'Сабунчи',
        'sabail': 'Сабаильский',
        'surakhani': 'Сураханский',
        'khatai': 'Хатаи',
        'khazar': 'Хазарский',
        'yasamal': 'Ясамал',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String mapMore(int count) {
    return 'ещё +$count';
  }

  @override
  String get signInWithGoogle => 'Войти через Google';

  @override
  String get customerSignInHint => 'Оценивайте рестораны и пишите отзывы.';

  @override
  String get signedInAs => 'Вы вошли';

  @override
  String get customerDeleteBody =>
      'Ваш аккаунт и все ваши отзывы будут удалены. Это нельзя отменить.';

  @override
  String get signInFailed => 'Не удалось войти. Попробуйте ещё раз чуть позже.';

  @override
  String get reviewsTitle => 'Отзывы';

  @override
  String get noReviewsYet => 'Отзывов пока нет. Напишите первый!';

  @override
  String get writeReview => 'Написать отзыв';

  @override
  String get editReview => 'Изменить мой отзыв';

  @override
  String get reviewHint => 'Расскажите о визите (по желанию)';

  @override
  String get reviewPickStars => 'Сколько звёзд?';

  @override
  String get saveReview => 'Сохранить';

  @override
  String get deleteReview => 'Удалить отзыв';

  @override
  String get reviewSaved => 'Ваш отзыв сохранён';

  @override
  String get reviewRemoved => 'Ваш отзыв удалён';

  @override
  String get reviewStarsRequired => 'Выберите звёзды';

  @override
  String get reviewsShowMore => 'Показать ещё';

  @override
  String get anonymousReviewer => 'Гость';

  @override
  String get myAccount => 'Мой аккаунт';

  @override
  String get accountWelcomeTitle => 'Добро пожаловать в HARA';

  @override
  String get accountContinueGoogle => 'Продолжить с Google';

  @override
  String get accountTileReviewsTitle => 'Отзывы';

  @override
  String get accountTileReviewsText => 'Оценивай и пиши';

  @override
  String get accountTileDiscountsTitle => 'Скидки';

  @override
  String get accountTileDiscountsText => 'Экономь по коду';

  @override
  String get accountTileFavoritesTitle => 'Избранное';

  @override
  String get accountTileFavoritesText => 'Сохраняй любимые места';

  @override
  String get accountConsentStart => 'Продолжая, вы принимаете:';

  @override
  String get accountConsentAnd => 'и';

  @override
  String get accountConsentEnd => '.';

  @override
  String get restaurantLoginTitle => 'Вход для ресторанов';

  @override
  String get restaurantLoginText => 'Вы владелец ресторана? Войдите здесь';

  @override
  String get accountSignedInTitle => 'Здравствуйте!';

  @override
  String get myReviewsTitle => 'Мои отзывы';

  @override
  String get myReviewsEmpty =>
      'Вы ещё не писали отзывов. Это можно сделать на странице ресторана.';

  @override
  String get myDiscountsTitle => 'Мои скидки';

  @override
  String get myDiscountsEmpty =>
      'Вы ещё не брали скидку. Нажмите «Получить скидку» на странице ресторана.';

  @override
  String discountPercentOff(int percent) {
    return 'Скидка $percent%';
  }

  @override
  String get promoteTitle => 'Продвижение';

  @override
  String get promoteCardText =>
      'Покажите ваш ресторан в самом верху приложения, среди избранных недели.';

  @override
  String get promoteIntro =>
      'Продвигаемый ресторан показывается вверху приложения и отмечается в списке значком «Продвигается». Выберите срок и оплатите картой.';

  @override
  String promoteFeaturedUntil(String date) {
    return 'Ваш ресторан продвигается до $date.';
  }

  @override
  String get promoteNotFeatured => 'Сейчас ваш ресторан не продвигается.';

  @override
  String get promoteFeaturedBadge => 'Продвигается';

  @override
  String get promoteChoose => 'Выберите срок';

  @override
  String promotePackageDays(int days) {
    return '$days дн.';
  }

  @override
  String promotePrice(String price) {
    return '$price ₼';
  }

  @override
  String get promotePay => 'Оплатить картой';

  @override
  String get promoteSecureNote =>
      'Карту вы введёте на защищённой странице оплаты. HARA не видит и не хранит данные вашей карты.';

  @override
  String get promoteUnavailable => 'Онлайн-оплата скоро заработает.';

  @override
  String get promoteNoPackages =>
      'Пока выбирать не из чего. Загляните чуть позже.';

  @override
  String get promoteWaiting => 'Ждём результат оплаты…';

  @override
  String get promoteWaitingHint =>
      'Завершите оплату на странице оплаты и вернитесь сюда.';

  @override
  String get promoteCheck => 'Проверить';

  @override
  String get promoteStartOver => 'Отмена';

  @override
  String promotePaid(String date) {
    return 'Оплата получена! Ваш ресторан продвигается до $date.';
  }

  @override
  String get promoteFailed =>
      'Оплата не прошла, с карты ничего не списано. Можно попробовать снова.';

  @override
  String get promoteHistory => 'Платежи';

  @override
  String get promoteStatusPaid => 'Оплачено';

  @override
  String get promoteStatusPending => 'Ожидается';

  @override
  String get promoteStatusFailed => 'Не завершена';
}

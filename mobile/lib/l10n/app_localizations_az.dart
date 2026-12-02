// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Azerbaijani (`az`).
class AppLocalizationsAz extends AppLocalizations {
  AppLocalizationsAz([String locale = 'az']) : super(locale);

  @override
  String get language => 'Dil';

  @override
  String get retry => 'Yenidən cəhd et';

  @override
  String get done => 'Hazır';

  @override
  String get errorCantReachServer =>
      'Serverlə əlaqə qurulmadı. İnternet bağlantınızı yoxlayıb yenidən cəhd edin.';

  @override
  String get errorSomethingWrong =>
      'Xəta baş verdi. Zəhmət olmasa, yenidən cəhd edin.';

  @override
  String get couldntOpenLink => 'Bu keçidi açmaq mümkün olmadı.';

  @override
  String get aboutTooltip => 'Haqqımızda, əlaqə və tez-tez verilən suallar';

  @override
  String get searchHint => 'Ad və ya ünvana görə axtar';

  @override
  String get clearSearch => 'Axtarışı təmizlə';

  @override
  String couldntLoadRestaurants(String error) {
    return 'Restoranlar yüklənmədi.\n$error';
  }

  @override
  String couldntLoadMoreRestaurants(String error) {
    return 'Daha çox restoran yüklənmədi.\n$error';
  }

  @override
  String get noRestaurantsYet => 'Hələ restoran yoxdur.';

  @override
  String noRestaurantsMatch(String search) {
    return '\"$search\" üzrə restoran tapılmadı.';
  }

  @override
  String discountWithCode(int percent) {
    return 'Rezerv kodu ilə $percent% endirim';
  }

  @override
  String get openInGoogleMaps => 'Google Xəritədə aç';

  @override
  String get reserve => 'Rezerv et';

  @override
  String get restaurantFallbackTitle => 'Restoran';

  @override
  String get restaurantNoLongerAvailable => 'Bu restoran artıq mövcud deyil.';

  @override
  String get reserveTable => 'Masa rezerv et';

  @override
  String reserveSheetFreeWithDiscount(int percent) {
    return 'Pulsuzdur. Hesabdan $percent% endirim almaq üçün məkanda kodunuzu göstərin.';
  }

  @override
  String get reserveSheetFree => 'Pulsuzdur. Məkana çatanda kodunuzu göstərin.';

  @override
  String get phoneNumber => 'Telefon nömrəsi';

  @override
  String minutesShort(int count) {
    return '$count dəq';
  }

  @override
  String get invalidPhone =>
      'Düzgün telefon nömrəsi daxil edin, məsələn +994 50 123 45 67.';

  @override
  String get yourReservation => 'Rezerviniz';

  @override
  String get yourCode => 'Kodunuz';

  @override
  String activeReservationSubtitle(String code, String countdown) {
    return 'Kod $code · $countdown qalıb';
  }

  @override
  String get copyCode => 'Kodu kopyala';

  @override
  String get codeCopied => 'Kod kopyalandı';

  @override
  String get reservationExpired => 'Bu rezervin vaxtı bitib';

  @override
  String get reservationEnded => 'Bu rezerv artıq aktiv deyil';

  @override
  String validFor(String countdown) {
    return 'Qalan vaxt: $countdown';
  }

  @override
  String tableHeldUntil(String time, int minutes) {
    return 'Masa saat $time-dək saxlanılır ($minutes dəq)';
  }

  @override
  String showCodeWithDiscount(int percent) {
    return 'Məkana çatanda bu kodu göstərin və hesabdan $percent% endirim alın.';
  }

  @override
  String get showCode => 'Məkana çatanda bu kodu göstərin.';

  @override
  String get cancelReservationTitle => 'Rezerv ləğv edilsin?';

  @override
  String get cancelReservationBody =>
      'Kodunuz işləməyəcək və masa azad olunacaq. Sonra yeni rezerv edə bilərsiniz.';

  @override
  String get keepIt => 'Saxla';

  @override
  String get cancelReservation => 'Rezervi ləğv et';

  @override
  String get reservationCancelled => 'Rezerv ləğv edildi';

  @override
  String get reservationNotFound => 'Bu rezerv tapılmadı.';

  @override
  String get sectionRestaurant => 'Restoran';

  @override
  String get restaurantNameLabel => 'Restoranın adı *';

  @override
  String get addressLabel => 'Ünvan';

  @override
  String get restaurantPhoneLabel => 'Restoranın telefonu';

  @override
  String get descriptionLabel => 'Təsvir';

  @override
  String get yourNameLabel => 'Adınız *';

  @override
  String get yourPhoneLabel => 'Telefonunuz';

  @override
  String get fieldRequired => 'Bu xana məcburidir';

  @override
  String tooLong(int max) {
    return 'Çox uzundur (ən çox $max simvol)';
  }

  @override
  String get invalidEmail => 'Düzgün e-poçt ünvanı daxil edin';

  @override
  String get aboutUs => 'Haqqımızda';

  @override
  String get contactUs => 'Bizimlə əlaqə';

  @override
  String get faqTitle => 'Tez-tez verilən suallar';

  @override
  String get moreAboutUsSoon =>
      'Haqqımızda daha çox məlumat tezliklə əlavə olunacaq.';

  @override
  String get followUs => 'Bizi izləyin';

  @override
  String get noContactDetails => 'Hələ əlaqə məlumatı yoxdur.';

  @override
  String get noQuestionsYet => 'Hələ sual yoxdur.';

  @override
  String get contactPhone => 'Telefon';

  @override
  String get contactEmail => 'E-poçt';

  @override
  String get contactOther => 'Əlaqə';

  @override
  String get socialWebsite => 'Vebsayt';

  @override
  String get socialOther => 'Keçid';

  @override
  String get accountTooltip => 'Sahibkar və ya ofisiant hesabı';

  @override
  String get welcomeTitle => 'HARA-ya xoş gəlmisiniz';

  @override
  String get welcomeSubtitle => 'Tətbiqdən necə istifadə edəcəyinizi seçin.';

  @override
  String get customerSectionTitle => 'Müştəri';

  @override
  String get customerSectionText =>
      'Məkan tapın, masa rezerv edin və endirim qazanın. Hesab lazım deyil.';

  @override
  String get continueAsCustomer => 'Müştəri kimi davam et';

  @override
  String get ownerSectionTitle => 'Restoran sahibi və ya ofisiant';

  @override
  String get ownerSectionText =>
      'Müştərilərin kodlarını təsdiqləyin və restoranınıza baxın.';

  @override
  String get signIn => 'Daxil ol';

  @override
  String get registerAsOwner => 'Restoran sahibi kimi qeydiyyat';

  @override
  String get registerAsStaff => 'Ofisiant kimi qeydiyyat';

  @override
  String get emailLabel => 'E-poçt';

  @override
  String get passwordLabel => 'Parol';

  @override
  String get confirmPasswordLabel => 'Parolu təkrar yazın';

  @override
  String get showPassword => 'Parolu göstər';

  @override
  String get hidePassword => 'Parolu gizlət';

  @override
  String get wrongCredentials => 'E-poçt və ya parol yanlışdır.';

  @override
  String get noAccountYet => 'Hesabınız yoxdur?';

  @override
  String get registerOwnerTitle => 'Restoranınızı qeydiyyatdan keçirin';

  @override
  String get registerOwnerIntro =>
      'Hesab yaradın və restoranınız haqqında məlumat verin. Hər qeydiyyat restoran HARA-da görünməzdən əvvəl nəzərdən keçirilir.';

  @override
  String get sectionAccount => 'Hesabınız';

  @override
  String get createAccount => 'Hesab yarat';

  @override
  String get passwordRules => 'Ən azı 8 simvol, hərf və rəqəm olmalıdır.';

  @override
  String get passwordsDontMatch => 'Parollar eyni deyil.';

  @override
  String get emailTaken => 'Bu e-poçt artıq qeydiyyatdan keçib.';

  @override
  String get tooManyAttempts =>
      'Çox cəhd edildi. Bir az sonra yenidən yoxlayın.';

  @override
  String get registerStaffTitle => 'Ofisiant kimi qeydiyyat';

  @override
  String get registerStaffIntro =>
      'İşlədiyiniz restoranı seçin. Kodları təsdiqləyə bilməniz üçün restoranın sahibi sizi təsdiq etməlidir.';

  @override
  String get yourRestaurantSection => 'Restoranınız';

  @override
  String get selectRestaurantRequired => 'Əvvəl restoranınızı seçin.';

  @override
  String get venueTitle => 'Restoranınız';

  @override
  String get pendingOwnerTitle => 'Təsdiq gözlənilir';

  @override
  String get pendingOwnerText =>
      'Qeydiyyatınızı nəzərdən keçiririk. Təsdiqlənən kimi müştərilərin kodlarını təsdiqləyə biləcəksiniz.';

  @override
  String get pendingStaffText =>
      'Restoranın sahibi sizi təsdiq etməlidir. Ondan tətbiqi açıb sorğunuzu qəbul etməsini xahiş edin.';

  @override
  String get rejectedTitle => 'Təsdiqlənmədi';

  @override
  String get rejectedText => 'Sorğunuz təsdiqlənmədi.';

  @override
  String rejectedReason(String note) {
    return 'Səbəb: $note';
  }

  @override
  String get noVenueText => 'Bu hesab heç bir restorana bağlı deyil.';

  @override
  String get checkAgain => 'Yenidən yoxla';

  @override
  String get signOut => 'Çıxış';

  @override
  String get browseAsCustomer => 'Restoranlara bax';

  @override
  String get tabConfirmCode => 'Kodu təsdiqlə';

  @override
  String get tabReservations => 'Rezervlər';

  @override
  String get tabStats => 'Statistika';

  @override
  String get tabTeam => 'Komanda';

  @override
  String get tabRestaurant => 'Restoran';

  @override
  String get codeInputLabel => 'Müştərinin kodu';

  @override
  String get checkCode => 'Kodu yoxla';

  @override
  String get codeNotFoundHere => 'Bu kod sizin restoranda tapılmadı.';

  @override
  String giveDiscount(int percent) {
    return 'Hesabdan $percent% endirim edin.';
  }

  @override
  String get noDiscountHere => 'Bu restoranda endirim yoxdur.';

  @override
  String customerPhoneLine(String phone) {
    return 'Müştərinin telefonu: $phone';
  }

  @override
  String validUntilLine(String time) {
    return 'Saat $time-dək keçərlidir';
  }

  @override
  String get confirmCode => 'Kodu təsdiqlə';

  @override
  String get confirmCodeTitle => 'Bu kod təsdiqlənsin?';

  @override
  String get confirmCodeBody =>
      'Müştəri gəlib və endirim alır. Təsdiqlənmiş koddan yenidən istifadə etmək olmaz.';

  @override
  String get codeConfirmed => 'Kod təsdiqləndi';

  @override
  String get codeConfirmedDetail => 'Endirimi müştərinin hesabına tətbiq edin.';

  @override
  String get reservationStatusActive => 'Keçərlidir';

  @override
  String get reservationStatusRedeemed => 'Artıq istifadə olunub';

  @override
  String get reservationStatusCancelled => 'Müştəri ləğv edib';

  @override
  String get reservationStatusExpired => 'Vaxtı bitib';

  @override
  String get filterActive => 'Aktiv';

  @override
  String get filterUsed => 'İstifadə olunub';

  @override
  String get filterAll => 'Hamısı';

  @override
  String get noReservationsHere => 'Burada rezerv yoxdur.';

  @override
  String get waitingForYou => 'Sizin təsdiqinizi gözləyir';

  @override
  String get teamMembers => 'Komanda';

  @override
  String get roleOwner => 'Sahibkar';

  @override
  String get roleStaff => 'Ofisiant';

  @override
  String get approve => 'Təsdiq et';

  @override
  String get decline => 'Rədd et';

  @override
  String get removeStaff => 'Sil';

  @override
  String removeStaffTitle(String name) {
    return '$name silinsin?';
  }

  @override
  String get removeStaffBody => 'O artıq hesabına daxil ola bilməyəcək.';

  @override
  String get declinedLabel => 'Rədd edilib';

  @override
  String get noStaffYet =>
      'Hələ ofisiant yoxdur. Onlar tətbiqdə qeydiyyatdan keçib sizin restoranı seçə bilər.';

  @override
  String get cancel => 'Ləğv et';

  @override
  String discountLine(int percent) {
    return 'Endirim: $percent%';
  }

  @override
  String get changeRequestsTitle => 'Dəyişiklik sorğularınız';

  @override
  String get requestAChange => 'Dəyişiklik sorğusu göndər';

  @override
  String get noChangeRequests => 'Hələ sorğu yoxdur.';

  @override
  String get changeRequestPending => 'Baxılmağı gözləyir';

  @override
  String get changeRequestApproved => 'Təsdiqlənib';

  @override
  String get changeRequestRejected => 'Rədd edilib';

  @override
  String adminReply(String note) {
    return 'Cavab: $note';
  }

  @override
  String get changeRequestIntro =>
      'Restoranınızı birbaşa dəyişə bilməzsiniz. Yalnız dəyişmək istədiyiniz xanaları doldurun; HARA sorğuya baxıb tətbiq edəcək.';

  @override
  String get nameLabel => 'Ad';

  @override
  String get discountLabel => 'Endirim (%)';

  @override
  String get descriptionAzLabel => 'Təsvir (Azərbaycanca)';

  @override
  String get descriptionRuLabel => 'Təsvir (rusca)';

  @override
  String get descriptionEnLabel => 'Təsvir (ingiliscə)';

  @override
  String get noteForHara => 'HARA üçün qeyd (məcburi deyil)';

  @override
  String currentValue(String value) {
    return 'İndi: $value';
  }

  @override
  String get sendRequest => 'Sorğunu göndər';

  @override
  String get requestSent => 'Sorğu göndərildi. HARA ona baxacaq.';

  @override
  String get askForOneChange => 'Ən azı bir xananı doldurun.';

  @override
  String get discountRange => '0-dan 100-ə qədər rəqəm yazın.';

  @override
  String get privacyPolicy => 'Məxfilik siyasəti';

  @override
  String get accountMenu => 'Hesab menyusu';

  @override
  String get deleteAccount => 'Hesabımı sil';

  @override
  String get deleteAccountTitle => 'Hesabınız silinsin?';

  @override
  String get deleteAccountBody =>
      'Adınız, e-poçtunuz və telefon nömrəniz silinəcək və girişiniz bağlanacaq. Restoran sahibisinizsə, restoran HARA-da qalır. Bunu geri qaytarmaq olmaz.';

  @override
  String get deleteAccountPasswordHint => 'Təsdiq üçün parolunuzu yazın.';

  @override
  String get deleteAccountConfirm => 'Hesabı sil';

  @override
  String get wrongPassword => 'Parol yanlışdır.';

  @override
  String get tooManyWrongPasswords =>
      'Çox yanlış cəhd edildi. Bir az sonra yenidən yoxlayın.';

  @override
  String get accountDeleted => 'Hesabınız silindi.';

  @override
  String requestNotice(String duration) {
    return 'Restoran əvvəlcə sorğunuzu təsdiqləyir. Bundan sonra masanız $duration saxlanılır.';
  }

  @override
  String get waitingTitle => 'Restoranın cavabı gözlənilir';

  @override
  String waitingText(String restaurant, int minutes) {
    return 'Sorğunuz $restaurant restoranına göndərildi. O təsdiq edən kimi kodunuz burada görünəcək və $minutes dəqiqə başlayacaq.';
  }

  @override
  String waitingCountdown(String countdown) {
    return 'Restoranın cavab verməsinə $countdown qalıb';
  }

  @override
  String get cancelRequest => 'Sorğunu ləğv et';

  @override
  String get cancelRequestTitle => 'Sorğu ləğv edilsin?';

  @override
  String get cancelRequestBody =>
      'Restoran onu artıq görməyəcək, siz yenisini göndərə bilərsiniz.';

  @override
  String get requestCancelled => 'Sorğu ləğv edildi';

  @override
  String get confirmedByRestaurant => 'Restoran masanızı təsdiq etdi';

  @override
  String get declinedTitle => 'Restoran sorğunuzu qəbul etmədi';

  @override
  String get declinedText =>
      'Başqa restorana müraciət edə və ya bir az sonra yenidən cəhd edə bilərsiniz.';

  @override
  String get unansweredTitle => 'Restoran cavab vermədi';

  @override
  String get unansweredText =>
      'Restoran vaxtında cavab vermədi. Yeni sorğu göndərə bilərsiniz.';

  @override
  String bannerWaiting(String countdown) {
    return 'Restoranın cavabı gözlənilir · $countdown';
  }

  @override
  String bannerDeclined(String restaurant) {
    return '$restaurant sorğunuzu qəbul etmədi';
  }

  @override
  String bannerUnanswered(String restaurant) {
    return '$restaurant cavab vermədi';
  }

  @override
  String get closeNotice => 'Bağla';

  @override
  String get tabRequests => 'Sorğular';

  @override
  String get reservationStatusPending => 'Cavabınızı gözləyir';

  @override
  String get reservationStatusDeclined => 'Rədd edilib';

  @override
  String get reservationStatusUnanswered => 'Vaxtında cavab verilməyib';

  @override
  String get noRequestsWaiting => 'Gözləyən sorğu yoxdur.';

  @override
  String get acceptRequest => 'Qəbul et';

  @override
  String sentAt(String time) {
    return 'Göndərilib: $time';
  }

  @override
  String answerWithin(String countdown) {
    return 'Cavab üçün qalıb: $countdown';
  }

  @override
  String requestAccepted(int minutes) {
    return 'Qəbul edildi. Müştərinin $minutes dəqiqəsi başladı.';
  }

  @override
  String get requestDeclinedDone => 'Rədd edildi.';

  @override
  String get statsToday => 'Bu gün';

  @override
  String get statsThisMonth => 'Bu ay';

  @override
  String get statsThisYear => 'Bu il';

  @override
  String get statsAccepted => 'Qəbul edilən';

  @override
  String get statsCame => 'Gələn';

  @override
  String get statsMyToday => 'Bu gün təsdiqlədiyiniz kodlar';

  @override
  String get statsHint =>
      'Qəbul edilən: restoranın bəli dediyi sorğular. Gələn: kodu restoranda təsdiqlənən müştərilər.';

  @override
  String availOpenUntil(String time) {
    return '$time-dək açıqdır';
  }

  @override
  String availClosingSoon(String time) {
    return '$time-da bağlanır, artıq sorğu qəbul etmir';
  }

  @override
  String get availClosed => 'Bağlıdır';

  @override
  String availClosedOpensToday(String time) {
    return 'Bağlıdır, bu gün saat $time-da açılır';
  }

  @override
  String availClosedOpensTomorrow(String time) {
    return 'Bağlıdır, sabah saat $time-da açılır';
  }

  @override
  String availClosedOpensOn(String day, String time) {
    return 'Bağlıdır, $day saat $time-da açılır';
  }

  @override
  String weekdayName(String day) {
    String _temp0 = intl.Intl.selectLogic(
      day,
      {
        '0': 'Bazar',
        '1': 'Bazar ertəsi',
        '2': 'Çərşənbə axşamı',
        '3': 'Çərşənbə',
        '4': 'Cümə axşamı',
        '5': 'Cümə',
        '6': 'Şənbə',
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
        '0': 'Bazar günü',
        '1': 'Bazar ertəsi günü',
        '2': 'Çərşənbə axşamı günü',
        '3': 'Çərşənbə günü',
        '4': 'Cümə axşamı günü',
        '5': 'Cümə günü',
        '6': 'Şənbə günü',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get openingHoursTitle => 'İş saatları';

  @override
  String get hoursClosedDay => 'Bağlıdır';

  @override
  String get hoursAllDay => '24 saat açıqdır';

  @override
  String get hoursNotSet =>
      'İş saatı qoyulmayıb: restoran həmişə açıq sayılır.';

  @override
  String get editOpeningHours => 'İş saatlarını dəyiş';

  @override
  String get hoursOpenSwitch => 'Açıqdır';

  @override
  String get hoursOpens => 'Açılır';

  @override
  String get hoursCloses => 'Bağlanır';

  @override
  String get hoursLastRequest =>
      'Bağlanmadan nə qədər əvvəl sorğu qəbulunu dayandır';

  @override
  String hoursLeadMinutes(int minutes) {
    return 'bağlanmadan $minutes dəq əvvəl';
  }

  @override
  String get hoursLeadAtClose => 'bağlanma saatına qədər';

  @override
  String get hoursSameEveryDay => 'Hər gün eyni saat';

  @override
  String get hoursRemove => 'Saatları sil (həmişə açıq)';

  @override
  String get hoursSave => 'Yadda saxla';

  @override
  String get hoursSaved => 'İş saatları yadda saxlanıldı.';

  @override
  String get hoursHint =>
      'Vaxt Azərbaycan vaxtı ilədir. Gecə yarısından sonra bağlanırsınızsa (18:00-dan 02:00-dək), sadəcə sonrakı bağlanma saatını yazın. Açılış və bağlanış saatı eynidirsə, gün boyu açıq sayılır.';

  @override
  String get forgotPasswordLink => 'Parolu unutdunuz?';

  @override
  String get resetTitle => 'Parolu bərpa et';

  @override
  String get resetIntro =>
      'Restoran sahibləri və ofisiantlar üçündür. Qeydiyyatdan keçdiyiniz emaili yazın. HARA sizin olduğunuzu təsdiqləmək üçün sizinlə əlaqə saxlayacaq, sonra burada yeni parol seçə biləcəksiniz.';

  @override
  String get resetSend => 'Sorğunu göndər';

  @override
  String get resetWaitingTitle => 'HARA-nın cavabı gözlənilir';

  @override
  String resetWaitingBody(String email) {
    return '$email üçün sorğunuz göndərildi. HARA sizin olduğunuzu təsdiqləmək üçün sizinlə əlaqə saxlayacaq. Bu ekrandan çıxa bilərsiniz: qayıdanda sorğu təsdiqlənibsə, dərhal yeni parol soruşacaq.';
  }

  @override
  String get resetCheckNow => 'İndi yoxla';

  @override
  String get resetCancel => 'Sorğunu ləğv et';

  @override
  String get resetApprovedTitle => 'Yeni parol seçin';

  @override
  String get resetApprovedBody =>
      'HARA sizin olduğunuzu təsdiqlədi. Yeni parol seçin; bu imkan bir saat açıq qalır.';

  @override
  String get resetNewPasswordLabel => 'Yeni parol';

  @override
  String get resetSave => 'Yeni parolu yadda saxla';

  @override
  String get resetDone => 'Parol dəyişdirildi. Yeni parolla daxil olun.';

  @override
  String get resetRejected =>
      'HARA bu sorğunu təsdiqləmədi. Həqiqətən siz olsanız, HARA ilə əlaqə saxlayıb yenidən xahiş edin.';

  @override
  String get resetAskAgain => 'Yenidən xahiş et';

  @override
  String get resetNoLongerValid =>
      'Bu sorğunun vaxtı keçib və ya artıq etibarsızdır. Zəhmət olmasa yenisini göndərin.';

  @override
  String get filterOpenNow => 'İndi açıq';

  @override
  String get filterNearest => 'Ən yaxın';

  @override
  String get filterFavorites => 'Sevimlilər';

  @override
  String cuisineName(String code) {
    String _temp0 = intl.Intl.selectLogic(
      code,
      {
        'azerbaijani': 'Azərbaycan',
        'kebab': 'Kabab və manqal',
        'european': 'Avropa',
        'italian': 'İtalyan',
        'turkish': 'Türk',
        'georgian': 'Gürcü',
        'asian': 'Asiya',
        'seafood': 'Dəniz məhsulları',
        'fastfood': 'Fast food',
        'pizza': 'Pizza',
        'cafe': 'Kafe',
        'dessert': 'Desertlər',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String distanceKm(String km) {
    return '$km km';
  }

  @override
  String distanceMeters(String meters) {
    return '$meters m';
  }

  @override
  String get locationExplainTitle => 'Yaxınlığınızdakı restoranları tapın';

  @override
  String get locationExplainBody =>
      'HARA restoranları yaxınlığa görə sıralaya bilər. Bunun üçün təxmini yerinizdən istifadə edir, yalnız sıralama üçün. HARA onu saxlamır. İmtina etsəniz də bütün restoranları görə bilərsiniz.';

  @override
  String get locationAllow => 'İcazə ver';

  @override
  String get locationNotNow => 'İndi yox';

  @override
  String get locationDeniedForever =>
      'HARA üçün məkan söndürülüb. Məsafəyə görə sıralamaq üçün telefonun ayarlarından yandırın.';

  @override
  String get locationOpenSettings => 'Ayarlar';

  @override
  String get locationServiceOff =>
      'Telefonunuzda məkan xidməti söndürülüb. Məsafəyə görə sıralamaq üçün yandırın.';

  @override
  String get locationUnavailable =>
      'Yeriniz tapılmadı. Bir azdan yenidən cəhd edin.';

  @override
  String get noFavoritesYet =>
      'Hələ sevimli yoxdur. Restoranı burada saxlamaq üçün ürək işarəsinə toxunun.';

  @override
  String get noRestaurantsFilters => 'Bu süzgəclərə uyğun restoran yoxdur.';

  @override
  String get clearFilters => 'Süzgəcləri təmizlə';

  @override
  String get addFavorite => 'Sevimlilərə əlavə et';

  @override
  String get removeFavorite => 'Sevimlilərdən çıxar';

  @override
  String get termsOfUse => 'İstifadə şərtləri';

  @override
  String get venueAgreementTitle => 'Restoran razılaşması';

  @override
  String get acceptTermsLabel =>
      'İstifadə şərtləri və məxfilik siyasəti ilə razıyam';

  @override
  String get acceptAgreementLabel => 'Restoran razılaşması ilə razıyam';

  @override
  String get mustAccept => 'Davam etmək üçün qutunu işarələyin.';

  @override
  String get termsGateTitle => 'Zəhmət olmasa şərtləri qəbul edin';

  @override
  String get termsGateBody =>
      'Bu mətnlər yenidir və ya dəyişib. Restoranınız üçün HARA-dan istifadəyə davam etmək üçün onları oxuyub qəbul edin.';

  @override
  String get termsAcceptButton => 'Qəbul et və davam et';

  @override
  String get appearanceTitle => 'Görünüş';

  @override
  String get themeSystem => 'Telefon ayarı';

  @override
  String get themeLight => 'Açıq';

  @override
  String get themeDark => 'Tünd';

  @override
  String get emailConfirmTitle => 'Emailinizi təsdiqləyin';

  @override
  String emailConfirmBody(String email) {
    return '$email ünvanına altı rəqəmli kod göndərdik. Qeydiyyatı tamamlamaq üçün onu bura yazın.';
  }

  @override
  String get emailCodeLabel => 'Məktubdakı kod';

  @override
  String get emailConfirmButton => 'Təsdiqlə';

  @override
  String get emailResend => 'Kodu yenidən göndər';

  @override
  String emailResendIn(int seconds) {
    return '$seconds san sonra yenidən göndərmək olar';
  }

  @override
  String get emailResent => 'Yeni kod göndərildi.';

  @override
  String get emailChangeAddress => 'Ünvan səhvdir? Yenidən başla';

  @override
  String get emailConfirmed => 'Email təsdiqləndi.';

  @override
  String get emailWillBeConfirmed =>
      'Ünvanı təsdiqləmək üçün ona kod göndərəcəyik.';

  @override
  String get emailCodeWrong => 'Kod düzgün deyil.';

  @override
  String get emailCodeExpired => 'Kodun vaxtı bitib. Yenisini istəyin.';

  @override
  String get emailCodeTooManyTries => 'Çox səhv cəhd oldu. Yeni kod istəyin.';

  @override
  String get emailCodeWait => 'Yeni kod istəməzdən əvvəl bir az gözləyin.';

  @override
  String get emailCodeTooManyAsks =>
      'Çox kod istənildi. Bir az sonra yenidən cəhd edin.';

  @override
  String get emailCodeSixDigits => 'Kod altı rəqəmdir.';

  @override
  String get emailCouldNotSend =>
      'Təsdiq məktubunu göndərə bilmədik. Ünvanı yoxlayıb yenidən cəhd edin.';

  @override
  String rateTitle(String restaurant) {
    return '$restaurant necə idi?';
  }

  @override
  String get rateSubtitle =>
      'Qiymət vermək üçün ulduzlara toxunun. Bunu bir dəfə etmək olar.';

  @override
  String get rateThanks => 'Qiymətiniz üçün təşəkkürlər!';

  @override
  String starsLabel(int count) {
    return '$count ulduz';
  }

  @override
  String ratingShort(String average, int count) {
    return '★ $average ($count)';
  }

  @override
  String get redeemedTitle => 'Kod təsdiqləndi';

  @override
  String get redeemedText =>
      'Restoran kodunuzu təsdiqlədi. Nuş olsun! Restorana siyahıdan qiymət verə bilərsiniz.';

  @override
  String get getDiscount => 'Endirimi əldə et';

  @override
  String get discountCodeTitle => 'Endirim kodunuz';

  @override
  String get discountUsedTitle => 'Endirim təsdiqləndi';

  @override
  String get discountUsedText => 'Restoran kodunuzu təsdiqlədi. Nuş olsun!';

  @override
  String get discountExpiredTitle => 'Kodun vaxtı bitib';

  @override
  String get discountExpiredText =>
      'Kod 6 saat etibarlı idi. Sabah yenisini ala bilərsiniz.';

  @override
  String get discountDayNote => 'Hər restoran üçün gündə bir kod.';

  @override
  String get navDiscover => 'Kəşf et';

  @override
  String get navFavorites => 'Sevimlilər';

  @override
  String get navMore => 'Daha çox';

  @override
  String get discountsSection => 'Endirimlər';

  @override
  String get sectionAddress => 'Ünvan';

  @override
  String get sectionContact => 'Əlaqə';

  @override
  String get sectionAbout => 'Məkan haqqında';

  @override
  String discountOffer(int percent) {
    return 'Hesabdan $percent% endirim';
  }

  @override
  String get navMap => 'Xəritə';

  @override
  String get featuredSection => 'Həftənin seçilmişləri';

  @override
  String get featuredBadge => 'Həftənin seçimi';

  @override
  String get adLabel => 'Reklam';

  @override
  String get areaSection => 'Ərazi';

  @override
  String areaName(String code) {
    String _temp0 = intl.Intl.selectLogic(
      code,
      {
        'binagadi': 'Binəqədi',
        'narimanov': 'Nərimanov',
        'nasimi': 'Nəsimi',
        'nizami': 'Nizami',
        'pirallahi': 'Pirallahı',
        'garadagh': 'Qaradağ',
        'sabunchu': 'Sabunçu',
        'sabail': 'Səbail',
        'surakhani': 'Suraxanı',
        'khatai': 'Xətai',
        'khazar': 'Xəzər',
        'yasamal': 'Yasamal',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String mapMore(int count) {
    return '+$count daha';
  }

  @override
  String get signInWithGoogle => 'Google ilə daxil ol';

  @override
  String get customerSignInHint => 'Restoranlara ulduz verin və rəy yazın.';

  @override
  String get signedInAs => 'Daxil olmusunuz';

  @override
  String get customerDeleteBody =>
      'Hesabınız və yazdığınız bütün rəylər silinəcək. Bunu geri qaytarmaq olmaz.';

  @override
  String get signInFailed =>
      'Daxil olmaq alınmadı. Bir az sonra yenidən yoxlayın.';

  @override
  String get reviewsTitle => 'Rəylər';

  @override
  String get noReviewsYet => 'Hələ rəy yoxdur. İlk rəyi siz yazın!';

  @override
  String get writeReview => 'Rəy yaz';

  @override
  String get editReview => 'Rəyimi dəyiş';

  @override
  String get reviewHint => 'Təcrübənizi qısaca yazın (istəyə bağlı)';

  @override
  String get reviewPickStars => 'Neçə ulduz verirsiniz?';

  @override
  String get saveReview => 'Yadda saxla';

  @override
  String get deleteReview => 'Rəyi sil';

  @override
  String get reviewSaved => 'Rəyiniz yadda saxlanıldı';

  @override
  String get reviewRemoved => 'Rəyiniz silindi';

  @override
  String get reviewStarsRequired => 'Ulduz seçin';

  @override
  String get reviewsShowMore => 'Daha çox rəy';

  @override
  String get anonymousReviewer => 'İstifadəçi';

  @override
  String get myAccount => 'Hesabım';

  @override
  String get accountWelcomeTitle => 'HARA-ya xoş gəldiniz';

  @override
  String get accountContinueGoogle => 'Google ilə davam et';

  @override
  String get accountTileReviewsTitle => 'Rəylər';

  @override
  String get accountTileReviewsText => 'Ulduz ver, fikrini yaz';

  @override
  String get accountTileDiscountsTitle => 'Endirimlər';

  @override
  String get accountTileDiscountsText => 'Kodla qənaət et';

  @override
  String get accountTileFavoritesTitle => 'Sevimlilər';

  @override
  String get accountTileFavoritesText => 'Yaxşı məkanları saxla';

  @override
  String get accountConsentStart => 'Davam etməklə';

  @override
  String get accountConsentAnd => 'və';

  @override
  String get accountConsentEnd => 'ilə razılaşırsınız.';

  @override
  String get restaurantLoginTitle => 'Restoran girişi';

  @override
  String get restaurantLoginText => 'Restoran sahibisinizsə buradan daxil olun';

  @override
  String get accountSignedInTitle => 'Salam!';

  @override
  String get myReviewsTitle => 'Rəylərim';

  @override
  String get myReviewsEmpty =>
      'Hələ rəy yazmamısınız. Restoranın səhifəsindən yaza bilərsiniz.';

  @override
  String get myDiscountsTitle => 'Endirimlərim';

  @override
  String get myDiscountsEmpty =>
      'Hələ endirim kodu almamısınız. Endirimi olan restoranın səhifəsində \"Endirim al\" düyməsini basın.';

  @override
  String discountPercentOff(int percent) {
    return '$percent% endirim';
  }

  @override
  String get promoteTitle => 'Önə çıxar';

  @override
  String get promoteCardText =>
      'Restoranınız tətbiqin ən üstündə, \"Həftənin seçilmişləri\" sırasında görünsün.';

  @override
  String get promoteIntro =>
      'Önə çıxarılan restoran tətbiqin ən üstündə və siyahıda \"Önə çıxarılıb\" nişanı ilə göstərilir. Müddəti seçin və kartla ödəyin.';

  @override
  String promoteFeaturedUntil(String date) {
    return 'Restoranınız $date tarixinədək önə çıxarılıb.';
  }

  @override
  String get promoteNotFeatured => 'Restoranınız hazırda önə çıxarılmayıb.';

  @override
  String get promoteFeaturedBadge => 'Önə çıxarılıb';

  @override
  String get promoteChoose => 'Müddəti seçin';

  @override
  String promotePackageDays(int days) {
    return '$days gün';
  }

  @override
  String promotePrice(String price) {
    return '$price ₼';
  }

  @override
  String get promotePay => 'Kartla ödə';

  @override
  String get promoteSecureNote =>
      'Kartı təhlükəsiz ödəniş səhifəsində daxil edəcəksiniz. HARA kart məlumatlarınızı görmür və saxlamır.';

  @override
  String get promoteUnavailable => 'Onlayn ödəniş tezliklə açılacaq.';

  @override
  String get promoteNoPackages =>
      'Hələlik seçim yoxdur. Bir az sonra yenidən baxın.';

  @override
  String get promoteWaiting => 'Ödənişin nəticəsi gözlənilir…';

  @override
  String get promoteWaitingHint =>
      'Ödənişi ödəniş səhifəsində tamamlayın, sonra bura qayıdın.';

  @override
  String get promoteCheck => 'Yoxla';

  @override
  String get promoteStartOver => 'Ləğv et';

  @override
  String promotePaid(String date) {
    return 'Ödəniş qəbul olundu! Restoranınız $date tarixinədək önə çıxarılıb.';
  }

  @override
  String get promoteFailed =>
      'Ödəniş alınmadı, kartdan vəsait çıxmayıb. Yenidən cəhd edə bilərsiniz.';

  @override
  String get promoteHistory => 'Ödənişlər';

  @override
  String get promoteStatusPaid => 'Ödənilib';

  @override
  String get promoteStatusPending => 'Gözlənilir';

  @override
  String get promoteStatusFailed => 'Alınmayıb';
}

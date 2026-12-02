// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get language => 'Language';

  @override
  String get retry => 'Retry';

  @override
  String get done => 'Done';

  @override
  String get errorCantReachServer =>
      'Can\'t reach the server. Check your connection and try again.';

  @override
  String get errorSomethingWrong => 'Something went wrong. Please try again.';

  @override
  String get couldntOpenLink => 'Couldn\'t open this link.';

  @override
  String get aboutTooltip => 'About us, contact and FAQ';

  @override
  String get searchHint => 'Search by name or address';

  @override
  String get clearSearch => 'Clear search';

  @override
  String couldntLoadRestaurants(String error) {
    return 'Couldn\'t load restaurants.\n$error';
  }

  @override
  String couldntLoadMoreRestaurants(String error) {
    return 'Couldn\'t load more restaurants.\n$error';
  }

  @override
  String get noRestaurantsYet => 'No restaurants yet.';

  @override
  String noRestaurantsMatch(String search) {
    return 'No restaurants match \"$search\".';
  }

  @override
  String discountWithCode(int percent) {
    return '$percent% off with a reservation code';
  }

  @override
  String get openInGoogleMaps => 'Open in Google Maps';

  @override
  String get reserve => 'Reserve';

  @override
  String get restaurantFallbackTitle => 'Restaurant';

  @override
  String get restaurantNoLongerAvailable =>
      'This restaurant is no longer available.';

  @override
  String get reserveTable => 'Reserve a table';

  @override
  String reserveSheetFreeWithDiscount(int percent) {
    return 'Free. Show your code at the venue to get $percent% off your bill.';
  }

  @override
  String get reserveSheetFree =>
      'Free. Show your code at the venue when you arrive.';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String minutesShort(int count) {
    return '$count min';
  }

  @override
  String get invalidPhone =>
      'Enter a valid phone number, e.g. +994 50 123 45 67.';

  @override
  String get yourReservation => 'Your reservation';

  @override
  String get yourCode => 'Your code';

  @override
  String activeReservationSubtitle(String code, String countdown) {
    return 'Code $code · $countdown left';
  }

  @override
  String get copyCode => 'Copy code';

  @override
  String get codeCopied => 'Code copied';

  @override
  String get reservationExpired => 'This reservation has expired';

  @override
  String get reservationEnded => 'This reservation is no longer active';

  @override
  String validFor(String countdown) {
    return 'Valid for $countdown';
  }

  @override
  String tableHeldUntil(String time, int minutes) {
    return 'Table held until $time ($minutes min)';
  }

  @override
  String showCodeWithDiscount(int percent) {
    return 'Show this code at the venue when you arrive to get $percent% off your bill.';
  }

  @override
  String get showCode => 'Show this code at the venue when you arrive.';

  @override
  String get cancelReservationTitle => 'Cancel reservation?';

  @override
  String get cancelReservationBody =>
      'Your code will stop working and the table will be released. You can make a new reservation afterwards.';

  @override
  String get keepIt => 'Keep it';

  @override
  String get cancelReservation => 'Cancel reservation';

  @override
  String get reservationCancelled => 'Reservation cancelled';

  @override
  String get reservationNotFound => 'We couldn\'t find this reservation.';

  @override
  String get sectionRestaurant => 'Restaurant';

  @override
  String get restaurantNameLabel => 'Restaurant name *';

  @override
  String get addressLabel => 'Address';

  @override
  String get restaurantPhoneLabel => 'Restaurant phone';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get yourNameLabel => 'Your name *';

  @override
  String get yourPhoneLabel => 'Your phone';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String tooLong(int max) {
    return 'Too long (max $max characters)';
  }

  @override
  String get invalidEmail => 'Enter a valid email address';

  @override
  String get aboutUs => 'About us';

  @override
  String get contactUs => 'Contact us';

  @override
  String get faqTitle => 'Frequently asked questions';

  @override
  String get moreAboutUsSoon => 'More about us is coming soon.';

  @override
  String get followUs => 'Follow us';

  @override
  String get noContactDetails => 'No contact details yet.';

  @override
  String get noQuestionsYet => 'No questions yet.';

  @override
  String get contactPhone => 'Phone';

  @override
  String get contactEmail => 'Email';

  @override
  String get contactOther => 'Contact';

  @override
  String get socialWebsite => 'Website';

  @override
  String get socialOther => 'Link';

  @override
  String get accountTooltip => 'Owner or waiter account';

  @override
  String get welcomeTitle => 'Welcome to HARA';

  @override
  String get welcomeSubtitle => 'Choose how you want to use the app.';

  @override
  String get customerSectionTitle => 'Customer';

  @override
  String get customerSectionText =>
      'Find a place, reserve a table and get a discount. No account needed.';

  @override
  String get continueAsCustomer => 'Continue as a customer';

  @override
  String get ownerSectionTitle => 'Restaurant owner or waiter';

  @override
  String get ownerSectionText =>
      'Confirm customers\' codes and look after your restaurant.';

  @override
  String get signIn => 'Sign in';

  @override
  String get registerAsOwner => 'Register as a restaurant owner';

  @override
  String get registerAsStaff => 'Register as a waiter';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get confirmPasswordLabel => 'Repeat the password';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get wrongCredentials => 'Wrong email or password.';

  @override
  String get noAccountYet => 'No account yet?';

  @override
  String get registerOwnerTitle => 'Register your restaurant';

  @override
  String get registerOwnerIntro =>
      'Create your account and tell us about your restaurant. We review every registration before the restaurant appears in HARA.';

  @override
  String get sectionAccount => 'Your account';

  @override
  String get createAccount => 'Create account';

  @override
  String get passwordRules =>
      'At least 8 characters, with a letter and a digit.';

  @override
  String get passwordsDontMatch => 'The passwords don\'t match.';

  @override
  String get emailTaken => 'This email is already registered.';

  @override
  String get tooManyAttempts => 'Too many attempts. Please try again later.';

  @override
  String get registerStaffTitle => 'Register as a waiter';

  @override
  String get registerStaffIntro =>
      'Pick the restaurant you work at. Its owner has to approve you before you can confirm codes.';

  @override
  String get yourRestaurantSection => 'Your restaurant';

  @override
  String get selectRestaurantRequired => 'Pick your restaurant first.';

  @override
  String get venueTitle => 'Your restaurant';

  @override
  String get pendingOwnerTitle => 'Waiting for approval';

  @override
  String get pendingOwnerText =>
      'We are reviewing your registration. You will be able to confirm customers\' codes as soon as it is approved.';

  @override
  String get pendingStaffText =>
      'The restaurant\'s owner has to approve you. Ask them to open the app and accept your request.';

  @override
  String get rejectedTitle => 'Not approved';

  @override
  String get rejectedText => 'Your request was not approved.';

  @override
  String rejectedReason(String note) {
    return 'Reason: $note';
  }

  @override
  String get noVenueText => 'This account is not linked to a restaurant.';

  @override
  String get checkAgain => 'Check again';

  @override
  String get signOut => 'Sign out';

  @override
  String get browseAsCustomer => 'Browse restaurants';

  @override
  String get tabConfirmCode => 'Confirm code';

  @override
  String get tabReservations => 'Reservations';

  @override
  String get tabStats => 'Statistics';

  @override
  String get tabTeam => 'Team';

  @override
  String get tabRestaurant => 'Restaurant';

  @override
  String get codeInputLabel => 'Customer\'s code';

  @override
  String get checkCode => 'Check the code';

  @override
  String get codeNotFoundHere => 'This code was not found at your restaurant.';

  @override
  String giveDiscount(int percent) {
    return 'Give $percent% off the bill.';
  }

  @override
  String get noDiscountHere => 'This restaurant has no discount.';

  @override
  String customerPhoneLine(String phone) {
    return 'Customer\'s phone: $phone';
  }

  @override
  String validUntilLine(String time) {
    return 'Valid until $time';
  }

  @override
  String get confirmCode => 'Confirm the code';

  @override
  String get confirmCodeTitle => 'Confirm this code?';

  @override
  String get confirmCodeBody =>
      'The customer is here and gets the discount. A confirmed code cannot be used again.';

  @override
  String get codeConfirmed => 'Code confirmed';

  @override
  String get codeConfirmedDetail =>
      'Apply the discount to the customer\'s bill.';

  @override
  String get reservationStatusActive => 'Valid';

  @override
  String get reservationStatusRedeemed => 'Already used';

  @override
  String get reservationStatusCancelled => 'Cancelled by the customer';

  @override
  String get reservationStatusExpired => 'Expired';

  @override
  String get filterActive => 'Active';

  @override
  String get filterUsed => 'Used';

  @override
  String get filterAll => 'All';

  @override
  String get noReservationsHere => 'No reservations here.';

  @override
  String get waitingForYou => 'Waiting for your approval';

  @override
  String get teamMembers => 'Team';

  @override
  String get roleOwner => 'Owner';

  @override
  String get roleStaff => 'Waiter';

  @override
  String get approve => 'Approve';

  @override
  String get decline => 'Decline';

  @override
  String get removeStaff => 'Remove';

  @override
  String removeStaffTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String get removeStaffBody => 'They will no longer be able to sign in.';

  @override
  String get declinedLabel => 'Declined';

  @override
  String get noStaffYet =>
      'No waiters yet. They can register in the app and pick your restaurant.';

  @override
  String get cancel => 'Cancel';

  @override
  String discountLine(int percent) {
    return 'Discount: $percent%';
  }

  @override
  String get changeRequestsTitle => 'Your change requests';

  @override
  String get requestAChange => 'Request a change';

  @override
  String get noChangeRequests => 'No requests yet.';

  @override
  String get changeRequestPending => 'Waiting for review';

  @override
  String get changeRequestApproved => 'Approved';

  @override
  String get changeRequestRejected => 'Declined';

  @override
  String adminReply(String note) {
    return 'Reply: $note';
  }

  @override
  String get changeRequestIntro =>
      'You can\'t edit your restaurant directly. Fill in only what you want changed; HARA reviews the request and applies it.';

  @override
  String get nameLabel => 'Name';

  @override
  String get discountLabel => 'Discount (%)';

  @override
  String get descriptionAzLabel => 'Description (Azerbaijani)';

  @override
  String get descriptionRuLabel => 'Description (Russian)';

  @override
  String get descriptionEnLabel => 'Description (English)';

  @override
  String get noteForHara => 'Note for HARA (optional)';

  @override
  String currentValue(String value) {
    return 'Now: $value';
  }

  @override
  String get sendRequest => 'Send request';

  @override
  String get requestSent => 'Request sent. HARA will review it.';

  @override
  String get askForOneChange => 'Fill in at least one field.';

  @override
  String get discountRange => 'Enter a number from 0 to 100.';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get accountMenu => 'Account menu';

  @override
  String get deleteAccount => 'Delete my account';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountBody =>
      'Your name, email and phone number will be removed and you will lose access. If you are a restaurant owner, the restaurant stays listed in HARA. This cannot be undone.';

  @override
  String get deleteAccountPasswordHint => 'Enter your password to confirm.';

  @override
  String get deleteAccountConfirm => 'Delete account';

  @override
  String get wrongPassword => 'Wrong password.';

  @override
  String get tooManyWrongPasswords =>
      'Too many wrong attempts. Please try again later.';

  @override
  String get accountDeleted => 'Your account was deleted.';

  @override
  String requestNotice(String duration) {
    return 'The restaurant confirms your request first. After that we hold your table for $duration.';
  }

  @override
  String get waitingTitle => 'Waiting for the restaurant';

  @override
  String waitingText(String restaurant, int minutes) {
    return 'We sent your request to $restaurant. As soon as they confirm it, your code appears here and the $minutes minutes start.';
  }

  @override
  String waitingCountdown(String countdown) {
    return 'The restaurant has $countdown to answer';
  }

  @override
  String get cancelRequest => 'Cancel request';

  @override
  String get cancelRequestTitle => 'Cancel your request?';

  @override
  String get cancelRequestBody =>
      'The restaurant will no longer see it and you can send a new one.';

  @override
  String get requestCancelled => 'Request cancelled';

  @override
  String get confirmedByRestaurant => 'The restaurant confirmed your table';

  @override
  String get declinedTitle => 'The restaurant declined your request';

  @override
  String get declinedText =>
      'You can try another restaurant or try again later.';

  @override
  String get unansweredTitle => 'No answer from the restaurant';

  @override
  String get unansweredText =>
      'The restaurant did not answer in time. You can send a new request.';

  @override
  String bannerWaiting(String countdown) {
    return 'Waiting for the restaurant · $countdown';
  }

  @override
  String bannerDeclined(String restaurant) {
    return '$restaurant declined your request';
  }

  @override
  String bannerUnanswered(String restaurant) {
    return '$restaurant did not answer';
  }

  @override
  String get closeNotice => 'Close';

  @override
  String get tabRequests => 'Requests';

  @override
  String get reservationStatusPending => 'Waiting for your answer';

  @override
  String get reservationStatusDeclined => 'Declined';

  @override
  String get reservationStatusUnanswered => 'Not answered in time';

  @override
  String get noRequestsWaiting => 'No requests waiting.';

  @override
  String get acceptRequest => 'Accept';

  @override
  String sentAt(String time) {
    return 'Sent $time';
  }

  @override
  String answerWithin(String countdown) {
    return 'Answer within $countdown';
  }

  @override
  String requestAccepted(int minutes) {
    return 'Accepted. The customer\'s $minutes minutes have started.';
  }

  @override
  String get requestDeclinedDone => 'Declined.';

  @override
  String get statsToday => 'Today';

  @override
  String get statsThisMonth => 'This month';

  @override
  String get statsThisYear => 'This year';

  @override
  String get statsAccepted => 'Accepted';

  @override
  String get statsCame => 'Came';

  @override
  String get statsMyToday => 'Codes you confirmed today';

  @override
  String get statsHint =>
      'Accepted: requests your restaurant said yes to. Came: customers whose code was confirmed at the restaurant.';

  @override
  String availOpenUntil(String time) {
    return 'Open until $time';
  }

  @override
  String availClosingSoon(String time) {
    return 'Closing at $time, not taking requests now';
  }

  @override
  String get availClosed => 'Closed';

  @override
  String availClosedOpensToday(String time) {
    return 'Closed, opens today at $time';
  }

  @override
  String availClosedOpensTomorrow(String time) {
    return 'Closed, opens tomorrow at $time';
  }

  @override
  String availClosedOpensOn(String day, String time) {
    return 'Closed, opens $day at $time';
  }

  @override
  String weekdayName(String day) {
    String _temp0 = intl.Intl.selectLogic(
      day,
      {
        '0': 'Sunday',
        '1': 'Monday',
        '2': 'Tuesday',
        '3': 'Wednesday',
        '4': 'Thursday',
        '5': 'Friday',
        '6': 'Saturday',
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
        '0': 'on Sunday',
        '1': 'on Monday',
        '2': 'on Tuesday',
        '3': 'on Wednesday',
        '4': 'on Thursday',
        '5': 'on Friday',
        '6': 'on Saturday',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String get openingHoursTitle => 'Opening hours';

  @override
  String get hoursClosedDay => 'Closed';

  @override
  String get hoursAllDay => 'Open 24 hours';

  @override
  String get hoursNotSet =>
      'No opening hours set: the restaurant counts as always open.';

  @override
  String get editOpeningHours => 'Edit opening hours';

  @override
  String get hoursOpenSwitch => 'Open';

  @override
  String get hoursOpens => 'Opens';

  @override
  String get hoursCloses => 'Closes';

  @override
  String get hoursLastRequest => 'Stop taking requests before closing';

  @override
  String hoursLeadMinutes(int minutes) {
    return '$minutes min before closing';
  }

  @override
  String get hoursLeadAtClose => 'Until closing time';

  @override
  String get hoursSameEveryDay => 'Same hours every day';

  @override
  String get hoursRemove => 'Remove hours (always open)';

  @override
  String get hoursSave => 'Save';

  @override
  String get hoursSaved => 'Opening hours saved.';

  @override
  String get hoursHint =>
      'Times are Azerbaijan time. If you close after midnight (18:00 to 02:00), just set the later closing time. The same opening and closing time means open all day.';

  @override
  String get forgotPasswordLink => 'Forgot the password?';

  @override
  String get resetTitle => 'Reset the password';

  @override
  String get resetIntro =>
      'For restaurant owners and waiters. Enter the email you signed up with. HARA will contact you to make sure it is you, and then you can choose a new password here.';

  @override
  String get resetSend => 'Send the request';

  @override
  String get resetWaitingTitle => 'Waiting for HARA';

  @override
  String resetWaitingBody(String email) {
    return 'Your request for $email was sent. HARA will contact you to confirm it is you. You can leave this screen: when you come back it will ask for the new password as soon as the request is approved.';
  }

  @override
  String get resetCheckNow => 'Check now';

  @override
  String get resetCancel => 'Cancel the request';

  @override
  String get resetApprovedTitle => 'Choose a new password';

  @override
  String get resetApprovedBody =>
      'HARA confirmed it is you. Choose a new password; this stays open for one hour.';

  @override
  String get resetNewPasswordLabel => 'New password';

  @override
  String get resetSave => 'Save the new password';

  @override
  String get resetDone => 'Password changed. Sign in with the new password.';

  @override
  String get resetRejected =>
      'HARA did not approve this request. If it is really you, contact HARA and ask again.';

  @override
  String get resetAskAgain => 'Ask again';

  @override
  String get resetNoLongerValid =>
      'This request is no longer valid. Please send a new one.';

  @override
  String get filterOpenNow => 'Open now';

  @override
  String get filterNearest => 'Nearest';

  @override
  String get filterFavorites => 'Favorites';

  @override
  String cuisineName(String code) {
    String _temp0 = intl.Intl.selectLogic(
      code,
      {
        'azerbaijani': 'Azerbaijani',
        'kebab': 'Kebab and grill',
        'european': 'European',
        'italian': 'Italian',
        'turkish': 'Turkish',
        'georgian': 'Georgian',
        'asian': 'Asian',
        'seafood': 'Seafood',
        'fastfood': 'Fast food',
        'pizza': 'Pizza',
        'cafe': 'Cafe',
        'dessert': 'Desserts',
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
  String get locationExplainTitle => 'Find restaurants near you';

  @override
  String get locationExplainBody =>
      'HARA can sort restaurants by how close they are. For that it uses your approximate location, only for sorting. HARA does not save it. You can say no and still see every restaurant.';

  @override
  String get locationAllow => 'Allow';

  @override
  String get locationNotNow => 'Not now';

  @override
  String get locationDeniedForever =>
      'Location is off for HARA. Turn it on in the phone\'s settings to sort by distance.';

  @override
  String get locationOpenSettings => 'Settings';

  @override
  String get locationServiceOff =>
      'Location is turned off on your phone. Turn it on to sort by distance.';

  @override
  String get locationUnavailable =>
      'Couldn\'t find your location. Try again in a moment.';

  @override
  String get noFavoritesYet =>
      'No favorites yet. Tap the heart on a restaurant to keep it here.';

  @override
  String get noRestaurantsFilters => 'No restaurants match these filters.';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get addFavorite => 'Add to favorites';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get termsOfUse => 'Terms of use';

  @override
  String get venueAgreementTitle => 'Restaurant agreement';

  @override
  String get acceptTermsLabel =>
      'I accept the terms of use and the privacy policy';

  @override
  String get acceptAgreementLabel => 'I accept the restaurant agreement';

  @override
  String get mustAccept => 'Please tick the box to continue.';

  @override
  String get termsGateTitle => 'Please accept the terms';

  @override
  String get termsGateBody =>
      'These texts are new or have changed. To keep using HARA for your restaurant, please read and accept them.';

  @override
  String get termsAcceptButton => 'Accept and continue';

  @override
  String get appearanceTitle => 'Appearance';

  @override
  String get themeSystem => 'Phone setting';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get emailConfirmTitle => 'Confirm your email';

  @override
  String emailConfirmBody(String email) {
    return 'We sent a six-digit code to $email. Type it here to finish signing up.';
  }

  @override
  String get emailCodeLabel => 'Code from the email';

  @override
  String get emailConfirmButton => 'Confirm';

  @override
  String get emailResend => 'Send the code again';

  @override
  String emailResendIn(int seconds) {
    return 'Send again in $seconds s';
  }

  @override
  String get emailResent => 'A new code is on its way.';

  @override
  String get emailChangeAddress => 'Wrong address? Start over';

  @override
  String get emailConfirmed => 'Email confirmed.';

  @override
  String get emailWillBeConfirmed =>
      'We will email a code to this address to confirm it.';

  @override
  String get emailCodeWrong => 'That code is not right.';

  @override
  String get emailCodeExpired => 'This code has expired. Ask for a new one.';

  @override
  String get emailCodeTooManyTries =>
      'Too many wrong tries. Ask for a new code.';

  @override
  String get emailCodeWait => 'Wait a moment before asking for another code.';

  @override
  String get emailCodeTooManyAsks =>
      'Too many codes were asked for. Please try again in a while.';

  @override
  String get emailCodeSixDigits => 'The code is six digits.';

  @override
  String get emailCouldNotSend =>
      'We couldn\'t send the confirmation email. Check the address and try again.';

  @override
  String rateTitle(String restaurant) {
    return 'How was $restaurant?';
  }

  @override
  String get rateSubtitle => 'Tap the stars to rate it. You can do this once.';

  @override
  String get rateThanks => 'Thank you for your rating!';

  @override
  String starsLabel(int count) {
    return '$count stars';
  }

  @override
  String ratingShort(String average, int count) {
    return '★ $average ($count)';
  }

  @override
  String get redeemedTitle => 'Code confirmed';

  @override
  String get redeemedText =>
      'The restaurant confirmed your code. Enjoy your meal! You can rate the restaurant from the list.';

  @override
  String get getDiscount => 'Get the discount';

  @override
  String get discountCodeTitle => 'Your discount code';

  @override
  String get discountUsedTitle => 'Discount confirmed';

  @override
  String get discountUsedText =>
      'The restaurant confirmed your code. Enjoy your meal!';

  @override
  String get discountExpiredTitle => 'This code has expired';

  @override
  String get discountExpiredText =>
      'The code was valid for 6 hours. You can get a new one tomorrow.';

  @override
  String get discountDayNote => 'One code per restaurant per day.';

  @override
  String get navDiscover => 'Discover';

  @override
  String get navFavorites => 'Favourites';

  @override
  String get navMore => 'More';

  @override
  String get discountsSection => 'Discounts';

  @override
  String get sectionAddress => 'Address';

  @override
  String get sectionContact => 'Contact';

  @override
  String get sectionAbout => 'About the place';

  @override
  String discountOffer(int percent) {
    return '$percent% off your bill';
  }

  @override
  String get navMap => 'Map';

  @override
  String get featuredSection => 'This week\'s picks';

  @override
  String get featuredBadge => 'Pick of the week';

  @override
  String get adLabel => 'Ad';

  @override
  String get areaSection => 'Area';

  @override
  String areaName(String code) {
    String _temp0 = intl.Intl.selectLogic(
      code,
      {
        'binagadi': 'Binagadi',
        'narimanov': 'Narimanov',
        'nasimi': 'Nasimi',
        'nizami': 'Nizami',
        'pirallahi': 'Pirallahi',
        'garadagh': 'Garadagh',
        'sabunchu': 'Sabunchu',
        'sabail': 'Sabail',
        'surakhani': 'Surakhani',
        'khatai': 'Khatai',
        'khazar': 'Khazar',
        'yasamal': 'Yasamal',
        'other': '',
      },
    );
    return '$_temp0';
  }

  @override
  String mapMore(int count) {
    return '+$count more';
  }

  @override
  String get signInWithGoogle => 'Sign in with Google';

  @override
  String get customerSignInHint => 'Rate restaurants and write reviews.';

  @override
  String get signedInAs => 'You are signed in';

  @override
  String get customerDeleteBody =>
      'Your account and all the reviews you wrote will be deleted. This cannot be undone.';

  @override
  String get signInFailed => 'Could not sign in. Please try again in a moment.';

  @override
  String get reviewsTitle => 'Reviews';

  @override
  String get noReviewsYet => 'No reviews yet. Be the first to write one!';

  @override
  String get writeReview => 'Write a review';

  @override
  String get editReview => 'Change my review';

  @override
  String get reviewHint => 'Describe your visit (optional)';

  @override
  String get reviewPickStars => 'How many stars?';

  @override
  String get saveReview => 'Save';

  @override
  String get deleteReview => 'Remove review';

  @override
  String get reviewSaved => 'Your review was saved';

  @override
  String get reviewRemoved => 'Your review was removed';

  @override
  String get reviewStarsRequired => 'Pick the stars';

  @override
  String get reviewsShowMore => 'Show more reviews';

  @override
  String get anonymousReviewer => 'A guest';

  @override
  String get myAccount => 'My account';

  @override
  String get accountWelcomeTitle => 'Welcome to HARA';

  @override
  String get accountContinueGoogle => 'Continue with Google';

  @override
  String get accountTileReviewsTitle => 'Reviews';

  @override
  String get accountTileReviewsText => 'Rate and write';

  @override
  String get accountTileDiscountsTitle => 'Discounts';

  @override
  String get accountTileDiscountsText => 'Save with a code';

  @override
  String get accountTileFavoritesTitle => 'Favorites';

  @override
  String get accountTileFavoritesText => 'Keep the good places';

  @override
  String get accountConsentStart => 'By continuing you agree to the';

  @override
  String get accountConsentAnd => 'and the';

  @override
  String get accountConsentEnd => '.';

  @override
  String get restaurantLoginTitle => 'Restaurant sign-in';

  @override
  String get restaurantLoginText => 'Own a restaurant? Sign in here';

  @override
  String get accountSignedInTitle => 'Hello!';

  @override
  String get myReviewsTitle => 'My reviews';

  @override
  String get myReviewsEmpty =>
      'You have not written a review yet. You can write one on a restaurant\'s page.';

  @override
  String get myDiscountsTitle => 'My discounts';

  @override
  String get myDiscountsEmpty =>
      'You have not taken a discount yet. Tap \"Get the discount\" on a restaurant\'s page.';

  @override
  String discountPercentOff(int percent) {
    return '$percent% off';
  }

  @override
  String get promoteTitle => 'Promote';

  @override
  String get promoteCardText =>
      'Get your restaurant shown at the very top of the app, among the week\'s picks.';

  @override
  String get promoteIntro =>
      'A promoted restaurant is shown at the top of the app and marked \"Promoted\" in the list. Choose how long and pay by card.';

  @override
  String promoteFeaturedUntil(String date) {
    return 'Your restaurant is promoted until $date.';
  }

  @override
  String get promoteNotFeatured => 'Your restaurant is not promoted right now.';

  @override
  String get promoteFeaturedBadge => 'Promoted';

  @override
  String get promoteChoose => 'Choose how long';

  @override
  String promotePackageDays(int days) {
    return '$days days';
  }

  @override
  String promotePrice(String price) {
    return '$price ₼';
  }

  @override
  String get promotePay => 'Pay by card';

  @override
  String get promoteSecureNote =>
      'You will enter your card on a secure payment page. HARA never sees or stores your card details.';

  @override
  String get promoteUnavailable => 'Online payment will open soon.';

  @override
  String get promoteNoPackages =>
      'Nothing to choose yet. Please look again a little later.';

  @override
  String get promoteWaiting => 'Waiting for the result of the payment…';

  @override
  String get promoteWaitingHint =>
      'Finish the payment on the payment page, then come back here.';

  @override
  String get promoteCheck => 'Check';

  @override
  String get promoteStartOver => 'Cancel';

  @override
  String promotePaid(String date) {
    return 'Payment received! Your restaurant is promoted until $date.';
  }

  @override
  String get promoteFailed =>
      'The payment did not go through and nothing was taken from your card. You can try again.';

  @override
  String get promoteHistory => 'Payments';

  @override
  String get promoteStatusPaid => 'Paid';

  @override
  String get promoteStatusPending => 'Waiting';

  @override
  String get promoteStatusFailed => 'Not completed';
}

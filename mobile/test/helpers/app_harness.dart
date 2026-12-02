import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hara/features/advertisements/data/advertisement.dart';
import 'package:hara/core/auth/auth_controller.dart';
import 'package:hara/core/auth/auth_repository.dart';
import 'package:hara/core/auth/auth_session.dart';
import 'package:hara/core/auth/password_reset_storage.dart';
import 'package:hara/core/auth/session_storage.dart';
import 'package:hara/core/customer/customer_controller.dart';
import 'package:hara/core/customer/customer_session.dart';
import 'package:hara/core/customer/google_sign_in_service.dart';
import 'package:hara/core/l10n/locale_provider.dart';
import 'package:hara/core/location/location_service.dart';
import 'package:hara/core/network/api_client.dart';
import 'package:hara/core/push/push_service.dart';
import 'package:hara/core/router/app_router.dart';
import 'package:hara/features/auth/data/customer_choice.dart';
import 'package:hara/features/auth/data/password_reset_repository.dart';
import 'package:hara/features/restaurants/data/restaurant.dart';
import 'package:hara/features/reviews/data/review.dart';
import 'package:hara/features/restaurants/data/restaurant_filters.dart';
import 'package:hara/features/restaurants/data/restaurant_sort.dart';
import 'package:hara/features/restaurants/data/restaurants_repository.dart';
import 'package:hara/features/venue/data/venue_repository.dart';
import 'package:hara/features/venue/presentation/screens/promote_screen.dart';
import 'package:hara/main.dart';

AuthSession testSession({
  String access = 'access-1',
  String refresh = 'refresh-1',
  List<String> roles = const ['Owner'],
}) =>
    AuthSession(
      accessToken: access,
      accessExpiresAt: DateTime.now().add(const Duration(minutes: 30)),
      refreshToken: refresh,
      roles: roles,
    );

class MemorySessionStorage implements SessionStorage {
  MemorySessionStorage([this.saved]);

  AuthSession? saved;

  @override
  Future<AuthSession?> read() async => saved;

  @override
  Future<void> write(AuthSession session) async => saved = session;

  @override
  Future<void> clear() async => saved = null;
}

/// A fake phone location: what permission is, what the dialog answers, and where the phone is.
class FakeLocationService implements LocationService {
  FakeLocationService({this.currentAccess = LocationAccess.denied, this.onRequest = LocationAccess.granted, this.at});

  LocationAccess currentAccess;

  /// What the phone's permission dialog answers when the app asks.
  LocationAccess onRequest;

  UserPosition? at;
  int requests = 0;
  int settingsOpened = 0;

  @override
  bool get isSupported => true;

  @override
  Future<LocationAccess> access() async => currentAccess;

  @override
  Future<LocationAccess> request() async {
    requests++;
    currentAccess = onRequest;

    return onRequest;
  }

  @override
  Future<UserPosition?> position() async => currentAccess == LocationAccess.granted ? at : null;

  @override
  Future<void> openSettings() async => settingsOpened++;
}

class MemoryPasswordResetStorage implements PasswordResetStorage {
  PasswordResetTicket? saved;

  @override
  Future<PasswordResetTicket?> read() async => saved;

  @override
  Future<void> write(PasswordResetTicket ticket) async => saved = ticket;

  @override
  Future<void> clear() async => saved = null;
}

/// A fake password-reset server: `state` is what HARA has decided so far, and the calls are remembered.
class FakePasswordResetRepository extends PasswordResetRepository {
  FakePasswordResetRepository() : super(ApiClient());

  PasswordResetState state = PasswordResetState.pending;
  final List<String> requested = [];
  final List<String> completedWith = [];
  int statusCalls = 0;
  Object? requestError;
  Object? statusError;
  Object? completeError;

  @override
  Future<PasswordResetTicket> request(String email) async {
    if (requestError != null) throw requestError!;
    requested.add(email);

    return PasswordResetTicket(requestId: 'req-1', secret: 'secret-1', email: email);
  }

  @override
  Future<PasswordResetState> status(PasswordResetTicket ticket) async {
    statusCalls++;
    if (statusError != null) throw statusError!;

    return state;
  }

  @override
  Future<void> complete(PasswordResetTicket ticket, String newPassword) async {
    if (completeError != null) throw completeError!;
    completedWith.add(newPassword);
  }
}

DioException serverError(int status, [Object? data]) {
  final options = RequestOptions(path: '/x');

  return DioException(
    requestOptions: options,
    response: Response(requestOptions: options, statusCode: status, data: data),
  );
}

/// Records every sign-in / registration and answers from a script.
class FakeAuthRepository extends AuthRepository {
  FakeAuthRepository();

  final List<Map<String, Object?>> calls = [];
  final List<String> logoutCalls = [];

  Object? error;
  AuthSession session = testSession();

  @override
  Future<AuthSession> login({required String email, required String password}) async {
    calls.add({'call': 'login', 'email': email, 'password': password});
    if (error != null) throw error!;

    return session;
  }

  @override
  Future<AuthSession> registerOwner({
    required String email,
    required String password,
    required String fullName,
    String? phoneNumber,
    required String restaurantName,
    required String address,
    String? restaurantPhoneNumber,
    String? description,
    String? language,
  }) async {
    calls.add({
      'call': 'registerOwner',
      'email': email,
      'password': password,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'restaurantName': restaurantName,
      'address': address,
      'restaurantPhoneNumber': restaurantPhoneNumber,
      'description': description,
      'language': language,
    });
    if (error != null) throw error!;

    return session;
  }

  @override
  Future<AuthSession> registerStaff({
    required String email,
    required String password,
    required String fullName,
    String? phoneNumber,
    required String restaurantId,
    String? language,
  }) async {
    calls.add({
      'call': 'registerStaff',
      'email': email,
      'password': password,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'restaurantId': restaurantId,
      'language': language,
    });
    if (error != null) throw error!;

    return session;
  }

  @override
  Future<AuthSession?> refresh(String refreshToken) async => session;

  @override
  Future<void> logout(String refreshToken) async => logoutCalls.add(refreshToken);
}

class MemoryCustomerStorage implements CustomerSessionStorage {
  MemoryCustomerStorage([this.saved]);

  CustomerSession? saved;

  @override
  Future<CustomerSession?> read() async => saved;

  @override
  Future<void> write(CustomerSession session) async => saved = session;

  @override
  Future<void> clear() async => saved = null;
}

/// A fake Google window: the token is what it hands out (null = the person closed it).
class FakeGoogleSignIn implements GoogleSignInService {
  FakeGoogleSignIn({this.available = true, this.token = 'google-token'});

  bool available;
  String? token;
  Object? error;
  int signIns = 0;
  int signOuts = 0;

  @override
  bool get isAvailable => available;

  @override
  Future<String?> signIn() async {
    signIns++;
    if (error != null) throw error!;

    return token;
  }

  @override
  Future<void> signOut() async => signOuts++;
}

CustomerSession testCustomer({String name = 'Anna K.'}) =>
    CustomerSession(auth: testSession(roles: const ['Customer']), name: name);

/// A fake HARA server for customer accounts.
class FakeCustomerRepository extends CustomerRepository {
  FakeCustomerRepository() : super();

  final List<String> idTokens = [];
  int deletes = 0;
  Object? deleteError;

  @override
  Future<CustomerSession> signInWithGoogle(String idToken) async {
    idTokens.add(idToken);

    return testCustomer();
  }

  @override
  Future<void> deleteAccount(String accessToken) async {
    if (deleteError != null) throw deleteError!;
    deletes++;
  }
}

/// A fake server for reviews: what every restaurant has been given, and what the signed-in customer wrote.
class FakeReviewsRepository extends ReviewsRepository {
  FakeReviewsRepository(this.reviews) : super(ApiClient());

  final List<Review> reviews;
  Review? mine;

  /// Every review of the signed-in customer, as the server would list them.
  List<MyReview> myReviews = [];
  final List<({String restaurantId, int stars, String? text})> saved = [];
  final List<String> deleted = [];
  final List<int> pagesAsked = [];
  int pageSize = 10;

  @override
  Future<ReviewsPage> getReviews(String restaurantId, {int page = 1, int pageSize = 10}) async {
    pagesAsked.add(page);
    final from = (page - 1) * this.pageSize;
    final items = reviews.skip(from).take(this.pageSize).toList();

    return ReviewsPage(items: items, hasMore: from + this.pageSize < reviews.length, average: null, count: reviews.length);
  }

  @override
  Future<List<MyReview>> getMyReviews() async => myReviews;

  @override
  Future<Review?> getMine(String restaurantId) async => mine;

  @override
  Future<Review> save(String restaurantId, {required int stars, String? text}) async {
    saved.add((restaurantId: restaurantId, stars: stars, text: text));
    mine = Review(id: 'mine', stars: stars, text: text, createdAt: DateTime(2026, 11, 1), authorName: 'Anna K.');

    return mine!;
  }

  @override
  Future<void> delete(String restaurantId) async {
    deleted.add(restaurantId);
    mine = null;
  }
}

class FakeRestaurantsRepository extends RestaurantsRepository {
  FakeRestaurantsRepository(this.all) : super(ApiClient());

  final List<Restaurant> all;

  /// This week's picks, as the server would list them.
  List<Restaurant> featured = [];

  /// Every list request the app made: how it was sorted, searched and filtered.
  final List<({RestaurantSort sort, String search, RestaurantListQuery query})> queries = [];

  @override
  Future<List<Restaurant>> getFeatured() async => featured;

  @override
  Future<List<AreaCount>> getAreas() async {
    final counts = <String, int>{};
    for (final restaurant in all) {
      if (restaurant.district != null) counts[restaurant.district!] = (counts[restaurant.district!] ?? 0) + 1;
    }
    final codes = counts.keys.toList()..sort((a, b) => counts[b]!.compareTo(counts[a]!));

    return [for (final code in codes) AreaCount(code: code, count: counts[code]!)];
  }

  @override
  Future<Restaurant> getRestaurant(String id) async => all.firstWhere((restaurant) => restaurant.id == id);

  @override
  Future<List<Restaurant>> getRestaurants({
    RestaurantSort sort = RestaurantSort.nameAsc,
    String search = '',
    int page = 1,
    int pageSize = 20,
    RestaurantListQuery query = const RestaurantListQuery(),
  }) async {
    queries.add((sort: sort, search: search, query: query));
    final term = search.trim().toLowerCase();

    var found = all
        .where((restaurant) => term.isEmpty || restaurant.name.toLowerCase().contains(term))
        .where((restaurant) => !query.openNow || restaurant.availability.acceptingRequests)
        .where((restaurant) => query.cuisine == null || restaurant.cuisines.contains(query.cuisine))
        .where((restaurant) => query.district == null || restaurant.district == query.district)
        .where((restaurant) => query.ids == null || query.ids!.contains(restaurant.id))
        .toList();

    if (sort == RestaurantSort.nearest && query.latitude != null && query.longitude != null) {
      final from = UserPosition(latitude: query.latitude!, longitude: query.longitude!);
      found.sort((a, b) => distanceKm(from, a.latitude, a.longitude).compareTo(distanceKm(from, b.latitude, b.longitude)));
    }

    return found.take(pageSize).toList();
  }
}

const cafeOne = Restaurant(
  id: 'rest-1',
  name: 'Cafe One',
  address: 'Baku, Nizami 1',
  latitude: 40.4,
  longitude: 49.8,
  discountPercent: 10,
);

const cafeTwo = Restaurant(
  id: 'rest-2',
  name: 'Bistro Two',
  address: 'Baku, Fizuli 2',
  latitude: 40.4,
  longitude: 49.8,
  discountPercent: 0,
);

/// Starts the real app (real router, real screens) in English with fake servers behind it.
class AppHarness {
  AppHarness({
    this.session,
    this.continuedAsCustomer = false,
    List<Restaurant>? restaurants,
    this.venueRepository,
    this.pushService,
    this.locationService,
    this.advertisements = const [],
    this.adLinkOpener,
    this.paymentOpener,
    this.customer,
    List<Review> reviews = const [],
    bool googleAvailable = false,
  })  : auth = FakeAuthRepository(),
        storage = MemorySessionStorage(session),
        passwordReset = FakePasswordResetRepository(),
        resetStorage = MemoryPasswordResetStorage(),
        customerStorage = MemoryCustomerStorage(customer),
        google = FakeGoogleSignIn(available: googleAvailable),
        customerServer = FakeCustomerRepository(),
        reviewsServer = FakeReviewsRepository(reviews),
        restaurants = FakeRestaurantsRepository(restaurants ?? const [cafeOne, cafeTwo]);

  final AuthSession? session;
  final bool continuedAsCustomer;
  final VenueRepository? venueRepository;
  final PushService? pushService;
  final LocationService? locationService;

  /// The banners the admin panel would hand out, and what to do with a tapped banner's address.
  final List<Advertisement> advertisements;
  final Future<void> Function(BuildContext, Uri)? adLinkOpener;
  final Future<void> Function(BuildContext, Uri)? paymentOpener;
  /// A customer already signed in with Google when the app starts (null = nobody).
  final CustomerSession? customer;
  final MemoryCustomerStorage customerStorage;
  final FakeGoogleSignIn google;
  final FakeCustomerRepository customerServer;
  final FakeReviewsRepository reviewsServer;
  final FakeAuthRepository auth;
  final MemorySessionStorage storage;
  final FakePasswordResetRepository passwordReset;
  final MemoryPasswordResetStorage resetStorage;
  final FakeRestaurantsRepository restaurants;

  late ProviderContainer container;

  GoRouter get router => container.read(appRouterProvider);

  Future<void> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          localeProvider.overrideWith((ref) => LocaleController(const Locale('en'))),
          customerChoiceProvider.overrideWith((ref) => CustomerChoice(continuedAsCustomer)),
          authControllerProvider.overrideWith((ref) => AuthController(auth, storage, session)),
          customerControllerProvider.overrideWith((ref) => CustomerController(customerServer, auth, customerStorage, google, customer)),
          reviewsRepositoryProvider.overrideWithValue(reviewsServer),
          restaurantsRepositoryProvider.overrideWithValue(restaurants),
          passwordResetRepositoryProvider.overrideWithValue(passwordReset),
          passwordResetStorageProvider.overrideWithValue(resetStorage),
          if (venueRepository != null) venueRepositoryProvider.overrideWithValue(venueRepository!),
          if (pushService != null) pushServiceProvider.overrideWithValue(pushService!),
          if (locationService != null) locationServiceProvider.overrideWithValue(locationService!),
          advertisementsProvider.overrideWith((ref) async => advertisements),
          if (adLinkOpener != null) adLinkOpenerProvider.overrideWithValue(adLinkOpener!),
          if (paymentOpener != null) paymentPageOpenerProvider.overrideWithValue(paymentOpener!),
        ],
        child: const HaraApp(),
      ),
    );
    await tester.pumpAndSettle();
    container = ProviderScope.containerOf(tester.element(find.byType(HaraApp)));
  }

  /// Where the app is right now, e.g. `/venue`.
  String get currentPath => container.read(appRouterProvider).routerDelegate.currentConfiguration.last.matchedLocation;
}

import 'package:dio/dio.dart';
import 'package:hara/core/network/api_client.dart';
import 'package:hara/features/reservations/data/reservation_state.dart';
import 'package:hara/features/restaurants/data/opening_hours.dart';
import 'package:hara/features/venue/data/promotion.dart';
import 'package:hara/features/venue/data/venue_me.dart';
import 'package:hara/features/venue/data/venue_models.dart';
import 'package:hara/features/venue/data/venue_repository.dart';

VenueMe approvedOwner() => const VenueMe(
      isOwner: true,
      status: VenueStatus.approved,
      fullName: 'Anar Aliyev',
      restaurant: VenueRestaurant(id: 'rest-1', name: 'Cafe One', address: 'Baku, Nizami 1', discountPercent: 10),
    );

VenueMe approvedStaff() => const VenueMe(
      isOwner: false,
      status: VenueStatus.approved,
      fullName: 'Waiter Wali',
      restaurant: VenueRestaurant(id: 'rest-1', name: 'Cafe One', address: 'Baku, Nizami 1', discountPercent: 10),
    );

VenueMe pendingOwner() => const VenueMe(isOwner: true, status: VenueStatus.pending, fullName: 'Anar Aliyev');

VenueMe pendingStaff() => const VenueMe(isOwner: false, status: VenueStatus.pending, fullName: 'Waiter Wali');

VenueMe rejectedOwner({String? note}) =>
    VenueMe(isOwner: true, status: VenueStatus.rejected, fullName: 'Anar Aliyev', note: note);

VenueMe noVenue() => const VenueMe(isOwner: false, status: VenueStatus.none);

VenueReservation reservationOf(
  String code, {
  ReservationState status = ReservationState.active,
  Duration expiresIn = const Duration(minutes: 20),
  int discountPercent = 10,
  String phone = '+994501112233',
  Duration age = const Duration(minutes: 5),
}) =>
    VenueReservation(
      id: 'id-$code',
      code: code,
      phoneNumber: phone,
      durationMinutes: 30,
      createdAt: DateTime.now().subtract(age),
      expiresAt: DateTime.now().add(expiresIn),
      status: status,
      discountPercent: discountPercent,
    );

StaffMember staffOf(String id, String name, {MemberStatus status = MemberStatus.approved, bool owner = false, String? phone}) =>
    StaffMember(id: id, fullName: name, email: '$id@cafe.az', isOwner: owner, status: status, phoneNumber: phone);

DioException serverFailure(int status, [Object? data]) {
  final options = RequestOptions(path: '/x');

  return DioException(requestOptions: options, response: Response(requestOptions: options, statusCode: status, data: data));
}

/// A fake restaurant-side API: answers from lists a test sets up, and remembers what the app asked for.
class FakeVenueRepository extends VenueRepository {
  FakeVenueRepository({required this.me}) : super(ApiClient());

  VenueMe me;
  int meCalls = 0;
  Object? meError;

  /// Reservations of "this restaurant"; a code that is not here is a 404, like on the server.
  final Map<String, VenueReservation> reservations = {};
  final List<String> lookups = [];
  final List<String> redeemed = [];
  Object? redeemError;

  /// Requests the restaurant accepted or declined, in order.
  final List<String> accepted = [];
  final List<String> declined = [];
  Object? answerError;

  /// Phones told to be notified (token, language), and phones told to stop.
  final List<(String, String)> registeredDevices = [];
  final List<String> unregisteredDevices = [];
  void Function()? onUnregister;

  @override
  Future<void> registerDevice(String token, String language) async => registeredDevices.add((token, language));

  @override
  Future<void> unregisterDevice(String token) async {
    onUnregister?.call();
    unregisteredDevices.add(token);
  }

  final List<String> deleteAttempts = [];
  Object? deleteError;

  List<StaffMember> staff = [];
  final List<String> approved = [];
  final List<String> rejected = [];
  final List<String> removed = [];

  List<ChangeRequest> changeRequests = [];
  final List<Map<String, Object?>> createdRequests = [];
  Object? createRequestError;

  /// The legal texts accepted through the gate (the versions sent); `acceptError` makes the call fail.
  final List<({int terms, int agreement})> acceptedTerms = [];
  Object? acceptError;

  @override
  Future<void> acceptTerms({required int termsVersion, required int venueAgreementVersion}) async {
    if (acceptError != null) throw acceptError!;
    acceptedTerms.add((terms: termsVersion, agreement: venueAgreementVersion));

    // Like the server: nothing is pending any more.
    me = VenueMe(isOwner: me.isOwner, status: me.status, fullName: me.fullName, restaurant: me.restaurant, note: me.note);
  }

  /// Codes typed into the email confirmation and languages asked for a new one; the right code is `rightCode`.
  final List<String> typedCodes = [];
  final List<String> resends = [];
  String rightCode = '123456';
  Object? verifyError;

  @override
  Future<void> verifyEmail(String code) async {
    typedCodes.add(code);
    if (verifyError != null) throw verifyError!;
    if (code != rightCode) throw serverFailure(400, {'errors': {'code': ['That code is not right.']}});

    // Like the server: the address is confirmed, so the app goes on.
    me = VenueMe(isOwner: me.isOwner, status: me.status, fullName: me.fullName, restaurant: me.restaurant, note: me.note);
  }

  @override
  Future<void> resendEmailCode(String language) async {
    if (verifyError != null) throw verifyError!;
    resends.add(language);
  }

  /// What the owner saved as opening hours, in order; `hoursError` makes the call fail.
  final List<({List<DayHours> days, int lead})> savedHours = [];
  Object? hoursError;

  @override
  Future<void> updateOpeningHours({required List<DayHours> days, required int lastRequestMinutesBeforeClose}) async {
    if (hoursError != null) throw hoursError!;
    savedHours.add((days: days, lead: lastRequestMinutesBeforeClose));

    // Like the server: the next time the app asks who it is, the restaurant has the new hours.
    final before = me.restaurant!;
    me = VenueMe(
      isOwner: me.isOwner,
      status: me.status,
      fullName: me.fullName,
      restaurant: VenueRestaurant(
        id: before.id,
        name: before.name,
        address: before.address,
        discountPercent: before.discountPercent,
        imageUrl: before.imageUrl,
        openingHours: days,
        lastRequestMinutesBeforeClose: lastRequestMinutesBeforeClose,
      ),
    );
  }

  /// What the statistics tab gets; `statsError` makes the call fail.
  VenueStats stats = const VenueStats(redeemedByMeToday: 0);
  Object? statsError;
  int statsCalls = 0;

  @override
  Future<VenueStats> getStats() async {
    statsCalls++;
    if (statsError != null) throw statsError!;

    return stats;
  }

  @override
  Future<VenueMe> getMe() async {
    meCalls++;
    if (meError != null) throw meError!;

    return me;
  }

  @override
  Future<List<VenueReservation>> getReservations({ReservationState? status}) async {
    final found = reservations.values.where((r) => status == null || r.effectiveStatus == status).toList();
    // Requests waiting for an answer come oldest first, like on the server.
    if (status == ReservationState.pending) found.sort((a, b) => a.createdAt.compareTo(b.createdAt));

    return found;
  }

  @override
  Future<VenueReservation> lookup(String code) async {
    lookups.add(code);

    return reservations[code] ?? (throw serverFailure(404));
  }

  VenueReservation _changed(String code, ReservationState status, {DateTime? expiresAt}) {
    final before = reservations[code]!;
    final after = VenueReservation(
      id: before.id,
      code: code,
      phoneNumber: before.phoneNumber,
      durationMinutes: 30,
      createdAt: before.createdAt,
      expiresAt: expiresAt ?? before.expiresAt,
      status: status,
      discountPercent: before.discountPercent,
    );
    reservations[code] = after;

    return after;
  }

  @override
  Future<VenueReservation> accept(String code) async {
    if (answerError != null) throw answerError!;
    if (!reservations.containsKey(code)) throw serverFailure(404);
    accepted.add(code);

    // The hold timer starts now.
    return _changed(code, ReservationState.active, expiresAt: DateTime.now().add(const Duration(minutes: 30)));
  }

  @override
  Future<VenueReservation> decline(String code) async {
    if (answerError != null) throw answerError!;
    if (!reservations.containsKey(code)) throw serverFailure(404);
    declined.add(code);

    return _changed(code, ReservationState.declined);
  }

  @override
  Future<VenueReservation> redeem(String code) async {
    if (redeemError != null) throw redeemError!;
    redeemed.add(code);
    final done = VenueReservation(
      id: reservations[code]!.id,
      code: code,
      phoneNumber: reservations[code]!.phoneNumber,
      durationMinutes: 30,
      createdAt: reservations[code]!.createdAt,
      expiresAt: reservations[code]!.expiresAt,
      status: ReservationState.redeemed,
      discountPercent: reservations[code]!.discountPercent,
      redeemedAt: DateTime.now(),
    );
    reservations[code] = done;

    return done;
  }

  @override
  Future<void> deleteAccount(String password) async {
    deleteAttempts.add(password);
    if (deleteError != null) throw deleteError!;
  }

  @override
  Future<List<StaffMember>> getStaff() async => List.of(staff);

  @override
  Future<void> approveStaff(String id) async {
    approved.add(id);
    staff = [
      for (final member in staff)
        if (member.id == id) staffOf(id, member.fullName, status: MemberStatus.approved) else member,
    ];
  }

  @override
  Future<void> rejectStaff(String id) async {
    rejected.add(id);
    staff = [
      for (final member in staff)
        if (member.id == id) staffOf(id, member.fullName, status: MemberStatus.rejected) else member,
    ];
  }

  @override
  Future<void> removeStaff(String id) async {
    removed.add(id);
    staff = staff.where((member) => member.id != id).toList();
  }

  @override
  Future<List<ChangeRequest>> getChangeRequests() async => List.of(changeRequests);

  @override
  Future<void> createChangeRequest({
    String? name,
    String? address,
    String? phoneNumber,
    String? description,
    String? descriptionRu,
    String? descriptionEn,
    int? discountPercent,
    String? ownerNote,
  }) async {
    if (createRequestError != null) throw createRequestError!;

    createdRequests.add({
      'name': name,
      'address': address,
      'phoneNumber': phoneNumber,
      'description': description,
      'descriptionRu': descriptionRu,
      'descriptionEn': descriptionEn,
      'discountPercent': discountPercent,
      'ownerNote': ownerNote,
    });
    changeRequests = [
      ChangeRequest(
        id: 'cr-${createdRequests.length}',
        status: ChangeRequestState.pending,
        createdAt: DateTime.now(),
        name: name,
        discountPercent: discountPercent,
      ),
      ...changeRequests,
    ];
  }

  /// What the "promote" screen shows; `startedPayments` are the packages the owner started paying for (in order).
  VenuePromotion promotion = const VenuePromotion(
    paymentsAvailable: true,
    isFeatured: false,
    packages: [PromotionPackage(id: 'p7', days: 7, price: 10.5), PromotionPackage(id: 'p30', days: 30, price: 30)],
    payments: [],
  );
  final List<({String packageId, String language})> startedPayments = [];
  Object? startPaymentError;

  /// How the awaited payment stands; a test changes it to pretend the provider answered.
  PaymentState paymentState = PaymentState.pending;
  int paymentChecks = 0;
  Object? paymentCheckError;

  @override
  Future<VenuePromotion> getPromotion() async => promotion;

  @override
  Future<StartedPayment> startPayment({required String packageId, required String language}) async {
    if (startPaymentError != null) throw startPaymentError!;
    startedPayments.add((packageId: packageId, language: language));

    return StartedPayment(paymentId: 'pay-${startedPayments.length}', url: 'https://pay.example/pay-${startedPayments.length}');
  }

  @override
  Future<PromotionPayment> getPayment(String paymentId) async {
    paymentChecks++;
    if (paymentCheckError != null) throw paymentCheckError!;
    final package = promotion.packages.firstWhere((p) => p.id == startedPayments.last.packageId);

    return PromotionPayment(
      id: paymentId,
      days: package.days,
      amount: package.price,
      state: paymentState,
      createdAt: DateTime.now(),
      featuredUntil: paymentState == PaymentState.paid ? DateTime(2026, 12, 24) : null,
    );
  }
}

extension DioExceptionWithoutResponse on DioException {
  /// The same error as if the server had not answered at all.
  DioException copyWithoutResponse() => DioException(requestOptions: requestOptions);
}

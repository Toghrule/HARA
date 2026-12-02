import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hara/features/restaurants/data/restaurant.dart';
import 'package:hara/features/venue/data/promotion.dart';
import 'package:hara/features/venue/presentation/screens/promote_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/app_harness.dart';
import 'helpers/venue_fakes.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  late List<Uri> opened;

  Future<(AppHarness, FakeVenueRepository)> open(WidgetTester tester, {bool owner = true}) async {
    opened = [];
    final venue = FakeVenueRepository(me: owner ? approvedOwner() : approvedStaff());
    final app = AppHarness(
      session: testSession(roles: [owner ? 'Owner' : 'Staff']),
      venueRepository: venue,
      paymentOpener: (context, uri) async => opened.add(uri),
    );
    await app.pump(tester);

    return (app, venue);
  }

  Future<void> openPromote(WidgetTester tester) async {
    await tester.ensureVisible(find.widgetWithText(Tab, 'Restaurant'));
    await tester.tap(find.widgetWithText(Tab, 'Restaurant'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('promoteCard')));
    await tester.tap(find.byKey(const Key('promoteCard')));
    await tester.pumpAndSettle();
  }

  group('getting to the screen', () {
    testWidgets('the owner finds "Promote" on the restaurant tab and opens it', (tester) async {
      await open(tester);
      await openPromote(tester);

      expect(find.text('Promote'), findsWidgets);
      expect(find.byKey(const Key('promoteStatus')), findsOneWidget);
      expect(find.text('Your restaurant is not promoted right now.'), findsOneWidget);
    });

    testWidgets('a waiter has no restaurant tab, so no way to pay', (tester) async {
      await open(tester, owner: false);

      expect(find.widgetWithText(Tab, 'Restaurant'), findsNothing);
      expect(find.byKey(const Key('promoteCard')), findsNothing);
    });
  });

  group('choosing and paying', () {
    testWidgets('the packages are listed with days and price; pay waits for a choice', (tester) async {
      await open(tester);
      await openPromote(tester);

      expect(find.text('7 days'), findsOneWidget);
      expect(find.text('10.50 ₼'), findsOneWidget);
      expect(find.text('30 days'), findsOneWidget);
      expect(find.text('30 ₼'), findsOneWidget);
      expect(tester.widget<FilledButton>(find.byKey(const Key('payButton'))).onPressed, isNull);
    });

    testWidgets('the owner is told the card is typed on the provider\'s page, never in HARA', (tester) async {
      await open(tester);
      await openPromote(tester);

      expect(find.byKey(const Key('promoteSecureNote')), findsOneWidget);
      expect(find.textContaining('never sees or stores'), findsOneWidget);
      expect(find.byType(TextField), findsNothing, reason: 'there is no card field in the app');
    });

    testWidgets('paying opens the provider\'s page and then waits for the answer', (tester) async {
      final (_, venue) = await open(tester);
      await openPromote(tester);

      await tester.tap(find.byKey(const Key('package-p7')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('payButton')));
      await tester.pump();
      await tester.pump();

      expect(venue.startedPayments, [(packageId: 'p7', language: 'en')]);
      expect(opened, [Uri.parse('https://pay.example/pay-1')]);
      expect(find.byKey(const Key('promoteWaiting')), findsOneWidget);
      expect(find.byKey(const Key('payButton')), findsNothing, reason: 'no second payment while one is awaited');
    });

    testWidgets('while the provider has not answered, the app keeps asking', (tester) async {
      final (_, venue) = await open(tester);
      await openPromote(tester);
      await tester.tap(find.byKey(const Key('package-p7')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('payButton')));
      await tester.pump();

      await tester.pump(paymentCheckEvery);
      await tester.pump(paymentCheckEvery);

      expect(venue.paymentChecks, 2);
      expect(find.byKey(const Key('promoteWaiting')), findsOneWidget);
    });

    testWidgets('when the payment is paid the owner sees the last promoted day', (tester) async {
      final (_, venue) = await open(tester);
      await openPromote(tester);
      await tester.tap(find.byKey(const Key('package-p30')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('payButton')));
      await tester.pump();

      venue.paymentState = PaymentState.paid;
      venue.promotion = VenuePromotion(
        paymentsAvailable: true,
        isFeatured: true,
        featuredUntil: DateTime(2026, 12, 24),
        packages: venue.promotion.packages,
        payments: [PromotionPayment(id: 'pay-1', days: 30, amount: 30, state: PaymentState.paid, createdAt: DateTime.now())],
      );
      await tester.pump(paymentCheckEvery);
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('promotePaid')), findsOneWidget);
      expect(find.text('Payment received! Your restaurant is promoted until 24.12.2026.'), findsOneWidget);
      expect(find.text('Your restaurant is promoted until 24.12.2026.'), findsOneWidget);
      expect(find.byKey(const Key('promoteWaiting')), findsNothing);
      await tester.scrollUntilVisible(find.byKey(const Key('payment-pay-1')), 200, scrollable: find.byType(Scrollable).last);
      expect(find.byKey(const Key('payment-pay-1')), findsOneWidget, reason: 'the history shows it');

      final checks = venue.paymentChecks;
      await tester.pump(paymentCheckEvery * 3);
      expect(venue.paymentChecks, checks, reason: 'no more asking once it ended');
    });

    testWidgets('a failed payment says nothing was taken and allows another try', (tester) async {
      final (_, venue) = await open(tester);
      await openPromote(tester);
      await tester.tap(find.byKey(const Key('package-p7')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('payButton')));
      await tester.pump();

      venue.paymentState = PaymentState.failed;
      await tester.pump(paymentCheckEvery);
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('promoteFailed')), findsOneWidget);
      expect(find.textContaining('nothing was taken'), findsOneWidget);
      expect(find.byKey(const Key('payButton')), findsOneWidget);
    });

    testWidgets('"Check" asks at once, and "Cancel" stops waiting', (tester) async {
      final (_, venue) = await open(tester);
      await openPromote(tester);
      await tester.tap(find.byKey(const Key('package-p7')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('payButton')));
      await tester.pump();

      await tester.tap(find.byKey(const Key('promoteCheck')));
      await tester.pump();
      expect(venue.paymentChecks, 1);

      await tester.tap(find.byKey(const Key('promoteCancel')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('promoteWaiting')), findsNothing);
      expect(find.byKey(const Key('payButton')), findsOneWidget);
    });

    testWidgets('if the server cannot start the payment the owner is told and nothing opens', (tester) async {
      final (_, venue) = await open(tester);
      venue.startPaymentError = serverFailure(400, {'errors': {'payment': ['The payment page could not be opened. Please try again.']}});
      await openPromote(tester);
      await tester.tap(find.byKey(const Key('package-p7')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('payButton')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('promoteStartError')), findsOneWidget);
      expect(opened, isEmpty);
      expect(find.byKey(const Key('promoteWaiting')), findsNothing);
    });
  });

  group('the state of the restaurant', () {
    testWidgets('a promoted restaurant shows the last day', (tester) async {
      final (_, venue) = await open(tester);
      venue.promotion = VenuePromotion(
        paymentsAvailable: true,
        isFeatured: true,
        featuredUntil: DateTime(2026, 12, 31),
        packages: venue.promotion.packages,
        payments: const [],
      );
      await openPromote(tester);

      expect(find.text('Your restaurant is promoted until 31.12.2026.'), findsOneWidget);
    });

    testWidgets('before payment is set up on the server the owner is told it opens soon', (tester) async {
      final (_, venue) = await open(tester);
      venue.promotion = const VenuePromotion(paymentsAvailable: false, isFeatured: false, packages: [], payments: []);
      await openPromote(tester);

      expect(find.byKey(const Key('promoteUnavailable')), findsOneWidget);
      expect(find.byKey(const Key('payButton')), findsNothing);
    });

    testWidgets('with no packages on offer the owner is told to look later', (tester) async {
      final (_, venue) = await open(tester);
      venue.promotion = const VenuePromotion(paymentsAvailable: true, isFeatured: false, packages: [], payments: []);
      await openPromote(tester);

      expect(find.byKey(const Key('promoteNoPackages')), findsOneWidget);
    });
  });

  group('what customers see', () {
    testWidgets('a promoted restaurant carries the "Promoted" mark in the list; others do not', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final app = AppHarness(
        continuedAsCustomer: true,
        restaurants: [
          const Restaurant(id: 'a', name: 'Cafe A', address: 'Baku', latitude: 40.4, longitude: 49.8, isFeatured: true),
          const Restaurant(id: 'b', name: 'Cafe B', address: 'Baku', latitude: 40.4, longitude: 49.8),
        ],
      );
      await app.pump(tester);

      expect(find.byKey(const Key('featured-a')), findsWidgets);
      expect(find.byKey(const Key('featured-b')), findsNothing);
      expect(find.text('Promoted'), findsWidgets);
    });
  });
}

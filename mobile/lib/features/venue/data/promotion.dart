/// One thing the owner can buy: so many days at the top of the app for a price in manat.
class PromotionPackage {
  const PromotionPackage({required this.id, required this.days, required this.price});

  factory PromotionPackage.fromJson(Map<String, dynamic> json) => PromotionPackage(
        id: json['id'] as String,
        days: (json['days'] as num).toInt(),
        price: (json['price'] as num).toDouble(),
      );

  final String id;
  final int days;
  final double price;
}

enum PaymentState {
  /// The owner is on the payment page, or the provider has not answered yet.
  pending,
  paid,
  failed;

  static PaymentState fromApi(String? value) => switch (value) {
        'paid' => paid,
        'failed' => failed,
        _ => pending,
      };
}

/// One payment attempt, as the server tells it.
class PromotionPayment {
  const PromotionPayment({required this.id, required this.days, required this.amount, required this.state, required this.createdAt, this.featuredUntil});

  factory PromotionPayment.fromJson(Map<String, dynamic> json) => PromotionPayment(
        id: json['id'] as String,
        days: (json['days'] as num).toInt(),
        amount: (json['amount'] as num).toDouble(),
        state: PaymentState.fromApi(json['status'] as String?),
        createdAt: DateTime.parse(json['createdAt'] as String),
        featuredUntil: json['featuredUntil'] == null ? null : DateTime.parse(json['featuredUntil'] as String),
      );

  final String id;
  final int days;
  final double amount;
  final PaymentState state;
  final DateTime createdAt;

  /// The last featured day this payment gave (once paid).
  final DateTime? featuredUntil;
}

/// The answer of `GET /api/venue/promotion`: where the restaurant stands, what can be bought and the latest payments.
class VenuePromotion {
  const VenuePromotion({
    required this.paymentsAvailable,
    required this.isFeatured,
    required this.packages,
    required this.payments,
    this.featuredUntil,
  });

  factory VenuePromotion.fromJson(Map<String, dynamic> json) => VenuePromotion(
        paymentsAvailable: json['paymentsAvailable'] as bool? ?? false,
        isFeatured: json['isFeatured'] as bool? ?? false,
        featuredUntil: json['featuredUntil'] == null ? null : DateTime.parse(json['featuredUntil'] as String),
        packages: [for (final item in (json['packages'] as List<dynamic>?) ?? const []) PromotionPackage.fromJson(item as Map<String, dynamic>)],
        payments: [for (final item in (json['payments'] as List<dynamic>?) ?? const []) PromotionPayment.fromJson(item as Map<String, dynamic>)],
      );

  /// False until a payment service is set up on the server.
  final bool paymentsAvailable;

  /// Is the restaurant among the picks today?
  final bool isFeatured;

  /// The last day it is (or was) featured.
  final DateTime? featuredUntil;

  final List<PromotionPackage> packages;
  final List<PromotionPayment> payments;
}

/// A payment just started: its number, and the address of the payment page where the card is typed.
class StartedPayment {
  const StartedPayment({required this.paymentId, required this.url});

  factory StartedPayment.fromJson(Map<String, dynamic> json) => StartedPayment(paymentId: json['paymentId'] as String, url: json['url'] as String);

  final String paymentId;
  final String url;
}

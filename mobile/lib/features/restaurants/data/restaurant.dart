import '../../../core/constants/app_constants.dart';
import 'opening_hours.dart';

class Restaurant {
  const Restaurant({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    this.discountPercent = 0,
    this.description,
    this.phoneNumber,
    this.imageUrl,
    this.openingHours = const [],
    this.availability = Availability.open,
    this.cuisines = const [],
    this.galleryUrls = const [],
    this.ratingAverage,
    this.ratingCount = 0,
    this.district,
    this.isFeatured = false,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) => Restaurant(
        id: json['id'] as String,
        name: json['name'] as String,
        address: json['address'] as String,
        latitude: (json['latitude'] as num).toDouble(),
        longitude: (json['longitude'] as num).toDouble(),
        discountPercent: (json['discountPercent'] as num?)?.toInt() ?? 0,
        description: json['description'] as String?,
        phoneNumber: json['phoneNumber'] as String?,
        imageUrl: json['imageUrl'] as String?,
        openingHours: [
          for (final day in (json['openingHours'] as List<dynamic>?) ?? const []) DayHours.fromJson(day as Map<String, dynamic>),
        ],
        availability: json['availability'] == null
            ? Availability.open
            : Availability.fromJson(json['availability'] as Map<String, dynamic>),
        cuisines: [for (final code in (json['cuisines'] as List<dynamic>?) ?? const []) code as String],
        galleryUrls: [for (final url in (json['galleryUrls'] as List<dynamic>?) ?? const []) url as String],
        ratingAverage: (json['ratingAverage'] as num?)?.toDouble(),
        ratingCount: (json['ratingCount'] as num?)?.toInt() ?? 0,
        district: json['district'] as String?,
        isFeatured: json['isFeatured'] as bool? ?? false,
      );

  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final int discountPercent;
  final String? description;
  final String? phoneNumber;
  final String? imageUrl;

  /// The hours the owner set, one entry per weekday; empty when none were set (always open).
  final List<DayHours> openingHours;

  /// Whether a table can be requested right now.
  final Availability availability;

  /// The kinds of cuisine, as codes (see [cuisineCodes]).
  final List<String> cuisines;

  /// Relative URLs of the photos, in display order.
  final List<String> galleryUrls;

  /// The average stars (one decimal), or `null` while nobody has rated.
  final double? ratingAverage;

  /// How many customers rated.
  final int ratingCount;

  /// The area of Baku, as a code (see [districtCodes]), or `null` when none was set.
  final String? district;

  /// Is the restaurant one of the promoted picks today (it paid for it)?
  final bool isFeatured;

  /// Every photo to show, the cover first, without repeats.
  List<Uri> get photoUris => {
        if (imageUrl != null) imageUrl!,
        ...galleryUrls,
      }.map(AppConstants.resolveApiUrl).toList();

  /// Full URL of the cover image, or `null` if none was uploaded.
  Uri? get imageUri => imageUrl == null ? null : AppConstants.resolveApiUrl(imageUrl!);

  /// Admins start new restaurants at 0,0 ("null island"), which means "not set yet".
  bool get hasCoordinates => !(latitude == 0 && longitude == 0);
}

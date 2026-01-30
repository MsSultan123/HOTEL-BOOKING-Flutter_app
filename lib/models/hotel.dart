enum HotelCategory { budget, standard, comfort, luxury, ultra }

enum HotelCountry {
  bangladesh,
  india,
  thailand,
  vietnam,
  philippines,
  indonesia,
  singapore,
  malaysia,
  pakistan,
  nepal,
  usaNewYork,
  usaLosAngeles,
  usaHawaii,
  unitedKingdom,
  france,
  germany,
  italy,
  spain,
  switzerland,
  austria,
  japan,
  southKorea,
  china,
  australia,
  newZealand,
  canada,
  mexico,
  brazil,
  egypt,
  uae,
  saudiArabia,
  greece,
  turkey,
  maldives,
}

class NearbyPlace {
  final String name;
  final String type;
  final String distance;
  final String description;

  const NearbyPlace({
    required this.name,
    required this.type,
    required this.distance,
    required this.description,
  });
}

class HotelReview {
  final String id;
  final String authorName;
  final double rating;
  final String text;
  final DateTime date;
  final int likes;

  HotelReview({
    required this.id,
    required this.authorName,
    required this.rating,
    required this.text,
    required this.date,
    this.likes = 0,
  });
}

class Hotel {
  final String id;
  final String name;
  final String location;
  final String city;
  final HotelCountry country;
  final double pricePerNight;
  final double overallRating;
  final int starRating;
  final HotelCategory category;
  final int totalRooms;
  final int availableRooms;
  final List<String> amenities;
  final String imageUrl;
  final String description;
  final String checkInTime;
  final String checkOutTime;
  final List<String> roomTypes;
  final List<NearbyPlace> nearbyPlaces;
  final List<HotelReview> reviews;
  final bool isFeatured;
  final bool isSeasonal;
  final String season;

  Hotel({
    required this.id,
    required this.name,
    required this.location,
    required this.city,
    required this.country,
    required this.pricePerNight,
    required this.overallRating,
    required this.starRating,
    required this.category,
    required this.totalRooms,
    required this.availableRooms,
    required this.amenities,
    required this.imageUrl,
    required this.description,
    required this.checkInTime,
    required this.checkOutTime,
    required this.roomTypes,
    this.nearbyPlaces = const [],
    this.reviews = const [],
    this.isFeatured = false,
    this.isSeasonal = false,
    this.season = '',
  });

  bool get isAvailable => availableRooms > 0;

  String get countryName {
    const names = {
      HotelCountry.bangladesh: 'Bangladesh',
      HotelCountry.india: 'India',
      HotelCountry.thailand: 'Thailand',
      HotelCountry.vietnam: 'Vietnam',
      HotelCountry.philippines: 'Philippines',
      HotelCountry.indonesia: 'Indonesia',
      HotelCountry.singapore: 'Singapore',
      HotelCountry.malaysia: 'Malaysia',
      HotelCountry.pakistan: 'Pakistan',
      HotelCountry.nepal: 'Nepal',
      HotelCountry.usaNewYork: 'USA - New York',
      HotelCountry.usaLosAngeles: 'USA - Los Angeles',
      HotelCountry.usaHawaii: 'USA - Hawaii',
      HotelCountry.unitedKingdom: 'United Kingdom',
      HotelCountry.france: 'France',
      HotelCountry.germany: 'Germany',
      HotelCountry.italy: 'Italy',
      HotelCountry.spain: 'Spain',
      HotelCountry.switzerland: 'Switzerland',
      HotelCountry.austria: 'Austria',
      HotelCountry.japan: 'Japan',
      HotelCountry.southKorea: 'South Korea',
      HotelCountry.china: 'China',
      HotelCountry.australia: 'Australia',
      HotelCountry.newZealand: 'New Zealand',
      HotelCountry.canada: 'Canada',
      HotelCountry.mexico: 'Mexico',
      HotelCountry.brazil: 'Brazil',
      HotelCountry.egypt: 'Egypt',
      HotelCountry.uae: 'UAE',
      HotelCountry.saudiArabia: 'Saudi Arabia',
      HotelCountry.greece: 'Greece',
      HotelCountry.turkey: 'Turkey',
      HotelCountry.maldives: 'Maldives',
    };
    return names[country] ?? 'Unknown';
  }
}

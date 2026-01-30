import '../models/chat_message.dart';
import '../models/discount.dart';
import '../models/hotel.dart';
import '../models/notification_item.dart';
import '../models/trip_plan.dart';
import '../models/user_profile.dart';

class DemoData {
  static List<Hotel> hotels = [
    // Bangladesh Hotels - 5 Star
    Hotel(
      id: 'h_bd_5_1',
      name: 'Dhaka Regency',
      location: 'Gulshan, Dhaka',
      city: 'Dhaka',
      country: HotelCountry.bangladesh,
      pricePerNight: 450,
      overallRating: 4.9,
      starRating: 5,
      category: HotelCategory.luxury,
      totalRooms: 250,
      availableRooms: 42,
      amenities: [
        'Rooftop Restaurant',
        'Spa',
        'Swimming Pool',
        'Business Center',
        'Concierge'
      ],
      imageUrl:
          'https://images.unsplash.com/photo-1512453109727-4dccfd26c906?auto=format&fit=crop&w=1200&q=80',
      description:
          'Luxury 5-star hotel in the heart of Dhaka with world-class amenities.',
      checkInTime: '2:00 PM',
      checkOutTime: '11:00 AM',
      roomTypes: ['Deluxe', 'Suite', 'Presidential Suite'],
      isFeatured: true,
      isSeasonal: false,
      nearbyPlaces: [
        NearbyPlace(
          name: 'Lalbagh Fort',
          type: 'Historical Monument',
          distance: '2.5 km',
          description: 'Ancient Mughal fortress with beautiful gardens',
        ),
        NearbyPlace(
          name: 'National Museum',
          type: 'Museum',
          distance: '3 km',
          description: 'Rich collection of cultural artifacts',
        ),
        NearbyPlace(
          name: 'Dhaka University',
          type: 'Educational Institute',
          distance: '4 km',
          description: 'Historic university with beautiful campus',
        ),
      ],
      reviews: [
        HotelReview(
          id: 'r1',
          authorName: 'Sarah Johnson',
          rating: 5.0,
          text:
              'Excellent service and pristine rooms. The rooftop restaurant offers amazing views of Dhaka.',
          date: DateTime(2026, 1, 15),
          likes: 24,
        ),
        HotelReview(
          id: 'r2',
          authorName: 'Ahmed Hassan',
          rating: 4.8,
          text:
              'Great location and friendly staff. Would definitely stay again!',
          date: DateTime(2026, 1, 10),
          likes: 18,
        ),
      ],
    ),
    Hotel(
      id: 'h_bd_4_2',
      name: 'Cox Bazar Beach Resort',
      location: 'Cox Bazar Beach',
      city: 'Cox Bazar',
      country: HotelCountry.bangladesh,
      pricePerNight: 280,
      overallRating: 4.8,
      starRating: 4,
      category: HotelCategory.comfort,
      totalRooms: 200,
      availableRooms: 35,
      amenities: [
        'Beach Access',
        'Water Sports',
        'Beach Restaurant',
        'Sunset Lounge'
      ],
      imageUrl:
          'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=1200&q=80',
      description:
          '4-star beachfront resort on the longest natural beach in the world.',
      checkInTime: '2:00 PM',
      checkOutTime: '11:00 AM',
      roomTypes: ['Beachfront', 'Deluxe', 'Family Suite'],
      isFeatured: true,
      isSeasonal: true,
      season: 'Summer',
      nearbyPlaces: [
        NearbyPlace(
          name: 'Inani Beach',
          type: 'Natural Beach',
          distance: '5 km',
          description: 'Scenic rocky beach with natural beauty',
        ),
        NearbyPlace(
          name: 'Buddha Statue',
          type: 'Religious Site',
          distance: '8 km',
          description: 'Ancient Buddha statue on hilltop',
        ),
        NearbyPlace(
          name: 'Sea Beach Marine Drive',
          type: 'Tourist Spot',
          distance: '2 km',
          description: 'Longest natural sea beach with scenic drive',
        ),
      ],
      reviews: [
        HotelReview(
          id: 'r1',
          authorName: 'Emily Roberts',
          rating: 4.8,
          text:
              'Beautiful beachfront location with excellent water sports facilities. Perfect for families!',
          date: DateTime(2026, 1, 20),
          likes: 32,
        ),
        HotelReview(
          id: 'r2',
          authorName: 'Ravi Patel',
          rating: 4.7,
          text:
              'Great value for money. Sunset views from the beach are incredible.',
          date: DateTime(2026, 1, 12),
          likes: 28,
        ),
      ],
    ),
    Hotel(
      id: 'h_bd_4_1',
      name: 'Sylhet Grand Hotel',
      location: 'Sylhet City',
      city: 'Sylhet',
      country: HotelCountry.bangladesh,
      pricePerNight: 220,
      overallRating: 4.6,
      starRating: 4,
      category: HotelCategory.comfort,
      totalRooms: 120,
      availableRooms: 18,
      amenities: ['Garden', 'Restaurant', 'Gym', 'Free WiFi'],
      imageUrl:
          'https://images.unsplash.com/photo-1566446022401-37de9dd29aa8?auto=format&fit=crop&w=1200&q=80',
      description: '4-star hotel near the scenic tea gardens of Sylhet.',
      checkInTime: '3:00 PM',
      checkOutTime: '12:00 PM',
      roomTypes: ['Standard', 'Deluxe', 'Suite'],
    ),
    Hotel(
      id: 'h_fr_5_1',
      name: 'Eiffel Tower Palace',
      location: '7th Arrondissement, Paris',
      city: 'Paris',
      country: HotelCountry.france,
      pricePerNight: 650,
      overallRating: 4.9,
      starRating: 5,
      category: HotelCategory.ultra,
      totalRooms: 180,
      availableRooms: 22,
      amenities: ['Eiffel View', 'Michelin Restaurant', 'Spa', 'Concierge'],
      imageUrl:
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=1200&q=80',
      description:
          'Iconic 5-star palace hotel with stunning Eiffel Tower views.',
      checkInTime: '3:00 PM',
      checkOutTime: '12:00 PM',
      roomTypes: ['Deluxe', 'Suite', 'Presidential'],
    ),
    Hotel(
      id: 'h_uk_5_1',
      name: 'London Royal Hotel',
      location: 'Westminster, London',
      city: 'London',
      country: HotelCountry.unitedKingdom,
      pricePerNight: 580,
      overallRating: 4.8,
      starRating: 5,
      category: HotelCategory.luxury,
      totalRooms: 250,
      availableRooms: 35,
      amenities: ['Royal Spa', 'Afternoon Tea', 'Fine Dining', 'Thames View'],
      imageUrl:
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=1200&q=80',
      description:
          '5-star hotel with royal heritage near Big Ben and Parliament.',
      checkInTime: '2:00 PM',
      checkOutTime: '11:00 AM',
      roomTypes: ['Heritage Room', 'Royal Suite'],
    ),
    Hotel(
      id: 'h_jp_5_1',
      name: 'Tokyo Metropolitan Luxury',
      location: 'Shinjuku, Tokyo',
      city: 'Tokyo',
      country: HotelCountry.japan,
      pricePerNight: 520,
      overallRating: 4.9,
      starRating: 5,
      category: HotelCategory.luxury,
      totalRooms: 300,
      availableRooms: 45,
      amenities: [
        'City View',
        'Sushi Restaurant',
        'Traditional Spa',
        'Karaoke'
      ],
      imageUrl:
          'https://images.unsplash.com/photo-1576529632064-3decdc0c90d3?auto=format&fit=crop&w=1200&q=80',
      description:
          '5-star luxury hotel in vibrant Tokyo with modern Japanese design.',
      checkInTime: '3:00 PM',
      checkOutTime: '11:00 AM',
      roomTypes: ['Deluxe', 'Suite', 'Tatami Suite'],
    ),
    Hotel(
      id: 'h_thai_4_1',
      name: 'Bangkok Riverside Resort',
      location: 'Chao Phraya River, Bangkok',
      city: 'Bangkok',
      country: HotelCountry.thailand,
      pricePerNight: 280,
      overallRating: 4.7,
      starRating: 4,
      category: HotelCategory.comfort,
      totalRooms: 200,
      availableRooms: 28,
      amenities: [
        'River View',
        'Thai Spa',
        'Floating Market Tour',
        'Thai Cooking Class'
      ],
      imageUrl:
          'https://images.unsplash.com/photo-1559827260-dc66d52bef19?auto=format&fit=crop&w=1200&q=80',
      description:
          '4-star riverside resort offering authentic Thai experiences.',
      checkInTime: '3:00 PM',
      checkOutTime: '12:00 PM',
      roomTypes: ['Standard', 'Riverside', 'Suite'],
    ),
    Hotel(
      id: 'h_usa_ny_5_1',
      name: 'Manhattan Crown Tower',
      location: 'Midtown, New York',
      city: 'New York',
      country: HotelCountry.usaNewYork,
      pricePerNight: 750,
      overallRating: 4.9,
      starRating: 5,
      category: HotelCategory.ultra,
      totalRooms: 400,
      availableRooms: 55,
      amenities: [
        'Skyline View',
        'Michelin Restaurant',
        'Rooftop Bar',
        'Concierge 24/7'
      ],
      imageUrl:
          'https://images.unsplash.com/photo-1574909521917-7f2a667eba6d?auto=format&fit=crop&w=1200&q=80',
      description: 'Ultra-luxury Manhattan hotel with iconic skyline views.',
      checkInTime: '3:00 PM',
      checkOutTime: '12:00 PM',
      roomTypes: ['Deluxe', 'Suite', 'Penthouse'],
    ),
    Hotel(
      id: 'h_usa_hawaii_4_1',
      name: 'Aloha Beach Paradise',
      location: 'Waikiki, Honolulu',
      city: 'Honolulu',
      country: HotelCountry.usaHawaii,
      pricePerNight: 380,
      overallRating: 4.8,
      starRating: 4,
      category: HotelCategory.comfort,
      totalRooms: 300,
      availableRooms: 50,
      amenities: [
        'Beach Access',
        'Surfing Lessons',
        'Luau Dinner',
        'Tropical Garden'
      ],
      imageUrl:
          'https://images.unsplash.com/photo-1520586180534-5f239602b133?auto=format&fit=crop&w=1200&q=80',
      description:
          '4-star beachfront resort in tropical Hawaii with water activities.',
      checkInTime: '3:00 PM',
      checkOutTime: '11:00 AM',
      roomTypes: ['Ocean View', 'Beachfront', 'Suite'],
    ),
    Hotel(
      id: 'h_uae_5_1',
      name: 'Dubai Gold Towers',
      location: 'Downtown Dubai',
      city: 'Dubai',
      country: HotelCountry.uae,
      pricePerNight: 620,
      overallRating: 4.9,
      starRating: 5,
      category: HotelCategory.ultra,
      totalRooms: 500,
      availableRooms: 70,
      amenities: [
        'Burj Khalifa View',
        'Gold Spa',
        'Infinity Pool',
        'Michelin Restaurant'
      ],
      imageUrl:
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=1200&q=80',
      description:
          '5-star ultra-luxury hotel with views of iconic Burj Khalifa.',
      checkInTime: '2:00 PM',
      checkOutTime: '12:00 PM',
      roomTypes: ['Deluxe', 'Suite', 'Royal Suite'],
    ),
    Hotel(
      id: 'h_mdv_5_1',
      name: 'Maldives Water Villas',
      location: 'Malé Atoll, Maldives',
      city: 'Malé',
      country: HotelCountry.maldives,
      pricePerNight: 850,
      overallRating: 5.0,
      starRating: 5,
      category: HotelCategory.ultra,
      totalRooms: 120,
      availableRooms: 15,
      amenities: [
        'Overwater Villa',
        'Private Dock',
        'Snorkeling',
        'Underwater Restaurant'
      ],
      imageUrl:
          'https://images.unsplash.com/photo-1511632765486-a01980e01a18?auto=format&fit=crop&w=1200&q=80',
      description: '5-star overwater villas with unparalleled tropical luxury.',
      checkInTime: '2:00 PM',
      checkOutTime: '11:00 AM',
      roomTypes: ['Water Villa', 'Pool Villa', 'Bungalow'],
    ),
  ];

  static List<Discount> discounts = [
    const Discount(
      id: 'd1',
      code: 'AURA10',
      description: '10% off on premium stays',
      percentage: 10,
      isActive: true,
    ),
    const Discount(
      id: 'd2',
      code: 'SUMMER15',
      description: '15% off on city hotels',
      percentage: 15,
      isActive: true,
    ),
    const Discount(
      id: 'd3',
      code: 'BANGLADESH20',
      description: '20% off on Bangladesh hotels',
      percentage: 20,
      isActive: true,
    ),
    const Discount(
      id: 'd4',
      code: 'GROUP25',
      description: '25% off for groups of 5+',
      percentage: 25,
      isActive: true,
    ),
    const Discount(
      id: 'd5',
      code: 'WEEKLY30',
      description: '30% off for weekly stays',
      percentage: 30,
      isActive: true,
    ),
    const Discount(
      id: 'd6',
      code: 'EARLY5',
      description: '5% early booking discount',
      percentage: 5,
      isActive: true,
    ),
  ];

  static UserProfile defaultUser = UserProfile(
    id: 'u1',
    name: 'Ava Johnson',
    email: 'ava@example.com',
    phone: '+1 555 014 221',
    role: UserRole.user,
    avatarUrl:
        'https://images.unsplash.com/photo-1544723795-3fb6469f5b39?auto=format&fit=crop&w=600&q=80',
    documents: [
      UserDocument(
        id: 'doc1',
        title: 'Passport - Ava Johnson',
        type: 'Passport',
        uploadedAt: DateTime(2025, 12, 12),
      ),
    ],
  );

  static UserProfile adminUser = const UserProfile(
    id: 'admin',
    name: 'Admin Team',
    email: 'admin@aurastay.com',
    phone: '+1 555 100 200',
    role: UserRole.admin,
    avatarUrl:
        'https://images.unsplash.com/photo-1528892952291-009c663ce843?auto=format&fit=crop&w=600&q=80',
    documents: [],
  );

  static List<NotificationItem> notifications = [
    NotificationItem(
      id: 'n1',
      title: 'Booking Confirmed',
      body: 'Your Aurora Sky Resort stay is confirmed.',
      createdAt: DateTime(2026, 1, 20),
      isRead: false,
    ),
    NotificationItem(
      id: 'n2',
      title: 'Payment Success',
      body: 'Payment of \$640 has been received.',
      createdAt: DateTime(2026, 1, 21),
      isRead: true,
    ),
    NotificationItem(
      id: 'n3',
      title: 'New Discount',
      body: 'Use AURA10 for 10% off on premium hotels.',
      createdAt: DateTime(2026, 1, 25),
      isRead: false,
    ),
  ];

  static List<ChatMessage> chatMessages = [
    ChatMessage(
      id: 'c1',
      conversationId: 'support',
      senderId: 'admin',
      senderName: 'AuraStay Support',
      message: 'Welcome! How can we assist you today?',
      sentAt: DateTime(2026, 1, 30, 10, 30),
      isAdmin: true,
    ),
    ChatMessage(
      id: 'c3',
      conversationId: 'support',
      senderId: 'admin',
      senderName: 'AuraStay Support',
      message: 'Of course! We can arrange that for you.',
      sentAt: DateTime(2026, 1, 30, 10, 32),
      isAdmin: true,
    ),
  ];

  static List<TripPlan> tripPlans = [
    TripPlan(
      id: 'trip1',
      userId: 'u1',
      title: 'Cox Bazar Day Getaway',
      type: TripType.dailyTrip,
      duration: 1,
      groupSize: 2,
      budgetPerPerson: 280,
      hotelIds: ['h_bd_4_2'],
      startDate: DateTime(2026, 2, 15),
      endDate: DateTime(2026, 2, 16),
      activities: ['Beach Walk', 'Sunset View', 'Sea Food Dinner'],
      totalPrice: 560,
    ),
    TripPlan(
      id: 'trip2',
      userId: 'u1',
      title: 'Sylhet Tea Garden Week',
      type: TripType.weeklyStay,
      duration: 7,
      groupSize: 1,
      budgetPerPerson: 220,
      hotelIds: ['h_bd_4_1'],
      startDate: DateTime(2026, 3, 1),
      endDate: DateTime(2026, 3, 8),
      activities: [
        'Tea Garden Tour',
        'Hiking',
        'Local Culture',
        'Photography',
        'Spa'
      ],
      totalPrice: 1540,
    ),
    TripPlan(
      id: 'trip3',
      userId: 'u1',
      title: 'International Group Tour - Asia',
      type: TripType.groupTour,
      duration: 14,
      groupSize: 8,
      budgetPerPerson: 450,
      hotelIds: ['h_thai_4_1', 'h_jp_5_1'],
      startDate: DateTime(2026, 4, 10),
      endDate: DateTime(2026, 4, 24),
      activities: [
        'Bangkok Temple Tour',
        'Thai Massage',
        'Tokyo Shopping',
        'Mount Fuji Visit',
        'Sushi Cooking Class'
      ],
      totalPrice: 3600,
    ),
  ];
}


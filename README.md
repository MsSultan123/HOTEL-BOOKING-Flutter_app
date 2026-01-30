# AuraStay Hotel Booking App

A comprehensive Flutter hotel booking application with trip planning, global hotel listings, and advanced booking features.

## Features

### 🏨 Hotel Management
- **Global Hotel Inventory**: 12+ hotels across 30+ countries
- **Star Rating System**: 5-star, 4-star, 3-star, and budget hotels
- **Bangladesh Hotels**: Special focus on local hotels in Dhaka, Cox Bazar, Sylhet
- **International Coverage**: Hotels in Europe, Asia, Americas, and Middle East
- **Hotel Details**: 
  - Room availability and types
  - Amenities and facilities
  - Check-in/check-out times
  - Rating and reviews
  - Room pricing

### 🎫 Trip Planning
- **Multiple Trip Types**:
  - Daily Trips (1 day getaways)
  - Weekly Stays (7+ days)
  - Group Tours (8+ people)
  - Custom Packages
- **Pre-configured Trip Plans**:
  - Cox Bazar Day Getaway
  - Sylhet Tea Garden Week
  - International Group Tour (Asia)
- **Activity Packages**: Curated activities for each trip
- **Flexible Dates**: Custom start and end dates
- **Group Discounts**: Automatic pricing for groups

### 💳 Booking System
- **Quick Booking**: Easy date selection and booking flow
- **Date Range Selection**: Check-in and check-out picker
- **Payment Integration**: Mock payment system with multiple payment methods
- **Discount Codes**: Apply codes to get discounts
- **Order Confirmation**: Instant booking confirmation

### 💰 Discount System
- **6 Discount Codes**:
  - AURA10 (10% off - Standard)
  - SUMMER15 (15% off - Seasonal)
  - BANGLADESH20 (20% off - Local)
  - GROUP25 (25% off - Group bookings)
  - WEEKLY30 (30% off - Weekly stays)
  - EARLY5 (5% off - Early booking)
- **Discount Management**: Admin can activate/deactivate codes
- **Flexible Pricing**: Works with all hotel and trip types

### 👤 User Features
- **Authentication**: Login/Register with role-based access
- **User Profiles**: Manage personal information
- **Document Upload**: Store travel documents (passport, visa)
- **Avatar Selection**: Choose from avatar gallery
- **Booking History**: View all past and upcoming bookings
- **Payment Tracking**: Monitor payment status

### 🤝 Communication
- **Live Chat**: Real-time messaging with support
- **Support Integration**: Admin messaging system
- **Chat History**: Persistent conversation records
- **Activity Notifications**: Real-time booking updates

### ⚙️ Admin Dashboard
- **User Management**: View and manage users
- **Booking Control**: Create, edit, cancel bookings
- **Discount Management**: Configure discount codes
- **Statistics**: View bookings and revenue metrics
- **Activity Monitoring**: Track platform activity

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── app.dart                  # App configuration and routing
├── models/                   # Data models
│   ├── hotel.dart           # Hotel model with enums
│   ├── booking.dart         # Booking details
│   ├── payment.dart         # Payment information
│   ├── discount.dart        # Discount codes
│   ├── trip_plan.dart       # Trip planning
│   ├── user_profile.dart    # User information
│   ├── chat_message.dart    # Chat messages
│   └── notification_item.dart # Notifications
├── state/                   # State management (Provider)
│   ├── hotel_state.dart
│   ├── booking_state.dart
│   ├── payment_state.dart
│   ├── discount_state.dart
│   ├── trip_plan_state.dart
│   ├── auth_state.dart
│   ├── profile_state.dart
│   ├── chat_state.dart
│   ├── notification_state.dart
│   └── admin_state.dart
├── screens/                 # UI Screens
│   ├── auth/               # Login/Register
│   └── dashboard/          # Main app
│       ├── home_screen.dart
│       ├── hotel_details_screen.dart
│       ├── trip_plans_screen.dart
│       ├── trip_details_screen.dart
│       ├── bookings_screen.dart
│       ├── payments_screen.dart
│       ├── chat_screen.dart
│       ├── profile_screen.dart
│       ├── notifications_screen.dart
│       ├── about_screen.dart
│       └── admin/          # Admin panels
├── widgets/                # Reusable UI components
│   ├── hotel_card.dart
│   ├── trip_card.dart
│   ├── booking_card.dart
│   ├── payment_card.dart
│   ├── chat_bubble.dart
│   └── ...
├── data/                   # Demo data
│   └── demo_data.dart     # Sample hotels, users, trips
├── theme/                  # App theming
│   └── app_theme.dart     # Colors, fonts, styles
└── credentials/            # Sample credentials (for demo)
    ├── ADMIN_CREDENTIALS.txt
    └── USER_CREDENTIALS.txt
```

## Hotels Database

### Bangladesh
- **5-Star**: Dhaka Regency (Gulshan, $450/night)
- **4-Star**: Cox Bazar Beach Resort ($280/night), Sylhet Garden Hotel ($220/night)
- **3-Star**: Dhaka Budget Inn ($120/night)
- **2-Star**: Chittagong Economy Hotel ($80/night)

### International
- **Europe**: Eiffel Tower Paris ($650/night), Royal London ($580/night)
- **Asia**: Tokyo Metro ($520/night), Bangkok Comfort ($280/night)
- **Americas**: NYC Crown ($750/night), Hawaii Beach ($380/night)
- **Middle East**: Dubai Luxury ($620/night), Maldives Ultra ($850/night)

## Trip Plans

1. **Cox Bazar Day Getaway**
   - Duration: 1 day
   - Group: 2 people
   - Price: $560 total ($280/person)
   - Activities: Beach Walk, Sunset View, Seafood Dinner

2. **Sylhet Tea Garden Week**
   - Duration: 7 days
   - Group: 1 person
   - Price: $1,540 total ($220/day)
   - Activities: Tea Tour, Hiking, Local Culture, Photography, Spa

3. **International Group Tour - Asia**
   - Duration: 14 days
   - Group: 8 people
   - Price: $3,600 total ($450/person)
   - Activities: Bangkok Temple Tour, Thai Massage, Tokyo Shopping, Mount Fuji, Sushi Cooking

## User Roles

### User Role
- Browse hotels
- Create and manage bookings
- Apply discount codes
- Pay for bookings
- Chat with support
- Track notifications

### Admin Role
- All user features plus:
- Manage all users
- Create/edit/delete bookings for users
- Manage discount codes
- View platform statistics
- Admin dashboard access

## Demo Credentials

**User Account:**
- Email: ava@example.com
- Password: Any password (demo mode)
- Name: Ava Johnson

**Admin Account:**
- Email: admin@aurastay.com
- Password: Any password (demo mode)
- Name: Admin Team

See `credentials/` folder for detailed credentials.

## Technology Stack

- **Framework**: Flutter 3.24.5
- **Language**: Dart 3.5.4
- **State Management**: Provider 6.1.x
- **UI Design**: Material 3 Design System
- **Font**: Google Fonts (Poppins)
- **Localization**: intl package
- **Platform**: Web, Android, iOS, Windows, macOS, Linux

## Getting Started

### Prerequisites
- Flutter SDK 3.24.5 or higher
- Dart 3.5.4 or higher
- Chrome browser (for web development)

### Installation

1. Clone the project
2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run -d chrome
   ```

### Building

```bash
# Web build
flutter build web

# Android build
flutter build apk

# iOS build
flutter build ios
```

## Features Expansion Roadmap

- [ ] Real payment integration
- [ ] Email notifications
- [ ] Advanced search filters
- [ ] Hotel reviews and ratings system
- [ ] Loyalty program
- [ ] Refund management
- [ ] Multi-language support
- [ ] Real hotel API integration
- [ ] Google Maps integration
- [ ] Push notifications

## Contributing

This is a demo application for showcasing hotel booking features.

## License

This project is for demonstration purposes only.

## Support

For questions or support, refer to the admin support chat within the application.

---

**Last Updated**: January 2026
**Version**: 1.0.0


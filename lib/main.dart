import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'state/admin_state.dart';
import 'state/auth_state.dart';
import 'state/booking_state.dart';
import 'state/chat_state.dart';
import 'state/discount_state.dart';
import 'state/hotel_state.dart';
import 'state/notification_state.dart';
import 'state/payment_state.dart';
import 'state/profile_state.dart';
import 'state/trip_plan_state.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthState()),
        ChangeNotifierProvider(create: (_) => HotelState()),
        ChangeNotifierProvider(create: (_) => BookingState()),
        ChangeNotifierProvider(create: (_) => PaymentState()),
        ChangeNotifierProvider(create: (_) => DiscountState()),
        ChangeNotifierProvider(create: (_) => NotificationState()),
        ChangeNotifierProvider(create: (_) => ProfileState()),
        ChangeNotifierProvider(create: (_) => ChatState()),
        ChangeNotifierProvider(create: (_) => AdminState()),
        ChangeNotifierProvider(create: (_) => TripPlanState()),
      ],
      child: const HotelBookingApp(),
    ),
  );
}

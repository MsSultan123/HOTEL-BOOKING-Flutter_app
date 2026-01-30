import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/hotel.dart';
import '../../state/booking_state.dart';
import '../../state/hotel_state.dart';
import '../../widgets/hotel_card.dart';
import '../../widgets/search_bar.dart';
import '../../widgets/stat_card.dart';
import 'hotel_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hotels = context.watch<HotelState>().hotels;
    final bookings = context.watch<BookingState>().bookings.length;
    final available = hotels.where((h) => h.isAvailable).length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SearchBarField(
            hint: 'Search by city, resort, or amenity',
            onChanged: context.read<HotelState>().updateSearch,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              StatCard(
                title: 'Available Hotels',
                value: '$available',
                icon: Icons.apartment,
              ),
              StatCard(
                title: 'Active Bookings',
                value: '$bookings',
                icon: Icons.event_available,
              ),
              const StatCard(
                title: 'Premium Rating',
                value: '4.8',
                icon: Icons.star_border,
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Curated stays',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          ...hotels.map((hotel) => HotelCard(
                hotel: hotel,
                onView: () => _openHotel(context, hotel),
                onBook: () => _openHotel(context, hotel),
              )),
        ],
      ),
    );
  }

  void _openHotel(BuildContext context, Hotel hotel) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => HotelDetailsScreen(hotelId: hotel.id),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../state/admin_state.dart';
import '../../../state/booking_state.dart';
import '../../../state/discount_state.dart';
import '../../../state/hotel_state.dart';
import '../../../widgets/stat_card.dart';
import 'admin_bookings_screen.dart';
import 'admin_discounts_screen.dart';
import 'admin_users_screen.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final bookings = context.watch<BookingState>().bookings.length;
    final hotels = context.watch<HotelState>().hotels.length;
    final discounts = context.watch<DiscountState>().discounts.length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Admin command center',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              StatCard(title: 'Total Hotels', value: '$hotels', icon: Icons.hotel),
              StatCard(
                  title: 'Bookings', value: '$bookings', icon: Icons.event),
              StatCard(
                  title: 'Discounts', value: '$discounts', icon: Icons.discount),
            ],
          ),
          const SizedBox(height: 20),
          SwitchListTile.adaptive(
            value: context.watch<AdminState>().maintenanceMode,
            onChanged: (_) => context.read<AdminState>().toggleMaintenance(),
            title: const Text('Maintenance mode'),
            subtitle: const Text('Freeze new bookings for system updates'),
          ),
          const SizedBox(height: 16),
          _AdminNavCard(
            title: 'Manage users',
            subtitle: 'View profiles and assist with bookings',
            icon: Icons.people_outline,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AdminUsersScreen()),
            ),
          ),
          _AdminNavCard(
            title: 'Manage bookings',
            subtitle: 'Edit, cancel, or add reservations',
            icon: Icons.event_available_outlined,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AdminBookingsScreen()),
            ),
          ),
          _AdminNavCard(
            title: 'Manage discounts',
            subtitle: 'Create and apply promotional codes',
            icon: Icons.percent_outlined,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AdminDiscountsScreen()),
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminNavCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _AdminNavCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

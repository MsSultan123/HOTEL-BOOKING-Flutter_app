import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/user_profile.dart';
import '../../state/auth_state.dart';
import '../../state/notification_state.dart';
import '../../theme/professional_theme.dart';
import '../../widgets/app_footer.dart';
import '../../widgets/app_header.dart';
import 'about_screen.dart';
import 'bookings_screen.dart';
import 'chat_screen.dart';
import 'enhanced_home_screen.dart';
import 'notifications_screen.dart';
import 'payments_screen.dart';
import 'profile_screen.dart';
import 'trip_plans_screen.dart';
import 'admin/admin_dashboard.dart';

class DashboardShell extends StatefulWidget {
  const DashboardShell({super.key});
  static const routeName = '/dashboard';

  @override
  State<DashboardShell> createState() => _DashboardShellState();
}

class _DashboardShellState extends State<DashboardShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final role = context.select<AuthState, UserRole>(
      (auth) => auth.currentUser.role,
    );
    final tabs = <Widget>[
      const EnhancedHomeScreen(),
      const TripPlansScreen(),
      const BookingsScreen(),
      const PaymentsScreen(),
      const NotificationsScreen(),
      const ChatScreen(),
      const ProfileScreen(),
      const AboutScreen(),
      if (role == UserRole.admin) const AdminDashboard(),
    ];

    final labels = <String>[
      'Home',
      'Trips',
      'Bookings',
      'Payments',
      'Alerts',
      'Chat',
      'Profile',
      'About',
      if (role == UserRole.admin) 'Admin',
    ];

    return Scaffold(
      appBar: AppHeader(
        title: labels[_index],
        actions: [
          Builder(
            builder: (context) {
              final unread = context.watch<NotificationState>().unreadCount;
              return Badge(
                isLabelVisible: unread > 0,
                label: Text(unread.toString()),
                child: IconButton(
                  icon: const Icon(Icons.notifications_active_outlined),
                  onPressed: () => setState(() {
                    _index = labels.indexOf('Alerts');
                  }),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: tabs[_index]),
          const AppFooter(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (value) => setState(() => _index = value),
        backgroundColor: ProfessionalTheme.white,
        selectedItemColor: ProfessionalTheme.primaryBlue,
        unselectedItemColor: ProfessionalTheme.mediumGray,
        type: BottomNavigationBarType.fixed,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.flight_takeoff_outlined),
            activeIcon: Icon(Icons.flight_takeoff),
            label: 'Trips',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.event_note_outlined),
            activeIcon: Icon(Icons.event_note),
            label: 'Bookings',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.credit_card_outlined),
            activeIcon: Icon(Icons.credit_card),
            label: 'Payments',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            activeIcon: Icon(Icons.notifications_active),
            label: 'Alerts',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            activeIcon: Icon(Icons.chat_bubble),
            label: 'Chat',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            activeIcon: Icon(Icons.info),
            label: 'About',
          ),
          if (role == UserRole.admin)
            const BottomNavigationBarItem(
              icon: Icon(Icons.admin_panel_settings_outlined),
              activeIcon: Icon(Icons.admin_panel_settings),
              label: 'Admin',
            ),
        ],
      ),
    );
  }
}

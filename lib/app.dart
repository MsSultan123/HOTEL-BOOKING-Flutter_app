import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/dashboard/dashboard_shell.dart';
import 'state/auth_state.dart';
import 'theme/professional_theme.dart';

class HotelBookingApp extends StatelessWidget {
  const HotelBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AuraStay Hotels',
      debugShowCheckedModeBanner: false,
      theme: ProfessionalTheme.lightTheme,
      routes: {
        LoginScreen.routeName: (_) => const LoginScreen(),
        RegisterScreen.routeName: (_) => const RegisterScreen(),
        DashboardShell.routeName: (_) => const DashboardShell(),
      },
      home: Consumer<AuthState>(
        builder: (context, authState, _) {
          if (authState.isLoggedIn) {
            return const DashboardShell();
          }
          return const LoginScreen();
        },
      ),
    );
  }
}

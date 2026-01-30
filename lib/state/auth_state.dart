import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../models/user_profile.dart';

class AuthState extends ChangeNotifier {
  bool _isLoggedIn = false;
  UserProfile _currentUser = DemoData.defaultUser;

  bool get isLoggedIn => _isLoggedIn;
  UserProfile get currentUser => _currentUser;

  void login({required String email, required String password, bool asAdmin = false}) {
    _currentUser = asAdmin ? DemoData.adminUser : DemoData.defaultUser;
    _isLoggedIn = true;
    notifyListeners();
  }

  void register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) {
    _currentUser = DemoData.defaultUser.copyWith(
      name: name,
      email: email,
      phone: phone,
      role: UserRole.user,
    );
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }

  void updateProfile(UserProfile profile) {
    _currentUser = profile;
    notifyListeners();
  }
}

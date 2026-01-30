import 'package:flutter/material.dart';

import '../data/demo_data.dart';
import '../models/user_profile.dart';

class ProfileState extends ChangeNotifier {
  UserProfile _profile = DemoData.defaultUser;

  UserProfile get profile => _profile;

  void updateProfile(UserProfile profile) {
    _profile = profile;
    notifyListeners();
  }

  void addDocument(UserDocument document) {
    _profile = _profile.copyWith(documents: [document, ..._profile.documents]);
    notifyListeners();
  }
}

import 'package:flutter/material.dart';

class AdminState extends ChangeNotifier {
  bool _maintenanceMode = false;

  bool get maintenanceMode => _maintenanceMode;

  void toggleMaintenance() {
    _maintenanceMode = !_maintenanceMode;
    notifyListeners();
  }
}

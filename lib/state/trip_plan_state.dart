import 'package:flutter/material.dart';
import '../data/demo_data.dart';
import '../models/trip_plan.dart';

class TripPlanState extends ChangeNotifier {
  List<TripPlan> _tripPlans = [];
  String _filteredType = 'All';

  List<TripPlan> get tripPlans => _tripPlans;
  List<TripPlan> get filteredTripPlans {
    if (_filteredType == 'All') {
      return _tripPlans;
    }
    return _tripPlans
        .where((trip) =>
            trip.type.name.replaceFirst('_', ' ').toUpperCase() ==
            _filteredType.toUpperCase())
        .toList();
  }

  String get filteredType => _filteredType;

  TripPlanState() {
    _loadTripPlans();
  }

  void _loadTripPlans() {
    _tripPlans = DemoData.tripPlans;
    notifyListeners();
  }

  void filterByType(String type) {
    _filteredType = type;
    notifyListeners();
  }

  void addTripPlan(TripPlan tripPlan) {
    _tripPlans.add(tripPlan);
    notifyListeners();
  }

  void updateTripPlan(TripPlan tripPlan) {
    final index = _tripPlans.indexWhere((t) => t.id == tripPlan.id);
    if (index != -1) {
      _tripPlans[index] = tripPlan;
      notifyListeners();
    }
  }

  void removeTripPlan(String id) {
    _tripPlans.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  TripPlan? getTripPlanById(String id) {
    try {
      return _tripPlans.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
  }

  List<TripPlan> getTripPlansByUser(String userId) {
    return _tripPlans.where((t) => t.userId == userId).toList();
  }
}

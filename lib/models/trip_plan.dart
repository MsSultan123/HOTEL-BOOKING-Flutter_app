enum TripType { dailyTrip, weeklyStay, groupTour, customPackage }

class TripPlan {
  final String id;
  final String userId;
  final String title;
  final TripType type;
  final int duration;
  final int groupSize;
  final double budgetPerPerson;
  final List<String> hotelIds;
  final DateTime startDate;
  final DateTime endDate;
  final List<String> activities;
  final double totalPrice;

  const TripPlan({
    required this.id,
    required this.userId,
    required this.title,
    required this.type,
    required this.duration,
    required this.groupSize,
    required this.budgetPerPerson,
    required this.hotelIds,
    required this.startDate,
    required this.endDate,
    required this.activities,
    required this.totalPrice,
  });

  String get typeName {
    const names = {
      TripType.dailyTrip: 'Day Trip',
      TripType.weeklyStay: 'Weekly Stay',
      TripType.groupTour: 'Group Tour',
      TripType.customPackage: 'Custom Package',
    };
    return names[type] ?? 'Trip';
  }
}

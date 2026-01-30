import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/trip_plan.dart';
import '../../state/trip_plan_state.dart';
import '../../theme/app_theme.dart';
import '../../theme/professional_theme.dart';
import '../../widgets/trip_card.dart';
import '../../widgets/trip_customizer.dart';
import 'trip_details_screen.dart';

class TripPlansScreen extends StatefulWidget {
  const TripPlansScreen({super.key});

  @override
  State<TripPlansScreen> createState() => _TripPlansScreenState();
}

class _TripPlansScreenState extends State<TripPlansScreen> {
  final List<String> tripTypes = [
    'All',
    'Daily Trip',
    'Weekly Stay',
    'Group Tour',
    'Custom Package'
  ];
  late String selectedType;

  @override
  void initState() {
    super.initState();
    selectedType = tripTypes[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trip Plans'),
        elevation: 0,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: ProfessionalTheme.spacingMedium),
            child: Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => TripCustomizer(
                      onTripCreated: () {
                        // Refresh trip list
                        setState(() {});
                      },
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ProfessionalTheme.accentBlue,
                  padding: EdgeInsets.symmetric(
                    horizontal: ProfessionalTheme.spacingMedium,
                    vertical: ProfessionalTheme.spacingSmall,
                  ),
                ),
                icon: const Icon(Icons.add),
                label: const Text('Create Trip'),
              ),
            ),
          ),
        ],
      ),
      body: Consumer<TripPlanState>(
        builder: (context, tripPlanState, _) {
          final trips = selectedType == 'All'
              ? tripPlanState.tripPlans
              : tripPlanState.tripPlans
                  .where((trip) => _getTripTypeLabel(trip.type) == selectedType)
                  .toList();

          return Column(
            children: [
              // Filter chips
              SizedBox(
                height: 60,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: tripTypes.length,
                  itemBuilder: (context, index) {
                    final type = tripTypes[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 8, top: 12),
                      child: FilterChip(
                        label: Text(type),
                        selected: selectedType == type,
                        onSelected: (selected) {
                          setState(() {
                            selectedType = selected ? type : tripTypes[0];
                          });
                        },
                        backgroundColor: Colors.grey[200],
                        selectedColor: AppTheme.primaryColor,
                        labelStyle: TextStyle(
                          color: selectedType == type
                              ? Colors.white
                              : Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Trip list
              Expanded(
                child: trips.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.location_off,
                              size: 64,
                              color: Colors.grey[300],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No trips available',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 16),
                        itemCount: trips.length,
                        itemBuilder: (context, index) {
                          final trip = trips[index];
                          return TripCard(
                            trip: trip,
                            onView: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      TripDetailsScreen(trip: trip),
                                ),
                              );
                            },
                            onBook: () {
                              _showBookingDialog(context, trip);
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _getTripTypeLabel(TripType type) {
    switch (type) {
      case TripType.dailyTrip:
        return 'Daily Trip';
      case TripType.weeklyStay:
        return 'Weekly Stay';
      case TripType.groupTour:
        return 'Group Tour';
      case TripType.customPackage:
        return 'Custom Package';
    }
  }

  void _showBookingDialog(BuildContext context, TripPlan trip) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Book Trip'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Trip: ${trip.title}'),
            const SizedBox(height: 8),
            Text('Duration: ${trip.duration} days'),
            const SizedBox(height: 8),
            Text('Group Size: ${trip.groupSize} people'),
            const SizedBox(height: 8),
            Text(
              'Total Price: \$${trip.totalPrice}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${trip.title} booked successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Confirm Booking'),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/trip_plan.dart';
import '../theme/professional_theme.dart';

class TripCustomizer extends StatefulWidget {
  final VoidCallback onTripCreated;

  const TripCustomizer({
    super.key,
    required this.onTripCreated,
  });

  @override
  State<TripCustomizer> createState() => _TripCustomizerState();
}

class _TripCustomizerState extends State<TripCustomizer> {
  // Form controllers
  late TextEditingController titleController;
  late TextEditingController budgetController;
  late TextEditingController activitiesController;

  // State variables
  TripType selectedTripType = TripType.customPackage;
  int groupSize = 1;
  int tripDuration = 1;
  DateTime? startDate;
  DateTime? endDate;
  List<String> selectedActivities = [];
  List<String> selectedHotels = [];

  // Demo activities list
  final List<String> availableActivities = [
    'Sightseeing',
    'Beach',
    'Mountain Hiking',
    'Cultural Tour',
    'Water Sports',
    'Local Food Tour',
    'Shopping',
    'Adventure Sports',
    'Spa & Wellness',
    'Night Life',
  ];

  // Demo hotels
  final List<Map<String, String>> availableHotels = [
    {'id': '1', 'name': 'Luxury Resort Paradise'},
    {'id': '2', 'name': 'Mountain View Hotel'},
    {'id': '3', 'name': 'Beach Side Inn'},
    {'id': '4', 'name': 'Urban Business Hotel'},
    {'id': '5', 'name': 'Heritage Palace'},
  ];

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController();
    budgetController = TextEditingController();
    activitiesController = TextEditingController();
  }

  @override
  void dispose() {
    titleController.dispose();
    budgetController.dispose();
    activitiesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Dialog(
      insetPadding: EdgeInsets.all(isMobile ? 16 : 48),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ProfessionalTheme.radiusLarge),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: ProfessionalTheme.white,
          borderRadius: BorderRadius.circular(ProfessionalTheme.radiusLarge),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: EdgeInsets.all(ProfessionalTheme.spacingLarge),
                decoration: BoxDecoration(
                  color: ProfessionalTheme.primaryBlue,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(ProfessionalTheme.radiusLarge),
                    topRight: Radius.circular(ProfessionalTheme.radiusLarge),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Create Your Dream Trip',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                color: ProfessionalTheme.white,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Customize every detail of your journey',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: ProfessionalTheme.lightGray,
                                  ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                      color: ProfessionalTheme.white,
                    ),
                  ],
                ),
              ),

              // Content
              Padding(
                padding: EdgeInsets.all(ProfessionalTheme.spacingLarge),
                child: isMobile ? _buildMobileForm() : _buildDesktopForm(),
              ),

              // Action buttons
              Padding(
                padding: EdgeInsets.all(ProfessionalTheme.spacingLarge),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: ProfessionalTheme.spacingLarge,
                          vertical: ProfessionalTheme.spacingMedium,
                        ),
                        side: BorderSide(
                          color: ProfessionalTheme.mediumGray,
                        ),
                      ),
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                          color: ProfessionalTheme.darkGray,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: _createTrip,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ProfessionalTheme.accentBlue,
                        padding: EdgeInsets.symmetric(
                          horizontal: ProfessionalTheme.spacingLarge,
                          vertical: ProfessionalTheme.spacingMedium,
                        ),
                      ),
                      child: Text(
                        'Create Trip',
                        style: TextStyle(
                          color: ProfessionalTheme.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTripTypeSection(),
        const SizedBox(height: 24),
        _buildBasicInfoSection(),
        const SizedBox(height: 24),
        _buildDatesAndGuestsSection(),
        const SizedBox(height: 24),
        _buildBudgetSection(),
        const SizedBox(height: 24),
        _buildActivitiesSection(),
        const SizedBox(height: 24),
        _buildHotelSelectionSection(),
      ],
    );
  }

  Widget _buildDesktopForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildTripTypeSection()),
            const SizedBox(width: 24),
            Expanded(child: _buildBasicInfoSection()),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildDatesAndGuestsSection()),
            const SizedBox(width: 24),
            Expanded(child: _buildBudgetSection()),
          ],
        ),
        const SizedBox(height: 24),
        _buildActivitiesSection(),
        const SizedBox(height: 24),
        _buildHotelSelectionSection(),
      ],
    );
  }

  Widget _buildTripTypeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Trip Type',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: ProfessionalTheme.dividerGray),
            borderRadius: BorderRadius.circular(ProfessionalTheme.radiusSmall),
          ),
          child: DropdownButton<TripType>(
            value: selectedTripType,
            isExpanded: true,
            underline: const SizedBox(),
            items: TripType.values.map((type) {
              return DropdownMenuItem(
                value: type,
                child: Padding(
                  padding: EdgeInsets.all(ProfessionalTheme.spacingMedium),
                  child: Text(_getTripTypeName(type)),
                ),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => selectedTripType = value);
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBasicInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Trip Title',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        TextField(
          controller: titleController,
          decoration: InputDecoration(
            hintText: 'e.g., Beach Paradise Getaway',
            border: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(ProfessionalTheme.radiusSmall),
              borderSide: BorderSide(color: ProfessionalTheme.dividerGray),
            ),
            contentPadding: EdgeInsets.all(ProfessionalTheme.spacingMedium),
          ),
        ),
      ],
    );
  }

  Widget _buildDatesAndGuestsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Trip Details',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 12),
        // Start Date
        Text(
          'Start Date',
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: ProfessionalTheme.darkGray),
        ),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: () => _selectStartDate(context),
          child: Container(
            padding: EdgeInsets.all(ProfessionalTheme.spacingMedium),
            decoration: BoxDecoration(
              border: Border.all(color: ProfessionalTheme.dividerGray),
              borderRadius:
                  BorderRadius.circular(ProfessionalTheme.radiusSmall),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  startDate != null ? _formatDate(startDate!) : 'Select date',
                ),
                const Icon(Icons.calendar_today, size: 18),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Duration & Guests Row
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Duration (Days)',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: ProfessionalTheme.darkGray),
                  ),
                  const SizedBox(height: 4),
                  _buildNumberField(
                    value: tripDuration,
                    onChanged: (val) => setState(() => tripDuration = val),
                    min: 1,
                    max: 30,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Group Size',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: ProfessionalTheme.darkGray),
                  ),
                  const SizedBox(height: 4),
                  _buildNumberField(
                    value: groupSize,
                    onChanged: (val) => setState(() => groupSize = val),
                    min: 1,
                    max: 20,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBudgetSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Budget Information',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        Text(
          'Budget per Person (\$)',
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: ProfessionalTheme.darkGray),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: budgetController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            hintText: '500',
            prefixText: '\$ ',
            border: OutlineInputBorder(
              borderRadius:
                  BorderRadius.circular(ProfessionalTheme.radiusSmall),
              borderSide: BorderSide(color: ProfessionalTheme.dividerGray),
            ),
            contentPadding: EdgeInsets.all(ProfessionalTheme.spacingMedium),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: EdgeInsets.all(ProfessionalTheme.spacingMedium),
          decoration: BoxDecoration(
            color: ProfessionalTheme.lightBlue,
            borderRadius: BorderRadius.circular(ProfessionalTheme.radiusSmall),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Budget',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                '\$${_calculateTotalBudget()}',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: ProfessionalTheme.primaryBlue,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActivitiesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Activities & Interests',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: availableActivities.map((activity) {
            final isSelected = selectedActivities.contains(activity);
            return FilterChip(
              label: Text(activity),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    selectedActivities.add(activity);
                  } else {
                    selectedActivities.remove(activity);
                  }
                });
              },
              backgroundColor: ProfessionalTheme.white,
              selectedColor: ProfessionalTheme.accentBlue,
              side: BorderSide(
                color: isSelected
                    ? ProfessionalTheme.accentBlue
                    : ProfessionalTheme.dividerGray,
              ),
              labelStyle: TextStyle(
                color: isSelected
                    ? ProfessionalTheme.white
                    : ProfessionalTheme.darkGray,
                fontWeight: FontWeight.w500,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildHotelSelectionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Hotels',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: ProfessionalTheme.dividerGray),
            borderRadius: BorderRadius.circular(ProfessionalTheme.radiusSmall),
          ),
          child: Column(
            children: availableHotels.map((hotel) {
              final hotelId = hotel['id']!;
              final isSelected = selectedHotels.contains(hotelId);
              return Column(
                children: [
                  CheckboxListTile(
                    value: isSelected,
                    onChanged: (selected) {
                      setState(() {
                        if (selected ?? false) {
                          selectedHotels.add(hotelId);
                        } else {
                          selectedHotels.remove(hotelId);
                        }
                      });
                    },
                    title: Text(hotel['name']!),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: ProfessionalTheme.spacingMedium,
                    ),
                    checkColor: ProfessionalTheme.white,
                    activeColor: ProfessionalTheme.accentBlue,
                  ),
                  if (availableHotels.indexOf(hotel) <
                      availableHotels.length - 1)
                    Divider(
                      height: 0,
                      color: ProfessionalTheme.dividerGray,
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildNumberField({
    required int value,
    required Function(int) onChanged,
    required int min,
    required int max,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: ProfessionalTheme.dividerGray),
        borderRadius: BorderRadius.circular(ProfessionalTheme.radiusSmall),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.remove),
            onPressed: value > min ? () => onChanged(value - 1) : null,
            iconSize: 18,
          ),
          Expanded(
            child: Center(
              child: Text(
                value.toString(),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: value < max ? () => onChanged(value + 1) : null,
            iconSize: 18,
          ),
        ],
      ),
    );
  }

  String _getTripTypeName(TripType type) {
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

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _selectStartDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: startDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        startDate = picked;
        endDate = null;
      });
    }
  }

  String _calculateTotalBudget() {
    if (budgetController.text.isEmpty) return '0';
    final budget = double.tryParse(budgetController.text) ?? 0;
    return (budget * groupSize).toStringAsFixed(2);
  }

  void _createTrip() {
    if (titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please enter a trip title'),
          backgroundColor: ProfessionalTheme.dangerRed,
        ),
      );
      return;
    }

    if (startDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please select a start date'),
          backgroundColor: ProfessionalTheme.dangerRed,
        ),
      );
      return;
    }

    if (selectedHotels.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please select at least one hotel'),
          backgroundColor: ProfessionalTheme.dangerRed,
        ),
      );
      return;
    }

    // Trip creation logic
    Navigator.pop(context);
    widget.onTripCreated();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text('Trip "${titleController.text}" created successfully! 🎉'),
        backgroundColor: ProfessionalTheme.successGreen,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

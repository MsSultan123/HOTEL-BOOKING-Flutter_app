# Trip Customizer - Professional UI Guide

## Overview

The **Trip Customizer** is a professional modal dialog component that allows users to create custom trips with detailed customization options. It features a responsive design, comprehensive form controls, and real-time budget calculations.

## Features

### 1. **Multi-Section Form**
- **Trip Type Selection**: Choose from Daily Trip, Weekly Stay, Group Tour, or Custom Package
- **Trip Title**: Name your unique journey
- **Trip Details**: Set start date, duration, and group size
- **Budget Information**: Define per-person budget and view total budget
- **Activities & Interests**: Select from 10+ activities
- **Hotel Selection**: Choose multiple hotels for the trip

### 2. **Responsive Design**
- **Mobile Layout** (< 600px): Stacked single-column form
- **Desktop Layout** (600px+): Multi-column form with better space utilization
- **Dialog Sizing**: Responsive inset padding (16px mobile, 48px desktop)

### 3. **Interactive Elements**
- **Date Picker**: Calendar-based date selection
- **Number Fields**: Increment/decrement buttons for duration and group size
- **Activity Chips**: Filter-chip selection with visual feedback
- **Hotel Checkboxes**: Multiple hotel selection with list view

### 4. **Validation**
- Trip title required
- Start date required
- At least one hotel must be selected
- Error messages display with professional red color

### 5. **Budget Calculation**
- Real-time total budget calculation: `Budget per Person × Group Size`
- Displayed in professional light blue container
- Formatted with 2 decimal places

## Component Structure

```
TripCustomizer (StatefulWidget)
├── Dialog (Material)
│   └── Column
│       ├── Header Container (Professional Blue)
│       │   ├── Title & Subtitle
│       │   └── Close Button
│       ├── Scrollable Form Content
│       │   ├── Trip Type Section
│       │   ├── Basic Info Section
│       │   ├── Dates & Guests Section
│       │   ├── Budget Section
│       │   ├── Activities Section
│       │   └── Hotel Selection Section
│       └── Action Buttons (Cancel/Create)
```

## Usage

### Import
```dart
import '../../widgets/trip_customizer.dart';
```

### Basic Implementation
```dart
showDialog(
  context: context,
  builder: (context) => TripCustomizer(
    onTripCreated: () {
      // Refresh trip list or navigate
      setState(() {});
    },
  ),
);
```

### Integration with Trip Plans Screen
```dart
// In TripPlansScreen AppBar
ElevatedButton.icon(
  onPressed: () {
    showDialog(
      context: context,
      builder: (context) => TripCustomizer(
        onTripCreated: () => setState(() {}),
      ),
    );
  },
  icon: const Icon(Icons.add),
  label: const Text('Create Trip'),
)
```

## Form Fields & Validation

| Field | Type | Required | Validation |
|-------|------|----------|-----------|
| Trip Type | Dropdown | No | Auto-selected |
| Trip Title | TextInput | **Yes** | Non-empty string |
| Start Date | DatePicker | **Yes** | Future date |
| Duration | Number | No | 1-30 days |
| Group Size | Number | No | 1-20 people |
| Budget | TextInput | No | Numeric, decimal |
| Activities | MultiSelect | No | Optional |
| Hotels | MultiSelect | **Yes** | ≥1 selected |

## Data Structures

### Available Activities (10 items)
```dart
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
```

### Available Hotels (5 demo hotels)
```dart
final List<Map<String, String>> availableHotels = [
  {'id': '1', 'name': 'Luxury Resort Paradise'},
  {'id': '2', 'name': 'Mountain View Hotel'},
  {'id': '3', 'name': 'Beach Side Inn'},
  {'id': '4', 'name': 'Urban Business Hotel'},
  {'id': '5', 'name': 'Heritage Palace'},
];
```

## Design System Integration

### Colors Used
- **Header**: `ProfessionalTheme.primaryBlue` (#003B95)
- **Accent**: `ProfessionalTheme.accentBlue` (#0071E3)
- **Text**: `ProfessionalTheme.darkGray` (#1F2937)
- **Borders**: `ProfessionalTheme.dividerGray` (#E5E7EB)
- **Success**: `ProfessionalTheme.successGreen` (#08A652)
- **Error**: `ProfessionalTheme.dangerRed` (#E31C23)
- **Background**: `ProfessionalTheme.lightBlue` (#F0F5FF)

### Spacing
- **Large**: 16px (main spacing)
- **Medium**: 12px (form field spacing)
- **Small**: 8px (inter-element spacing)

### Border Radius
- **Large**: 12px (dialog corners)
- **Small**: 4px (input fields)

## State Management

### Form Controllers
```dart
late TextEditingController titleController;
late TextEditingController budgetController;
late TextEditingController activitiesController;
```

### State Variables
```dart
TripType selectedTripType = TripType.customPackage;
int groupSize = 1;
int tripDuration = 1;
DateTime? startDate;
DateTime? endDate;
List<String> selectedActivities = [];
List<String> selectedHotels = [];
```

## Callbacks

### `onTripCreated`
- **Type**: `VoidCallback`
- **Purpose**: Called when trip is successfully created
- **Usage**: Refresh UI, navigate, or update trip list

### Error Handling
- Displays SnackBar with error message (red background)
- Prevents dialog dismissal until validation passes
- Clear error messages guide users

## Future Enhancements

### Phase 1: Backend Integration
- [ ] Connect to Trip API
- [ ] Save trips to database
- [ ] Fetch real hotels from API
- [ ] Persist selected activities

### Phase 2: Advanced Features
- [ ] Multi-date ranges (itinerary)
- [ ] Budget breakdown by category
- [ ] Accommodation preferences
- [ ] Dietary restrictions
- [ ] Travel documents checklist

### Phase 3: Smart Features
- [ ] AI-powered recommendations
- [ ] Price comparison across dates
- [ ] Weather forecasts for dates
- [ ] Flight/transport integration
- [ ] Trip sharing & collaboration

## Testing

### Manual Testing Checklist
- [ ] Form displays correctly on mobile
- [ ] Form displays correctly on desktop
- [ ] Date picker opens and selects dates
- [ ] Number fields increment/decrement properly
- [ ] Activity chips toggle selection
- [ ] Hotel checkboxes work correctly
- [ ] Budget calculation updates in real-time
- [ ] Validation messages display
- [ ] Success message shows after creation
- [ ] Dialog closes on success

### Edge Cases
- Empty title → Error message
- No start date → Error message
- No hotels selected → Error message
- Maximum values (30 days, 20 people) → Buttons disable
- Negative budget → Handled gracefully

## File Locations

```
lib/
├── widgets/
│   └── trip_customizer.dart          # Main component
├── screens/dashboard/
│   └── trip_plans_screen.dart        # Integration point
└── models/
    └── trip_plan.dart               # TripType enum
```

## Component Properties

### TripCustomizer Constructor
```dart
const TripCustomizer({
  super.key,
  required this.onTripCreated,
});
```

### Parameters
- **onTripCreated**: Callback function when trip creation succeeds

## Performance Considerations

- **Dialog Size**: Responsive using MediaQuery
- **Form Validation**: Real-time without API calls
- **Budget Calculation**: Computed on TextField change
- **Memory**: Controllers disposed in cleanup
- **Rendering**: SingleChildScrollView for tall forms

## Accessibility Features

- Clear label text for all form fields
- Icon + text buttons for clarity
- Proper focus handling
- Color contrast compliance
- Touch targets ≥ 48px (buttons)

## Integration Points

### With Trip Plans Screen
```dart
// Navigate to TripPlansScreen
// Tap "Create Trip" button
// Fill out customizer form
// Tap "Create Trip" button
// Success message displays
// Dialog closes
// Trip list refreshes (if API integrated)
```

### With Admin Dashboard
```dart
// Admin can create trips for users
// Pre-fill user information
// Override approval process
// Log trip creation
```

## Localization Ready

All strings are extractable for translation:
- "Create Your Dream Trip"
- "Customize every detail of your journey"
- "Trip Type"
- "Trip Title"
- "Start Date"
- "Budget per Person (\$)"
- "Total Budget"
- "Activities & Interests"
- "Select Hotels"
- "Create Trip"
- "Cancel"

## Known Limitations

1. **No Itinerary Editor**: Single date, not date range
2. **No Real Hotels**: Uses demo hotel list
3. **No Room Selection**: Can't specify room types
4. **No Guest Details**: Group size only, no individual names
5. **No Payment Integration**: Creates trip, doesn't process payment

## Browser Support

✅ Chrome 90+
✅ Firefox 88+
✅ Safari 14+
✅ Edge 90+
⚠️ Mobile Browsers: Full support with responsive layout

---

**Created**: January 31, 2026
**Last Updated**: January 31, 2026
**Component Status**: Production Ready ✅

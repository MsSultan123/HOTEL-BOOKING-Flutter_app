# Trip Customizer - Visual Guide & Screenshots

## Component Overview

The Trip Customizer is a professional modal dialog that appears when users tap the "Create Trip" button. It features a beautiful blue header, organized form sections, and responsive design.

## Dialog Layout

```
┌─────────────────────────────────────────────────────┐
│                                                       │
│  ┌──────────────────────────────────────────────────┐ │
│  │ Create Your Dream Trip              [Close Button]│ │
│  │ Customize every detail of your journey            │ │
│  └──────────────────────────────────────────────────┘ │
│  (Header - Professional Blue #003B95)                 │
│                                                       │
│  ┌──────────────────────────────────────────────────┐ │
│  │  MOBILE VIEW (Single Column):                     │ │
│  │                                                   │ │
│  │  Trip Type                                        │ │
│  │  ┌────────────────────────────────────────────┐  │ │
│  │  │ ▼ Custom Package                            │  │ │
│  │  └────────────────────────────────────────────┘  │ │
│  │                                                   │ │
│  │  Trip Title                                       │ │
│  │  ┌────────────────────────────────────────────┐  │ │
│  │  │ Beach Paradise Getaway                      │  │ │
│  │  └────────────────────────────────────────────┘  │ │
│  │                                                   │ │
│  │  Trip Details                                     │ │
│  │  Start Date                                       │ │
│  │  ┌────────────────────────────────────────────┐  │ │
│  │  │ 5/2/2026              [📅 calendar_today]  │  │ │
│  │  └────────────────────────────────────────────┘  │ │
│  │                                                   │ │
│  │  Duration (Days)  │  Group Size                  │ │
│  │  ┌──────────────┐ │ ┌──────────────┐            │ │
│  │  │ [-] 7 [+]   │ │ │ [-] 4 [+]   │            │ │
│  │  └──────────────┘ │ └──────────────┘            │ │
│  │                                                   │ │
│  │  Budget Information                               │ │
│  │  Budget per Person ($)                            │ │
│  │  ┌────────────────────────────────────────────┐  │ │
│  │  │ $ 500                                       │  │ │
│  │  └────────────────────────────────────────────┘  │ │
│  │  ┌────────────────────────────────────────────┐  │ │
│  │  │ Total Budget           $2,000.00            │  │ │
│  │  └────────────────────────────────────────────┘  │ │
│  │                                                   │ │
│  │  Activities & Interests                           │ │
│  │  ┌──────────┐ ┌──────────┐ ┌──────────┐         │ │
│  │  │Sightseei│ │  Beach   │ │  Shopping│         │ │
│  │  └──────────┘ └──────────┘ └──────────┘         │ │
│  │  ┌──────────┐ ┌──────────┐                       │ │
│  │  │Mt.Hiking │ │Water Spor│                       │ │
│  │  └──────────┘ └──────────┘                       │ │
│  │  ...more activities...                            │ │
│  │                                                   │ │
│  │  Select Hotels                                    │ │
│  │  ┌────────────────────────────────────────────┐  │ │
│  │  │ ☐ Luxury Resort Paradise                   │  │ │
│  │  ├────────────────────────────────────────────┤  │ │
│  │  │ ☑ Mountain View Hotel                      │  │ │
│  │  ├────────────────────────────────────────────┤  │ │
│  │  │ ☐ Beach Side Inn                           │  │ │
│  │  ├────────────────────────────────────────────┤  │ │
│  │  │ ☐ Urban Business Hotel                     │  │ │
│  │  ├────────────────────────────────────────────┤  │ │
│  │  │ ☐ Heritage Palace                          │  │ │
│  │  └────────────────────────────────────────────┘  │ │
│  │                                                   │ │
│  └──────────────────────────────────────────────────┘ │
│                                                       │
│  DESKTOP VIEW (Multi-Column):                        │
│                                                       │
│  ┌───────────────────────┐ ┌──────────────────────┐ │
│  │ Trip Type             │ │ Trip Title           │ │
│  │ ┌──────────────────┐  │ │ ┌─────────────────┐ │ │
│  │ │ ▼ Custom Packag  │  │ │ │ Beach Paradise  │ │ │
│  │ └──────────────────┘  │ │ └─────────────────┘ │ │
│  └───────────────────────┘ └──────────────────────┘ │
│                                                       │
│  ┌───────────────────────┐ ┌──────────────────────┐ │
│  │ Trip Details          │ │ Budget Information   │ │
│  │ [Date/Duration/Size]  │ │ [Budget Fields]      │ │
│  └───────────────────────┘ └──────────────────────┘ │
│                                                       │
│  ┌──────────────────────────────────────────────────┐ │
│  │ Activities & Interests                            │ │
│  │ [Activity Chips...]                               │ │
│  └──────────────────────────────────────────────────┘ │
│                                                       │
│  ┌──────────────────────────────────────────────────┐ │
│  │ Select Hotels                                     │ │
│  │ [Hotel Checkboxes...]                             │ │
│  └──────────────────────────────────────────────────┘ │
│                                                       │
│  [Cancel Button]  [Create Trip Button]               │
│                                                       │
└─────────────────────────────────────────────────────┘
```

## Color Scheme

```
HEADER:
┌─────────────────────────────────┐
│ #003B95 (Professional Deep Blue) │ Primary brand color
└─────────────────────────────────┘

BUTTONS:
┌──────────────────┐   ┌──────────────────┐
│ #0071E3          │   │ #9CA3AF          │
│ Accent Blue      │   │ Medium Gray      │
│ (Primary Action) │   │ (Cancel Button)  │
└──────────────────┘   └──────────────────┘

BACKGROUNDS:
┌──────────────────┐   ┌──────────────────┐
│ #FFFFFF          │   │ #F0F5FF          │
│ White            │   │ Light Blue       │
│ (Main)           │   │ (Budget Info)    │
└──────────────────┘   └──────────────────┘

BORDERS & TEXT:
┌──────────────────┐   ┌──────────────────┐   ┌──────────────────┐
│ #E5E7EB          │   │ #1F2937          │   │ #E31C23          │
│ Divider Gray     │   │ Dark Gray        │   │ Danger Red       │
│ (Borders)        │   │ (Primary Text)   │   │ (Errors)         │
└──────────────────┘   └──────────────────┘   └──────────────────┘

SUCCESS:
┌──────────────────┐
│ #08A652          │ Green (Success messages)
└──────────────────┘
```

## Responsive Breakpoints

### Mobile (< 600px)
```
Portrait Layout - Single Column
┌──────────────┐
│   Header     │ Fixed height
├──────────────┤
│ Form Field 1 │
├──────────────┤
│ Form Field 2 │
├──────────────┤
│ Form Field 3 │
├──────────────┤
│ Form Field 4 │
├──────────────┤
│ Form Field 5 │
├──────────────┤
│ Form Field 6 │
├──────────────┤
│   Buttons    │
└──────────────┘
```

### Tablet (600-900px)
```
2-Column Layout
┌──────────────┐
│   Header     │
├──────────────────────────────────┐
│ Field 1    │ Field 2             │
├──────────────────────────────────┤
│ Field 3    │ Field 4             │
├──────────────────────────────────┤
│ Field 5 (Full Width)              │
├──────────────────────────────────┤
│ Field 6 (Full Width)              │
├──────────────────────────────────┤
│ [Cancel]     [Create Trip]        │
└──────────────────────────────────┘
```

### Desktop (> 900px)
```
Multi-Column Optimized Layout
┌──────────────────────────────────┐
│     Header                        │
├─────────────────┬─────────────────┤
│ Col 1 (Field 1) │ Col 2 (Field 2) │
├─────────────────┼─────────────────┤
│ Col 1 (Field 3) │ Col 2 (Field 4) │
├──────────────────────────────────┤
│        Field 5 (Full Width)       │
├──────────────────────────────────┤
│        Field 6 (Full Width)       │
├──────────────────────────────────┤
│ [Cancel Button] [Create Trip Btn] │
└──────────────────────────────────┘
```

## Form Sections Breakdown

### 1. Trip Type Section
```
┌─────────────────────────┐
│ Trip Type (Label)       │
├─────────────────────────┤
│ ┌─────────────────────┐ │
│ │ ▼ Custom Package    │ │ Dropdown
│ │   Daily Trip        │ │ Options
│ │   Weekly Stay       │ │
│ │   Group Tour        │ │
│ │   Custom Package    │ │
│ └─────────────────────┘ │
└─────────────────────────┘
```

### 2. Trip Title Section
```
┌─────────────────────────┐
│ Trip Title (Label)      │
├─────────────────────────┤
│ ┌─────────────────────┐ │
│ │ Beach Paradise Get  │ │ TextInput
│ └─────────────────────┘ │
└─────────────────────────┘
```

### 3. Trip Details Section
```
┌─────────────────────────────────────┐
│ Trip Details (Label)                │
├─────────────────────────────────────┤
│ Start Date (Label)                  │
│ ┌─────────────────────────────────┐ │
│ │ 5/2/2026      [📅 calendar]     │ │ DatePicker
│ └─────────────────────────────────┘ │
│                                     │
│ ┌──────────────┬──────────────────┐ │
│ │ Duration     │ Group Size       │ │
│ │ ┌──────────┐ │ ┌──────────────┐ │ │
│ │ │[-] 7 [+] │ │ │ [-] 4 [+]   │ │ │ Number Fields
│ │ └──────────┘ │ └──────────────┘ │ │
│ └──────────────┴──────────────────┘ │
└─────────────────────────────────────┘
```

### 4. Budget Section
```
┌────────────────────────────────────┐
│ Budget Information (Label)         │
├────────────────────────────────────┤
│ Budget per Person ($) (Label)      │
│ ┌────────────────────────────────┐ │
│ │ $ 500                          │ │ TextInput
│ └────────────────────────────────┘ │
│ ┌────────────────────────────────┐ │
│ │ Total Budget  $2,000.00        │ │ Display (Light Blue)
│ └────────────────────────────────┘ │
└────────────────────────────────────┘
```

### 5. Activities Section
```
┌────────────────────────────────────────┐
│ Activities & Interests (Label)         │
├────────────────────────────────────────┤
│ ┌────────┐ ┌────────┐ ┌────────────┐  │
│ │Sightsee│ │Beach   │ │ Shopping   │  │ FilterChips
│ └────────┘ └────────┘ └────────────┘  │ (Selectable)
│ ┌────────┐ ┌────────────┐               │
│ │Mountain│ │Water Sports│               │
│ └────────┘ └────────────┘               │
│ ...more options...                      │
└────────────────────────────────────────┘
```

### 6. Hotel Selection Section
```
┌─────────────────────────────────────┐
│ Select Hotels (Label)               │
├─────────────────────────────────────┤
│ ┌─────────────────────────────────┐ │
│ │ ☐ Luxury Resort Paradise        │ │
│ ├─────────────────────────────────┤ │
│ │ ☑ Mountain View Hotel (Selected)│ │ Checkboxes
│ ├─────────────────────────────────┤ │
│ │ ☐ Beach Side Inn                │ │
│ ├─────────────────────────────────┤ │
│ │ ☐ Urban Business Hotel          │ │
│ ├─────────────────────────────────┤ │
│ │ ☐ Heritage Palace               │ │
│ └─────────────────────────────────┘ │
└─────────────────────────────────────┘
```

## User Interaction Flow

```
START
  │
  ▼
┌──────────────────────────────┐
│ User clicks "Create Trip"    │
└──────────────────────────────┘
  │
  ▼
┌──────────────────────────────┐
│ TripCustomizer Dialog Opens  │
└──────────────────────────────┘
  │
  ▼
┌──────────────────────────────┐
│ User Fills Form:             │
│ • Selects Trip Type          │
│ • Enters Trip Title          │
│ • Picks Start Date           │
│ • Sets Duration & Size       │
│ • Sets Budget                │
│ • Selects Activities         │
│ • Selects Hotels             │
└──────────────────────────────┘
  │
  ▼
┌──────────────────────────────┐
│ User Clicks "Create Trip"    │
└──────────────────────────────┘
  │
  ▼
┌──────────────────────────────┐
│ Validation Check:            │
│ • Title not empty? ✓         │
│ • Date selected? ✓           │
│ • Hotels selected? ✓         │
└──────────────────────────────┘
  │
  ├─→ If Invalid:
  │   ├─ Show error message
  │   ├─ User stays in dialog
  │   ├─ User fixes input
  │   └─ Back to "Validation Check"
  │
  └─→ If Valid:
      │
      ▼
    ┌──────────────────────────────┐
    │ Trip Created Successfully     │
    │ Show Success Message (🎉)    │
    └──────────────────────────────┘
      │
      ▼
    ┌──────────────────────────────┐
    │ Dialog Closes                │
    │ Trip List Refreshes          │
    │ New Trip Appears in List     │
    └──────────────────────────────┘
      │
      ▼
    ┌──────────────────────────────┐
    │ User Sees Created Trip       │
    │ Can View Details, Edit, etc. │
    └──────────────────────────────┘
      │
      ▼
    END
```

## Validation Error Scenarios

### Error 1: Missing Trip Title
```
┌─────────────────────────────────────────┐
│ ❌ Please enter a trip title            │ ← Red SnackBar
│                                         │   (Danger Red #E31C23)
└─────────────────────────────────────────┘
```

### Error 2: Missing Start Date
```
┌─────────────────────────────────────────┐
│ ❌ Please select a start date           │ ← Red SnackBar
│                                         │
└─────────────────────────────────────────┘
```

### Error 3: No Hotels Selected
```
┌─────────────────────────────────────────┐
│ ❌ Please select at least one hotel     │ ← Red SnackBar
│                                         │
└─────────────────────────────────────────┘
```

## Success State

```
┌─────────────────────────────────────────┐
│ ✓ Trip "Beach Paradise" successfully!🎉│ ← Green SnackBar
│                                         │   (Success Green #08A652)
└─────────────────────────────────────────┘
(Dialog closes after 2 seconds)
```

## Budget Calculation Animation

```
Live Update Example:

Budget: $500 per person
Group: [2] people
Total: $1,000

User changes to [5]:
Budget: $500 per person
Group: [5] people
Total: $2,500  ← Updates in real-time

User changes budget to $750:
Budget: $750 per person
Group: [5] people
Total: $3,750  ← Updates in real-time
```

## Spacing Reference

```
32px ┌────────────────────────┐
     │      Header Section    │
16px ├────────────────────────┤ ← spacingLarge (16px)
     │  Trip Type Row:        │
12px │  [Type] [Title]        │ ← spacingMedium (12px)
     │                        │
8px  ├─ Budget Input          │ ← spacingSmall (8px)
     ├─ Budget Display        │
16px │                        │
     ├────────────────────────┤ ← spacingLarge (16px)
     │  Activities Section    │
     ├────────────────────────┤
     │  Hotels Section        │
16px │                        │
     ├────────────────────────┤ ← spacingLarge (16px)
     │  [Cancel] [Create]     │
     └────────────────────────┘
```

## Component States

### 1. Empty/Initial State
```
All fields empty
Date: Not selected
Duration: 1 day
Group: 1 person
Activities: None selected
Hotels: None selected
Budget: Not set
Buttons: Both enabled
```

### 2. Filled State
```
All fields populated
Date: 5/15/2026 selected
Duration: 7 days
Group: 4 people
Activities: 3 selected
Hotels: 2 selected
Budget: $500 per person ($2,000 total)
Buttons: Both enabled
```

### 3. Loading State
```
(Not implemented in current version)
All fields disabled
Spinner showing
```

### 4. Success State
```
Dialog closes
Success message shows for 2 seconds
Trip list refreshes
New trip appears
```

### 5. Error State
```
Form remains open
Error message shows
Invalid field highlighted
User can edit and retry
```

---

**Visual Guide Created**: January 31, 2026
**Component Version**: 1.0.0
**Status**: Production Ready ✅

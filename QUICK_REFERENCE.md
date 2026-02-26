# Pet App - Developer Quick Reference

## Common Commands

```bash
# Get dependencies
flutter pub get

# Clean build
flutter clean

# Run app
flutter run

# Run with verbose output
flutter run -v

# Run analysis
flutter analyze

# Format code
dart format lib/

# Configure Firebase
flutterfire configure

# Build APK (Android)
flutter build apk --release

# Build iOS
flutter build ios --release
```

## Project Structure at a Glance

```
lib/
├── main.dart                    # Entry point
├── app/
│   ├── app.dart                # MaterialApp.router
│   └── router.dart             # All routes
├── core/
│   ├── theme/
│   │   ├── app_colors.dart
│   │   └── app_theme.dart
│   └── widgets/                # 5 core widgets
├── features/
│   ├── auth/                   # 4 screens + repository
│   ├── home/                   # 1 screen + 3 widgets
│   ├── pet_onboarding/         # 8 screens + providers
│   └── pet_profile/            # 1 screen + 3 models + repository
└── shared/
    └── widgets/                # Progress bar
```

## Key Routes

| Path | Screen | Purpose |
|------|--------|---------|
| `/` | SplashScreen | Auto-route based on auth |
| `/intro` | IntroScreen | Welcome & sign-up CTA |
| `/signup` | SignupScreen | Email/password form |
| `/home` | HomeScreen | Main app (empty/populated) |
| `/pet-onboarding/*` | 6 Screens | Pet creation wizard |
| `/pet/:id` | PetProfileScreen | Pet detail view |

## Important Providers

```dart
// Auth
authStateChangesProvider        // Stream<User?>
authProvider                    // AsyncValue<void>

// Pets
userPetsProvider               // Stream<List<PetModel>>
petByIdProvider(id)            // Future<PetModel?>

// Onboarding
petOnboardingFormProvider       // PetFormState
petOnboardingStepProvider       // int (1-6)
```

## Data Models

```dart
// Main models
PetModel              // Complete pet profile
Reminder              // Appointment reminder
Document              // File reference

// Form model
PetFormState          // Onboarding form state

// Collections in Firestore
users/{userId}/pets/{petId}
```

## Color Palette (AppColors)

| Color | Hex | Usage |
|-------|-----|-------|
| `primaryOrange` | #FF9800 | Primary CTA |
| `primaryYellow` | #FFC107 | Accent |
| `purple` | #8B5CF6 | Secondary |
| `white` | #FFFFFF | Background |
| `lightGrey` | #F5F5F5 | Inputs |
| `mediumGrey` | #9E9E9E | Text hints |
| `black` | #121212 | Text |

## Text Styles

```dart
// Large
displayLarge       // 32px, bold
displayMedium      // 28px, bold

// Headings
headlineMedium     // 20px, semi-bold
headlineSmall      // 18px, semi-bold

// Body
bodyLarge          // 16px, regular
bodyMedium         // 14px, regular
bodySmall          // 12px, regular, grey

// Labels
labelLarge         // 14px, semi-bold
labelSmall         // 12px, semi-bold, grey
```

## Common Widgets

```dart
// Buttons
PrimaryButton(
  label: 'Next',
  onPressed: () {},
  isLoading: false,
  isEnabled: true,
)

// Input
AppInputField(
  label: 'Name',
  controller: controller,
  onChanged: (value) {},
)

// Pet Avatar
PetAvatarChip(
  imageUrl: '...',
  name: 'Fluffy',
  onTap: () {},
)
```

## State Management Pattern

```dart
// Reading state
final state = ref.watch(provider);

// Updating state
ref.read(provider.notifier).updateMethod(value);

// Listening to changes
ref.listen(provider, (previous, next) {
  // React to changes
});

// With async
asyncValue.when(
  data: (data) => ...,
  loading: () => ...,
  error: (err, stack) => ...,
)
```

## Navigation Examples

```dart
// Simple navigation
context.go('/home');
context.push('/pet-onboarding/basic');

// With parameters
context.push('/pet/${petId}');

// GoRouter extract param
final petId = state.pathParameters['id']!;
```

## Firebase Setup Checklist

```bash
# 1. Create project in Firebase Console
# 2. Enable Email/Password auth
# 3. Create Firestore database
# 4. Enable Storage
# 5. Run in terminal:
flutterfire configure
```

## Firestore Rules (Test Mode to Production)

```firestore
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
      match /pets/{petId} {
        allow read, write: if request.auth.uid == userId;
      }
    }
  }
}
```

## PetModel Fields

```dart
// Identifiers
id: String              // Document ID
createdAt: DateTime     // Creation timestamp

// Basic Info
name: String            // Pet name
breed: String           // Breed name
species: String         // dog, cat, fish, etc
gender: String          // male/female
dateOfBirth: DateTime   // DOB

// Physical
size: String            // small/medium/large
weight: double          // Numeric weight
weightUnit: String      // kg/lbs

// Health
hasVaccinations: bool
allergies: List<String>
medicalCondition: String?
nextVaccinationDue: DateTime?

// Media & Documents
photoUrl: String?
photoUrls: List<String>
vaccinationCardUrl: String?
documents: List<Document>
reminders: List<Reminder>

// Metadata
personalities: List<String>
```

## Onboarding Form Fields

| Step | Fields |
|------|--------|
| 1 | name, breed, dateOfBirth, gender |
| 2 | size |
| 3 | weight, weightUnit |
| 4 | hasVaccinations, allergies, medicalCondition, vaccinationCardPath |
| 5 | personalities |
| 6 | (Review & Save) |

## Code Generation Notes

The project uses:
- **riverpod_generator** - For auto-generated providers (optional setup)
- **build_runner** - For code generation

To use (optional):
```bash
flutter pub run build_runner build
flutter pub run build_runner watch
```

## Debugging Tips

```dart
// Print value
print('Debug: $value');

// Flutter DevTools
flutter pub global activate devtools
devtools

// See logs
flutter logs

// Hot reload
Press 'r' in terminal

// Hot restart
Press 'R' in terminal
```

## Common Issues & Solutions

| Issue | Solution |
|-------|----------|
| Import errors | `flutter pub get` |
| Firebase not found | `flutterfire configure` |
| Widgets not updating | Use `ref.watch()` or `ref.listen()` |
| Route not found | Check route path in `router.dart` |
| Firestore permission denied | Check security rules |
| Asset not found | Verify path in `pubspec.yaml` |

## File Locations for Quick Edit

| Feature | File |
|---------|------|
| Colors | `lib/core/theme/app_colors.dart` |
| Theme | `lib/core/theme/app_theme.dart` |
| Routes | `lib/app/router.dart` |
| Home UI | `lib/features/home/screens/home_screen.dart` |
| Onboarding | `lib/features/pet_onboarding/screens/*` |
| Auth | `lib/features/auth/providers/auth_provider.dart` |
| Pets | `lib/features/pet_profile/providers/pet_provider.dart` |

## Key Imports

```dart
// Firebase
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// Riverpod
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Navigation
import 'package:go_router/go_router.dart';

// Local
import '../../core/theme/app_colors.dart';
import '../../core/widgets/primary_button.dart';
```

## Testing the App

### Auth Flow
1. Tap "Get Started"
2. Enter email & password
3. Verify redirect to Home

### Onboarding
1. Tap "Add Your First Pet"
2. Complete all 6 steps
3. Check Firestore for pet document

### Pet Profile
1. Tap pet avatar
2. Verify all info displays
3. Test scroll

## Performance Tips

- Use `const` constructors where possible
- Use `RepaintBoundary` for expensive widgets
- Cache network images with `CachedNetworkImage`
- Use `StreamProvider` for real-time updates
- Avoid rebuilds with Riverpod families

## Git Workflow

```bash
# Before committing
flutter analyze
dart format lib/

# Commit with style
git add .
git commit -m "feat: add pet onboarding"

# Common types
feat: new feature
fix: bug fix
refactor: code reorganization
docs: documentation
style: formatting
```

## Resources

- [Flutter Docs](https://flutter.dev)
- [Firebase Docs](https://firebase.google.com/docs)
- [Riverpod Docs](https://riverpod.dev)
- [GoRouter Docs](https://pub.dev/packages/go_router)
- [Material Design](https://material.io/design)

---

**Last Updated**: 2026-02-19
**Keep this file handy while developing!**

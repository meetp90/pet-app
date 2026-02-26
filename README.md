# Pet App - Flutter Implementation

A comprehensive Flutter pet care application for managing multi-pet households with health tracking, appointment reminders, and photo galleries. Built with Firebase, Riverpod, and GoRouter.

## Features

- **Multi-Pet Management**: Manage multiple pets with individual profiles
- **Health Tracking**: Track vaccinations, allergies, medical conditions, and health records
- **Appointment Reminders**: Schedule and manage vet appointments and grooming sessions
- **Photo Gallery**: Store and organize pet photos and documents
- **Personality Profiles**: Tag pets with personality traits
- **Firebase Integration**: Cloud storage for data and photos
- **State Management**: Riverpod for scalable state management

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── firebase_options.dart              # Firebase configuration (generated)
├── app/
│   ├── app.dart                       # MaterialApp setup
│   └── router.dart                    # GoRouter navigation
├── core/
│   ├── theme/
│   │   ├── app_colors.dart           # Color constants
│   │   └── app_theme.dart            # Theme configuration
│   └── widgets/
│       ├── primary_button.dart
│       ├── secondary_button.dart
│       ├── app_input_field.dart
│       ├── bottom_nav_bar.dart
│       └── pet_avatar_chip.dart
├── features/
│   ├── auth/
│   │   ├── data/auth_repository.dart
│   │   ├── providers/auth_provider.dart
│   │   └── screens/
│   │       ├── splash_screen.dart
│   │       ├── intro_screen.dart
│   │       ├── signup_screen.dart
│   │       └── otp_screen.dart
│   ├── home/
│   │   ├── screens/home_screen.dart
│   │   └── widgets/
│   │       ├── pet_list_row.dart
│   │       ├── services_grid.dart
│   │       └── reminder_card.dart
│   ├── pet_onboarding/
│   │   ├── models/pet_form_state.dart
│   │   ├── providers/pet_onboarding_provider.dart
│   │   └── screens/
│   │       ├── basic_info_screen.dart
│   │       ├── size_select_screen.dart
│   │       ├── weight_slider_screen.dart
│   │       ├── health_info_screen.dart
│   │       ├── personality_screen.dart
│   │       └── completion_screen.dart
│   └── pet_profile/
│       ├── data/pet_repository.dart
│       ├── models/
│       │   ├── pet_model.dart
│       │   ├── reminder.dart
│       │   └── document.dart
│       ├── providers/pet_provider.dart
│       └── screens/pet_profile_screen.dart
└── shared/
    └── widgets/progress_step_bar.dart
```

## Setup Instructions

### 1. Install Flutter & Dependencies

If you haven't installed Flutter yet, download it from [flutter.dev](https://flutter.dev/docs/get-started/install) and follow the installation guide for your OS.

Verify your installation:
```bash
flutter --version
flutter doctor
```

### 2. Firebase Setup

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new Firebase project
3. Enable **Email/Password** authentication in Authentication section
4. Create a Firestore database
5. Enable Firebase Storage
6. Set Firestore security rules:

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

### 3. Configure Firebase for Flutter

From the project root directory:

```bash
flutter pub global activate flutterfire_cli
flutterfire configure
```

Follow the prompts to:
- Select your Firebase project
- Choose Android and/or iOS platforms
- Generate `firebase_options.dart`

The tool will automatically generate `lib/firebase_options.dart` with your Firebase credentials.

### 4. Install Dependencies

```bash
cd /Users/meet/Documents/pet-app
flutter pub get
```

### 5. Create Assets Directory

The app expects font files. Create the directories:

```bash
mkdir -p assets/fonts
mkdir -p assets/images
```

Place Poppins fonts in `assets/fonts/`:
- `Poppins-Regular.ttf`
- `Poppins-SemiBold.ttf`
- `Poppins-Bold.ttf`

Download from: [Google Fonts - Poppins](https://fonts.google.com/specimen/Poppins)

### 6. Run the App

On iOS Simulator:
```bash
flutter run -d iPhone
```

On Android Emulator:
```bash
flutter run -d android
```

On physical device:
```bash
flutter run
```

## Architecture

### State Management (Riverpod)

- **`authStateChangesProvider`**: Listens to Firebase auth state changes
- **`authProvider`**: Handles sign-up, sign-in, and sign-out
- **`petOnboardingFormProvider`**: Multi-step form state for onboarding
- **`petOnboardingStepProvider`**: Current step in the onboarding wizard
- **`userPetsProvider`**: Real-time stream of user's pets from Firestore
- **`petsProvider`**: Get pets for a specific user ID

### Navigation (GoRouter)

Routes are protected using `redirect` based on auth state:
- Unauthenticated users → `/intro`
- Authenticated users accessing `/intro` → `/home`
- All routes support automatic auth-based redirection

## Data Models

### PetModel
Represents a pet with full profile including:
- Basic info (name, breed, DOB, gender)
- Physical attributes (size, weight)
- Health data (vaccinations, allergies, conditions)
- Relationships (reminders, photos, documents)

### Reminder
Appointment reminder with date, service type, and provider name

### Document
File reference with type (pdf, image, etc.) and URL

## Screens & User Flow

1. **Splash Screen** → Auto-navigates based on auth state
2. **Intro Screen** → "Get Started" button
3. **Sign-Up Sheet** → Email & password registration
4. **OTP Screen** → Optional verification
5. **Home Screen** → Pet list, services, reminders (empty state initially)
6. **Pet Onboarding** (6 steps):
   - Basic info (name, breed, DOB, gender)
   - Size selection (small/medium/large)
   - Weight slider with unit toggle
   - Health info (vaccinations, allergies, conditions)
   - Personality traits selection
   - Completion with save to Firestore
7. **Pet Profile** → Scrollable detail view with all pet info

## Key Features Implementation

### Pet Onboarding Flow
- Multi-step form with progress bar
- Form state persisted in Riverpod `StateNotifier`
- Final step saves data to Firestore
- Automatic redirect to home on success

### Home Screen
- Conditional empty/populated state
- Horizontal scrollable pet avatars
- Services grid (Health, Grooming, Consult, Nutrition)
- Upcoming appointments list

### Pet Profile
- Horizontal pet selector (for future: switch between pets)
- Cover photo with pet name overlay
- Personality traits as chips
- Health card with all attributes
- Photo gallery with upload capability
- Documents center for vaccination cards and health records

## Firebase Collections

```
users/
  {userId}/
    pets/
      {petId}/
        - name, breed, species, dateOfBirth, gender
        - size, weight, weightUnit
        - personalities[], allergies[]
        - hasVaccinations, medicalCondition
        - vaccinationCardUrl, photoUrl
        - photoUrls[], reminders[], documents[]
        - createdAt
```

## Customization

### Colors
Edit `lib/core/theme/app_colors.dart` to change the color palette (yellow, orange, purple, etc.)

### Text Styles
Edit `lib/core/theme/app_theme.dart` to customize font sizes and weights

### Onboarding Steps
Modify or add steps in:
- `lib/features/pet_onboarding/providers/pet_onboarding_provider.dart`
- `lib/app/router.dart`
- Add new screen files

### Services Grid
Edit `lib/features/home/widgets/services_grid.dart` to add/remove services

## Testing

### Auth Flow
1. Tap "Get Started" on Intro
2. Enter email and password
3. Should navigate to Home screen

### Pet Onboarding
1. Tap "Add Your First Pet" or "Add Pet"
2. Complete all 6 steps
3. Verify pet appears in Firestore

### Pet Profile
1. Tap on a pet avatar
2. Scroll through profile
3. Verify all health info displays correctly

## Troubleshooting

### Firebase Configuration
If `firebase_options.dart` is missing:
```bash
flutterfire configure --project=your-project-id
```

### Dependency Issues
```bash
flutter clean
flutter pub get
flutter pub upgrade
```

### Build Issues
```bash
flutter pub cache clean
flutter pub get
cd ios && pod deintegrate && pod install && cd ..
flutter clean && flutter run
```

## Future Enhancements

- Image upload to Firebase Storage
- Appointment booking integration
- Vet/clinic directory
- Multi-pet switching in profile view
- Document upload and management
- Vaccination reminders
- Push notifications
- Social sharing of pet photos
- Offline support with local caching

## Dependencies

- **flutter_riverpod**: State management
- **go_router**: Navigation and routing
- **firebase_core/auth/firestore/storage**: Backend services
- **cached_network_image**: Image caching
- **image_picker**: Photo selection
- **file_picker**: Document selection
- **intl**: Date formatting
- **shared_preferences**: Local storage

## License

This project is created for the Pet App initiative.

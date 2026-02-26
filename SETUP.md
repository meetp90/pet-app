# Pet App - Quick Setup Guide

## Prerequisites

- **Flutter 3.41+** installed ([Install Flutter](https://flutter.dev/docs/get-started/install))
- **Xcode 14+** (macOS/iOS)
- **Android Studio 2022+** (Android development)
- **Firebase account** ([Create Account](https://console.firebase.google.com))

## Step 1: Verify Flutter Installation

```bash
flutter --version
flutter doctor
```

Ensure all required components are installed. ✓ indicates completed.

## Step 2: Clone/Open Project

```bash
cd /Users/meet/Documents/pet-app
```

## Step 3: Install Dependencies

```bash
flutter pub get
```

This installs all packages from `pubspec.yaml`.

## Step 4: Firebase Project Setup

### 4.1 Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Click "Create Project"
3. Name it "pet-app" (or your preferred name)
4. Continue through the setup wizard

### 4.2 Enable Authentication

1. In Firebase Console, go to **Authentication** → **Sign-in method**
2. Enable **Email/Password** provider
3. Save

### 4.3 Create Firestore Database

1. Go to **Firestore Database**
2. Click "Create Database"
3. Choose **Start in test mode** (for development)
4. Select region closest to your location
5. Create

### 4.4 Enable Storage

1. Go to **Storage**
2. Click "Get Started"
3. Keep default rules for now
4. Create

### 4.5 Set Firestore Security Rules

1. In Firestore, go to **Rules**
2. Replace with:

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

3. Publish

## Step 5: Configure Flutter Firebase CLI

### 5.1 Activate FlutterFire CLI

```bash
flutter pub global activate flutterfire_cli
```

Add to PATH if needed:
```bash
export PATH="$PATH:$HOME/.pub-cache/bin"
```

### 5.2 Run FlutterFire Configure

```bash
flutterfire configure
```

When prompted:
- **Select Firebase project**: Choose your "pet-app" project
- **Select platforms**: Select iOS and/or Android based on your development needs
- **Overwrite existing Firebase options**: Yes

This generates `lib/firebase_options.dart` automatically.

## Step 6: Set Up Asset Fonts

### 6.1 Create Asset Directories

```bash
mkdir -p assets/fonts
mkdir -p assets/images
```

### 6.2 Add Poppins Fonts

Download Poppins fonts from [Google Fonts](https://fonts.google.com/specimen/Poppins):

1. Download the following files:
   - `Poppins-Regular.ttf`
   - `Poppins-SemiBold.ttf`
   - `Poppins-Bold.ttf`

2. Place them in `assets/fonts/`

3. Verify `pubspec.yaml` has fonts configured (already done):

```yaml
fonts:
  - family: Poppins
    fonts:
      - asset: assets/fonts/Poppins-Regular.ttf
        weight: 400
      - asset: assets/fonts/Poppins-SemiBold.ttf
        weight: 600
      - asset: assets/fonts/Poppins-Bold.ttf
        weight: 700
```

## Step 7: Run the App

### Option A: iOS Simulator

```bash
flutter run -d iPhone
```

### Option B: Android Emulator

```bash
flutter run -d android
```

### Option C: Physical Device

Connect device and run:
```bash
flutter run
```

## Step 8: Test the App

### Test Sign-Up Flow

1. App opens to Intro screen
2. Tap "Get Started"
3. Enter email and password
4. Tap "Create Account"
5. Should navigate to Home screen (empty state)

### Test Pet Onboarding

1. From Home, tap "Add Your First Pet"
2. Fill all 6 steps:
   - Basic Info: Name, Breed, DOB, Gender
   - Size: Small/Medium/Large
   - Weight: Use slider, toggle kg/lbs
   - Health: Vaccinations, allergies, conditions
   - Personality: Select 3+ traits
   - Completion: Review and save
3. Should redirect to Home with pet showing

### Test Pet Profile

1. From Home, tap on the pet avatar
2. Scroll through the profile
3. Verify all info displays correctly

## Troubleshooting

### Firebase Options Not Generated

**Error**: `firebase_options.dart` not found

**Solution**:
```bash
flutterfire configure --project=your-firebase-project
```

### Build Fails on iOS

**Error**: CocoaPods issues

**Solution**:
```bash
cd ios
rm -rf Pods/ Pod.lock
pod install
cd ..
flutter run
```

### Build Fails on Android

**Error**: Gradle dependency issues

**Solution**:
```bash
flutter clean
flutter pub get
flutter run
```

### App Crashes on Login

**Error**: Firebase not initialized

**Verify**:
- `firebase_options.dart` exists
- Firebase project is created
- Email/Password auth is enabled
- Firestore database is created

### Permission Denied on Firestore

**Error**: `cloud_firestore: PermissionDeniedException`

**Solution**:
- Verify Firestore security rules are published
- Check rules allow your user ID
- Switch to test mode temporarily for debugging

## Next Steps

1. **Customize Colors**: Edit `lib/core/theme/app_colors.dart`
2. **Add Services**: Edit `lib/features/home/widgets/services_grid.dart`
3. **Extend Onboarding**: Add more steps in `lib/features/pet_onboarding/screens/`
4. **Implement Photo Upload**: Use Firebase Storage in completion screen
5. **Add Reminders**: Implement appointment scheduling

## Useful Commands

```bash
# Clean build
flutter clean

# Get fresh dependencies
flutter pub get

# Update all dependencies
flutter pub upgrade

# Run with verbose output
flutter run -v

# Run analyzer
flutter analyze

# Format code
dart format lib/

# Lint code
flutter lint

# Build release APK (Android)
flutter build apk --release

# Build iOS app
flutter build ios --release
```

## Resources

- [Flutter Docs](https://flutter.dev/docs)
- [Firebase Docs](https://firebase.google.com/docs)
- [Riverpod Docs](https://riverpod.dev)
- [GoRouter Docs](https://pub.dev/packages/go_router)

## Support

For issues:
1. Check Flutter Doctor: `flutter doctor`
2. Verify Firebase project settings
3. Clean and rebuild: `flutter clean && flutter pub get`
4. Check console output for specific errors

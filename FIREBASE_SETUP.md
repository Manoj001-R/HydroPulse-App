# Firebase Setup Guide for HydroPulse

## Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project" or "Create a project"
3. Enter project name: `HydroPulse` (or your preferred name)
4. Disable Google Analytics (optional for this project)
5. Click "Create project"

## Step 2: Enable Email/Password Authentication

1. In your Firebase project, click "Authentication" in the left sidebar
2. Click "Get started"
3. Go to the "Sign-in method" tab
4. Click on "Email/Password"
5. Enable the first toggle (Email/Password)
6. Click "Save"

## Step 3: Register Android App

1. In Firebase Console, click the Android icon to add an Android app
2. Enter the Android package name: `com.hydropulse.hydropulse`
3. App nickname (optional): `HydroPulse Android`
4. Click "Register app"
5. Download the `google-services.json` file
6. Place it in: `android/app/google-services.json`

### Update Android Configuration

Edit `android/build.gradle`:
```gradle
buildscript {
    dependencies {
        // Add this line
        classpath 'com.google.gms:google-services:4.4.0'
    }
}
```

Edit `android/app/build.gradle`:
```gradle
// Add at the bottom of the file
apply plugin: 'com.google.gms.google-services'

// Also ensure minSdkVersion is at least 21
android {
    defaultConfig {
        minSdkVersion 21  // Update this if lower
    }
}
```

## Step 4: Register iOS App (Optional)

1. In Firebase Console, click the iOS icon to add an iOS app
2. Enter the iOS bundle ID: `com.hydropulse.hydropulse`
3. App nickname (optional): `HydroPulse iOS`
4. Click "Register app"
5. Download the `GoogleService-Info.plist` file
6. Place it in: `ios/Runner/GoogleService-Info.plist`

### Update iOS Configuration

Edit `ios/Podfile`:
```ruby
# Uncomment this line
platform :ios, '12.0'
```

## Step 5: Install Dependencies

Run in the project directory:
```bash
flutter pub get
```

## Step 6: Test the Setup

Run the app:
```bash
flutter run
```

### Expected Behavior
- App should launch without Firebase errors
- You should see the login screen
- Try registering a new account
- After registration, you should be logged in automatically

## Troubleshooting

### "FirebaseException: No Firebase App"
- Ensure `google-services.json` is in `android/app/`
- Run `flutter clean` and rebuild

### "Multidex Error" (Android)
Edit `android/app/build.gradle`:
```gradle
android {
    defaultConfig {
        multiDexEnabled true
    }
}

dependencies {
    implementation 'androidx.multidex:multidex:2.0.1'
}
```

### iOS Build Errors
```bash
cd ios
pod install
cd ..
flutter clean
flutter run
```

## Next Steps After Firebase Setup

1. Test user registration
2. Test login/logout
3. Test water logging functionality
4. Implement push notifications (optional)

## Security Rules (Optional)

For production, set up Firestore security rules if you plan to add cloud sync later.

---

**Note**: The app currently works with local storage only. Firebase is only used for authentication. All hydration data is stored locally using Hive.

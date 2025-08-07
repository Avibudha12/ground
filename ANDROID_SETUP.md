# Android Setup Guide for Futsal Booking App

## Prerequisites

1. **Flutter SDK** (3.6.0 or higher)
2. **Android Studio** with Android SDK
3. **Firebase Project** (for backend functionality)
4. **Google Maps API Key** (for maps functionality)

## Step 1: Firebase Setup

### 1.1 Create Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a project"
3. Enter project name (e.g., "futsal-booking-app")
4. Follow the setup wizard

### 1.2 Enable Authentication
1. In Firebase Console, go to "Authentication"
2. Click "Get started"
3. Go to "Sign-in method" tab
4. Enable "Email/Password" provider

### 1.3 Create Firestore Database
1. In Firebase Console, go to "Firestore Database"
2. Click "Create database"
3. Choose "Start in test mode" (for development)
4. Select a location close to your users

### 1.4 Add Android App to Firebase
1. In Firebase Console, click the gear icon → "Project settings"
2. Scroll down to "Your apps" section
3. Click "Add app" → "Android"
4. Enter package name: `com.example.futsal_booking_app`
5. Download `google-services.json`
6. Place `google-services.json` in `android/app/` directory

## Step 2: Google Maps Setup

### 2.1 Get API Key
1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing one
3. Enable "Maps SDK for Android"
4. Go to "Credentials" → "Create credentials" → "API key"
5. Copy the API key

### 2.2 Add API Key to Android
1. Open `android/app/src/main/AndroidManifest.xml`
2. Add the following inside the `<application>` tag:
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_API_KEY_HERE" />
```

## Step 3: Build and Run

### 3.1 Install Dependencies
```bash
flutter pub get
```

### 3.2 Run on Android Device
```bash
flutter run
```

## Step 4: Add Sample Data (Optional)

To add sample grounds for testing, you can call this in your app:

```dart
import 'utils/sample_data.dart';

// In your app initialization
await SampleData.addSampleGrounds();
```

## Troubleshooting

### Common Issues:

1. **"google-services.json not found"**
   - Make sure the file is in `android/app/` directory
   - Check that the package name matches

2. **"Maps not loading"**
   - Verify API key is correct
   - Check that Maps SDK is enabled in Google Cloud Console
   - Ensure device has internet connection

3. **"Firebase connection failed"**
   - Check internet connection
   - Verify Firebase project is set up correctly
   - Check Firestore rules allow read/write

4. **"App crashes on startup"**
   - Check all permissions are added to AndroidManifest.xml
   - Verify all dependencies are installed
   - Check Flutter and Dart versions

### Debug Commands:

```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run

# Check for issues
flutter doctor

# Build APK
flutter build apk
```

## Permissions Added

The app now includes these permissions in `AndroidManifest.xml`:
- `INTERNET` - For Firebase and network requests
- `ACCESS_FINE_LOCATION` - For Google Maps location features
- `ACCESS_COARSE_LOCATION` - For Google Maps location features
- `ACCESS_NETWORK_STATE` - For network state monitoring

## Security Notes

1. **API Keys**: Never commit API keys to version control
2. **Firestore Rules**: Set up proper security rules for production
3. **Authentication**: Enable proper authentication methods for production

## Production Deployment

For production deployment:
1. Set up proper Firebase security rules
2. Configure authentication providers
3. Set up proper API key restrictions
4. Test thoroughly on multiple devices
5. Build release APK: `flutter build apk --release` 
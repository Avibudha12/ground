# Futsal Booking App - Project Structure

## Essential Files and Directories

```
futsal_booking_app/
├── android/                    # Android-specific configuration
│   └── app/
│       └── src/main/
│           ├── AndroidManifest.xml  # App permissions and config
│           └── google-services.json  # Firebase config (add this)
├── lib/                        # Main application code
│   ├── main.dart              # App entry point
│   ├── models/                # Data models
│   │   ├── ground.dart        # Ground data structure
│   │   └── booking.dart       # Booking data structure
│   ├── services/              # Business logic
│   │   ├── auth_service.dart  # Firebase authentication
│   │   ├── ground_service.dart # Ground data operations
│   │   └── booking_service.dart # Booking operations
│   ├── utils/                 # Utility functions
│   │   └── sample_data.dart   # Sample data for testing
│   ├── login_page.dart        # Login/signup screen
│   ├── home_page.dart         # Grounds listing
│   ├── ground_detail_page.dart # Ground details and map
│   ├── booking_page.dart      # Booking form
│   ├── booking_confirmation_page.dart # Booking confirmation
│   └── profile_page.dart      # User profile and bookings
├── pubspec.yaml               # Dependencies and project config
├── pubspec.lock               # Locked dependency versions
├── README.md                  # Project documentation
├── ANDROID_SETUP.md           # Android setup guide
└── cleanup.bat               # Cleanup script
```

## Removed Unnecessary Files

The following files and directories have been removed to keep the project clean:

- ❌ `web/` - Web platform files (not needed for Android)
- ❌ `windows/` - Windows platform files (not needed for Android)
- ❌ `macos/` - macOS platform files (not needed for Android)
- ❌ `linux/` - Linux platform files (not needed for Android)
- ❌ `ios/` - iOS platform files (not needed for Android)
- ❌ `test/` - Test files (not essential for basic functionality)
- ❌ `futsal_booking_app.iml` - IDE-specific file
- ❌ `build/` - Build artifacts (regenerated automatically)

## Files You Need to Add

1. **Firebase Configuration:**
   - `android/app/google-services.json` - Download from Firebase Console

2. **Google Maps API Key:**
   - Add to `android/app/src/main/AndroidManifest.xml`

## Running the App

```bash
# Install dependencies
flutter pub get

# Run on Android device
flutter run

# Build APK
flutter build apk
```

## Project Size

After cleanup, the project contains only essential files for Android development:
- ✅ Core Flutter app code
- ✅ Android-specific configuration
- ✅ Firebase integration
- ✅ Google Maps integration
- ✅ Documentation and setup guides

The project is now optimized for Android development with minimal unnecessary files. 
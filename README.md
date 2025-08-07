# Futsal Booking App

A complete Flutter application for booking futsal grounds with Firebase backend integration.

## Features

- 🔐 **User Authentication** - Login and signup with Firebase Auth
- 🏟️ **Ground Listing** - Browse available futsal grounds with search functionality
- 📅 **Booking System** - Select date, time, and duration for bookings
- 🗺️ **Interactive Maps** - View ground locations with Google Maps integration
- 👤 **User Profile** - View booking history and manage account
- 🎨 **Modern UI** - Beautiful and responsive design with Material 3
- 📱 **Cross Platform** - Works on Android, iOS, and Web

## Screenshots

- Login/Signup screen with beautiful gradient design
- Home screen with ground listings and search
- Ground detail page with amenities and map
- Booking page with date/time selection
- Profile page with booking history

## Setup Instructions

### Prerequisites

- Flutter SDK (3.6.0 or higher)
- Firebase project
- Google Maps API key

### 1. Firebase Setup

1. Create a new Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Enable Authentication (Email/Password)
3. Create a Firestore database
4. Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
5. Place the files in the respective platform folders

### 2. Google Maps Setup

1. Get a Google Maps API key from [Google Cloud Console](https://console.cloud.google.com/)
2. Enable Maps SDK for Android and iOS
3. Add the API key to your platform-specific files

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Add Sample Data (Optional)

To add sample grounds for testing, you can call:

```dart
import 'utils/sample_data.dart';

// In your app initialization
await SampleData.addSampleGrounds();
```

### 5. Run the App

```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── ground.dart          # Ground data model
│   └── booking.dart         # Booking data model
├── services/
│   ├── auth_service.dart    # Firebase authentication
│   ├── ground_service.dart  # Ground data operations
│   └── booking_service.dart # Booking operations
├── login_page.dart          # Login/signup screen
├── home_page.dart           # Grounds listing
├── ground_detail_page.dart  # Ground details and booking
├── booking_page.dart        # Booking form
├── booking_confirmation_page.dart # Booking confirmation
├── profile_page.dart        # User profile and bookings
└── utils/
    └── sample_data.dart     # Sample data utility
```

## Dependencies

- `firebase_core` - Firebase initialization
- `firebase_auth` - User authentication
- `cloud_firestore` - Database operations
- `google_maps_flutter` - Maps integration
- `intl` - Date formatting
- `provider` - State management (for future use)

## Features in Detail

### Authentication
- Email/password login and signup
- Form validation
- Error handling
- Beautiful gradient UI

### Ground Management
- List all available grounds
- Search and filter functionality
- Ground details with amenities
- Interactive maps with ground locations

### Booking System
- Date and time selection
- Duration calculation
- Price calculation
- Availability checking
- Booking confirmation

### User Profile
- View booking history
- Cancel bookings
- User information display
- Logout functionality

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License.

## Support

For support, please open an issue on GitHub or contact the development team.

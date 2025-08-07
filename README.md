# ⚽ Futsal Booking App

A modern, feature-rich Flutter application for booking futsal grounds with a beautiful UI and seamless user experience.

## 🚀 Features

### Core Features
- **User Authentication**: Firebase Auth integration with email/password
- **Ground Browsing**: Browse available futsal grounds with details
- **Booking System**: Complete booking flow with date/time selection
- **Payment Integration**: Multiple payment methods with demo payment processing
- **Booking Management**: View, manage, and cancel bookings
- **Interactive Map**: Google Maps integration for ground locations

### User Experience
- **Beautiful UI**: Modern Material Design with custom themes
- **Theme Support**: Multiple theme options (Light, Dark, Blue, Orange, Purple)
- **Responsive Design**: Works on all screen sizes
- **Real-time Updates**: Live booking status updates

### Profile & Settings
- **User Profile**: Comprehensive profile with statistics
- **Booking History**: Complete booking history with status tracking
- **Payment Methods**: Add and manage payment methods
- **Preferences**: Customizable app preferences
- **Support**: Help center and contact support

## 📱 Screenshots

*Screenshots will be added here*

## 🛠️ Technology Stack

- **Framework**: Flutter 3.x
- **Language**: Dart
- **Backend**: Firebase (Firestore, Authentication)
- **Maps**: Google Maps Flutter
- **State Management**: Provider
- **UI**: Material Design 3

## 📋 Prerequisites

- Flutter SDK (3.0 or higher)
- Dart SDK (2.17 or higher)
- Android Studio / VS Code
- Firebase project
- Google Maps API key

## 🔧 Installation & Setup

### 1. Clone the Repository
```bash
git clone <repository-url>
cd futsal_booking_app
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Firebase Setup

#### Create Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project
3. Enable Authentication (Email/Password)
4. Create Firestore database
5. Download `google-services.json` for Android

#### Configure Firebase
1. Place `google-services.json` in `android/app/`
2. Update Firebase configuration in `lib/main.dart`

### 4. Google Maps Setup

#### Get API Key
1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Enable Maps SDK for Android/iOS
3. Create API key
4. Add API key to `android/app/src/main/AndroidManifest.xml`

### 5. Run the App
```bash
flutter run
```

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point
├── home_page.dart           # Main home screen
├── login_page.dart          # Authentication screen
├── profile_page.dart        # User profile screen
├── booking_page.dart        # Booking creation screen
├── ground_detail_page.dart  # Ground details screen
├── map_page.dart           # Interactive map screen
├── booking_confirmation_page.dart # Booking confirmation
├── models/                 # Data models
│   ├── ground.dart
│   ├── booking.dart
│   ├── payment_method.dart
│   └── review.dart
├── services/               # Business logic
│   ├── auth_service.dart
│   ├── booking_service.dart
│   ├── ground_service.dart
│   ├── payment_service.dart
│   └── review_service.dart
├── pages/                  # Additional pages
│   ├── payment_methods_page.dart
│   ├── add_payment_method_page.dart
│   ├── notifications_page.dart
│   ├── reviews_page.dart
│   └── add_review_page.dart
└── theme/                  # UI themes
    ├── app_theme.dart
    ├── theme_provider.dart
    └── theme_selection_page.dart
```

## 🔐 Firebase Collections

### Grounds Collection
```json
{
  "id": "string",
  "name": "string",
  "description": "string",
  "imageUrl": "string",
  "pricePerHour": "number",
  "location": "string",
  "latitude": "number",
  "longitude": "number",
  "amenities": ["array"],
  "isAvailable": "boolean",
  "rating": "number",
  "reviewCount": "number"
}
```

### Bookings Collection
```json
{
  "id": "string",
  "userId": "string",
  "groundId": "string",
  "groundName": "string",
  "date": "timestamp",
  "startTime": "string",
  "endTime": "string",
  "totalPrice": "number",
  "status": "string",
  "createdAt": "timestamp",
  "notes": "string"
}
```

### Payment Methods Collection
```json
{
  "id": "string",
  "userId": "string",
  "type": "string",
  "name": "string",
  "cardNumber": "string",
  "cardType": "string",
  "expiryDate": "string",
  "cvv": "string",
  "isDefault": "boolean",
  "createdAt": "timestamp"
}
```

## 🎨 Themes

The app supports multiple themes:
- **Light Theme**: Default light appearance
- **Dark Theme**: Dark mode for better visibility
- **Blue Theme**: Blue color scheme
- **Orange Theme**: Orange color scheme
- **Purple Theme**: Purple color scheme

## 🔄 Booking Flow

1. **Browse Grounds**: User browses available futsal grounds
2. **Select Ground**: User selects a ground and views details
3. **Choose Time**: User selects date and time slot
4. **Confirm Booking**: User reviews booking details
5. **Payment**: User selects payment method and processes payment
6. **Confirmation**: Booking is confirmed and added to user's bookings

## 💳 Payment Methods

Supported payment methods:
- **Credit/Debit Cards**: Visa, Mastercard, American Express
- **PayPal**: PayPal account integration
- **Bank Transfer**: Direct bank transfer
- **Cash Payment**: Pay at venue

## 🗺️ Map Features

- **Interactive Map**: Google Maps integration
- **Ground Locations**: All grounds displayed on map
- **Location Services**: User's current location
- **Navigation**: Directions to selected ground

## 📊 User Statistics

The profile page displays:
- Total bookings
- Confirmed bookings
- Pending bookings
- Total amount spent

## 🔧 Configuration

### Environment Variables
Create a `.env` file in the root directory:
```
GOOGLE_MAPS_API_KEY=your_google_maps_api_key
FIREBASE_PROJECT_ID=your_firebase_project_id
```

### Firebase Rules
Set up Firestore security rules:
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /bookings/{bookingId} {
      allow read, write: if request.auth != null && request.auth.uid == resource.data.userId;
    }
    match /payment_methods/{methodId} {
      allow read, write: if request.auth != null && request.auth.uid == resource.data.userId;
    }
    match /grounds/{groundId} {
      allow read: if true;
      allow write: if request.auth != null && request.auth.token.admin == true;
    }
  }
}
```

## 🚀 Deployment

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation

## 🔮 Future Enhancements

- [ ] Push notifications
- [ ] Real-time chat support
- [ ] Social media integration
- [ ] Advanced analytics
- [ ] Multi-language support
- [ ] Offline mode
- [ ] Advanced booking features
- [ ] Integration with external payment gateways

---

**Made with ❤️ using Flutter**

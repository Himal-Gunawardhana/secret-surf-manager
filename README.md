# Secret Surf Operations Manager

A comprehensive multi-level management system for Secret Surf operations, built with Flutter and Firebase Firestore.

## Features

### 🔐 Role-Based Access Control (4 Levels)

1. **User Level**
   - Submit suggestions, concerns, and requests
   - View own submissions and their status
   - Add comments to requests
   - Track request progress

2. **Manager Level**
   - All User level permissions
   - Approve/reject limited requests
   - Submit suggestions to higher levels
   - Review team submissions

3. **Chief Level**
   - All Manager level permissions
   - Review and resolve complex issues
   - Make business risk decisions
   - Escalate critical issues to Directors (with justification)
   - 1 week deadline to research and provide optimal solutions
   - Full request management capabilities

4. **Director Level**
   - View all operations and decisions
   - Approve/reject escalated requests
   - Monitor business performance analytics
   - 3-day response deadline for escalated items
   - Dashboard with comprehensive insights

### 📊 Key Capabilities

- **Request Management**: Create, track, and manage operational requests with multiple types and priorities
- **Time Management**: Automatic due dates (3 days for Directors, 1 week for Chiefs) with overdue alerts
- **Analytics & Visualization**: Real-time charts, status distribution, and performance metrics
- **Notifications**: Due date reminders, status updates, and engagement alerts (framework ready)

## Firebase Setup

### 1. Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project" → Enter `secret-surf-manager`
3. Enable Google Analytics (optional)

### 2. Enable Services

- **Authentication**: Enable Email/Password
- **Firestore**: Create database in test mode
- **Cloud Messaging**: Optional for push notifications

### 3. Configure App

Replace placeholders in `lib/main.dart`:

```dart
await Firebase.initializeApp(
  options: const FirebaseOptions(
    apiKey: 'YOUR_API_KEY',
    appId: 'YOUR_APP_ID',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'YOUR_PROJECT_ID',
    storageBucket: 'YOUR_STORAGE_BUCKET',
  ),
);
```

Get these values from: Firebase Console → Project Settings → Your apps

### 4. Firestore Security Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    function isSignedIn() {
      return request.auth != null;
    }
    
    match /users/{userId} {
      allow read: if isSignedIn();
      allow create: if isSignedIn();
      allow update: if isSignedIn() && request.auth.uid == userId;
    }
    
    match /requests/{requestId} {
      allow read: if isSignedIn();
      allow create: if isSignedIn();
      allow update: if isSignedIn();
    }
    
    match /notifications/{notificationId} {
      allow read, update: if isSignedIn() && resource.data.userId == request.auth.uid;
      allow create: if isSignedIn();
    }
  }
}
```

## Installation

```bash
# Install dependencies
flutter pub get

# Run on Chrome
flutter run -d chrome

# Or select your device
flutter devices
flutter run -d <device_id>
```

## Request Workflow

```
User → Manager (minor approvals) → Chief (1 week) → Director (3 days) → Closed
```

## Project Structure

```
lib/
├── models/       # User, Request, Notification models
├── services/     # Firebase services (Auth, Request, Notification)
├── providers/    # State management (Auth, Request)
└── screens/      # UI (Auth, Home, Requests, Analytics, Profile)
```

## Tech Stack

- Flutter 3.9.2+ with Material Design 3
- Firebase (Auth, Firestore, Messaging)
- Provider for state management
- FL Chart for analytics

## Troubleshooting

**Firebase errors**: Verify API keys and enable services
**Build issues**: Run `flutter clean && flutter pub get`

## Future Enhancements

- Push notifications
- File attachments
- Advanced analytics
- Mobile apps (iOS/Android)
- Export reports

---

**Built with Flutter & Firebase**


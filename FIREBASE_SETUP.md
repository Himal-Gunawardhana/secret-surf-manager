# Firebase Setup Guide for Secret Surf Manager

## Step-by-Step Firebase Configuration

### Part 1: Create Firebase Project

1. **Go to Firebase Console**
   - Visit: https://console.firebase.google.com/
   - Sign in with your Google account

2. **Create New Project**
   - Click "Add project" button
   - Enter project name: `secret-surf-manager`
   - Click "Continue"
   
3. **Google Analytics (Optional)**
   - Choose whether to enable Google Analytics
   - Click "Create project"
   - Wait for project creation to complete
   - Click "Continue"

### Part 2: Enable Authentication

1. **Navigate to Authentication**
   - In the left sidebar, click "Build" → "Authentication"
   - Click "Get started"

2. **Enable Email/Password**
   - Click on "Sign-in method" tab
   - Find "Email/Password" in the list
   - Click on it
   - Toggle "Enable" switch
   - Click "Save"

### Part 3: Setup Firestore Database

1. **Create Firestore Database**
   - In the left sidebar, click "Build" → "Firestore Database"
   - Click "Create database"

2. **Choose Starting Mode**
   - Select "Start in test mode" (for development)
   - Click "Next"
   
   **Note**: For production, use production mode with proper security rules

3. **Select Location**
   - Choose your preferred Cloud Firestore location
   - Click "Enable"
   - Wait for database creation

4. **Update Security Rules** (Important!)
   - Click on "Rules" tab
   - Replace the content with:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Helper functions
    function isSignedIn() {
      return request.auth != null;
    }
    
    function getUserData() {
      return get(/databases/$(database)/documents/users/$(request.auth.uid)).data;
    }
    
    function getUserRole() {
      return getUserData().role;
    }
    
    function isUser() {
      return getUserRole() == 'UserRole.user';
    }
    
    function isManager() {
      return getUserRole() == 'UserRole.manager';
    }
    
    function isChief() {
      return getUserRole() == 'UserRole.chief';
    }
    
    function isDirector() {
      return getUserRole() == 'UserRole.director';
    }
    
    function canManageRequests() {
      return isManager() || isChief() || isDirector();
    }
    
    // Users collection
    match /users/{userId} {
      allow read: if isSignedIn();
      allow create: if isSignedIn();
      allow update: if isSignedIn() && request.auth.uid == userId;
      allow delete: if false; // No deletions allowed
    }
    
    // Requests collection
    match /requests/{requestId} {
      allow read: if isSignedIn();
      allow create: if isSignedIn();
      allow update: if isSignedIn() && canManageRequests();
      allow delete: if false; // No deletions allowed
    }
    
    // Notifications collection
    match /notifications/{notificationId} {
      allow read: if isSignedIn() && resource.data.userId == request.auth.uid;
      allow create: if isSignedIn();
      allow update: if isSignedIn() && resource.data.userId == request.auth.uid;
      allow delete: if isSignedIn() && resource.data.userId == request.auth.uid;
    }
  }
}
```

   - Click "Publish"

### Part 4: Create Firestore Indexes

1. **Navigate to Indexes**
   - Click on "Indexes" tab in Firestore

2. **Create Composite Indexes**
- Click "Create Index" and add each of these (use unique index labels below to avoid confusion):

    **Index: requests_status (Requests by Status)**
    - Collection ID: `requests`
    - Fields:
        - `status` — Ascending
        - `createdAt` — Descending
    - Query scope: Collection
    - Click "Create"

    **Index: requests_user (Requests by User)**
    - Collection ID: `requests`
    - Fields:
        - `submittedBy` — Ascending
        - `createdAt` — Descending
    - Query scope: Collection
    - Click "Create"

    **Index: notifications_user (Notifications by User)**
    - Collection ID: `notifications`
    - Fields:
        - `userId` — Ascending
        - `createdAt` — Descending
    - Query scope: Collection
    - Click "Create"

    **Index: notifications_unread (Unread Notifications)**
    - Collection ID: `notifications`
    - Fields:
        - `userId` — Ascending
        - `isRead` — Ascending
    - Query scope: Collection
    - Click "Create"

- Note: If Firebase reports "index already exists," either skip creating that index or remove the existing one from the Indexes list before recreating. If you need to index across identically named subcollections under different documents, choose "Collection group" instead of "Collection."

### Part 5: Get Firebase Configuration

1. **Add Web App**
   - Click on the gear icon (⚙️) next to "Project Overview"
   - Click "Project settings"
   - Scroll down to "Your apps"
   - Click the Web icon `</>`
   - Enter app nickname: `Secret Surf Manager Web`
   - Click "Register app"

2. **Copy Configuration**
   - You'll see a configuration object like this:

```javascript
const firebaseConfig = {
  apiKey: "AIza...",
  authDomain: "secret-surf-manager.firebaseapp.com",
  projectId: "secret-surf-manager",
  storageBucket: "secret-surf-manager.appspot.com",
  messagingSenderId: "123456789",
  appId: "1:123456789:web:abcdef"
};
```

3. **Update Your Flutter App**
   - Open `lib/main.dart`
   - Find the `Firebase.initializeApp` section
   - Replace the placeholders:

```dart
await Firebase.initializeApp(
  options: const FirebaseOptions(
    apiKey: 'AIza...',  // Copy from firebaseConfig
    appId: '1:123456789:web:abcdef',  // Copy from firebaseConfig
    messagingSenderId: '123456789',  // Copy from firebaseConfig
    projectId: 'secret-surf-manager',  // Copy from firebaseConfig
    storageBucket: 'secret-surf-manager.appspot.com',  // Copy from firebaseConfig
  ),
);
```

### Part 6: Enable Cloud Messaging (Optional - for notifications)

1. **Navigate to Cloud Messaging**
   - In the left sidebar, click "Build" → "Cloud Messaging"
   
2. **Enable API**
   - Follow the prompts to enable Cloud Messaging API
   - This is required for push notifications

### Part 7: Test Your Setup

1. **Run the App**
   ```bash
   flutter run -d chrome
   ```

2. **Test Registration**
   - Click "Register"
   - Create a test user
   - Try logging in

3. **Test Firestore Connection**
   - Create a request
   - Check Firebase Console → Firestore Database
   - You should see collections: `users`, `requests`

## Troubleshooting

### Error: "Firebase: Error (auth/operation-not-allowed)"
- Solution: Make sure Email/Password authentication is enabled

### Error: "Missing or insufficient permissions"
- Solution: Update Firestore security rules (see Part 3, step 4)

### Error: "Index not found"
- Solution: Create the required composite indexes (see Part 4)

### Can't see data in Firestore
- Solution: Check browser console for errors
- Verify Firebase configuration in `main.dart`

## Security Best Practices

1. **For Production:**
   - Never commit Firebase config to public repositories
   - Use environment variables for sensitive data
   - Enable Firebase App Check
   - Review and tighten security rules

2. **Recommended Changes for Production:**
   - Change Firestore from "Test mode" to "Production mode"
   - Add rate limiting
   - Enable Firebase App Check
   - Set up backup and recovery

3. **User Management:**
   - Implement email verification
   - Add password reset functionality
   - Enable multi-factor authentication

## Next Steps

After Firebase setup is complete:

1. **Create Test Users**
   - Create one user for each role (User, Manager, Chief, Director)
   - Use the registration screen

2. **Test Workflows**
   - Submit requests as User
   - Approve/reject as Manager
   - Escalate as Chief
   - Review as Director

3. **Monitor Usage**
   - Check Firebase Console → Analytics
   - Review Firestore usage
   - Monitor Authentication logs

## Cost Considerations

Firebase Free Tier (Spark Plan) includes:
- Authentication: Unlimited users
- Firestore: 50K reads/day, 20K writes/day, 1 GB storage
- Cloud Messaging: Unlimited

For production with more traffic, consider Blaze Plan (pay-as-you-go).

## Support Resources

- Firebase Documentation: https://firebase.google.com/docs
- Flutter Fire: https://firebase.flutter.dev/
- Firebase Console: https://console.firebase.google.com/

---

**Setup complete! Your Secret Surf Manager is now connected to Firebase.**

# 🚀 Quick Start Checklist

## Before You Run the App

### ⚠️ CRITICAL: Firebase Configuration Required

The app **will not work** until you configure Firebase. Follow these steps:

---

## Step 1: Setup Firebase (15 minutes)

### Option A: Automated (Recommended)
```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase
flutterfire configure
```
This will automatically update your `lib/main.dart` with the correct configuration.

### Option B: Manual
1. Open **FIREBASE_SETUP.md**
2. Follow all steps in order
3. Get your Firebase config values
4. Update `lib/main.dart` line 16-22

**Current placeholder values (MUST REPLACE):**
```dart
apiKey: 'YOUR_API_KEY',
appId: 'YOUR_APP_ID',
messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
projectId: 'YOUR_PROJECT_ID',
storageBucket: 'YOUR_STORAGE_BUCKET',
```

---

## Step 2: Run the App

```bash
# Make sure dependencies are installed
flutter pub get

# Run on Chrome (recommended for testing)
flutter run -d chrome
```

---

## Step 3: Create Test Accounts

Create one account for each role to test the complete workflow:

### Test Account 1: User
- Email: `user@secretsurf.com`
- Password: `test123`
- Role: **User**
- Name: `Test User`

### Test Account 2: Manager  
- Email: `manager@secretsurf.com`
- Password: `test123`
- Role: **Manager**
- Name: `Test Manager`

### Test Account 3: Chief
- Email: `chief@secretsurf.com`
- Password: `test123`
- Role: **Chief**
- Name: `Test Chief`

### Test Account 4: Director
- Email: `director@secretsurf.com`
- Password: `test123`
- Role: **Director**
- Name: `Test Director`

---

## Step 4: Test the Workflow

### A. As User
1. Login with user account
2. Click "New Request"
3. Create a request:
   - Title: "Test Request - Supplier Approval"
   - Description: "Need approval for new supplier contract"
   - Type: Decision Required
   - Priority: High
4. Submit and note the request ID

### B. As Manager
1. Logout and login as manager
2. Find the test request in list
3. Click on it to open details
4. Click three-dot menu → "Approve"
5. Add note: "Approved for budget under $10k"

### C. As Chief
1. Logout and login as chief
2. Create a complex request
3. Test escalation:
   - Click three-dot menu
   - Select "Escalate to Director"
   - Reason: "Budget exceeds my authority - requires director approval"

### D. As Director
1. Logout and login as director
2. View escalated request
3. Click three-dot menu → "Approve" or "Reject"
4. Check analytics dashboard

---

## Step 5: Verify Features

### Checklist
- [ ] Can register new users with all 4 roles
- [ ] Can login and logout
- [ ] Can create requests with different types and priorities
- [ ] Can search and filter requests
- [ ] Can view request details and history
- [ ] Can add comments to requests
- [ ] Manager can approve/reject requests
- [ ] Chief can escalate requests with reasons
- [ ] Director can approve/reject escalations
- [ ] Analytics shows correct statistics
- [ ] Profile shows user information
- [ ] Overdue requests show warning badge
- [ ] Real-time updates work (open same request in 2 browsers)

---

## Troubleshooting

### "Firebase: Error (auth/operation-not-allowed)"
✅ **Fix**: Enable Email/Password in Firebase Console → Authentication → Sign-in method

### "Missing or insufficient permissions"
✅ **Fix**: Update Firestore security rules (see FIREBASE_SETUP.md)

### "The getter 'xxxx' isn't defined"
✅ **Fix**: Run `flutter pub get` again

### App shows white screen
✅ **Fix**: Check browser console for Firebase config errors

### Can't see requests
✅ **Fix**: 
1. Create a request first
2. Check Firebase Console → Firestore to verify data is there
3. Check browser console for errors

---

## Files You Need to Know

| File | Purpose | When to Edit |
|------|---------|--------------|
| `lib/main.dart` | Firebase config | **After creating Firebase project** |
| `FIREBASE_SETUP.md` | Setup guide | **Before running app** |
| `USER_GUIDE.md` | How to use | **For end users** |
| `PROJECT_SUMMARY.md` | Complete overview | **For developers** |

---

## Development Tips

### Hot Reload
While the app is running:
- Press `r` in terminal for hot reload
- Press `R` for hot restart
- Press `q` to quit

### Debug Mode
```bash
# Run with verbose logging
flutter run -d chrome --verbose

# Check for issues
flutter doctor
```

### VS Code
- Install Flutter extension
- Use breakpoints for debugging
- View widget tree with DevTools

---

## Production Checklist

Before deploying to production:

- [ ] Replace all Firebase config values
- [ ] Update Firestore security rules to production mode
- [ ] Enable Firebase App Check
- [ ] Set up proper backup procedures
- [ ] Configure user roles properly
- [ ] Test all workflows thoroughly
- [ ] Set up monitoring and alerts
- [ ] Document admin procedures
- [ ] Train users on the system
- [ ] Have rollback plan ready

---

## Support Resources

### Documentation
- `README.md` - Overview and installation
- `FIREBASE_SETUP.md` - Complete Firebase setup
- `USER_GUIDE.md` - End-user instructions
- `PROJECT_SUMMARY.md` - Technical details

### External Resources
- [Flutter Documentation](https://docs.flutter.dev/)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Flutter Fire](https://firebase.flutter.dev/)

---

## Success Indicators

You'll know everything is working when:

✅ You can register and login  
✅ You can create requests  
✅ Requests appear in the list immediately  
✅ You can see analytics with pie charts  
✅ Different roles see appropriate actions  
✅ Comments appear instantly after posting  
✅ Status updates reflect in real-time  

---

## What's Next?

After successful setup:

1. **Customize** - Add your company branding
2. **Extend** - Add features from USER_GUIDE.md "Future Enhancements"
3. **Deploy** - Follow Firebase Hosting or your platform's guide
4. **Monitor** - Use Firebase Analytics to track usage
5. **Iterate** - Gather feedback and improve

---

## Need Help?

1. Check the documentation files
2. Review code comments
3. Check Firebase Console for data/errors
4. Use browser DevTools console
5. Run `flutter doctor` for environment issues

---

**Ready to go? Start with FIREBASE_SETUP.md!** 🎯

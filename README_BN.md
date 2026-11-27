# Mediguide — Flutter Project

**Mediguide** হলো Doctor Appointment & Clinic Finder-এর একটি Flutter starter/demo project। একই codebase থেকে Android, Chrome Web এবং iOS build করা যাবে।

## বর্তমানে যা কাজ করে
- Patient / Doctor-Clinic / Super Admin / Government role নির্বাচন
- Demo login (নাম ও ইমেইল দিয়ে)
- Patient dashboard-এ doctor search ও specialty filter
- Sample doctor/clinic profile
- Time slot নির্বাচন করে appointment demo booking
- Appointment ডিভাইসে সংরক্ষণ (`shared_preferences`)
- Doctor/Admin/Government-এর প্রাথমিক dashboard UI
- Responsive Flutter layout; Android, Web ও iOS target

## গুরুত্বপূর্ণ সীমাবদ্ধতা
এটি একটি **চালানো যায় এমন UI + local demo prototype**; production healthcare system নয়। Sample doctor data কাল্পনিক। এখনো Firebase Authentication/Firestore, real BMDC verification, Google Maps, push notification, payment, live doctor availability, secure role authorization বা Government integration যুক্ত করা হয়নি। Appointment এই ডিভাইসেই থাকে, অন্য ডিভাইসে sync হয় না। বাস্তব রোগীর তথ্য এখানে ব্যবহার করবেন না।

## Android Studio-তে চালানোর নিয়ম (Windows)
1. Flutter SDK এবং Android Studio install করুন; Android Studio-তে Flutter ও Dart plugins enable করুন।
2. ZIP extract করুন।
3. Android Studio → **Open** → extracted `Mediguide` folder নির্বাচন করুন (যে folder-এ `pubspec.yaml` আছে)।
4. Terminal খুলে চালান:
   ```bash
   flutter doctor
   flutter pub get
   flutter run
   ```
5. Android emulator চালু করুন অথবা USB debugging enable করা Android phone connect করুন।

## Chrome Web-এ চালানো
```bash
flutter config --enable-web
flutter devices
flutter run -d chrome
```
Release web build:
```bash
flutter build web
```
Build output হবে `build/web/` folder-এ।

## iOS
iOS build/run করতে **macOS + Xcode** প্রয়োজন। Windows/Android Studio দিয়ে সরাসরি iOS app compile করা যায় না। Mac-এ:
```bash
flutter pub get
flutter run -d ios
# অথবা
flutter build ios
```
Apple signing / provisioning profile লাগতে পারে।

## Firebase backend যুক্ত করার পরবর্তী ধাপ
এই starter project ইচ্ছাকৃতভাবে Firebase config ছাড়া চালু হয়। Firebase যুক্ত করতে:
1. Firebase Console-এ `Mediguide` নামে project তৈরি করুন।
2. FlutterFire CLI install/configure করুন:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
3. `firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_storage`, `firebase_messaging` packages যোগ করুন।
4. `main.dart`-এ `Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)` যুক্ত করুন এবং `firebase_options.dart` generate করুন।
5. Firestore security rules-এ role-based access enforce করুন। শুধু UI-তে role লুকানো নিরাপত্তা নয়।
6. Doctor BMDC verification, appointment conflict prevention, audit log, consent, privacy policy ও data retention server-side implement করুন।

প্রস্তাবিত Firestore collections:
`users`, `patients`, `doctors`, `clinics`, `appointments`, `schedules`, `chamber_locations`, `specialties`, `serials`, `reviews`, `notifications`, `bmdc_verifications`, `government_reports`, `audit_logs`.

## Project structure
```text
Mediguide/
├── lib/main.dart
├── android/   (Flutter create করার নির্দেশ)
├── ios/       (Flutter create করার নির্দেশ)
├── web/       (Flutter create করার নির্দেশ)
├── pubspec.yaml
└── README_BN.md
```

যদি আপনার Flutter SDK version বা Android Studio setup-এ error আসে, error message এবং `flutter doctor -v` output দিন।

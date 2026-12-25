# Greenfield Public School — Flutter App

An offline-ready, responsive Material 3 Flutter school app featuring a live **Student / Parent / Teacher** role switcher.

## Features
- **Dashboard**: Role-specific overview with greeting, live metrics, quick access, next classes, pending homework, upcoming event highlight, and pinned notices.
- **Attendance**: Attendance ring chart, December 2026 calendar, subject breakdown, absence notes, and interactive teacher roll-call register (Present / Late / Absent).
- **Timetable**: Mon–Sat class schedule with period timeline and recess breaks.
- **Homework**: Filterable assignments, submission detail sheet, and teacher assignment creation.
- **Grades**: Term 1 / Term 2 toggle, score vs. class-average bar chart, and expandable subject report cards with teacher remarks.
- **Events**: Category-filtered school calendar with RSVP toggles.
- **Fees**: Annual summary, demo payment flow, and itemized digital receipts.
- **Notices**: Pinned & categorized school announcements with unread tracking and teacher post composer.

## Android APK Compatibility
- **Package ID**: `com.greenfield.school_app`
- **Version**: `1.0.0` (`versionCode: 1`)
- **Minimum Android**: Android 7.0 (API 24) — supports **Android 10 (API 29)** and newer
- **Target SDK**: API 36 (Android 16)
- **Signing**: Debug-signed release build for easy direct testing/sideloading

### Download & Install on Android 10
- **Direct APK Download**: [greenfield-school-v1.0.0.apk](https://github.com/kbulbul026-coder/greenfield-school-app/raw/v1.0.0/apk/greenfield-school-v1.0.0.apk) (49.9 MB)

1. Tap the download link above to save `greenfield-school-v1.0.0.apk` on your Android 10 phone.
2. Open the downloaded file.
3. If prompted, enable **Install unknown apps** for your browser/file manager.
4. Tap **Install**.

## Run from Source
```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

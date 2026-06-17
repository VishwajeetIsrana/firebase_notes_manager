# Notes

A modern Flutter application for managing personal notes with Firebase Authentication, Cloud Firestore, rich text editing, and Google Fonts.

## Features

- Email/Password authentication via Firebase Auth
- Create, view, edit, and delete notes
- Rich text formatting (bold, italic, underline, strikethrough)
- Real-time notes sync with Cloud Firestore
- Search through notes
- Google Fonts integration (Roboto Slab + Poppins)
- Modern UI with custom app icon

## Architecture

### Clean Architecture

**Domain Layer** (`lib/domain/`) — Entities, repository interfaces, use cases
**Data Layer** (`lib/data/`) — Firebase data sources, models, repository implementations
**Presentation Layer** (`lib/presentation/`) — Riverpod providers, screens, widgets

### State Management (Riverpod)

- `authStateProvider` — Firebase Auth state stream
- `notesStreamProvider` — Real-time Firestore notes stream

## Setup

### Prerequisites

- Flutter 3.x SDK
- Firebase project (Auth + Firestore enabled)

### Firebase

1. Create a Firebase project
2. Enable **Email/Password** authentication
3. Create a **Cloud Firestore** database
4. Place `google-services.json` in `android/app/`
5. Place `GoogleService-Info.plist` in `ios/Runner/`

### Run

```bash
flutter pub get
flutter run
```

### Build Release APK

```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

Build uses R8 shrinking and resource optimization by default.

## Dependencies

| Package | Purpose |
|---------|---------|
| firebase_core | Firebase initialization |
| firebase_auth | Authentication |
| cloud_firestore | Firestore database |
| flutter_riverpod | State management |
| google_fonts | Font rendering |
| flutter_launcher_icons | App icon generation |
| uuid | Note ID generation |
| intl | Date formatting |

## Project Structure

```
lib/
├── main.dart
├── core/
│   ├── constants/
│   ├── routing/
│   ├── theme/
│   └── utils/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
└── presentation/
    ├── common/
    ├── providers/
    └── screens/
        ├── auth/
        ├── dashboard/
        │   └── widgets/
        └── notes/
```

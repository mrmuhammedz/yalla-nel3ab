# Yalla Nel3ab

Yalla Nel3ab is a Flutter application for discovering sports fields and helping players and field owners manage the field-booking experience. The current codebase contains the player-facing app foundation, Firebase authentication, profile management, and a prototype field discovery flow.

> **Project status:** Authentication and several player screens are connected to Firebase. Field listings, filters, booking slots, and owner contact details are currently prototype data or UI. Booking, image upload, push notifications, and owner field-management flows are not yet connected to a production backend.

## What the app is designed to do

- Let players browse sports fields by sport and search by field name, area, or sport.
- Let field owners register and choose an owner account type.
- Let signed-in users view and update account information.
- Provide field details, favorites, availability, and booking as the player experience grows.

The app supports two account roles: `player` and `owner`. At present, the implemented main navigation and field discovery experience are player-focused. The owner main experience is a placeholder.

## Current capabilities

| Area | Current implementation |
| --- | --- |
| Onboarding | Three introduction pages shown on first launch; completion is stored with `shared_preferences`. |
| Authentication | Firebase email/password registration and login, Google sign-in, password reset, and session restoration. |
| Account roles | Player or field-owner choice, stored on the Firestore user document. |
| Profile | Read and update name and phone; email change verification; password update for email/password accounts; logout confirmation. |
| Player home | Bottom navigation for Home, Bookings, Favorites, and Profile; Home search and sport selection. |
| Field details | Collapsing hero image, favorite state, location/map placeholder, facilities, sample time slots, owner contact panel, and booking button UI. |
| Favorites | In-memory favorites shared between Home, Field Details, and Favorites while the app process is running. |
| Filters | Filter sheet UI is present; its controls do not yet filter the field list. |

## Technology

- **Flutter / Dart** for Android and iOS clients.
- **Provider** for user/authentication state.
- **Firebase Authentication** for account creation, login, password reset, Google sign-in, and session persistence.
- **Cloud Firestore** for user profile documents.
- **SharedPreferences** for the first-launch onboarding flag.
- **flutter_svg** and local `assets/` for icons and images.

Supabase Storage, Firebase Storage, Cloud Messaging/FCM, and a production booking backend are not currently integrated in the application code. Configure Firebase security rules before production use; rules are not included in this repository.

## Repository structure

```text
lib/
  data/                  Prototype field data
  models/                User, field, sport, and onboarding models
  providers/             Provider state, including UserProvider
  services/              Firebase authentication and SharedPreferences services
  ui/
    screens/
      onboarding/        First-launch onboarding
      auth/              Auth gate, account type, login, sign-up, password reset
      main/              Player shell and Home, Favorites, Profile screens
    utils/               App routes, assets, colors, theme, and typography
    widgets/             Shared UI components and field/filter widgets
assets/
  icons/                 SVG icons
  images/                Logos, Google mark, and onboarding illustrations
android/                 Android application and Firebase configuration
ios/                     iOS Runner project
```

## Startup and sign-in flow

1. `main()` initializes Flutter, Firebase, and `SharedPrefsService`.
2. `MyApp` shows onboarding when the `isFirstTime` preference is true. Tapping **Get started** stores `false` and opens `AuthGate`.
3. `UserProvider.restoreSession()` restores the Firebase user and reads their profile from Firestore.
4. `AuthGate` routes to Login when signed out, account-type completion when the role is missing, and the player main screen when a player is signed in.
5. Authentication operations live in `AuthService`; `UserProvider` exposes their loading, error, and auth state to the UI.

## Firestore user document

User profiles are stored at `users/{uid}`. The `UserDm` model currently reads and writes these fields:

| Field | Type | Description |
| --- | --- | --- |
| `id` | string | Firebase Authentication user ID |
| `name` | string | Display name |
| `email` | string | Account email |
| `phone` | string or null | Phone number |
| `photoUrl` | string or null | Profile photo URL; no upload flow is currently implemented |
| `role` | string or null | `player`, `owner`, or null until account setup is completed |

Field records and booking requests are not currently read from Firestore. `MockFields` provides the sample fields shown in the UI.

## Run the app

Install Flutter and the Android or iOS platform toolchain required by your machine, then run:

```bash
flutter pub get
flutter run
```

The project declares Dart SDK constraint `^3.14.0` in `pubspec.yaml`. Use a Flutter SDK whose bundled Dart SDK satisfies that constraint.

## Firebase setup

1. Create or select the Firebase project for the app.
2. Enable **Email/Password** and **Google** providers in Firebase Authentication.
3. Enable Cloud Firestore and configure production security rules for `users/{uid}`.
4. Register each target platform in Firebase. Android currently uses `android/app/google-services.json`; iOS needs `ios/Runner/GoogleService-Info.plist` from the same Firebase project.
5. Regenerate FlutterFire options when platform registrations change, then run `flutter pub get`.
6. For Google sign-in, configure the platform OAuth clients and Android signing SHA fingerprints in Firebase/Google Cloud.

Do not commit service-account credentials or other server secrets. Client Firebase configuration is not a substitute for Firestore security rules.

## App assets and design system

- `AppImages` and `AppIcons` in `lib/ui/utils/app_assets.dart` centralize asset paths.
- Colors are defined in `lib/ui/utils/app_colors.dart`; the visual system uses a dark green-black background, lime primary accent, and light neutral text.
- Shared layout and controls live in `lib/ui/widgets/` and are reused across the screens.
- Add new asset directories to the `flutter.assets` list in `pubspec.yaml` when the app loads them at runtime.

## Screenshots and project guide

Application screenshots and the detailed Word guide will be kept under `docs/`. Once the screen captures are supplied, place them in `docs/screenshots/` and update the screen gallery in the project documentation.

## Next implementation milestones

1. Replace `MockFields` with Firestore-backed field listings and a defined field schema.
2. Connect the filter sheet to real filter state and results.
3. Persist favorites per user.
4. Design the booking and availability data model and implement booking requests.
5. Build the field-owner dashboard and field create/edit flow.
6. Add image upload with a secured object-storage bucket and per-user/owner policies.
7. Add push notifications only after booking and notification event flows are defined.
8. Add automated tests for authentication, session routing, and field filtering.

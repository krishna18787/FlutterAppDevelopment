# Aster Flutter App

Production-oriented Flutter application scaffold with:
- `dev`, `qa`, and `prod` environments
- Android product flavors and iOS schemes
- clean feature-first structure
- global design system and typography
- English and Hindi localization
- shared utilities for logging, toast, storage, network, loading, formatting, and error handling

## Tech Stack

- Flutter `3.41.5+`
- Dart `3.11.3+`
- Material 3
- `shared_preferences`
- `connectivity_plus`
- `intl`
- `google_fonts`

## Project Structure

```text
lib/
  main.dart
  main_dev.dart
  main_qa.dart
  main_prod.dart
  src/
    app/
    bootstrap/
    core/
      config/
      design_system/
      error/
      formatters/
      navigation/
      result/
      services/
      utils/
    features/
      auth/
      home/
      onboarding/
      splash/
    l10n/
    shared/
```

## Implemented Features

- Splash screen
- Onboarding flow
- Login screen
- Home shell with bottom navigation:
  - Home
  - Profile
  - Settings
- Global design tokens and typography
- Environment-based bootstrapping
- Android and iOS flavor setup
- English and Hindi localization
- Persisted locale switching from Settings
- Logger and toast utilities
- Local storage wrapper
- Network status utility
- Loading overlay helper
- Result/failure model
- API error mapper
- Date formatting utilities

## Prerequisites

- Flutter SDK installed
- Xcode and CocoaPods for iOS
- Android Studio or Android SDK for Android

Validate your machine:

```bash
flutter doctor -v
```

Install project packages:

```bash
flutter pub get
```

Generate localization files if needed:

```bash
flutter gen-l10n
```

## Environment Strategy

The app supports three environments:

- `dev`
- `qa`
- `prod`

Each environment has:
- a dedicated Dart entrypoint
- Android flavor mapping
- iOS scheme/configuration mapping
- independent app name / bundle suffix support

Entrypoints:
- [lib/main_dev.dart](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/main_dev.dart)
- [lib/main_qa.dart](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/main_qa.dart)
- [lib/main_prod.dart](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/main_prod.dart)

Environment configuration lives in:
- [app_environment.dart](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/src/core/config/environment/app_environment.dart)

Typical values to maintain there:
- API base URL
- app environment label
- debug banner visibility
- feature flags

## Run From Terminal

Run `dev`:

```bash
flutter run --flavor dev -t lib/main_dev.dart
```

Run `qa`:

```bash
flutter run --flavor qa -t lib/main_qa.dart
```

Run `prod`:

```bash
flutter run --flavor prod -t lib/main_prod.dart
```

## Build Commands

Android APK:

```bash
flutter build apk --flavor dev -t lib/main_dev.dart
flutter build apk --flavor qa -t lib/main_qa.dart
flutter build apk --flavor prod -t lib/main_prod.dart
```

Android App Bundle:

```bash
flutter build appbundle --flavor prod -t lib/main_prod.dart
```

iOS:

```bash
flutter build ios --flavor dev -t lib/main_dev.dart
flutter build ios --flavor qa -t lib/main_qa.dart
flutter build ios --flavor prod -t lib/main_prod.dart
```

## Run From Android Studio

Create one Flutter run configuration per environment.

For each configuration, set:
- `Dart entrypoint`
- `Build flavor`

Recommended mapping:

1. `Aster Dev`
   - entrypoint: `lib/main_dev.dart`
   - flavor: `dev`
2. `Aster QA`
   - entrypoint: `lib/main_qa.dart`
   - flavor: `qa`
3. `Aster Prod`
   - entrypoint: `lib/main_prod.dart`
   - flavor: `prod`

If `Build flavor` is not visible in your Android Studio version, add:

```bash
--flavor dev
```

or:

```bash
--flavor qa
```

or:

```bash
--flavor prod
```

inside `Additional run args`.

## Debugging

### View Logs

Use the shared logger utility:
- [app_logger.dart](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/src/core/utils/app_logger.dart)

Example:

```dart
AppLogger.info('Login tapped');
AppLogger.error('Login failed', error: error, stackTrace: stackTrace);
```

Where to see logs:
- Android Studio `Logcat`
- Xcode console
- terminal output from `flutter run`

### Show Toast / Snackbar

Use:
- [app_toast.dart](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/src/core/utils/app_toast.dart)
- [build_context_x.dart](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/src/shared/extensions/build_context_x.dart)

Example:

```dart
context.showToast('Saved successfully');
```

### Show Loading Overlay

Use:
- [loading_overlay.dart](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/src/core/services/loading_overlay.dart)

Example:

```dart
await LoadingOverlay.during(
  context,
  Future.delayed(const Duration(seconds: 2)),
);
```

## Localization

Supported languages:
- English
- Hindi

Localization files:
- [app_en.arb](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/src/l10n/app_en.arb)
- [app_hi.arb](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/src/l10n/app_hi.arb)

Generated output:
- [app_localizations.dart](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/src/l10n/generated/app_localizations.dart)

Language can be changed from the Settings tab. The selected locale is persisted in local storage.

## Storage

Local storage wrapper:
- [local_storage_service.dart](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/src/core/services/local_storage_service.dart)

Current stored values include:
- onboarding completion
- login state
- selected bottom tab
- selected locale

## Network Status

Connectivity utility:
- [network_status_service.dart](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/src/core/services/network_status_service.dart)

The Settings tab currently shows live online/offline state.

## Error Handling

Error and result models:
- [app_failure.dart](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/src/core/error/app_failure.dart)
- [api_error_mapper.dart](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/src/core/error/api_error_mapper.dart)
- [result.dart](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/lib/src/core/result/result.dart)

Use them to keep UI and service layers predictable.

## Global Assets

Recommended asset structure:

```text
assets/
  icons/
  images/
  illustrations/
  logos/
  fonts/
```

For in-app assets:
1. Place files under `assets/...`
2. Register them in [pubspec.yaml](/Users/krishnakumarverma/Documents/Flutter%20WorkSpace/my_app/pubspec.yaml)

Example:

```yaml
flutter:
  assets:
    - assets/icons/
    - assets/images/
```

For launcher icons:
- keep the source icon under `assets/icons/`
- generate Android/iOS launcher icons from that source

## Common Development Commands

Format:

```bash
dart format lib test
```

Analyze:

```bash
flutter analyze
```

Test:

```bash
flutter test
```

Clean and reinstall:

```bash
flutter clean
flutter pub get
```

## Notes For Team Development

- Do not hardcode environment secrets in Dart files
- Prefer `--dart-define` or native secure configuration for secrets
- Keep feature code inside `features/`
- Keep reusable code inside `core/` or `shared/`
- Add new user-facing strings to ARB files, not inline text
- Use the existing design tokens and typography instead of page-local styling

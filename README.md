# KidsGuard

Flutter Android app built from the supplied KidsGuard Dart screen. The original
source file is retained at the repository root and is also used as
`lib/main.dart`.

## Build

Install Flutter (stable) and the Android SDK, then run:

```sh
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

The release APK is written to
`build/app/outputs/flutter-apk/app-release.apk`. GitHub Actions runs the checks
and uploads that APK as the `kidsguard-release-apk` workflow artifact.

## Current app behavior

This APK preserves the supplied UI and demo interactions as-is. Pairing code,
parent PIN, device and location information, usage statistics, alerts, and
remote-action messages are hard-coded demonstration content. The app does not
connect devices, track real locations or usage, lock another phone, capture
screens, or access its camera or microphone.

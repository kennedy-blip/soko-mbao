# Getting Started

## Requirements

- **Flutter stable** (3.35+ recommended)
- **Dart SDK** bundled with Flutter
- **Android SDK** for APK builds

The Android and web runner folders are not committed. They are generated from Flutter's official templates by `scripts/bootstrap-platforms.sh`, which keeps platform-specific scaffolding aligned with the installed Flutter stable SDK.

## Run locally

```bash
bash scripts/bootstrap-platforms.sh
flutter pub get
flutter run -d chrome
# or, on a connected device / emulator
flutter run
```

`scripts/bootstrap-platforms.sh` runs:

```bash
flutter create --platforms=android,web --project-name=soko_mbao .
rm -f test/widget_test.dart
```

The generated sample widget test is removed because it targets the SDK's template app, not SokoMbao.

## Build web for Vercel

```bash
bash scripts/bootstrap-platforms.sh
flutter pub get
flutter build web --release --wasm
```

The output is written to `build/web`.

## Build Android APK

```bash
bash scripts/bootstrap-platforms.sh
flutter pub get
flutter build apk --release
```

APK output: `build/app/outputs/flutter-apk/app-release.apk`.

## Dependencies

Declared in `pubspec.yaml`:

| Dependency | Version | Purpose |
| --- | --- | --- |
| `shared_preferences` | `^2.5.3` | Local, offline-first persistence. |
| `url_launcher` | `^6.3.2` | Opening the APK download link. |
| `flutter_test` (dev) | SDK | Unit tests. |
| `flutter_lints` (dev) | `^5.0.0` | Lint rules via `analysis_options.yaml`. |

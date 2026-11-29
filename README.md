# SokoMbao

Timber-yard inventory, running-foot ledger, cut-list optimizer and dispatch book built with Flutter and Dart.

The Android and web runner folders are generated from Flutter's official templates by `scripts/bootstrap-platforms.sh`; this keeps platform-specific scaffolding aligned with the installed Flutter stable SDK.

## Documentation

Full documentation lives in the project wiki. The wiki source pages are kept in [`docs/wiki/`](docs/wiki/Home.md) (Home, Getting Started, Architecture, Timber Calculations, Data and Permissions, Deployment, Continuous Integration, Testing).

## Requirements

- Flutter stable (3.35+ recommended)
- Dart SDK bundled with Flutter
- Android SDK for APK builds

## Run locally

```bash
bash scripts/bootstrap-platforms.sh
flutter pub get
flutter run -d chrome
# or
flutter run
```

## Build web for Vercel

```bash
bash scripts/bootstrap-platforms.sh
flutter pub get
flutter build web --release --wasm
```

Deploy the repository to Vercel with **Framework Preset: Other**, Build Command `flutter build web --release --wasm`, and Output Directory `build/web`. The included `vercel.json` configures the same build and SPA fallback. Ensure the Vercel build image has Flutter installed; alternatively use the included GitHub Actions workflow to build and publish the web artifact.

## Build Android APK

```bash
bash scripts/bootstrap-platforms.sh
flutter pub get
flutter build apk --release
```

APK output: `build/app/outputs/flutter-apk/app-release.apk`.

The Settings screen downloads the APK from `https://github.com/kennedy-blip/soko-mbao/releases/download/android-latest/SokoMbao.apk`. Every push to `main` builds the release APK and publishes or updates the `android-latest` prerelease, keeping the in-app download link current.

## Data and permissions

Records are stored locally with `shared_preferences` and remain available offline on the device/browser profile. Export/import uses JSON. This is a single-device offline-first starter: it does not silently sync data between devices. Clerk mode hides cost-margin data and destructive actions; owner mode exposes tariff and valuation controls. These are client-side operational permissions, not a substitute for server-side authorization in a future shared deployment.

## Timber calculations

Running feet = quantity × plank length in feet. Cubic metres use cross-section in inches and length in feet converted to SI units. Cut optimization uses a first-fit-decreasing packing heuristic and reports the resulting estimated off-cut and waste percentage; validate final saw allowances and kerf with the workshop before cutting.

## Vercel

Set the project root to the repository root. `vercel.json` runs `scripts/vercel-build.sh`, which installs the stable Flutter SDK when it is not already available, enables web support, and builds the Wasm output into `build/web`. Vercel then serves that directory with an SPA rewrite.

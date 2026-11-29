# Continuous Integration

Two GitHub Actions workflows live in `.github/workflows/`.

## Flutter CI (`flutter-ci.yml`)

Runs on pushes and pull requests to `main`, and on manual dispatch. It has read-only `contents` permission and performs:

1. Checkout and install Flutter stable (cached).
2. Print the Flutter version.
3. Generate Android and web runners (`scripts/bootstrap-platforms.sh`).
4. Resolve dependencies (`flutter pub get`).
5. Analyze (`flutter analyze --no-fatal-infos`).
6. Run unit tests (`flutter test`).
7. Build the WebAssembly web output (`flutter build web --release --wasm`).
8. Upload the `sokombao-web` artifact from `build/web/`.
9. Build the Android release APK (`flutter build apk --release`).
10. Upload the `SokoMbao-Android-APK` artifact from `build/app/outputs/flutter-apk/app-release.apk`.

## Publish Android APK (`release-apk.yml`)

Runs on pushes to `main` and on manual dispatch. It has `contents: write` permission and:

1. Checks out the repository and installs Flutter stable.
2. Generates runners and resolves dependencies.
3. Builds the release APK.
4. Copies it to `SokoMbao.apk`.
5. Publishes or updates the `android-latest` prerelease with `softprops/action-gh-release` (overwriting files, not marked latest).

## Linting

`analysis_options.yaml` includes `package:flutter_lints/flutter.yaml`, ignores `deprecated_member_use` errors, and enables the `avoid_print` and `prefer_const_constructors` rules.

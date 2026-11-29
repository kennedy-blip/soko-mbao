# Deployment

## Vercel (web)

The repository deploys to Vercel as a static Flutter web build.

- Set the project root to the repository root.
- `vercel.json` configures the build:

```json
{
  "framework": null,
  "buildCommand": "bash ./scripts/vercel-build.sh",
  "outputDirectory": "build/web",
  "rewrites": [{ "source": "/(.*)", "destination": "/index.html" }]
}
```

`scripts/vercel-build.sh`:

1. Installs the stable Flutter SDK into `$HOME/flutter` if `flutter` is not already on the PATH.
2. Enables web support.
3. Generates the web runner (`flutter create --platforms=web`).
4. Runs `flutter pub get`.
5. Builds the Wasm output with `flutter build web --release --wasm`.

Vercel then serves `build/web` with an SPA rewrite to `index.html`.

When configuring the project manually, use **Framework Preset: Other**, Build Command `flutter build web --release --wasm`, and Output Directory `build/web`. Ensure the Vercel build image has Flutter installed, or rely on the included GitHub Actions workflow to build and publish the web artifact.

## Android APK

The APK is built and published by the `Publish Android APK` workflow (`.github/workflows/release-apk.yml`):

1. Check out the repository and install Flutter stable.
2. Run `scripts/bootstrap-platforms.sh` and `flutter pub get`.
3. Build with `flutter build apk --release`.
4. Copy the APK to `SokoMbao.apk`.
5. Publish or update the `android-latest` prerelease with `softprops/action-gh-release`, overwriting the file on each run.

The stable download URL used by the app is:

```
https://github.com/kennedy-blip/soko-mbao/releases/download/android-latest/SokoMbao.apk
```

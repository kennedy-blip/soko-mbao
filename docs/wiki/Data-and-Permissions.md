# Data and Permissions

## Offline-first storage

Records are stored locally with `shared_preferences` and remain available offline on the device or browser profile. There is no server and no automatic sync between devices. This is a single-device offline-first starter: it does not silently sync data between devices.

Persisted data (see `lib/storage/yard_store.dart`):

- Timber stacks
- Dispatch orders
- Species tariffs
- Active role
- Theme mode

## Export / import

The Settings screen can copy a JSON export of the current data to the clipboard (`YardStore.exportJson()`). The export contains a `version`, `exportedAt` timestamp, `stacks`, `orders` and `rates`.

## Roles

Two client-side roles exist:

- **Owner** (`Yard Owner / Master Carpenter`) – tariffs, valuation and record deletion are enabled.
- **Clerk** (`Yard Clerk / Sawyer`) – stock intake, estimates and dispatch updates; cost margins and destructive actions are hidden.

`YardStore.isAdmin` is true only for the Owner role. Deleting stacks and editing tariffs are guarded by this flag.

> These are client-side operational permissions, not a substitute for server-side authorization in a future shared deployment.

## APK download

The Settings screen downloads the Android APK from:

```
https://github.com/kennedy-blip/soko-mbao/releases/download/android-latest/SokoMbao.apk
```

Every push to `main` builds the release APK and publishes or updates the `android-latest` prerelease, keeping the in-app download link current.

# Architecture

SokoMbao is a single Flutter application. There is no separate backend; all state lives on the device/browser profile.

## Project layout

```
lib/
  main.dart                 App shell, navigation and theme wiring
  models/yard_models.dart   Domain models and cut-plan calculation
  storage/yard_store.dart   ChangeNotifier store + shared_preferences persistence
  screens/
    yard_screen.dart        Timber yard inventory and ledger
    optimizer_screen.dart   Cut-list optimizer
    dispatches_screen.dart  Workshop order / gate-pass book
    settings_screen.dart    Role, theme, tariffs, export, APK download
  theme/app_theme.dart      Theme modes and ThemeData builder
  widgets/glass_panel.dart  Reusable frosted-glass panel widget
test/
  calculations_test.dart    Unit tests for measurements and the optimizer
scripts/
  bootstrap-platforms.sh    Generates Android + web runners
  vercel-build.sh           Vercel build script
```

## App shell (`lib/main.dart`)

`SokoMbaoApp` is a `StatefulWidget` that owns a single `YardStore` instance. On `initState` it calls `store.load()`; on `dispose` it disposes the store. The build method listens to the store via `AnimatedBuilder` and:

- Shows a loading spinner until `store.loaded` is true.
- Uses a `NavigationRail` on wide layouts (`maxWidth >= 900`) and a `NavigationBar` on narrow layouts.
- Switches between the four screens: Yard, Optimizer, Dispatches, Settings.
- Builds the theme from `store.themeMode` via `AppTheme.build`.

## Screens

- **YardScreen** – receive timber stacks (species, cross-section, length, quantity, seasoning), search and filter the stack register, and show summary metrics (running feet, volume, active stacks, orders balance). Deleting a stack is only available to the Owner role.
- **OptimizerScreen** – build a cut list, run the optimizer, review per-board usage and off-cut, set a selling rate and save the plan as a workshop order.
- **DispatchesScreen** – list workshop orders, search/filter by status, and update order status.
- **SettingsScreen** – switch role and theme, edit species tariffs (Owner only), copy a JSON export, and download the Android APK.

## Models (`lib/models/yard_models.dart`)

- `TimberStack` – a received stack with `runningFeet` and `volumeM3` getters.
- `DispatchOrder` – a workshop order with a `balance` getter.
- `CutItem`, `CutBoard`, `CutPlan` – cut-list inputs and optimizer output.

Shared constants:

- `timberSpecies`: Cypress, Pine, Eucalyptus / Blue Gum, Mahogany, Cedar
- `timberSections`: 2×2, 3×2, 4×2, 6×1, 8×1, 12×1
- `seasoningStages`: Green / Wet, Air-Dried, Kiln-Seasoned
- `dispatchStatuses`: Pending Cut, Ready for Pickup, Dispatched

## Storage (`lib/storage/yard_store.dart`)

`YardStore` extends `ChangeNotifier` and persists to `shared_preferences` under versioned keys:

| Key | Data |
| --- | --- |
| `sokombao.stacks.v1` | Timber stacks |
| `sokombao.orders.v1` | Dispatch orders |
| `sokombao.rates.v1` | Species tariffs |
| `sokombao.role.v1` | Active role |
| `sokombao.theme.v1` | Theme mode |

It exposes aggregate getters (`totalRunningFeet`, `totalVolume`, `inventoryValue`, `outstanding`) and mutation methods (`addStack`, `deleteStack`, `addOrder`, `updateStatus`, `setRole`, `setTheme`, `setRate`). `exportJson()` produces an indented JSON snapshot of stacks, orders and rates.

## Theme (`lib/theme/app_theme.dart`)

Three theme modes are available: `Cedar Obsidian` (default dark), `Daylight Mill` (light) and `High-Contrast Sawmill` (high-contrast dark). `AppTheme.build` derives a Material 3 `ColorScheme` from a seed colour and configures the app bar, cards and input decoration.

## Widgets (`lib/widgets/glass_panel.dart`)

`GlassPanel` is a reusable frosted-glass container (blurred backdrop, rounded corners, subtle border and shadow) used throughout the screens.

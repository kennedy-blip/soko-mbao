# SokoMbao Wiki

Welcome to the SokoMbao documentation. SokoMbao is a timber-yard operations app built with **Flutter and Dart**. It combines timber-yard inventory, a running-foot ledger, a cut-list optimizer and a dispatch book in a single offline-first application that runs on Android and the web.

## What the app does

- **Timber Yard** – record received timber stacks and track running feet, volume and stock value.
- **Cut Optimizer** – plan how to cut stock planks from a cut list and estimate off-cut waste.
- **Dispatches** – keep a workshop order / gate-pass book with balances and statuses.
- **Settings** – switch role (Owner / Clerk), theme, species tariffs, export data and download the Android APK.

## Documentation pages

| Page | Contents |
| --- | --- |
| [Getting Started](Getting-Started) | Requirements, running locally, building web and Android. |
| [Architecture](Architecture) | Project layout, screens, models and storage. |
| [Timber Calculations](Timber-Calculations) | Running feet, cubic metres and the cut optimizer. |
| [Data and Permissions](Data-and-Permissions) | Local storage, roles, export and offline behaviour. |
| [Deployment](Deployment) | Vercel web deployment and the Android APK release. |
| [Continuous Integration](Continuous-Integration) | GitHub Actions workflows. |
| [Testing](Testing) | Unit tests and how to run them. |

## Quick facts

- Package name: `soko_mbao`
- Version: `1.0.0+1`
- Dart SDK constraint: `>=3.5.0 <4.0.0`
- Runtime dependencies: `shared_preferences`, `url_launcher`
- Platforms: Android and web (runners generated from Flutter's official templates)

> This wiki is generated from the repository source. If a detail here disagrees with the code, the code is authoritative.

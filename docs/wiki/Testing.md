# Testing

SokoMbao uses `flutter_test` for unit tests. The test suite lives in `test/calculations_test.dart`.

## Running the tests

```bash
flutter pub get
flutter test
```

The CI workflow runs `flutter test` on every push and pull request to `main`.

## What is covered

### Timber measurements

- `runningFeet` multiplies plank length by quantity (12 ft × 10 = 120).
- `volumeM3` for a 2×2 section, 12 ft, quantity 10 is approximately `0.0944` m³.

### Cut optimizer

- Four 5.9 ft rails on 12 ft stock pack into 2 boards, with total required `23.6` ft, total stock `24` ft and waste ratio ≈ `1.67 %`.
- Two 3 ft legs on 12 ft stock pack into 1 board with waste greater than `5.9` ft and a waste ratio above `49 %`.

## Note on the generated sample test

`scripts/bootstrap-platforms.sh` removes `test/widget_test.dart` after generating the platform runners, because Flutter's generated sample test targets the SDK's template app rather than SokoMbao.

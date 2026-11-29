# Timber Calculations

All calculations live in `lib/models/yard_models.dart` and are covered by `test/calculations_test.dart`.

## Running feet

Running feet is the plank length in feet multiplied by the quantity:

```
runningFeet = lengthFt × quantity
```

Implemented as the `TimberStack.runningFeet` getter.

## Cubic metres (volume)

Volume uses the cross-section in **inches** and the length in **feet**, converted to SI units:

```
volumeM3 = (sideA_in × 0.0254) × (sideB_in × 0.0254) × (lengthFt × 0.3048) × quantity
```

The section string (for example `2×2`) is split on `×`; if it does not contain exactly two sides the volume is `0`. Implemented as the `TimberStack.volumeM3` getter.

## Cut optimizer

`CutPlan.calculate(items, stockLengthFt, {kerfFt = 0.01})` uses a **first-fit-decreasing** packing heuristic:

1. Expand each cut item into individual cuts (`lengthFt` repeated `quantity` times), ignoring non-positive lengths or quantities.
2. Sort cuts in descending length.
3. Place each cut into the first existing stock board where it fits, adding a kerf allowance (`kerfFt`, default `0.01` ft) between cuts on the same board.
4. If it fits nowhere, open a new stock board.

The result reports:

- `boards` – per-board `used` length and `offcut`.
- `totalRequired` – sum of all cut lengths.
- `totalStock` – number of boards × stock length.
- `waste` – `totalStock − totalRequired` (never negative).
- `wastePercent` – `waste / totalStock × 100` (0 when there is no stock).

### Worked example (from the tests)

Four rails of 5.9 ft on 12 ft stock:

- Boards: 2
- Total required: 23.6 ft
- Total stock: 24 ft
- Waste ratio: ≈ 1.67 %

> The optimizer is an estimate. Validate final saw allowances and kerf with the workshop before cutting. The optimizer screen shows the same reminder.

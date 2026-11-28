import 'package:flutter_test/flutter_test.dart';
import 'package:soko_mbao/models/yard_models.dart';

void main() {
  group('Timber measurements', () {
    test('running feet multiply plank length by quantity', () {
      final stack = TimberStack(
        id: 'test', species: 'Pine', section: '2×2', lengthFt: 12,
        quantity: 10, seasoning: 'Air-Dried', receivedAt: DateTime(2026),
      );
      expect(stack.runningFeet, 120);
      expect(stack.volumeM3, closeTo(0.0944, 0.001));
    });
  });

  group('Cut optimizer', () {
    test('packs cuts into the fewest boards found by the heuristic', () {
      final plan = CutPlan.calculate([
        const CutItem(label: 'Rail', lengthFt: 5.9, quantity: 4),
      ], 12);
      expect(plan.boards.length, 2);
      expect(plan.totalRequired, closeTo(23.6, 0.001));
      expect(plan.totalStock, 24);
      expect(plan.wastePercent, closeTo(1.6667, 0.001));
    });

    test('reports offcuts for a short cut list', () {
      final plan = CutPlan.calculate([
        const CutItem(label: 'Leg', lengthFt: 3, quantity: 2),
      ], 12);
      expect(plan.boards.length, 1);
      expect(plan.waste, greaterThan(5.9));
      expect(plan.wastePercent, greaterThan(49));
    });
  });
}

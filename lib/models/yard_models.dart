import 'dart:math' as math;

const timberSpecies = ['Cypress', 'Pine', 'Eucalyptus / Blue Gum', 'Mahogany', 'Cedar'];
const timberSections = ['2×2', '3×2', '4×2', '6×1', '8×1', '12×1'];
const seasoningStages = ['Green / Wet', 'Air-Dried', 'Kiln-Seasoned'];
const dispatchStatuses = ['Pending Cut', 'Ready for Pickup', 'Dispatched'];

class TimberStack {
  const TimberStack({required this.id, required this.species, required this.section, required this.lengthFt, required this.quantity, required this.seasoning, required this.receivedAt});
  final String id, species, section, seasoning;
  final double lengthFt;
  final int quantity;
  final DateTime receivedAt;
  double get runningFeet => lengthFt * quantity;
  double get volumeM3 {
    final sides = section.split('×').map((v) => double.tryParse(v.trim()) ?? 0).toList();
    if (sides.length != 2) return 0;
    return (sides[0] * 0.0254) * (sides[1] * 0.0254) * (lengthFt * 0.3048) * quantity;
  }
  Map<String, dynamic> toJson() => {'id':id,'species':species,'section':section,'lengthFt':lengthFt,'quantity':quantity,'seasoning':seasoning,'receivedAt':receivedAt.toIso8601String()};
  factory TimberStack.fromJson(Map<String, dynamic> j) => TimberStack(id:j['id'],species:j['species'],section:j['section'],lengthFt:(j['lengthFt'] as num).toDouble(),quantity:j['quantity'],seasoning:j['seasoning'],receivedAt:DateTime.parse(j['receivedAt']));
}

class DispatchOrder {
  const DispatchOrder({required this.id, required this.client, required this.reference, required this.summary, required this.total, required this.deposit, required this.status, required this.createdAt});
  final String id, client, reference, summary, status;
  final double total, deposit;
  final DateTime createdAt;
  double get balance => math.max(0.0, total - deposit);
  Map<String, dynamic> toJson() => {'id':id,'client':client,'reference':reference,'summary':summary,'total':total,'deposit':deposit,'status':status,'createdAt':createdAt.toIso8601String()};
  factory DispatchOrder.fromJson(Map<String, dynamic> j) => DispatchOrder(id:j['id'],client:j['client'],reference:j['reference'],summary:j['summary'],total:(j['total'] as num).toDouble(),deposit:(j['deposit'] as num).toDouble(),status:j['status'],createdAt:DateTime.parse(j['createdAt']));
}

class CutItem {
  const CutItem({required this.label, required this.lengthFt, required this.quantity});
  final String label;
  final double lengthFt;
  final int quantity;
}
class CutBoard {
  const CutBoard(this.used, this.offcut);
  final double used, offcut;
}
class CutPlan {
  const CutPlan({required this.boards, required this.totalRequired, required this.totalStock, required this.waste});
  final List<CutBoard> boards;
  final double totalRequired, totalStock, waste;
  double get wastePercent => totalStock == 0 ? 0 : waste / totalStock * 100;
  static CutPlan calculate(List<CutItem> items, double stockLengthFt, {double kerfFt = 0.01}) {
    final cuts = <double>[];
    for (final item in items) {
      if (item.lengthFt > 0 && item.quantity > 0) {
        for (var i = 0; i < item.quantity; i++) { cuts.add(item.lengthFt); }
      }
    }
    cuts.sort((a,b) => b.compareTo(a));
    final boards = <double>[];
    final used = <double>[];
    for (final cut in cuts) {
      var placed = false;
      for (var i = 0; i < boards.length; i++) {
        final addition = cut + (used[i] == 0 ? 0 : kerfFt);
        if (boards[i] + addition <= stockLengthFt + 0.000001) {
          boards[i] += addition; used[i] += cut; placed = true; break;
        }
      }
      if (!placed) { boards.add(cut); used.add(cut); }
    }
    final results = <CutBoard>[];
    for (var i = 0; i < boards.length; i++) { results.add(CutBoard(used[i], math.max(0.0, stockLengthFt - boards[i]))); }
    final stock = results.length * stockLengthFt;
    final required = cuts.fold<double>(0, (a,b) => a+b);
    final waste = math.max(0.0, stock - required);
    return CutPlan(boards:results,totalRequired:required,totalStock:stock,waste:waste);
  }
}

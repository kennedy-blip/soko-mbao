import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/yard_models.dart';

class YardStore extends ChangeNotifier {
  static const _stacksKey = 'sokombao.stacks.v1';
  static const _ordersKey = 'sokombao.orders.v1';
  static const _ratesKey = 'sokombao.rates.v1';
  static const _roleKey = 'sokombao.role.v1';
  static const _themeKey = 'sokombao.theme.v1';
  List<TimberStack> stacks = [];
  List<DispatchOrder> orders = [];
  Map<String,double> rates = {for (final s in timberSpecies) s: 180};
  String role = 'Owner';
  String themeMode = 'Cedar Obsidian';
  bool loaded = false;
  bool get isAdmin => role == 'Owner';
  double get totalRunningFeet => stacks.fold(0, (a,s) => a+s.runningFeet);
  double get totalVolume => stacks.fold(0, (a,s) => a+s.volumeM3);
  double get inventoryValue => stacks.fold(0, (a,s) => a+s.runningFeet*(rates[s.species] ?? 0));
  double get outstanding => orders.fold(0, (a,o) => a+o.balance);

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    try { stacks = (jsonDecode(p.getString(_stacksKey) ?? '[]') as List).map((e) => TimberStack.fromJson(Map<String,dynamic>.from(e))).toList(); } catch (_) { stacks = []; }
    try { orders = (jsonDecode(p.getString(_ordersKey) ?? '[]') as List).map((e) => DispatchOrder.fromJson(Map<String,dynamic>.from(e))).toList(); } catch (_) { orders = []; }
    try { rates = Map<String,double>.from((jsonDecode(p.getString(_ratesKey) ?? '{}') as Map).map((k,v) => MapEntry(k, (v as num).toDouble()))); } catch (_) {}
    for (final s in timberSpecies) { rates.putIfAbsent(s, () => 180); }
    role = p.getString(_roleKey) ?? 'Owner';
    themeMode = p.getString(_themeKey) ?? 'Cedar Obsidian';
    loaded = true; notifyListeners();
  }
  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_stacksKey, jsonEncode(stacks.map((e)=>e.toJson()).toList()));
    await p.setString(_ordersKey, jsonEncode(orders.map((e)=>e.toJson()).toList()));
    await p.setString(_ratesKey, jsonEncode(rates));
    await p.setString(_roleKey, role);
    await p.setString(_themeKey, themeMode);
    notifyListeners();
  }
  Future<void> addStack({required String species, required String section, required double lengthFt, required int quantity, required String seasoning}) async {
    stacks.insert(0, TimberStack(id:DateTime.now().microsecondsSinceEpoch.toString(),species:species,section:section,lengthFt:lengthFt,quantity:quantity,seasoning:seasoning,receivedAt:DateTime.now()));
    await _save();
  }
  Future<void> deleteStack(String id) async { if (isAdmin) { stacks.removeWhere((e)=>e.id==id); await _save(); } }
  Future<void> addOrder({required String client, required String summary, required double total, required double deposit}) async {
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    orders.insert(0, DispatchOrder(id:id,client:client,reference:'SM-${id.substring(id.length-6)}',summary:summary,total:total,deposit:deposit,status:'Pending Cut',createdAt:DateTime.now()));
    await _save();
  }
  Future<void> updateStatus(String id, String status) async {
    orders = orders.map((o)=>o.id==id ? DispatchOrder(id:o.id,client:o.client,reference:o.reference,summary:o.summary,total:o.total,deposit:o.deposit,status:status,createdAt:o.createdAt) : o).toList();
    await _save();
  }
  Future<void> setRole(String value) async { role=value; await _save(); }
  Future<void> setTheme(String value) async { themeMode=value; await _save(); }
  Future<void> setRate(String species, double rate) async { if (isAdmin) { rates[species]=rate; await _save(); } }
  String exportJson() => const JsonEncoder.withIndent('  ').convert({'version':1,'exportedAt':DateTime.now().toIso8601String(),'stacks':stacks.map((e)=>e.toJson()).toList(),'orders':orders.map((e)=>e.toJson()).toList(),'rates':rates});
}

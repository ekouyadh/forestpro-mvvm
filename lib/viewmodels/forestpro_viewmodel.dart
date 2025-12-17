import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../models/planting_entry.dart';

class ForestProViewModel extends ChangeNotifier {
  final Box box;

  ForestProViewModel(this.box) {
    _loadFromHive();
  }

  String? licenseNumber;
  String selectedCurrency = 'CAD';

  static const Map<String, int> plantsPerCassette = {
    'racine nue': 9,
    '25': 25,
    '36': 36,
    '45': 45,
    '67': 67,
    '113': 113,
  };

  final List<PlantingEntry> _entries = [];
  List<PlantingEntry> get entries => List.unmodifiable(_entries);

  // ---------- Persistence Hive ----------

  void _loadFromHive() {
    try {
      final savedLicense = box.get('license') as String?;
      final savedCurrency = box.get('currency') as String?;
      final rawEntries = box.get('entries') as List?;

      licenseNumber = savedLicense;
      if (savedCurrency != null) selectedCurrency = savedCurrency;

      _entries.clear();
      if (rawEntries != null) {
        for (final e in rawEntries) {
          if (e is Map) {
            try {
              _entries.add(PlantingEntry.fromMap(Map<String, dynamic>.from(e)));
            } catch (_) {
              // ignore entrée corrompue
            }
          }
        }
      }
    } catch (_) {
      // si lecture Hive échoue, on reste vide
      _entries.clear();
    }
  }

  Future<void> _saveToHive() async {
    final data = _entries.map((e) => e.toMap()).toList();
    await box.put('license', licenseNumber);
    await box.put('currency', selectedCurrency);
    await box.put('entries', data);
  }

  // ---------- Actions ----------

  void setLicense(String license) {
    licenseNumber = license;
    _saveToHive();
    notifyListeners();
  }

  void setCurrency(String currency) {
    selectedCurrency = currency;
    _saveToHive();
    notifyListeners();
  }

  void addEntry({
    required String terrain,
    required String sector,
    required String plantType,
    required int cassettes,
    required double pricePerPlant,
    DateTime? date,
  }) {
    final per = plantsPerCassette[plantType] ?? 0;
    final plants = per * cassettes;

    final entry = PlantingEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      date: date ?? DateTime.now(),
      terrain: terrain,
      sector: sector,
      plantType: plantType,
      cassettes: cassettes,
      plants: plants,
      pricePerPlant: pricePerPlant,
      currency: selectedCurrency,
    );

    _entries.add(entry);
    _saveToHive();
    notifyListeners();
  }

  void clearEntries() {
    _entries.clear();
    _saveToHive();
    notifyListeners();
  }

  int get totalPlants => _entries.fold(0, (sum, e) => sum + e.plants);
  double get totalSalary => _entries.fold(0.0, (sum, e) => sum + e.totalSalary);

  double totalSalaryForLast14Days() {
    final now = DateTime.now();
    final start = now.subtract(const Duration(days: 14));
    return _entries
        .where((e) => e.date.isAfter(start))
        .fold(0.0, (sum, e) => sum + e.totalSalary);
  }

  int totalPlantsForLast14Days() {
    final now = DateTime.now();
    final start = now.subtract(const Duration(days: 14));
    return _entries
        .where((e) => e.date.isAfter(start))
        .fold(0, (sum, e) => sum + e.plants);
  }
}

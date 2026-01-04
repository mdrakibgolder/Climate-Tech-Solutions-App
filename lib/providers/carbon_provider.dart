import 'package:flutter/foundation.dart';
import '../models/climate_models.dart';

class CarbonProvider extends ChangeNotifier {
  final List<CarbonEmission> _emissions = [];

  List<CarbonEmission> get emissions => List.unmodifiable(_emissions);

  double get totalEmissions =>
      _emissions.fold(0, (sum, emission) => sum + emission.amount);

  double get scope1Emissions => _emissions
      .where((e) => e.category == 'Scope 1')
      .fold(0, (sum, e) => sum + e.amount);

  double get scope2Emissions => _emissions
      .where((e) => e.category == 'Scope 2')
      .fold(0, (sum, e) => sum + e.amount);

  double get scope3Emissions => _emissions
      .where((e) => e.category == 'Scope 3')
      .fold(0, (sum, e) => sum + e.amount);

  Map<String, double> getEmissionsByMonth() {
    final Map<String, double> byMonth = {};
    for (var emission in _emissions) {
      final key =
          '${emission.date.year}-${emission.date.month.toString().padLeft(2, '0')}';
      byMonth[key] = (byMonth[key] ?? 0) + emission.amount;
    }
    return byMonth;
  }

  Map<String, double> getEmissionsBySource() {
    final Map<String, double> bySource = {};
    for (var emission in _emissions) {
      bySource[emission.source] =
          (bySource[emission.source] ?? 0) + emission.amount;
    }
    return bySource;
  }

  void addEmission(CarbonEmission emission) {
    _emissions.add(emission);
    notifyListeners();
  }

  void removeEmission(String id) {
    _emissions.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void updateEmission(String id, CarbonEmission updatedEmission) {
    final index = _emissions.indexWhere((e) => e.id == id);
    if (index != -1) {
      _emissions[index] = updatedEmission;
      notifyListeners();
    }
  }

  List<CarbonEmission> getEmissionsByDateRange(DateTime start, DateTime end) {
    return _emissions
        .where((e) => e.date.isAfter(start) && e.date.isBefore(end))
        .toList();
  }

  // Load sample data for demonstration
  void loadSampleData() {
    final now = DateTime.now();
    _emissions.clear();

    // Scope 1 - Direct emissions
    _emissions.addAll([
      CarbonEmission(
        source: 'Company Vehicles',
        amount: 45.2,
        date: now.subtract(const Duration(days: 30)),
        category: 'Scope 1',
        description: 'Fleet fuel consumption',
      ),
      CarbonEmission(
        source: 'On-site Generators',
        amount: 23.8,
        date: now.subtract(const Duration(days: 25)),
        category: 'Scope 1',
        description: 'Emergency power generation',
      ),
    ]);

    // Scope 2 - Indirect emissions from purchased energy
    _emissions.addAll([
      CarbonEmission(
        source: 'Purchased Electricity',
        amount: 156.4,
        date: now.subtract(const Duration(days: 20)),
        category: 'Scope 2',
        description: 'Monthly electricity consumption',
      ),
      CarbonEmission(
        source: 'Purchased Heat/Steam',
        amount: 34.6,
        date: now.subtract(const Duration(days: 15)),
        category: 'Scope 2',
        description: 'District heating',
      ),
    ]);

    // Scope 3 - Value chain emissions
    _emissions.addAll([
      CarbonEmission(
        source: 'Business Travel',
        amount: 89.3,
        date: now.subtract(const Duration(days: 10)),
        category: 'Scope 3',
        description: 'Employee air travel',
      ),
      CarbonEmission(
        source: 'Purchased Goods',
        amount: 234.7,
        date: now.subtract(const Duration(days: 5)),
        category: 'Scope 3',
        description: 'Raw materials and supplies',
      ),
      CarbonEmission(
        source: 'Waste Disposal',
        amount: 12.4,
        date: now.subtract(const Duration(days: 3)),
        category: 'Scope 3',
        description: 'Waste treatment',
      ),
    ]);

    notifyListeners();
  }
}

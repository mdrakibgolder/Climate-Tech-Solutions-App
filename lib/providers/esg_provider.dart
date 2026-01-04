import 'package:flutter/foundation.dart';
import '../models/climate_models.dart';

class ESGProvider extends ChangeNotifier {
  final List<ESGMetric> _metrics = [];

  List<ESGMetric> get metrics => List.unmodifiable(_metrics);

  List<ESGMetric> get environmentalMetrics =>
      _metrics.where((m) => m.category == 'Environmental').toList();

  List<ESGMetric> get socialMetrics =>
      _metrics.where((m) => m.category == 'Social').toList();

  List<ESGMetric> get governanceMetrics =>
      _metrics.where((m) => m.category == 'Governance').toList();

  double getAverageScore(String category) {
    final categoryMetrics =
        _metrics.where((m) => m.category == category).toList();
    if (categoryMetrics.isEmpty) return 0;

    // Calculate average using progress percentage for all metrics
    final total = categoryMetrics.fold(0.0, (sum, m) => sum + m.progress);
    final average = total / categoryMetrics.length;

    // Ensure the result is valid and within bounds
    if (average.isInfinite || average.isNaN) return 0;
    return average.clamp(0, 100);
  }

  void addMetric(ESGMetric metric) {
    _metrics.add(metric);
    notifyListeners();
  }

  void removeMetric(String id) {
    _metrics.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  void updateMetric(String id, ESGMetric updatedMetric) {
    final index = _metrics.indexWhere((m) => m.id == id);
    if (index != -1) {
      _metrics[index] = updatedMetric;
      notifyListeners();
    }
  }

  Map<String, List<ESGMetric>> getMetricsByCategory() {
    return {
      'Environmental': environmentalMetrics,
      'Social': socialMetrics,
      'Governance': governanceMetrics,
    };
  }

  // Load sample data
  void loadSampleData() {
    final now = DateTime.now();
    _metrics.clear();

    // Environmental metrics
    _metrics.addAll([
      ESGMetric(
        category: 'Environmental',
        name: 'Carbon Emissions Reduction',
        value: 15.5,
        unit: '%',
        date: now,
        target: 25.0,
        notes: 'Year-over-year reduction target',
      ),
      ESGMetric(
        category: 'Environmental',
        name: 'Renewable Energy Usage',
        value: 42.3,
        unit: '%',
        date: now,
        target: 60.0,
        notes: 'Target for renewable energy adoption',
      ),
      ESGMetric(
        category: 'Environmental',
        name: 'Water Consumption',
        value: 125000,
        unit: 'm³',
        date: now,
        target: 100000,
        notes: 'Annual water usage',
      ),
      ESGMetric(
        category: 'Environmental',
        name: 'Waste Recycling Rate',
        value: 68.5,
        unit: '%',
        date: now,
        target: 80.0,
      ),
    ]);

    // Social metrics
    _metrics.addAll([
      ESGMetric(
        category: 'Social',
        name: 'Employee Satisfaction',
        value: 7.8,
        unit: '/10',
        date: now,
        target: 8.5,
        notes: 'Annual survey results',
      ),
      ESGMetric(
        category: 'Social',
        name: 'Gender Diversity',
        value: 45.2,
        unit: '%',
        date: now,
        target: 50.0,
        notes: 'Women in workforce',
      ),
      ESGMetric(
        category: 'Social',
        name: 'Training Hours per Employee',
        value: 32.5,
        unit: 'hours',
        date: now,
        target: 40.0,
      ),
      ESGMetric(
        category: 'Social',
        name: 'Safety Incident Rate',
        value: 1.2,
        unit: 'per 100 employees',
        date: now,
        target: 0.5,
        notes: 'Lower is better',
      ),
    ]);

    // Governance metrics
    _metrics.addAll([
      ESGMetric(
        category: 'Governance',
        name: 'Board Independence',
        value: 65.0,
        unit: '%',
        date: now,
        target: 75.0,
        notes: 'Independent board members',
      ),
      ESGMetric(
        category: 'Governance',
        name: 'Ethics Training Completion',
        value: 94.5,
        unit: '%',
        date: now,
        target: 100.0,
      ),
      ESGMetric(
        category: 'Governance',
        name: 'Supplier Code Compliance',
        value: 87.3,
        unit: '%',
        date: now,
        target: 95.0,
      ),
      ESGMetric(
        category: 'Governance',
        name: 'Data Privacy Incidents',
        value: 2,
        unit: 'incidents',
        date: now,
        target: 5,
        notes: 'Target: Zero incidents (max baseline: 5)',
      ),
    ]);

    notifyListeners();
  }
}

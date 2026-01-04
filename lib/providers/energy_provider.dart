import 'package:flutter/foundation.dart';
import '../models/climate_models.dart';

class EnergyProvider extends ChangeNotifier {
  final List<EnergyUsage> _usageRecords = [];

  List<EnergyUsage> get usageRecords => List.unmodifiable(_usageRecords);

  double get totalConsumption =>
      _usageRecords.fold(0, (sum, record) => sum + record.consumption);

  double get totalCost =>
      _usageRecords.fold(0, (sum, record) => sum + record.cost);

  double get averageRenewablePercentage {
    if (_usageRecords.isEmpty) return 0;
    return _usageRecords.fold(
            0.0, (sum, record) => sum + record.renewablePercentage) /
        _usageRecords.length;
  }

  double get totalCarbonEmissions =>
      _usageRecords.fold(0, (sum, record) => sum + record.carbonIntensity);

  Map<String, double> getConsumptionByFacility() {
    final Map<String, double> byFacility = {};
    for (var record in _usageRecords) {
      byFacility[record.facility] =
          (byFacility[record.facility] ?? 0) + record.consumption;
    }
    return byFacility;
  }

  Map<String, double> getConsumptionBySource() {
    final Map<String, double> bySource = {};
    for (var record in _usageRecords) {
      bySource[record.source] =
          (bySource[record.source] ?? 0) + record.consumption;
    }
    return bySource;
  }

  Map<String, double> getMonthlyConsumption() {
    final Map<String, double> byMonth = {};
    for (var record in _usageRecords) {
      final key =
          '${record.date.year}-${record.date.month.toString().padLeft(2, '0')}';
      byMonth[key] = (byMonth[key] ?? 0) + record.consumption;
    }
    return byMonth;
  }

  List<String> getOptimizationRecommendations() {
    final recommendations = <String>[];

    if (averageRenewablePercentage < 50) {
      recommendations.add(
          'Increase renewable energy usage to 50%+ to significantly reduce carbon footprint');
    }

    final peakRecords = _usageRecords.where((r) => r.peakDemand != null);
    if (peakRecords.isNotEmpty) {
      final avgPeak = peakRecords.fold(0.0, (sum, r) => sum + r.peakDemand!) /
          peakRecords.length;
      final avgConsumption = totalConsumption / _usageRecords.length;
      if (avgPeak > avgConsumption * 1.5) {
        recommendations.add(
            'High peak demand detected. Consider load shifting or battery storage');
      }
    }

    final facilityConsumption = getConsumptionByFacility();
    facilityConsumption.forEach((facility, consumption) {
      if (consumption > totalConsumption * 0.4) {
        recommendations.add(
            'Facility "$facility" accounts for high energy use - audit recommended');
      }
    });

    if (totalCarbonEmissions > 1000) {
      recommendations.add(
          'Carbon emissions from energy exceed 1000 kg CO2 - prioritize renewable transition');
    }

    if (recommendations.isEmpty) {
      recommendations.add(
          'Good progress! Continue monitoring and optimizing energy usage');
    }

    return recommendations;
  }

  void addUsageRecord(EnergyUsage record) {
    _usageRecords.add(record);
    notifyListeners();
  }

  void removeUsageRecord(String id) {
    _usageRecords.removeWhere((r) => r.id == id);
    notifyListeners();
  }

  void updateUsageRecord(String id, EnergyUsage updatedRecord) {
    final index = _usageRecords.indexWhere((r) => r.id == id);
    if (index != -1) {
      _usageRecords[index] = updatedRecord;
      notifyListeners();
    }
  }

  // Load sample data
  void loadSampleData() {
    final now = DateTime.now();
    _usageRecords.clear();

    final facilities = [
      'Headquarters',
      'Manufacturing Plant A',
      'Manufacturing Plant B',
      'Distribution Center',
      'Research Lab'
    ];
    final sources = ['Grid', 'Solar', 'Wind', 'Grid + Solar'];

    for (int i = 0; i < 30; i++) {
      final date = now.subtract(Duration(days: i));
      final facility = facilities[i % facilities.length];
      final source = sources[i % sources.length];
      final baseConsumption = 1000 + (i * 50);
      final renewablePercent =
          source.contains('Solar') || source.contains('Wind')
              ? 40.0 + (i % 20)
              : 10.0 + (i % 15);

      _usageRecords.add(EnergyUsage(
        facility: facility,
        consumption: baseConsumption + (i % 10) * 100.0,
        date: date,
        source: source,
        cost: (baseConsumption * 0.12) + (i % 5) * 10,
        renewablePercentage: renewablePercent,
        peakDemand: baseConsumption * 1.3,
      ));
    }

    notifyListeners();
  }
}

import 'package:flutter/foundation.dart';
import '../models/climate_models.dart';

class SupplyChainProvider extends ChangeNotifier {
  final List<SupplyChainNode> _nodes = [];

  List<SupplyChainNode> get nodes => List.unmodifiable(_nodes);

  double get totalCarbonFootprint =>
      _nodes.fold(0, (sum, node) => sum + node.carbonFootprint);

  double get averageSustainabilityScore {
    if (_nodes.isEmpty) return 0;
    return _nodes.fold(0.0, (sum, node) => sum + node.sustainabilityScore) /
        _nodes.length;
  }

  List<SupplyChainNode> get highRiskNodes =>
      _nodes.where((n) => n.riskLevel == 'High').toList();

  List<SupplyChainNode> get mediumRiskNodes =>
      _nodes.where((n) => n.riskLevel == 'Medium').toList();

  List<SupplyChainNode> get lowRiskNodes =>
      _nodes.where((n) => n.riskLevel == 'Low').toList();

  Map<String, int> getNodesByType() {
    final Map<String, int> byType = {};
    for (var node in _nodes) {
      byType[node.type] = (byType[node.type] ?? 0) + 1;
    }
    return byType;
  }

  Map<String, double> getCarbonByType() {
    final Map<String, double> byType = {};
    for (var node in _nodes) {
      byType[node.type] = (byType[node.type] ?? 0) + node.carbonFootprint;
    }
    return byType;
  }

  void addNode(SupplyChainNode node) {
    _nodes.add(node);
    notifyListeners();
  }

  void removeNode(String id) {
    _nodes.removeWhere((n) => n.id == id);
    notifyListeners();
  }

  void updateNode(String id, SupplyChainNode updatedNode) {
    final index = _nodes.indexWhere((n) => n.id == id);
    if (index != -1) {
      _nodes[index] = updatedNode;
      notifyListeners();
    }
  }

  // Load sample data
  void loadSampleData() {
    final now = DateTime.now();
    _nodes.clear();

    _nodes.addAll([
      SupplyChainNode(
        name: 'GreenTech Manufacturing',
        type: 'Manufacturer',
        location: 'Germany',
        carbonFootprint: 245.8,
        sustainabilityScore: 87.5,
        certifications: ['ISO 14001', 'LEED Gold'],
        lastAssessment: now.subtract(const Duration(days: 30)),
        riskLevel: 'Low',
      ),
      SupplyChainNode(
        name: 'Pacific Logistics',
        type: 'Distributor',
        location: 'Singapore',
        carbonFootprint: 156.3,
        sustainabilityScore: 72.4,
        certifications: ['ISO 9001'],
        lastAssessment: now.subtract(const Duration(days: 45)),
        riskLevel: 'Medium',
      ),
      SupplyChainNode(
        name: 'Raw Materials Co.',
        type: 'Supplier',
        location: 'Brazil',
        carbonFootprint: 389.2,
        sustainabilityScore: 65.8,
        certifications: ['FSC'],
        lastAssessment: now.subtract(const Duration(days: 60)),
        riskLevel: 'Medium',
      ),
      SupplyChainNode(
        name: 'EcoPackaging Solutions',
        type: 'Supplier',
        location: 'USA',
        carbonFootprint: 98.4,
        sustainabilityScore: 91.2,
        certifications: ['ISO 14001', 'Cradle to Cradle'],
        lastAssessment: now.subtract(const Duration(days: 20)),
        riskLevel: 'Low',
      ),
      SupplyChainNode(
        name: 'Asia Electronics',
        type: 'Manufacturer',
        location: 'China',
        carbonFootprint: 567.9,
        sustainabilityScore: 58.3,
        certifications: ['ISO 9001'],
        lastAssessment: now.subtract(const Duration(days: 90)),
        riskLevel: 'High',
      ),
      SupplyChainNode(
        name: 'Nordic Shipping',
        type: 'Distributor',
        location: 'Norway',
        carbonFootprint: 234.1,
        sustainabilityScore: 84.6,
        certifications: ['ISO 14001', 'Green Marine'],
        lastAssessment: now.subtract(const Duration(days: 15)),
        riskLevel: 'Low',
      ),
      SupplyChainNode(
        name: 'Tropical Resources',
        type: 'Supplier',
        location: 'Indonesia',
        carbonFootprint: 445.7,
        sustainabilityScore: 52.1,
        certifications: [],
        lastAssessment: now.subtract(const Duration(days: 120)),
        riskLevel: 'High',
      ),
    ]);

    notifyListeners();
  }
}

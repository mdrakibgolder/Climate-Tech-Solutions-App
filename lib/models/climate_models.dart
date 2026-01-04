import 'package:uuid/uuid.dart';

class CarbonEmission {
  final String id;
  final String source;
  final double amount; // in tonnes CO2e
  final DateTime date;
  final String category; // Scope 1, 2, or 3
  final String? description;
  final Map<String, dynamic>? metadata;

  CarbonEmission({
    String? id,
    required this.source,
    required this.amount,
    required this.date,
    required this.category,
    this.description,
    this.metadata,
  }) : id = id ?? const Uuid().v4();

  Map<String, dynamic> toJson() => {
        'id': id,
        'source': source,
        'amount': amount,
        'date': date.toIso8601String(),
        'category': category,
        'description': description,
        'metadata': metadata,
      };

  factory CarbonEmission.fromJson(Map<String, dynamic> json) => CarbonEmission(
        id: json['id'],
        source: json['source'],
        amount: json['amount'],
        date: DateTime.parse(json['date']),
        category: json['category'],
        description: json['description'],
        metadata: json['metadata'],
      );
}

class ESGMetric {
  final String id;
  final String category; // Environmental, Social, Governance
  final String name;
  final double value;
  final String unit;
  final DateTime date;
  final double? target;
  final String? notes;

  ESGMetric({
    String? id,
    required this.category,
    required this.name,
    required this.value,
    required this.unit,
    required this.date,
    this.target,
    this.notes,
  }) : id = id ?? const Uuid().v4();

  double get progress {
    if (target == null || target == 0) return 0;
    final progressValue = (value / target!) * 100;
    // Cap at 100% and handle infinity/NaN
    if (progressValue.isInfinite || progressValue.isNaN) return 0;
    return progressValue.clamp(0, 100);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'category': category,
        'name': name,
        'value': value,
        'unit': unit,
        'date': date.toIso8601String(),
        'target': target,
        'notes': notes,
      };

  factory ESGMetric.fromJson(Map<String, dynamic> json) => ESGMetric(
        id: json['id'],
        category: json['category'],
        name: json['name'],
        value: json['value'],
        unit: json['unit'],
        date: DateTime.parse(json['date']),
        target: json['target'],
        notes: json['notes'],
      );
}

class SupplyChainNode {
  final String id;
  final String name;
  final String type; // Supplier, Manufacturer, Distributor, etc.
  final String location;
  final double carbonFootprint; // tonnes CO2e
  final double sustainabilityScore; // 0-100
  final List<String> certifications;
  final DateTime lastAssessment;
  final String? riskLevel; // Low, Medium, High

  SupplyChainNode({
    String? id,
    required this.name,
    required this.type,
    required this.location,
    required this.carbonFootprint,
    required this.sustainabilityScore,
    required this.certifications,
    required this.lastAssessment,
    this.riskLevel,
  }) : id = id ?? const Uuid().v4();

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'type': type,
        'location': location,
        'carbonFootprint': carbonFootprint,
        'sustainabilityScore': sustainabilityScore,
        'certifications': certifications,
        'lastAssessment': lastAssessment.toIso8601String(),
        'riskLevel': riskLevel,
      };

  factory SupplyChainNode.fromJson(Map<String, dynamic> json) =>
      SupplyChainNode(
        id: json['id'],
        name: json['name'],
        type: json['type'],
        location: json['location'],
        carbonFootprint: json['carbonFootprint'],
        sustainabilityScore: json['sustainabilityScore'],
        certifications: List<String>.from(json['certifications']),
        lastAssessment: DateTime.parse(json['lastAssessment']),
        riskLevel: json['riskLevel'],
      );
}

class EnergyUsage {
  final String id;
  final String facility;
  final double consumption; // kWh
  final DateTime date;
  final String source; // Grid, Solar, Wind, etc.
  final double cost;
  final double renewablePercentage;
  final double? peakDemand;

  EnergyUsage({
    String? id,
    required this.facility,
    required this.consumption,
    required this.date,
    required this.source,
    required this.cost,
    required this.renewablePercentage,
    this.peakDemand,
  }) : id = id ?? const Uuid().v4();

  double get carbonIntensity {
    // Simplified calculation: grid = 0.5 kg CO2/kWh, renewable = 0
    return source.toLowerCase().contains('grid')
        ? consumption * 0.5 * (1 - renewablePercentage / 100)
        : 0;
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'facility': facility,
        'consumption': consumption,
        'date': date.toIso8601String(),
        'source': source,
        'cost': cost,
        'renewablePercentage': renewablePercentage,
        'peakDemand': peakDemand,
      };

  factory EnergyUsage.fromJson(Map<String, dynamic> json) => EnergyUsage(
        id: json['id'],
        facility: json['facility'],
        consumption: json['consumption'],
        date: DateTime.parse(json['date']),
        source: json['source'],
        cost: json['cost'],
        renewablePercentage: json['renewablePercentage'],
        peakDemand: json['peakDemand'],
      );
}

class ComplianceReport {
  final String id;
  final String framework; // GRI, CDP, TCFD, etc.
  final DateTime reportingPeriodStart;
  final DateTime reportingPeriodEnd;
  final Map<String, dynamic> data;
  final DateTime generatedAt;
  final String status; // Draft, Submitted, Approved

  ComplianceReport({
    String? id,
    required this.framework,
    required this.reportingPeriodStart,
    required this.reportingPeriodEnd,
    required this.data,
    DateTime? generatedAt,
    this.status = 'Draft',
  })  : id = id ?? const Uuid().v4(),
        generatedAt = generatedAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'framework': framework,
        'reportingPeriodStart': reportingPeriodStart.toIso8601String(),
        'reportingPeriodEnd': reportingPeriodEnd.toIso8601String(),
        'data': data,
        'generatedAt': generatedAt.toIso8601String(),
        'status': status,
      };

  factory ComplianceReport.fromJson(Map<String, dynamic> json) =>
      ComplianceReport(
        id: json['id'],
        framework: json['framework'],
        reportingPeriodStart: DateTime.parse(json['reportingPeriodStart']),
        reportingPeriodEnd: DateTime.parse(json['reportingPeriodEnd']),
        data: json['data'],
        generatedAt: DateTime.parse(json['generatedAt']),
        status: json['status'],
      );
}

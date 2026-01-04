import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/supply_chain_provider.dart';

class SupplyChainScreen extends StatelessWidget {
  const SupplyChainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<SupplyChainProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Supply Chain Sustainability'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary cards
            Row(
              children: [
                Expanded(
                  child: _buildSummaryCard(
                    'Total Nodes',
                    provider.nodes.length.toString(),
                    Icons.hub,
                    Colors.blue,
                    theme,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildSummaryCard(
                    'Avg Score',
                    provider.averageSustainabilityScore.toStringAsFixed(1),
                    Icons.analytics,
                    Colors.green,
                    theme,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildSummaryCard(
                    'Total CO₂',
                    '${provider.totalCarbonFootprint.toStringAsFixed(0)} t',
                    Icons.co2,
                    Colors.orange,
                    theme,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildSummaryCard(
                    'High Risk',
                    provider.highRiskNodes.length.toString(),
                    Icons.warning,
                    Colors.red,
                    theme,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Risk distribution
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Risk Distribution',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildRiskBar('Low Risk', provider.lowRiskNodes.length,
                        Colors.green, provider.nodes.length, theme),
                    const SizedBox(height: 8),
                    _buildRiskBar(
                        'Medium Risk',
                        provider.mediumRiskNodes.length,
                        Colors.orange,
                        provider.nodes.length,
                        theme),
                    const SizedBox(height: 8),
                    _buildRiskBar('High Risk', provider.highRiskNodes.length,
                        Colors.red, provider.nodes.length, theme),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Nodes list
            Text(
              'Supply Chain Nodes',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...provider.nodes.map((node) => _buildNodeCard(node, theme)),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(
    String label,
    String value,
    IconData icon,
    Color color,
    ThemeData theme,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: theme.textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRiskBar(
    String label,
    int count,
    Color color,
    int total,
    ThemeData theme,
  ) {
    final percentage = total > 0 ? (count / total) * 100 : 0.0;
    return Row(
      children: [
        SizedBox(
          width: 100,
          child: Text(label, style: theme.textTheme.bodyMedium),
        ),
        Expanded(
          child: LinearProgressIndicator(
            value: percentage / 100,
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
            color: color,
            minHeight: 20,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 70,
          child: Text(
            '$count (${percentage.toStringAsFixed(0)}%)',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNodeCard(node, ThemeData theme) {
    Color riskColor;
    switch (node.riskLevel) {
      case 'High':
        riskColor = Colors.red;
        break;
      case 'Medium':
        riskColor = Colors.orange;
        break;
      default:
        riskColor = Colors.green;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: riskColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(_getTypeIcon(node.type), color: riskColor),
        ),
        title: Text(
          node.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('${node.type} • ${node.location}'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: riskColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                node.riskLevel ?? 'Unknown',
                style: TextStyle(
                  color: riskColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailRow(
                    'Carbon Footprint',
                    '${node.carbonFootprint.toStringAsFixed(1)} tonnes CO₂e',
                    theme),
                const SizedBox(height: 8),
                _buildDetailRow(
                  'Sustainability Score',
                  '${node.sustainabilityScore.toStringAsFixed(1)}/100',
                  theme,
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: node.sustainabilityScore / 100,
                  backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  color: _getScoreColor(node.sustainabilityScore),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 12),
                _buildDetailRow(
                  'Last Assessment',
                  DateFormat('MMM dd, yyyy').format(node.lastAssessment),
                  theme,
                ),
                if (node.certifications.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    'Certifications:',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: node.certifications
                        .map<Widget>((cert) => Chip(
                              label: Text(cert),
                              backgroundColor:
                                  theme.colorScheme.primaryContainer,
                              labelStyle: TextStyle(
                                color: theme.colorScheme.onPrimaryContainer,
                                fontSize: 12,
                              ),
                              padding: EdgeInsets.zero,
                              visualDensity: VisualDensity.compact,
                            ))
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  IconData _getTypeIcon(String type) {
    switch (type.toLowerCase()) {
      case 'supplier':
        return Icons.inventory_2;
      case 'manufacturer':
        return Icons.factory;
      case 'distributor':
        return Icons.local_shipping;
      default:
        return Icons.business;
    }
  }

  Color _getScoreColor(double score) {
    if (score >= 80) return Colors.green;
    if (score >= 60) return Colors.orange;
    return Colors.red;
  }
}

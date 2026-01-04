import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/carbon_provider.dart';
import '../providers/esg_provider.dart';
import '../providers/supply_chain_provider.dart';
import '../providers/energy_provider.dart';

class ReportingScreen extends StatefulWidget {
  const ReportingScreen({super.key});

  @override
  State<ReportingScreen> createState() => _ReportingScreenState();
}

class _ReportingScreenState extends State<ReportingScreen> {
  String _selectedFramework = 'GRI';
  DateTime _startDate = DateTime.now().subtract(const Duration(days: 365));
  DateTime _endDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Compliance Reporting'),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () => _showFrameworkInfo(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Framework selection
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Reporting Framework',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _buildFrameworkChip(
                            'GRI', 'Global Reporting Initiative'),
                        _buildFrameworkChip('CDP', 'Carbon Disclosure Project'),
                        _buildFrameworkChip('TCFD',
                            'Task Force on Climate-related Financial Disclosures'),
                        _buildFrameworkChip('SASB',
                            'Sustainability Accounting Standards Board'),
                        _buildFrameworkChip('EU CSRD',
                            'EU Corporate Sustainability Reporting Directive'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Date range
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Reporting Period',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildDateField(
                            'Start Date',
                            _startDate,
                            (date) => setState(() => _startDate = date),
                            theme,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildDateField(
                            'End Date',
                            _endDate,
                            (date) => setState(() => _endDate = date),
                            theme,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Report summary
            _buildReportSummary(theme),
            const SizedBox(height: 16),

            // Available reports
            Text(
              'Available Reports',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _buildReportCard(
              'Carbon Emissions Report',
              'Comprehensive carbon footprint analysis across Scope 1, 2, and 3',
              Icons.co2,
              Colors.orange,
              theme,
            ),
            _buildReportCard(
              'ESG Performance Report',
              'Environmental, Social, and Governance metrics and progress',
              Icons.assessment,
              Colors.green,
              theme,
            ),
            _buildReportCard(
              'Supply Chain Sustainability',
              'Supplier sustainability scores and risk assessment',
              Icons.link,
              Colors.blue,
              theme,
            ),
            _buildReportCard(
              'Energy Efficiency Report',
              'Energy consumption, renewable usage, and optimization',
              Icons.bolt,
              Colors.amber,
              theme,
            ),
            _buildReportCard(
              'Comprehensive Sustainability Report',
              'All-in-one report covering all sustainability metrics',
              Icons.description,
              Colors.purple,
              theme,
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: () => _generateReport(context),
            icon: const Icon(Icons.file_download),
            label: const Text('Generate Full Report'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.all(16),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFrameworkChip(String code, String name) {
    final isSelected = _selectedFramework == code;
    return FilterChip(
      label: Text(code),
      selected: isSelected,
      onSelected: (selected) {
        setState(() => _selectedFramework = code);
      },
      avatar: isSelected ? const Icon(Icons.check, size: 16) : null,
      tooltip: name,
    );
  }

  Widget _buildDateField(
    String label,
    DateTime date,
    Function(DateTime) onChanged,
    ThemeData theme,
  ) {
    return InkWell(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: date,
          firstDate: DateTime(2020),
          lastDate: DateTime.now(),
        );
        if (picked != null) onChanged(picked);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          suffixIcon: const Icon(Icons.calendar_today),
        ),
        child: Text(
          DateFormat('MMM dd, yyyy').format(date),
          style: theme.textTheme.bodyLarge,
        ),
      ),
    );
  }

  Widget _buildReportSummary(ThemeData theme) {
    final carbonProvider = context.watch<CarbonProvider>();
    final esgProvider = context.watch<ESGProvider>();
    final supplyChainProvider = context.watch<SupplyChainProvider>();
    final energyProvider = context.watch<EnergyProvider>();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Report Summary',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildSummaryRow(
              'Total Carbon Emissions',
              '${carbonProvider.totalEmissions.toStringAsFixed(1)} tonnes CO₂e',
              Icons.co2,
              theme,
            ),
            const Divider(),
            _buildSummaryRow(
              'Overall ESG Score',
              '${((esgProvider.getAverageScore('Environmental') + esgProvider.getAverageScore('Social') + esgProvider.getAverageScore('Governance')) / 3).toStringAsFixed(1)}%',
              Icons.analytics,
              theme,
            ),
            const Divider(),
            _buildSummaryRow(
              'Supply Chain Nodes',
              '${supplyChainProvider.nodes.length} monitored',
              Icons.hub,
              theme,
            ),
            const Divider(),
            _buildSummaryRow(
              'Energy Consumption',
              '${(energyProvider.totalConsumption / 1000).toStringAsFixed(1)} MWh',
              Icons.bolt,
              theme,
            ),
            const Divider(),
            _buildSummaryRow(
              'Renewable Energy',
              '${energyProvider.averageRenewablePercentage.toStringAsFixed(1)}%',
              Icons.eco,
              theme,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(
    String label,
    String value,
    IconData icon,
    ThemeData theme,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label, style: theme.textTheme.bodyMedium),
          ),
          Text(
            value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReportCard(
    String title,
    String description,
    IconData icon,
    Color color,
    ThemeData theme,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(description),
        trailing: IconButton(
          icon: const Icon(Icons.download),
          onPressed: () => _downloadReport(title),
        ),
        isThreeLine: true,
      ),
    );
  }

  void _showFrameworkInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reporting Frameworks'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildFrameworkInfo(
                'GRI',
                'Global Reporting Initiative - Most widely used sustainability reporting standard',
              ),
              const Divider(),
              _buildFrameworkInfo(
                'CDP',
                'Carbon Disclosure Project - Focus on environmental impact and climate change',
              ),
              const Divider(),
              _buildFrameworkInfo(
                'TCFD',
                'Task Force on Climate-related Financial Disclosures - Climate risk reporting',
              ),
              const Divider(),
              _buildFrameworkInfo(
                'SASB',
                'Sustainability Accounting Standards Board - Industry-specific standards',
              ),
              const Divider(),
              _buildFrameworkInfo(
                'EU CSRD',
                'EU Corporate Sustainability Reporting Directive - EU mandatory reporting',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildFrameworkInfo(String code, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          code,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 4),
        Text(description, style: const TextStyle(fontSize: 14)),
      ],
    );
  }

  void _downloadReport(String reportName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Downloading $reportName...'),
        action: SnackBarAction(
          label: 'View',
          onPressed: () {},
        ),
      ),
    );
  }

  void _generateReport(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Generate Report'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Framework: $_selectedFramework'),
            const SizedBox(height: 8),
            Text(
                'Period: ${DateFormat('MMM dd, yyyy').format(_startDate)} - ${DateFormat('MMM dd, yyyy').format(_endDate)}'),
            const SizedBox(height: 16),
            const Text('This report will include:'),
            const SizedBox(height: 8),
            const Text('• Carbon emissions data'),
            const Text('• ESG metrics and scores'),
            const Text('• Supply chain sustainability'),
            const Text('• Energy consumption analysis'),
            const Text('• Compliance documentation'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton.icon(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                      'Report generation started. You will be notified when ready.'),
                  duration: Duration(seconds: 3),
                ),
              );
            },
            icon: const Icon(Icons.check),
            label: const Text('Generate'),
          ),
        ],
      ),
    );
  }
}

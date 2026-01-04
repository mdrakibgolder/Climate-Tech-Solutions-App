import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/carbon_provider.dart';
import '../providers/esg_provider.dart';
import '../providers/supply_chain_provider.dart';
import '../providers/energy_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Load sample data when app starts
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CarbonProvider>().loadSampleData();
      context.read<ESGProvider>().loadSampleData();
      context.read<SupplyChainProvider>().loadSampleData();
      context.read<EnergyProvider>().loadSampleData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final carbonProvider = context.watch<CarbonProvider>();
    final esgProvider = context.watch<ESGProvider>();
    final supplyChainProvider = context.watch<SupplyChainProvider>();
    final energyProvider = context.watch<EnergyProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.eco, color: theme.colorScheme.primary, size: 28),
            const SizedBox(width: 12),
            const Text('Climate Tech Solutions'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Settings action
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // Notifications action
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          carbonProvider.loadSampleData();
          esgProvider.loadSampleData();
          supplyChainProvider.loadSampleData();
          energyProvider.loadSampleData();
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome section
              Text(
                'Environmental Impact Dashboard',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2, end: 0),
              const SizedBox(height: 8),
              Text(
                'Track, analyze, and optimize your sustainability metrics',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ).animate().fadeIn(delay: 200.ms),
              const SizedBox(height: 24),

              // Quick stats cards
              _buildQuickStatsSection(
                context,
                carbonProvider,
                esgProvider,
                supplyChainProvider,
                energyProvider,
              ),
              const SizedBox(height: 24),

              // Main feature cards
              Text(
                'Key Features',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              _buildFeatureCards(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickStatsSection(
    BuildContext context,
    CarbonProvider carbonProvider,
    ESGProvider esgProvider,
    SupplyChainProvider supplyChainProvider,
    EnergyProvider energyProvider,
  ) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard(
          context,
          'Total Carbon',
          '${carbonProvider.totalEmissions.toStringAsFixed(1)} t',
          Icons.co2,
          Colors.orange,
          0,
        ),
        _buildStatCard(
          context,
          'ESG Score',
          '${esgProvider.getAverageScore('Environmental').toStringAsFixed(1)}%',
          Icons.analytics,
          Colors.green,
          1,
        ),
        _buildStatCard(
          context,
          'Supply Chain',
          '${supplyChainProvider.nodes.length} nodes',
          Icons.link,
          Colors.blue,
          2,
        ),
        _buildStatCard(
          context,
          'Energy',
          '${(energyProvider.totalConsumption / 1000).toStringAsFixed(1)} MWh',
          Icons.bolt,
          Colors.amber,
          3,
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
    int index,
  ) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: color, size: 28),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(Icons.trending_up, color: color, size: 16),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(delay: (100 * index).ms, duration: 600.ms)
        .slideY(begin: 0.3, end: 0);
  }

  Widget _buildFeatureCards(BuildContext context) {
    final features = [
      {
        'title': 'Carbon Tracking',
        'subtitle': 'Monitor Scope 1, 2 & 3 emissions',
        'icon': Icons.co2,
        'color': const Color(0xFFFF6B35),
        'route': '/carbon',
      },
      {
        'title': 'ESG Dashboard',
        'subtitle': 'Environmental, Social & Governance metrics',
        'icon': Icons.dashboard,
        'color': const Color(0xFF2E7D32),
        'route': '/esg',
      },
      {
        'title': 'Supply Chain',
        'subtitle': 'Track sustainability across your network',
        'icon': Icons.account_tree,
        'color': const Color(0xFF1976D2),
        'route': '/supply-chain',
      },
      {
        'title': 'Energy Optimization',
        'subtitle': 'Analyze and reduce energy consumption',
        'icon': Icons.energy_savings_leaf,
        'color': const Color(0xFFFFA726),
        'route': '/energy',
      },
      {
        'title': 'Compliance Reporting',
        'subtitle': 'Generate GRI, CDP, TCFD reports',
        'icon': Icons.description,
        'color': const Color(0xFF7B1FA2),
        'route': '/reporting',
      },
    ];

    return Column(
      children: features.asMap().entries.map((entry) {
        final index = entry.key;
        final feature = entry.value;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () =>
                  Navigator.pushNamed(context, feature['route'] as String),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: (feature['color'] as Color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        feature['icon'] as IconData,
                        color: feature['color'] as Color,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            feature['title'] as String,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            feature['subtitle'] as String,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withValues(alpha: 0.6),
                                ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.4),
                    ),
                  ],
                ),
              ),
            ),
          )
              .animate()
              .fadeIn(delay: (100 * index).ms, duration: 600.ms)
              .slideX(begin: 0.2, end: 0),
        );
      }).toList(),
    );
  }
}

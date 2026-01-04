import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/esg_provider.dart';

class ESGDashboardScreen extends StatelessWidget {
  const ESGDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final esgProvider = context.watch<ESGProvider>();

    final envScore = esgProvider.getAverageScore('Environmental');
    final socialScore = esgProvider.getAverageScore('Social');
    final govScore = esgProvider.getAverageScore('Governance');
    final overallScore = (envScore + socialScore + govScore) / 3;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ESG Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.file_download),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Export feature coming soon')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overall ESG Score
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Overall ESG Score',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 200,
                      width: 200,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            height: 200,
                            width: 200,
                            child: CircularProgressIndicator(
                              value: overallScore / 100,
                              strokeWidth: 20,
                              backgroundColor:
                                  theme.colorScheme.surfaceContainerHighest,
                              color: _getScoreColor(overallScore),
                            ),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                overallScore.toStringAsFixed(1),
                                style: theme.textTheme.displayLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: _getScoreColor(overallScore),
                                ),
                              ),
                              Text(
                                _getScoreRating(overallScore),
                                style: theme.textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Category scores
            _buildCategoryScore(
              'Environmental',
              envScore,
              Icons.eco,
              const Color(0xFF2E7D32),
              theme,
            ),
            const SizedBox(height: 12),
            _buildCategoryScore(
              'Social',
              socialScore,
              Icons.people,
              const Color(0xFF1976D2),
              theme,
            ),
            const SizedBox(height: 12),
            _buildCategoryScore(
              'Governance',
              govScore,
              Icons.gavel,
              const Color(0xFF7B1FA2),
              theme,
            ),
            const SizedBox(height: 24),

            // Metrics by category
            Text(
              'Environmental Metrics',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...esgProvider.environmentalMetrics
                .map((metric) => _buildMetricCard(metric, theme)),
            const SizedBox(height: 24),

            Text(
              'Social Metrics',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...esgProvider.socialMetrics
                .map((metric) => _buildMetricCard(metric, theme)),
            const SizedBox(height: 24),

            Text(
              'Governance Metrics',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...esgProvider.governanceMetrics
                .map((metric) => _buildMetricCard(metric, theme)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Add metric feature coming soon')),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Metric'),
      ),
    );
  }

  Widget _buildCategoryScore(
    String category,
    double score,
    IconData icon,
    Color color,
    ThemeData theme,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: score / 100,
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                    color: color,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${score.toStringAsFixed(1)}%',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  _getScoreRating(score),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricCard(metric, ThemeData theme) {
    final progress = metric.target != null ? metric.progress : null;
    final color = _getCategoryColor(metric.category);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    metric.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${metric.value.toStringAsFixed(1)} ${metric.unit}',
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            if (metric.target != null) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: LinearProgressIndicator(
                      value: progress! / 100,
                      backgroundColor:
                          theme.colorScheme.surfaceContainerHighest,
                      color: color,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${progress.toStringAsFixed(0)}%',
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Target: ${metric.target!.toStringAsFixed(1)} ${metric.unit}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ],
            if (metric.notes != null) ...[
              const SizedBox(height: 8),
              Text(
                metric.notes!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _getScoreColor(double score) {
    if (score >= 80) return const Color(0xFF2E7D32);
    if (score >= 60) return const Color(0xFFFB8C00);
    return const Color(0xFFE53935);
  }

  String _getScoreRating(double score) {
    if (score >= 80) return 'Excellent';
    if (score >= 70) return 'Good';
    if (score >= 60) return 'Fair';
    if (score >= 50) return 'Needs Improvement';
    return 'Poor';
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Environmental':
        return const Color(0xFF2E7D32);
      case 'Social':
        return const Color(0xFF1976D2);
      case 'Governance':
        return const Color(0xFF7B1FA2);
      default:
        return Colors.grey;
    }
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../providers/request_provider.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  @override
  Widget build(BuildContext context) {
    final requestProvider = Provider.of<RequestProvider>(context);
    final analytics = requestProvider.analytics;

    if (analytics == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final total = analytics['total'] ?? 0;
    final pending = analytics['pending'] ?? 0;
    final inProgress = analytics['inProgress'] ?? 0;
    final closed = analytics['closed'] ?? 0;
    final overdue = analytics['overdue'] ?? 0;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Analytics Dashboard',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 24),
          _buildStatsGrid(total, pending, inProgress, closed, overdue),
          const SizedBox(height: 24),
          _buildPieChart(pending, inProgress, closed),
          const SizedBox(height: 24),
          _buildOverdueWarning(overdue),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(
    int total,
    int pending,
    int inProgress,
    int closed,
    int overdue,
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
          'Total Requests',
          total.toString(),
          Icons.description,
          Colors.blue,
        ),
        _buildStatCard(
          'Pending',
          pending.toString(),
          Icons.hourglass_empty,
          Colors.grey,
        ),
        _buildStatCard(
          'In Progress',
          inProgress.toString(),
          Icons.pending_actions,
          Colors.orange,
        ),
        _buildStatCard(
          'Closed',
          closed.toString(),
          Icons.check_circle,
          Colors.green,
        ),
        if (overdue > 0)
          _buildStatCard(
            'Overdue',
            overdue.toString(),
            Icons.warning,
            Colors.red,
          ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
            ),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPieChart(int pending, int inProgress, int closed) {
    if (pending == 0 && inProgress == 0 && closed == 0) {
      return const SizedBox();
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Status Distribution',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: [
                    if (pending > 0)
                      PieChartSectionData(
                        value: pending.toDouble(),
                        title: 'Pending\n$pending',
                        color: Colors.grey,
                        radius: 80,
                      ),
                    if (inProgress > 0)
                      PieChartSectionData(
                        value: inProgress.toDouble(),
                        title: 'In Progress\n$inProgress',
                        color: Colors.orange,
                        radius: 80,
                      ),
                    if (closed > 0)
                      PieChartSectionData(
                        value: closed.toDouble(),
                        title: 'Closed\n$closed',
                        color: Colors.green,
                        radius: 80,
                      ),
                  ],
                  sectionsSpace: 2,
                  centerSpaceRadius: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverdueWarning(int overdue) {
    if (overdue == 0) return const SizedBox();

    return Card(
      color: Colors.red.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.warning, color: Colors.red, size: 32),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Overdue Requests',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                  ),
                  Text(
                    'You have $overdue overdue request${overdue > 1 ? 's' : ''} that need immediate attention.',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

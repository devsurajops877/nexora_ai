import 'package:flutter/material.dart';
import '../../services/analytics/analytics_service.dart';
import 'weekly_chart.dart';
import 'monthly_chart.dart';
import 'heatmap_chart.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final weekly = AnalyticsService.last7Days();
    final monthly = AnalyticsService.last30Days();

    final bestDay = monthly.reduce((a, b) => a.score > b.score ? a : b);
    final worstDay = monthly.reduce((a, b) => a.score < b.score ? a : b);

    return Scaffold(
      appBar: AppBar(title: const Text("Analytics")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Weekly Performance",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          WeeklyChart(data: weekly),
          const SizedBox(height: 24),

          const Text(
            "Monthly Growth",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          MonthlyChart(data: monthly),
          const SizedBox(height: 24),

          const Text(
            "Productivity Heatmap",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          HeatmapChart(data: monthly),
          const SizedBox(height: 24),

          Text("🔥 Best Day: ${bestDay.score}%"),
          Text("⚠️ Worst Day: ${worstDay.score}%"),
        ],
      ),
    );
  }
}


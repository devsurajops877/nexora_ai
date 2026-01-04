import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../models/analytics_model.dart';

class WeeklyChart extends StatelessWidget {
  final List<DailyAnalytics> data;

  const WeeklyChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: BarChart(
        BarChartData(
          barTouchData: BarTouchData(enabled: true),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: true),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, _) {
                  final day = data[value.toInt()].date;
                  return Text("${day.day}/${day.month}");
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          barGroups: List.generate(
            data.length,
            (i) => BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: data[i].score.toDouble(),
                  width: 14,
                  borderRadius: BorderRadius.circular(6),
                ),
              ],
            ),
          ),
        ),
        swapAnimationDuration: const Duration(milliseconds: 700),
      ),
    );
  }
}


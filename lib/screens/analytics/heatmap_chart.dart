import 'package:flutter/material.dart';
import '../../models/analytics_model.dart';

class HeatmapChart extends StatelessWidget {
  final List<DailyAnalytics> data;

  const HeatmapChart({super.key, required this.data});

  Color _color(int score) {
    if (score > 80) return Colors.green;
    if (score > 50) return Colors.lightGreen;
    if (score > 20) return Colors.orange;
    return Colors.redAccent;
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: data.map((e) {
        return Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: _color(e.score),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }).toList(),
    );
  }
}

